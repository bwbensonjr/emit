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
@.str.sym.20 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.str.sym.21 = private unnamed_addr constant [5 x i8] c"emit\00"
@.str.sym.22 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.str.sym.23 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.str.sym.24 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.str.sym.25 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.str.sym.26 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.str.sym.27 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.str.sym.28 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.str.sym.29 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.str.sym.30 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.str.sym.31 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.str.sym.32 = private unnamed_addr constant [5 x i8] c"file\00"
@.str.lit.33 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.sym.34 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.str.sym.35 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.str.sym.36 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.str.sym.37 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.str.sym.38 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.str.sym.39 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.str.lit.40 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.sym.41 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.str.sym.42 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.str.sym.43 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.str.sym.44 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.str.lit.45 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.46 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.47 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.flo.lit.48 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.49 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.50 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.str.lit.51 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.sym.52 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.lit.53 = private unnamed_addr constant [46 x i8] c"unterminated block comment #| opened at index\00"
@.str.sym.54 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.lit.55 = private unnamed_addr constant [42 x i8] c"unterminated |identifier| opened at index\00"
@.str.sym.56 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.57 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.58 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.59 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.60 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.61 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.62 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.63 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.lit.64 = private unnamed_addr constant [38 x i8] c"unterminated string \22 opened at index\00"
@.str.sym.65 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.lit.66 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.67 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.68 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.69 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.lit.70 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.71 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.lit.72 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.73 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.lit.74 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.75 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.lit.76 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.77 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.78 = private unnamed_addr constant [50 x i8] c"end of input where a datum was expected, at index\00"
@.str.sym.79 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.80 = private unnamed_addr constant [24 x i8] c"no datum here, at index\00"
@.str.sym.81 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.lit.82 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.83 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.84 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.lit.85 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.86 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.87 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.lit.88 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.89 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.sym.90 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.str.sym.91 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.str.sym.92 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.str.sym.93 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.str.sym.94 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.str.lit.95 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.sym.96 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.str.lit.97 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.98 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.sym.99 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.str.sym.100 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.str.lit.101 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.sym.102 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.str.lit.103 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.sym.104 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.str.lit.105 = private unnamed_addr constant [19 x i8] c"not an output port\00"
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
  %t2817 = call i64 @rt_root(i64 %t2808)
  store i64 %t2817, ptr @"scheme.base:*handlers*"
  %t2818 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2818
}

define fastcc i64 @"scheme.base:code_687"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2823 = icmp eq i64 %argc, 0
  br i1 %t2823, label %argok660, label %arityerr659
arityerr659:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok660:
  %t2824 = and i64 %self, -8
  %t2825 = inttoptr i64 %t2824 to ptr
  %t2826 = getelementptr i64, ptr %t2825, i64 1
  %t2827 = load i64, ptr %t2826
  %t2828 = call i64 @rt_cdr(i64 %t2827)
  %t2829 = call i64 @rt_root(i64 %t2828)
  store i64 %t2829, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_689"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2830 = icmp eq i64 %argc, 0
  br i1 %t2830, label %argok662, label %arityerr661
arityerr661:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok662:
  %t2831 = and i64 %self, -8
  %t2832 = inttoptr i64 %t2831 to ptr
  %t2833 = getelementptr i64, ptr %t2832, i64 2
  %t2834 = load i64, ptr %t2833
  %t2835 = and i64 %self, -8
  %t2836 = inttoptr i64 %t2835 to ptr
  %t2837 = getelementptr i64, ptr %t2836, i64 1
  %t2838 = load i64, ptr %t2837
  call void @rt_check_callable(i64 %t2838)
  %t2839 = and i64 %t2838, -8
  %t2840 = inttoptr i64 %t2839 to ptr
  %t2841 = load i64, ptr %t2840
  %t2842 = inttoptr i64 %t2841 to ptr
  %t2843 = musttail call fastcc i64 %t2842(i64 %t2838, i64 1, i64 %t2834, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2843
}

define fastcc i64 @"scheme.base:code_691"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2844 = icmp eq i64 %argc, 0
  br i1 %t2844, label %argok664, label %arityerr663
arityerr663:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok664:
  %t2845 = and i64 %self, -8
  %t2846 = inttoptr i64 %t2845 to ptr
  %t2847 = getelementptr i64, ptr %t2846, i64 1
  %t2848 = load i64, ptr %t2847
  %t2849 = call i64 @rt_root(i64 %t2848)
  store i64 %t2849, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2850 = icmp eq i64 %argc, 1
  br i1 %t2850, label %argok666, label %arityerr665
arityerr665:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok666:
  %t2851 = load i64, ptr @"scheme.base:*handlers*"
  %t2852 = call i64 @rt_null_p(i64 %t2851)
  %t2853 = icmp ne i64 %t2852, 1
  br i1 %t2853, label %then667, label %else668
then667:
  %t2854 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2854
else668:
  %t2855 = load i64, ptr @"scheme.base:*handlers*"
  %t2856 = call i64 @rt_car(i64 %t2855)
  %t2857 = load i64, ptr @"scheme.base:*handlers*"
  %t2858 = call ptr @rt_alloc_words(i64 2)
  %t2859 = ptrtoint ptr %t2858 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_687" to i64), ptr %t2858
  %t2860 = getelementptr i64, ptr %t2858, i64 1
  store i64 %t2857, ptr %t2860
  %t2861 = or i64 %t2859, 4
  %t2862 = call ptr @rt_alloc_words(i64 3)
  %t2863 = ptrtoint ptr %t2862 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_689" to i64), ptr %t2862
  %t2864 = getelementptr i64, ptr %t2862, i64 1
  store i64 %t2856, ptr %t2864
  %t2865 = getelementptr i64, ptr %t2862, i64 2
  store i64 %a0, ptr %t2865
  %t2866 = or i64 %t2863, 4
  %t2867 = call ptr @rt_alloc_words(i64 2)
  %t2868 = ptrtoint ptr %t2867 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_691" to i64), ptr %t2867
  %t2869 = getelementptr i64, ptr %t2867, i64 1
  store i64 %t2857, ptr %t2869
  %t2870 = or i64 %t2868, 4
  %t2871 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2871)
  %t2872 = and i64 %t2871, -8
  %t2873 = inttoptr i64 %t2872 to ptr
  %t2874 = load i64, ptr %t2873
  %t2875 = inttoptr i64 %t2874 to ptr
  %t2876 = musttail call fastcc i64 %t2875(i64 %t2871, i64 3, i64 %t2861, i64 %t2866, i64 %t2870, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2876
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2881 = icmp eq i64 %argc, 0
  br i1 %t2881, label %argok670, label %arityerr669
arityerr669:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok670:
  %t2882 = call i64 @rt_cons(i64 17, i64 17)
  %t2883 = call i64 @rt_intern(ptr @.str.sym.20)
  %t2884 = call i64 @rt_set_car(i64 %t2882, i64 %t2883)
  %t2885 = call i64 @rt_cons(i64 17, i64 17)
  %t2886 = call i64 @rt_intern(ptr @.str.sym.21)
  %t2887 = call i64 @rt_set_car(i64 %t2885, i64 %t2886)
  %t2888 = call i64 @rt_cons(i64 17, i64 17)
  %t2889 = call i64 @rt_intern(ptr @.str.sym.22)
  %t2890 = call i64 @rt_set_car(i64 %t2888, i64 %t2889)
  %t2891 = call i64 @rt_cons(i64 17, i64 17)
  %t2892 = call i64 @rt_intern(ptr @.str.sym.23)
  %t2893 = call i64 @rt_set_car(i64 %t2891, i64 %t2892)
  %t2894 = call i64 @rt_cons(i64 17, i64 17)
  %t2895 = call i64 @rt_intern(ptr @.str.sym.24)
  %t2896 = call i64 @rt_set_car(i64 %t2894, i64 %t2895)
  %t2897 = call i64 @rt_cons(i64 17, i64 17)
  %t2898 = call i64 @rt_intern(ptr @.str.sym.25)
  %t2899 = call i64 @rt_set_car(i64 %t2897, i64 %t2898)
  %t2900 = call i64 @rt_cons(i64 17, i64 17)
  %t2901 = call i64 @rt_intern(ptr @.str.sym.26)
  %t2902 = call i64 @rt_set_car(i64 %t2900, i64 %t2901)
  %t2903 = call i64 @rt_cons(i64 17, i64 17)
  %t2904 = call i64 @rt_intern(ptr @.str.sym.27)
  %t2905 = call i64 @rt_set_car(i64 %t2903, i64 %t2904)
  %t2906 = call i64 @rt_cons(i64 17, i64 17)
  %t2907 = call i64 @rt_intern(ptr @.str.sym.28)
  %t2908 = call i64 @rt_set_car(i64 %t2906, i64 %t2907)
  %t2909 = call i64 @rt_cons(i64 17, i64 17)
  %t2910 = call i64 @rt_intern(ptr @.str.sym.29)
  %t2911 = call i64 @rt_set_car(i64 %t2909, i64 %t2910)
  %t2912 = call i64 @rt_cons(i64 17, i64 17)
  %t2913 = call i64 @rt_intern(ptr @.str.sym.30)
  %t2914 = call i64 @rt_set_car(i64 %t2912, i64 %t2913)
  %t2915 = call i64 @rt_cons(i64 17, i64 17)
  %t2916 = call i64 @rt_intern(ptr @.str.sym.31)
  %t2917 = call i64 @rt_set_car(i64 %t2915, i64 %t2916)
  %t2918 = call i64 @rt_set_cdr(i64 %t2915, i64 2)
  %t2919 = call i64 @rt_set_cdr(i64 %t2912, i64 %t2915)
  %t2920 = call i64 @rt_set_cdr(i64 %t2909, i64 %t2912)
  %t2921 = call i64 @rt_set_cdr(i64 %t2906, i64 %t2909)
  %t2922 = call i64 @rt_set_cdr(i64 %t2903, i64 %t2906)
  %t2923 = call i64 @rt_set_cdr(i64 %t2900, i64 %t2903)
  %t2924 = call i64 @rt_set_cdr(i64 %t2897, i64 %t2900)
  %t2925 = call i64 @rt_set_cdr(i64 %t2894, i64 %t2897)
  %t2926 = call i64 @rt_set_cdr(i64 %t2891, i64 %t2894)
  %t2927 = call i64 @rt_set_cdr(i64 %t2888, i64 %t2891)
  %t2928 = call i64 @rt_set_cdr(i64 %t2885, i64 %t2888)
  %t2929 = call i64 @rt_set_cdr(i64 %t2882, i64 %t2885)
  %t2930 = load i64, ptr @"scheme.base:list-copy"
  call void @rt_check_callable(i64 %t2930)
  %t2931 = and i64 %t2930, -8
  %t2932 = inttoptr i64 %t2931 to ptr
  %t2933 = load i64, ptr %t2932
  %t2934 = inttoptr i64 %t2933 to ptr
  %t2935 = musttail call fastcc i64 %t2934(i64 %t2930, i64 1, i64 %t2882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2935
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2940 = icmp eq i64 %argc, 1
  br i1 %t2940, label %argok672, label %arityerr671
arityerr671:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok672:
  %t2941 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2941
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2946 = icmp eq i64 %argc, 1
  br i1 %t2946, label %argok674, label %arityerr673
arityerr673:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok674:
  %t2947 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2947
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2952 = icmp eq i64 %argc, 1
  br i1 %t2952, label %argok676, label %arityerr675
arityerr675:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok676:
  %t2953 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2953
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2958 = icmp eq i64 %argc, 1
  br i1 %t2958, label %argok678, label %arityerr677
arityerr677:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok678:
  %t2959 = call i64 @rt_error_object_p(i64 %a0)
  %t2960 = icmp ne i64 %t2959, 1
  br i1 %t2960, label %then679, label %else680
then679:
  %t2961 = call i64 @rt_error_object_kind(i64 %a0)
  %t2962 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2963 = call i64 @rt_eq_p(i64 %t2961, i64 %t2962)
  ret i64 %t2963
else680:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2968 = icmp eq i64 %argc, 1
  br i1 %t2968, label %argok682, label %arityerr681
arityerr681:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok682:
  %t2969 = call i64 @rt_error_object_p(i64 %a0)
  %t2970 = icmp ne i64 %t2969, 1
  br i1 %t2970, label %then683, label %else684
then683:
  %t2971 = call i64 @rt_error_object_kind(i64 %a0)
  %t2972 = call i64 @rt_intern(ptr @.str.sym.32)
  %t2973 = call i64 @rt_eq_p(i64 %t2971, i64 %t2972)
  ret i64 %t2973
else684:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2978 = icmp eq i64 %argc, 1
  br i1 %t2978, label %argok686, label %arityerr685
arityerr685:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok686:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2979 = icmp eq i64 %argc, 1
  br i1 %t2979, label %argok688, label %arityerr687
arityerr687:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok688:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2980 = icmp sge i64 %argc, 0
  br i1 %t2980, label %argok690, label %arityerr689
arityerr689:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok690:
  %t2981 = call ptr @rt_alloc_words(i64 8)
  %t2982 = getelementptr i64, ptr %t2981, i64 0
  store i64 %a0, ptr %t2982
  %t2983 = getelementptr i64, ptr %t2981, i64 1
  store i64 %a1, ptr %t2983
  %t2984 = getelementptr i64, ptr %t2981, i64 2
  store i64 %a2, ptr %t2984
  %t2985 = getelementptr i64, ptr %t2981, i64 3
  store i64 %a3, ptr %t2985
  %t2986 = getelementptr i64, ptr %t2981, i64 4
  store i64 %a4, ptr %t2986
  %t2987 = getelementptr i64, ptr %t2981, i64 5
  store i64 %a5, ptr %t2987
  %t2988 = getelementptr i64, ptr %t2981, i64 6
  store i64 %a6, ptr %t2988
  %t2989 = getelementptr i64, ptr %t2981, i64 7
  store i64 %a7, ptr %t2989
  %t2990 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2981, ptr %overflow)
  %t2991 = call i64 @rt_null_p(i64 %t2990)
  %t2992 = icmp ne i64 %t2991, 1
  br i1 %t2992, label %then691, label %else692
then691:
  %t2993 = and i64 %self, -8
  %t2994 = inttoptr i64 %t2993 to ptr
  %t2995 = getelementptr i64, ptr %t2994, i64 1
  %t2996 = load i64, ptr %t2995
  %t2997 = call i64 @rt_vector_ref(i64 %t2996, i64 0)
  ret i64 %t2997
else692:
  %t2998 = call i64 @rt_cdr(i64 %t2990)
  %t2999 = call i64 @rt_null_p(i64 %t2998)
  %t3000 = icmp ne i64 %t2999, 1
  br i1 %t3000, label %then693, label %else694
then693:
  %t3001 = and i64 %self, -8
  %t3002 = inttoptr i64 %t3001 to ptr
  %t3003 = getelementptr i64, ptr %t3002, i64 1
  %t3004 = load i64, ptr %t3003
  %t3005 = call i64 @rt_car(i64 %t2990)
  %t3006 = and i64 %self, -8
  %t3007 = inttoptr i64 %t3006 to ptr
  %t3008 = getelementptr i64, ptr %t3007, i64 2
  %t3009 = load i64, ptr %t3008
  call void @rt_check_callable(i64 %t3009)
  %t3010 = and i64 %t3009, -8
  %t3011 = inttoptr i64 %t3010 to ptr
  %t3012 = load i64, ptr %t3011
  %t3013 = inttoptr i64 %t3012 to ptr
  %t3014 = call fastcc i64%t3013(i64 %t3009, i64 1, i64 %t3005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3015 = call i64 @rt_vector_set(i64 %t3004, i64 0, i64 %t3014)
  ret i64 %t3015
else694:
  %t3016 = and i64 %self, -8
  %t3017 = inttoptr i64 %t3016 to ptr
  %t3018 = getelementptr i64, ptr %t3017, i64 1
  %t3019 = load i64, ptr %t3018
  %t3020 = call i64 @rt_car(i64 %t2990)
  %t3021 = call i64 @rt_vector_set(i64 %t3019, i64 0, i64 %t3020)
  ret i64 %t3021
}

define fastcc i64 @"min-entry:$scheme.base$ccode_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3022 = call i64 @rt_null_p(i64 2)
  %t3023 = icmp ne i64 %t3022, 1
  br i1 %t3023, label %then695, label %else696
then695:
  %t3024 = and i64 %self, -8
  %t3025 = inttoptr i64 %t3024 to ptr
  %t3026 = getelementptr i64, ptr %t3025, i64 1
  %t3027 = load i64, ptr %t3026
  %t3028 = call i64 @rt_vector_ref(i64 %t3027, i64 0)
  ret i64 %t3028
else696:
  %t3029 = call i64 @rt_cdr(i64 2)
  %t3030 = call i64 @rt_null_p(i64 %t3029)
  %t3031 = icmp ne i64 %t3030, 1
  br i1 %t3031, label %then697, label %else698
then697:
  %t3032 = and i64 %self, -8
  %t3033 = inttoptr i64 %t3032 to ptr
  %t3034 = getelementptr i64, ptr %t3033, i64 1
  %t3035 = load i64, ptr %t3034
  %t3036 = call i64 @rt_car(i64 2)
  %t3037 = and i64 %self, -8
  %t3038 = inttoptr i64 %t3037 to ptr
  %t3039 = getelementptr i64, ptr %t3038, i64 2
  %t3040 = load i64, ptr %t3039
  call void @rt_check_callable(i64 %t3040)
  %t3041 = and i64 %t3040, -8
  %t3042 = inttoptr i64 %t3041 to ptr
  %t3043 = load i64, ptr %t3042
  %t3044 = inttoptr i64 %t3043 to ptr
  %t3045 = call fastcc i64%t3044(i64 %t3040, i64 1, i64 %t3036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3046 = call i64 @rt_vector_set(i64 %t3035, i64 0, i64 %t3045)
  ret i64 %t3046
else698:
  %t3047 = and i64 %self, -8
  %t3048 = inttoptr i64 %t3047 to ptr
  %t3049 = getelementptr i64, ptr %t3048, i64 1
  %t3050 = load i64, ptr %t3049
  %t3051 = call i64 @rt_car(i64 2)
  %t3052 = call i64 @rt_vector_set(i64 %t3050, i64 0, i64 %t3051)
  ret i64 %t3052
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3053 = icmp sge i64 %argc, 1
  br i1 %t3053, label %argok700, label %arityerr699
arityerr699:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok700:
  %t3054 = call ptr @rt_alloc_words(i64 8)
  %t3055 = getelementptr i64, ptr %t3054, i64 0
  store i64 %a0, ptr %t3055
  %t3056 = getelementptr i64, ptr %t3054, i64 1
  store i64 %a1, ptr %t3056
  %t3057 = getelementptr i64, ptr %t3054, i64 2
  store i64 %a2, ptr %t3057
  %t3058 = getelementptr i64, ptr %t3054, i64 3
  store i64 %a3, ptr %t3058
  %t3059 = getelementptr i64, ptr %t3054, i64 4
  store i64 %a4, ptr %t3059
  %t3060 = getelementptr i64, ptr %t3054, i64 5
  store i64 %a5, ptr %t3060
  %t3061 = getelementptr i64, ptr %t3054, i64 6
  store i64 %a6, ptr %t3061
  %t3062 = getelementptr i64, ptr %t3054, i64 7
  store i64 %a7, ptr %t3062
  %t3063 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3054, ptr %overflow)
  %t3064 = call i64 @rt_null_p(i64 %t3063)
  %t3065 = icmp ne i64 %t3064, 1
  br i1 %t3065, label %then701, label %else702
then701:
  %t3066 = call ptr @rt_alloc_words(i64 1)
  %t3067 = ptrtoint ptr %t3066 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3066
  %t3068 = or i64 %t3067, 4
  br label %merge703
else702:
  %t3069 = call i64 @rt_car(i64 %t3063)
  br label %merge703
merge703:
  %t3070 = phi i64 [ %t3068, %then701 ], [ %t3069, %else702 ]
  %t3071 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3072 = call i64 @rt_null_p(i64 %t3063)
  %t3073 = icmp ne i64 %t3072, 1
  br i1 %t3073, label %then704, label %else705
then704:
  %t3074 = call ptr @rt_alloc_words(i64 1)
  %t3075 = ptrtoint ptr %t3074 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3074
  %t3076 = or i64 %t3075, 4
  br label %merge706
else705:
  %t3077 = call i64 @rt_car(i64 %t3063)
  br label %merge706
merge706:
  %t3078 = phi i64 [ %t3076, %then704 ], [ %t3077, %else705 ]
  call void @rt_check_callable(i64 %t3078)
  %t3079 = and i64 %t3078, -8
  %t3080 = inttoptr i64 %t3079 to ptr
  %t3081 = load i64, ptr %t3080
  %t3082 = inttoptr i64 %t3081 to ptr
  %t3083 = call fastcc i64%t3082(i64 %t3078, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3084 = call i64 @rt_vector_set(i64 %t3071, i64 0, i64 %t3083)
  %t3085 = call ptr @rt_alloc_words(i64 3)
  %t3086 = ptrtoint ptr %t3085 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3085
  %t3087 = getelementptr i64, ptr %t3085, i64 1
  store i64 %t3071, ptr %t3087
  %t3088 = getelementptr i64, ptr %t3085, i64 2
  store i64 %t3070, ptr %t3088
  %t3089 = or i64 %t3086, 4
  ret i64 %t3089
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3090 = call i64 @rt_null_p(i64 2)
  %t3091 = icmp ne i64 %t3090, 1
  br i1 %t3091, label %then707, label %else708
then707:
  %t3092 = call ptr @rt_alloc_words(i64 1)
  %t3093 = ptrtoint ptr %t3092 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3092
  %t3094 = or i64 %t3093, 4
  br label %merge709
else708:
  %t3095 = call i64 @rt_car(i64 2)
  br label %merge709
merge709:
  %t3096 = phi i64 [ %t3094, %then707 ], [ %t3095, %else708 ]
  %t3097 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3098 = call i64 @rt_null_p(i64 2)
  %t3099 = icmp ne i64 %t3098, 1
  br i1 %t3099, label %then710, label %else711
then710:
  %t3100 = call ptr @rt_alloc_words(i64 1)
  %t3101 = ptrtoint ptr %t3100 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3100
  %t3102 = or i64 %t3101, 4
  br label %merge712
else711:
  %t3103 = call i64 @rt_car(i64 2)
  br label %merge712
merge712:
  %t3104 = phi i64 [ %t3102, %then710 ], [ %t3103, %else711 ]
  call void @rt_check_callable(i64 %t3104)
  %t3105 = and i64 %t3104, -8
  %t3106 = inttoptr i64 %t3105 to ptr
  %t3107 = load i64, ptr %t3106
  %t3108 = inttoptr i64 %t3107 to ptr
  %t3109 = call fastcc i64%t3108(i64 %t3104, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3110 = call i64 @rt_vector_set(i64 %t3097, i64 0, i64 %t3109)
  %t3111 = call ptr @rt_alloc_words(i64 3)
  %t3112 = ptrtoint ptr %t3111 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3111
  %t3113 = getelementptr i64, ptr %t3111, i64 1
  store i64 %t3097, ptr %t3113
  %t3114 = getelementptr i64, ptr %t3111, i64 2
  store i64 %t3096, ptr %t3114
  %t3115 = or i64 %t3112, 4
  ret i64 %t3115
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3120 = icmp eq i64 %argc, 1
  br i1 %t3120, label %argok714, label %arityerr713
arityerr713:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok714:
  call void @rt_check_callable(i64 %a0)
  %t3121 = and i64 %a0, -8
  %t3122 = inttoptr i64 %t3121 to ptr
  %t3123 = load i64, ptr %t3122
  %t3124 = inttoptr i64 %t3123 to ptr
  %t3125 = musttail call fastcc i64 %t3124(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3125
}

define fastcc i64 @"scheme.base:code_736"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3126 = icmp eq i64 %argc, 2
  br i1 %t3126, label %argok716, label %arityerr715
arityerr715:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok716:
  call void @rt_check_callable(i64 %a0)
  %t3127 = and i64 %a0, -8
  %t3128 = inttoptr i64 %t3127 to ptr
  %t3129 = load i64, ptr %t3128
  %t3130 = inttoptr i64 %t3129 to ptr
  %t3131 = musttail call fastcc i64 %t3130(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3131
}

define fastcc i64 @"scheme.base:code_734"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3132 = icmp eq i64 %argc, 0
  br i1 %t3132, label %argok718, label %arityerr717
arityerr717:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok718:
  %t3133 = call ptr @rt_alloc_words(i64 1)
  %t3134 = ptrtoint ptr %t3133 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_736" to i64), ptr %t3133
  %t3135 = or i64 %t3134, 4
  %t3136 = and i64 %self, -8
  %t3137 = inttoptr i64 %t3136 to ptr
  %t3138 = getelementptr i64, ptr %t3137, i64 1
  %t3139 = load i64, ptr %t3138
  %t3140 = and i64 %self, -8
  %t3141 = inttoptr i64 %t3140 to ptr
  %t3142 = getelementptr i64, ptr %t3141, i64 2
  %t3143 = load i64, ptr %t3142
  %t3144 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3144)
  %t3145 = and i64 %t3144, -8
  %t3146 = inttoptr i64 %t3145 to ptr
  %t3147 = load i64, ptr %t3146
  %t3148 = inttoptr i64 %t3147 to ptr
  %t3149 = musttail call fastcc i64 %t3148(i64 %t3144, i64 3, i64 %t3135, i64 %t3139, i64 %t3143, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3149
}

define fastcc i64 @"scheme.base:code_740"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3150 = icmp eq i64 %argc, 2
  br i1 %t3150, label %argok720, label %arityerr719
arityerr719:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok720:
  call void @rt_check_callable(i64 %a0)
  %t3151 = and i64 %a0, -8
  %t3152 = inttoptr i64 %t3151 to ptr
  %t3153 = load i64, ptr %t3152
  %t3154 = inttoptr i64 %t3153 to ptr
  %t3155 = musttail call fastcc i64 %t3154(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3155
}

define fastcc i64 @"scheme.base:code_738"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3156 = icmp eq i64 %argc, 0
  br i1 %t3156, label %argok722, label %arityerr721
arityerr721:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok722:
  %t3157 = call ptr @rt_alloc_words(i64 1)
  %t3158 = ptrtoint ptr %t3157 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_740" to i64), ptr %t3157
  %t3159 = or i64 %t3158, 4
  %t3160 = and i64 %self, -8
  %t3161 = inttoptr i64 %t3160 to ptr
  %t3162 = getelementptr i64, ptr %t3161, i64 1
  %t3163 = load i64, ptr %t3162
  %t3164 = and i64 %self, -8
  %t3165 = inttoptr i64 %t3164 to ptr
  %t3166 = getelementptr i64, ptr %t3165, i64 2
  %t3167 = load i64, ptr %t3166
  %t3168 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3168)
  %t3169 = and i64 %t3168, -8
  %t3170 = inttoptr i64 %t3169 to ptr
  %t3171 = load i64, ptr %t3170
  %t3172 = inttoptr i64 %t3171 to ptr
  %t3173 = musttail call fastcc i64 %t3172(i64 %t3168, i64 3, i64 %t3159, i64 %t3163, i64 %t3167, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3173
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3174 = icmp eq i64 %argc, 3
  br i1 %t3174, label %argok724, label %arityerr723
arityerr723:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok724:
  %t3175 = call ptr @rt_alloc_words(i64 1)
  %t3176 = ptrtoint ptr %t3175 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3175
  %t3177 = or i64 %t3176, 4
  %t3178 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3178)
  %t3179 = and i64 %t3178, -8
  %t3180 = inttoptr i64 %t3179 to ptr
  %t3181 = load i64, ptr %t3180
  %t3182 = inttoptr i64 %t3181 to ptr
  %t3183 = call fastcc i64%t3182(i64 %t3178, i64 2, i64 %t3177, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3184 = call ptr @rt_alloc_words(i64 3)
  %t3185 = ptrtoint ptr %t3184 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_734" to i64), ptr %t3184
  %t3186 = getelementptr i64, ptr %t3184, i64 1
  store i64 %a0, ptr %t3186
  %t3187 = getelementptr i64, ptr %t3184, i64 2
  store i64 %a1, ptr %t3187
  %t3188 = or i64 %t3185, 4
  %t3189 = call ptr @rt_alloc_words(i64 3)
  %t3190 = ptrtoint ptr %t3189 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_738" to i64), ptr %t3189
  %t3191 = getelementptr i64, ptr %t3189, i64 1
  store i64 %a0, ptr %t3191
  %t3192 = getelementptr i64, ptr %t3189, i64 2
  store i64 %t3183, ptr %t3192
  %t3193 = or i64 %t3190, 4
  %t3194 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t3194)
  %t3195 = and i64 %t3194, -8
  %t3196 = inttoptr i64 %t3195 to ptr
  %t3197 = load i64, ptr %t3196
  %t3198 = inttoptr i64 %t3197 to ptr
  %t3199 = musttail call fastcc i64 %t3198(i64 %t3194, i64 3, i64 %t3188, i64 %a2, i64 %t3193, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3199
}

define fastcc i64 @"scheme.base:code_748"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3204 = icmp eq i64 %argc, 2
  br i1 %t3204, label %argok726, label %arityerr725
arityerr725:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok726:
  %t3205 = call i64 @rt_null_p(i64 %a0)
  %t3206 = icmp ne i64 %t3205, 1
  br i1 %t3206, label %then727, label %else728
then727:
  %t3207 = and i64 %self, -8
  %t3208 = inttoptr i64 %t3207 to ptr
  %t3209 = getelementptr i64, ptr %t3208, i64 1
  %t3210 = load i64, ptr %t3209
  ret i64 %t3210
else728:
  %t3211 = and i64 %self, -8
  %t3212 = inttoptr i64 %t3211 to ptr
  %t3213 = getelementptr i64, ptr %t3212, i64 1
  %t3214 = load i64, ptr %t3213
  %t3215 = call i64 @rt_car(i64 %a0)
  %t3216 = call i64 @rt_vector_set(i64 %t3214, i64 %a1, i64 %t3215)
  %t3217 = call i64 @rt_cdr(i64 %a0)
  %t3218 = or i64 %a1, 8
  %t3219 = and i64 %t3218, 7
  %t3220 = icmp eq i64 %t3219, 0
  br i1 %t3220, label %fixfast729, label %fixslow730
fixfast729:
  %t3221 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3222 = extractvalue {i64, i1} %t3221, 0
  %t3223 = extractvalue {i64, i1} %t3221, 1
  br i1 %t3223, label %fixslow730, label %fixmerge731
fixslow730:
  %t3224 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge731
fixmerge731:
  %t3225 = phi i64 [ %t3222, %fixfast729 ], [ %t3224, %fixslow730 ]
  %t3226 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %self, i64 2, i64 %t3217, i64 %t3225, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3226
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3227 = icmp eq i64 %argc, 1
  br i1 %t3227, label %argok733, label %arityerr732
arityerr732:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok733:
  %t3228 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3228)
  %t3229 = and i64 %t3228, -8
  %t3230 = inttoptr i64 %t3229 to ptr
  %t3231 = load i64, ptr %t3230
  %t3232 = inttoptr i64 %t3231 to ptr
  %t3233 = call fastcc i64%t3232(i64 %t3228, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3234 = call i64 @rt_make_vector(i64 %t3233, i64 0)
  %t3235 = call ptr @rt_alloc_words(i64 3)
  %t3236 = ptrtoint ptr %t3235 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_748" to i64), ptr %t3235
  %t3237 = or i64 %t3236, 4
  %t3238 = getelementptr i64, ptr %t3235, i64 1
  store i64 %t3234, ptr %t3238
  %t3239 = getelementptr i64, ptr %t3235, i64 2
  store i64 %t3237, ptr %t3239
  %t3240 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %t3237, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3240
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3245 = icmp sge i64 %argc, 0
  br i1 %t3245, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok735:
  %t3246 = call ptr @rt_alloc_words(i64 8)
  %t3247 = getelementptr i64, ptr %t3246, i64 0
  store i64 %a0, ptr %t3247
  %t3248 = getelementptr i64, ptr %t3246, i64 1
  store i64 %a1, ptr %t3248
  %t3249 = getelementptr i64, ptr %t3246, i64 2
  store i64 %a2, ptr %t3249
  %t3250 = getelementptr i64, ptr %t3246, i64 3
  store i64 %a3, ptr %t3250
  %t3251 = getelementptr i64, ptr %t3246, i64 4
  store i64 %a4, ptr %t3251
  %t3252 = getelementptr i64, ptr %t3246, i64 5
  store i64 %a5, ptr %t3252
  %t3253 = getelementptr i64, ptr %t3246, i64 6
  store i64 %a6, ptr %t3253
  %t3254 = getelementptr i64, ptr %t3246, i64 7
  store i64 %a7, ptr %t3254
  %t3255 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3246, ptr %overflow)
  %t3256 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3256)
  %t3257 = and i64 %t3256, -8
  %t3258 = inttoptr i64 %t3257 to ptr
  %t3259 = load i64, ptr %t3258
  %t3260 = inttoptr i64 %t3259 to ptr
  %t3261 = musttail call fastcc i64 %t3260(i64 %t3256, i64 1, i64 %t3255, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3261
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3262 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3262)
  %t3263 = and i64 %t3262, -8
  %t3264 = inttoptr i64 %t3263 to ptr
  %t3265 = load i64, ptr %t3264
  %t3266 = inttoptr i64 %t3265 to ptr
  %t3267 = musttail call fastcc i64 %t3266(i64 %t3262, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3267
}

define fastcc i64 @"scheme.base:code_758"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3272 = icmp eq i64 %argc, 2
  br i1 %t3272, label %argok737, label %arityerr736
arityerr736:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok737:
  %t3273 = call i64 @rt_null_p(i64 %a0)
  %t3274 = icmp ne i64 %t3273, 1
  br i1 %t3274, label %then738, label %else739
then738:
  %t3275 = and i64 %self, -8
  %t3276 = inttoptr i64 %t3275 to ptr
  %t3277 = getelementptr i64, ptr %t3276, i64 1
  %t3278 = load i64, ptr %t3277
  ret i64 %t3278
else739:
  %t3279 = and i64 %self, -8
  %t3280 = inttoptr i64 %t3279 to ptr
  %t3281 = getelementptr i64, ptr %t3280, i64 1
  %t3282 = load i64, ptr %t3281
  %t3283 = call i64 @rt_car(i64 %a0)
  %t3284 = call i64 @rt_bytevector_u8_set(i64 %t3282, i64 %a1, i64 %t3283)
  %t3285 = call i64 @rt_cdr(i64 %a0)
  %t3286 = or i64 %a1, 8
  %t3287 = and i64 %t3286, 7
  %t3288 = icmp eq i64 %t3287, 0
  br i1 %t3288, label %fixfast740, label %fixslow741
fixfast740:
  %t3289 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3290 = extractvalue {i64, i1} %t3289, 0
  %t3291 = extractvalue {i64, i1} %t3289, 1
  br i1 %t3291, label %fixslow741, label %fixmerge742
fixslow741:
  %t3292 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge742
fixmerge742:
  %t3293 = phi i64 [ %t3290, %fixfast740 ], [ %t3292, %fixslow741 ]
  %t3294 = musttail call fastcc i64 @"scheme.base:code_758"(i64 %self, i64 2, i64 %t3285, i64 %t3293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3294
}

define fastcc i64 @"scheme.base:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3295 = icmp eq i64 %argc, 1
  br i1 %t3295, label %argok744, label %arityerr743
arityerr743:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok744:
  %t3296 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3296)
  %t3297 = and i64 %t3296, -8
  %t3298 = inttoptr i64 %t3297 to ptr
  %t3299 = load i64, ptr %t3298
  %t3300 = inttoptr i64 %t3299 to ptr
  %t3301 = call fastcc i64%t3300(i64 %t3296, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3302 = call i64 @rt_make_bytevector(i64 %t3301, i64 0)
  %t3303 = call ptr @rt_alloc_words(i64 3)
  %t3304 = ptrtoint ptr %t3303 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_758" to i64), ptr %t3303
  %t3305 = or i64 %t3304, 4
  %t3306 = getelementptr i64, ptr %t3303, i64 1
  store i64 %t3302, ptr %t3306
  %t3307 = getelementptr i64, ptr %t3303, i64 2
  store i64 %t3305, ptr %t3307
  %t3308 = musttail call fastcc i64 @"scheme.base:code_758"(i64 %t3305, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3308
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3313 = icmp sge i64 %argc, 0
  br i1 %t3313, label %argok746, label %arityerr745
arityerr745:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok746:
  %t3314 = call ptr @rt_alloc_words(i64 8)
  %t3315 = getelementptr i64, ptr %t3314, i64 0
  store i64 %a0, ptr %t3315
  %t3316 = getelementptr i64, ptr %t3314, i64 1
  store i64 %a1, ptr %t3316
  %t3317 = getelementptr i64, ptr %t3314, i64 2
  store i64 %a2, ptr %t3317
  %t3318 = getelementptr i64, ptr %t3314, i64 3
  store i64 %a3, ptr %t3318
  %t3319 = getelementptr i64, ptr %t3314, i64 4
  store i64 %a4, ptr %t3319
  %t3320 = getelementptr i64, ptr %t3314, i64 5
  store i64 %a5, ptr %t3320
  %t3321 = getelementptr i64, ptr %t3314, i64 6
  store i64 %a6, ptr %t3321
  %t3322 = getelementptr i64, ptr %t3314, i64 7
  store i64 %a7, ptr %t3322
  %t3323 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3314, ptr %overflow)
  %t3324 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3324)
  %t3325 = and i64 %t3324, -8
  %t3326 = inttoptr i64 %t3325 to ptr
  %t3327 = load i64, ptr %t3326
  %t3328 = inttoptr i64 %t3327 to ptr
  %t3329 = musttail call fastcc i64 %t3328(i64 %t3324, i64 1, i64 %t3323, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3329
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3330 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3330)
  %t3331 = and i64 %t3330, -8
  %t3332 = inttoptr i64 %t3331 to ptr
  %t3333 = load i64, ptr %t3332
  %t3334 = inttoptr i64 %t3333 to ptr
  %t3335 = musttail call fastcc i64 %t3334(i64 %t3330, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3335
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3340 = icmp eq i64 %argc, 1
  br i1 %t3340, label %argok748, label %arityerr747
arityerr747:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok748:
  %t3341 = call i64 @rt_pair_p(i64 %a0)
  %t3342 = icmp ne i64 %t3341, 1
  br i1 %t3342, label %then749, label %else750
then749:
  %t3343 = call i64 @rt_car(i64 %a0)
  ret i64 %t3343
else750:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3348 = icmp eq i64 %argc, 2
  br i1 %t3348, label %argok752, label %arityerr751
arityerr751:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok752:
  %t3349 = call i64 @rt_pair_p(i64 %a0)
  %t3350 = icmp ne i64 %t3349, 1
  br i1 %t3350, label %then753, label %else754
then753:
  %t3351 = call i64 @rt_cdr(i64 %a0)
  %t3352 = call i64 @rt_pair_p(i64 %t3351)
  br label %merge755
else754:
  br label %merge755
merge755:
  %t3353 = phi i64 [ %t3352, %then753 ], [ 1, %else754 ]
  %t3354 = icmp ne i64 %t3353, 1
  br i1 %t3354, label %then756, label %else757
then756:
  %t3355 = call i64 @rt_cdr(i64 %a0)
  %t3356 = call i64 @rt_car(i64 %t3355)
  ret i64 %t3356
else757:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3361 = icmp eq i64 %argc, 4
  br i1 %t3361, label %argok759, label %arityerr758
arityerr758:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok759:
  %t3362 = or i64 0, %a1
  %t3363 = and i64 %t3362, 7
  %t3364 = icmp eq i64 %t3363, 0
  br i1 %t3364, label %fixfast760, label %fixslow761
fixfast760:
  %t3365 = icmp slt i64 0, %a1
  %t3366 = select i1 %t3365, i64 257, i64 1
  br label %fixmerge762
fixslow761:
  %t3367 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge762
fixmerge762:
  %t3368 = phi i64 [ %t3366, %fixfast760 ], [ %t3367, %fixslow761 ]
  %t3369 = icmp ne i64 %t3368, 1
  br i1 %t3369, label %then763, label %else764
then763:
  br label %merge765
else764:
  %t3370 = or i64 0, %a1
  %t3371 = and i64 %t3370, 7
  %t3372 = icmp eq i64 %t3371, 0
  br i1 %t3372, label %fixfast766, label %fixslow767
fixfast766:
  %t3373 = icmp eq i64 0, %a1
  %t3374 = select i1 %t3373, i64 257, i64 1
  br label %fixmerge768
fixslow767:
  %t3375 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge768
fixmerge768:
  %t3376 = phi i64 [ %t3374, %fixfast766 ], [ %t3375, %fixslow767 ]
  br label %merge765
merge765:
  %t3377 = phi i64 [ 257, %then763 ], [ %t3376, %fixmerge768 ]
  %t3378 = icmp ne i64 %t3377, 1
  br i1 %t3378, label %then769, label %else770
then769:
  %t3379 = or i64 %a1, %a2
  %t3380 = and i64 %t3379, 7
  %t3381 = icmp eq i64 %t3380, 0
  br i1 %t3381, label %fixfast772, label %fixslow773
fixfast772:
  %t3382 = icmp slt i64 %a1, %a2
  %t3383 = select i1 %t3382, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t3384 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge774
fixmerge774:
  %t3385 = phi i64 [ %t3383, %fixfast772 ], [ %t3384, %fixslow773 ]
  %t3386 = icmp ne i64 %t3385, 1
  br i1 %t3386, label %then775, label %else776
then775:
  br label %merge777
else776:
  %t3387 = or i64 %a1, %a2
  %t3388 = and i64 %t3387, 7
  %t3389 = icmp eq i64 %t3388, 0
  br i1 %t3389, label %fixfast778, label %fixslow779
fixfast778:
  %t3390 = icmp eq i64 %a1, %a2
  %t3391 = select i1 %t3390, i64 257, i64 1
  br label %fixmerge780
fixslow779:
  %t3392 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge780
fixmerge780:
  %t3393 = phi i64 [ %t3391, %fixfast778 ], [ %t3392, %fixslow779 ]
  br label %merge777
merge777:
  %t3394 = phi i64 [ 257, %then775 ], [ %t3393, %fixmerge780 ]
  %t3395 = icmp ne i64 %t3394, 1
  br i1 %t3395, label %then781, label %else782
then781:
  %t3396 = or i64 %a2, %a3
  %t3397 = and i64 %t3396, 7
  %t3398 = icmp eq i64 %t3397, 0
  br i1 %t3398, label %fixfast784, label %fixslow785
fixfast784:
  %t3399 = icmp slt i64 %a2, %a3
  %t3400 = select i1 %t3399, i64 257, i64 1
  br label %fixmerge786
fixslow785:
  %t3401 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge786
fixmerge786:
  %t3402 = phi i64 [ %t3400, %fixfast784 ], [ %t3401, %fixslow785 ]
  %t3403 = icmp ne i64 %t3402, 1
  br i1 %t3403, label %then787, label %else788
then787:
  br label %merge789
else788:
  %t3404 = or i64 %a2, %a3
  %t3405 = and i64 %t3404, 7
  %t3406 = icmp eq i64 %t3405, 0
  br i1 %t3406, label %fixfast790, label %fixslow791
fixfast790:
  %t3407 = icmp eq i64 %a2, %a3
  %t3408 = select i1 %t3407, i64 257, i64 1
  br label %fixmerge792
fixslow791:
  %t3409 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge792
fixmerge792:
  %t3410 = phi i64 [ %t3408, %fixfast790 ], [ %t3409, %fixslow791 ]
  br label %merge789
merge789:
  %t3411 = phi i64 [ 257, %then787 ], [ %t3410, %fixmerge792 ]
  br label %merge783
else782:
  br label %merge783
merge783:
  %t3412 = phi i64 [ %t3411, %merge789 ], [ 1, %else782 ]
  br label %merge771
else770:
  br label %merge771
merge771:
  %t3413 = phi i64 [ %t3412, %merge783 ], [ 1, %else770 ]
  %t3414 = icmp ne i64 %t3413, 1
  br i1 %t3414, label %then793, label %else794
then793:
  ret i64 257
else794:
  %t3415 = call i64 @rt_make_string(ptr @.str.lit.33, i64 19)
  %t3416 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3416)
  %t3417 = and i64 %t3416, -8
  %t3418 = inttoptr i64 %t3417 to ptr
  %t3419 = load i64, ptr %t3418
  %t3420 = inttoptr i64 %t3419 to ptr
  %t3421 = musttail call fastcc i64 %t3420(i64 %t3416, i64 5, i64 %t3415, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3421
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3426 = icmp eq i64 %argc, 2
  br i1 %t3426, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok796:
  %t3427 = call i64 @rt_null_p(i64 %a1)
  %t3428 = icmp ne i64 %t3427, 1
  br i1 %t3428, label %then797, label %else798
then797:
  ret i64 1
else798:
  %t3429 = call i64 @rt_car(i64 %a1)
  %t3430 = call i64 @rt_car(i64 %t3429)
  %t3431 = call i64 @rt_eqv_p(i64 %a0, i64 %t3430)
  %t3432 = icmp ne i64 %t3431, 1
  br i1 %t3432, label %then799, label %else800
then799:
  %t3433 = call i64 @rt_car(i64 %a1)
  ret i64 %t3433
else800:
  %t3434 = call i64 @rt_cdr(i64 %a1)
  %t3435 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3435)
  %t3436 = and i64 %t3435, -8
  %t3437 = inttoptr i64 %t3436 to ptr
  %t3438 = load i64, ptr %t3437
  %t3439 = inttoptr i64 %t3438 to ptr
  %t3440 = musttail call fastcc i64 %t3439(i64 %t3435, i64 2, i64 %a0, i64 %t3434, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3440
}

define fastcc i64 @"scheme.base:code_790"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3445 = icmp eq i64 %argc, 2
  br i1 %t3445, label %argok802, label %arityerr801
arityerr801:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok802:
  %t3446 = call i64 @rt_pair_p(i64 %a1)
  %t3447 = icmp ne i64 %t3446, 1
  br i1 %t3447, label %then803, label %else804
then803:
  %t3448 = call i64 @rt_car(i64 %a1)
  %t3449 = call i64 @rt_cdr(i64 %a1)
  %t3450 = call i64 @rt_cons(i64 %t3448, i64 %t3449)
  %t3451 = call i64 @rt_set_cdr(i64 %a0, i64 %t3450)
  %t3452 = call i64 @rt_cdr(i64 %a1)
  %t3453 = musttail call fastcc i64 @"scheme.base:code_790"(i64 %self, i64 2, i64 %t3450, i64 %t3452, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3453
else804:
  %t3454 = and i64 %self, -8
  %t3455 = inttoptr i64 %t3454 to ptr
  %t3456 = getelementptr i64, ptr %t3455, i64 2
  %t3457 = load i64, ptr %t3456
  ret i64 %t3457
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3458 = icmp eq i64 %argc, 1
  br i1 %t3458, label %argok806, label %arityerr805
arityerr805:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok806:
  %t3459 = call i64 @rt_pair_p(i64 %a0)
  %t3460 = icmp ne i64 %t3459, 1
  br i1 %t3460, label %then807, label %else808
then807:
  %t3461 = call i64 @rt_car(i64 %a0)
  %t3462 = call i64 @rt_cdr(i64 %a0)
  %t3463 = call i64 @rt_cons(i64 %t3461, i64 %t3462)
  %t3464 = call ptr @rt_alloc_words(i64 3)
  %t3465 = ptrtoint ptr %t3464 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_790" to i64), ptr %t3464
  %t3466 = or i64 %t3465, 4
  %t3467 = getelementptr i64, ptr %t3464, i64 1
  store i64 %t3466, ptr %t3467
  %t3468 = getelementptr i64, ptr %t3464, i64 2
  store i64 %t3463, ptr %t3468
  %t3469 = call i64 @rt_cdr(i64 %a0)
  %t3470 = musttail call fastcc i64 @"scheme.base:code_790"(i64 %t3466, i64 2, i64 %t3463, i64 %t3469, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3470
else808:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3475 = icmp sge i64 %argc, 2
  br i1 %t3475, label %argok810, label %arityerr809
arityerr809:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok810:
  %t3476 = call ptr @rt_alloc_words(i64 8)
  %t3477 = getelementptr i64, ptr %t3476, i64 0
  store i64 %a0, ptr %t3477
  %t3478 = getelementptr i64, ptr %t3476, i64 1
  store i64 %a1, ptr %t3478
  %t3479 = getelementptr i64, ptr %t3476, i64 2
  store i64 %a2, ptr %t3479
  %t3480 = getelementptr i64, ptr %t3476, i64 3
  store i64 %a3, ptr %t3480
  %t3481 = getelementptr i64, ptr %t3476, i64 4
  store i64 %a4, ptr %t3481
  %t3482 = getelementptr i64, ptr %t3476, i64 5
  store i64 %a5, ptr %t3482
  %t3483 = getelementptr i64, ptr %t3476, i64 6
  store i64 %a6, ptr %t3483
  %t3484 = getelementptr i64, ptr %t3476, i64 7
  store i64 %a7, ptr %t3484
  %t3485 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3476, ptr %overflow)
  %t3486 = call i64 @rt_cons(i64 %a1, i64 %t3485)
  %t3487 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3487)
  %t3488 = and i64 %t3487, -8
  %t3489 = inttoptr i64 %t3488 to ptr
  %t3490 = load i64, ptr %t3489
  %t3491 = inttoptr i64 %t3490 to ptr
  %t3492 = musttail call fastcc i64 %t3491(i64 %t3487, i64 2, i64 %a0, i64 %t3486, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3492
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3493 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3494 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3494)
  %t3495 = and i64 %t3494, -8
  %t3496 = inttoptr i64 %t3495 to ptr
  %t3497 = load i64, ptr %t3496
  %t3498 = inttoptr i64 %t3497 to ptr
  %t3499 = musttail call fastcc i64 %t3498(i64 %t3494, i64 2, i64 %a0, i64 %t3493, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3499
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3504 = icmp sge i64 %argc, 2
  br i1 %t3504, label %argok812, label %arityerr811
arityerr811:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok812:
  %t3505 = call ptr @rt_alloc_words(i64 8)
  %t3506 = getelementptr i64, ptr %t3505, i64 0
  store i64 %a0, ptr %t3506
  %t3507 = getelementptr i64, ptr %t3505, i64 1
  store i64 %a1, ptr %t3507
  %t3508 = getelementptr i64, ptr %t3505, i64 2
  store i64 %a2, ptr %t3508
  %t3509 = getelementptr i64, ptr %t3505, i64 3
  store i64 %a3, ptr %t3509
  %t3510 = getelementptr i64, ptr %t3505, i64 4
  store i64 %a4, ptr %t3510
  %t3511 = getelementptr i64, ptr %t3505, i64 5
  store i64 %a5, ptr %t3511
  %t3512 = getelementptr i64, ptr %t3505, i64 6
  store i64 %a6, ptr %t3512
  %t3513 = getelementptr i64, ptr %t3505, i64 7
  store i64 %a7, ptr %t3513
  %t3514 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3505, ptr %overflow)
  %t3515 = call i64 @rt_cons(i64 %a1, i64 %t3514)
  %t3516 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3516)
  %t3517 = and i64 %t3516, -8
  %t3518 = inttoptr i64 %t3517 to ptr
  %t3519 = load i64, ptr %t3518
  %t3520 = inttoptr i64 %t3519 to ptr
  %t3521 = musttail call fastcc i64 %t3520(i64 %t3516, i64 2, i64 %a0, i64 %t3515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3521
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3522 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3523 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3523)
  %t3524 = and i64 %t3523, -8
  %t3525 = inttoptr i64 %t3524 to ptr
  %t3526 = load i64, ptr %t3525
  %t3527 = inttoptr i64 %t3526 to ptr
  %t3528 = musttail call fastcc i64 %t3527(i64 %t3523, i64 2, i64 %a0, i64 %t3522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3528
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3533 = icmp eq i64 %argc, 2
  br i1 %t3533, label %argok814, label %arityerr813
arityerr813:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok814:
  %t3534 = call i64 @rt_null_p(i64 %a1)
  %t3535 = icmp ne i64 %t3534, 1
  br i1 %t3535, label %then815, label %else816
then815:
  ret i64 257
else816:
  %t3536 = call i64 @rt_car(i64 %a1)
  %t3537 = call i64 @rt_eqv_p(i64 %a0, i64 %t3536)
  %t3538 = icmp ne i64 %t3537, 1
  br i1 %t3538, label %then817, label %else818
then817:
  %t3539 = call i64 @rt_car(i64 %a1)
  %t3540 = call i64 @rt_cdr(i64 %a1)
  %t3541 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3541)
  %t3542 = and i64 %t3541, -8
  %t3543 = inttoptr i64 %t3542 to ptr
  %t3544 = load i64, ptr %t3543
  %t3545 = inttoptr i64 %t3544 to ptr
  %t3546 = musttail call fastcc i64 %t3545(i64 %t3541, i64 2, i64 %t3539, i64 %t3540, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3546
else818:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_826"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3551 = icmp eq i64 %argc, 1
  br i1 %t3551, label %argok820, label %arityerr819
arityerr819:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok820:
  %t3552 = and i64 %self, -8
  %t3553 = inttoptr i64 %t3552 to ptr
  %t3554 = getelementptr i64, ptr %t3553, i64 1
  %t3555 = load i64, ptr %t3554
  %t3556 = or i64 %a0, %t3555
  %t3557 = and i64 %t3556, 7
  %t3558 = icmp eq i64 %t3557, 0
  br i1 %t3558, label %fixfast821, label %fixslow822
fixfast821:
  %t3559 = icmp eq i64 %a0, %t3555
  %t3560 = select i1 %t3559, i64 257, i64 1
  br label %fixmerge823
fixslow822:
  %t3561 = call i64 @rt_num_eq(i64 %a0, i64 %t3555)
  br label %fixmerge823
fixmerge823:
  %t3562 = phi i64 [ %t3560, %fixfast821 ], [ %t3561, %fixslow822 ]
  %t3563 = icmp ne i64 %t3562, 1
  br i1 %t3563, label %then824, label %else825
then824:
  %t3564 = and i64 %self, -8
  %t3565 = inttoptr i64 %t3564 to ptr
  %t3566 = getelementptr i64, ptr %t3565, i64 2
  %t3567 = load i64, ptr %t3566
  %t3568 = or i64 %a0, %t3567
  %t3569 = and i64 %t3568, 7
  %t3570 = icmp eq i64 %t3569, 0
  br i1 %t3570, label %fixfast827, label %fixslow828
fixfast827:
  %t3571 = icmp eq i64 %a0, %t3567
  %t3572 = select i1 %t3571, i64 257, i64 1
  br label %fixmerge829
fixslow828:
  %t3573 = call i64 @rt_num_eq(i64 %a0, i64 %t3567)
  br label %fixmerge829
fixmerge829:
  %t3574 = phi i64 [ %t3572, %fixfast827 ], [ %t3573, %fixslow828 ]
  br label %merge826
else825:
  br label %merge826
merge826:
  %t3575 = phi i64 [ %t3574, %fixmerge829 ], [ 1, %else825 ]
  %t3576 = icmp ne i64 %t3575, 1
  br i1 %t3576, label %then830, label %else831
then830:
  ret i64 0
else831:
  %t3577 = and i64 %self, -8
  %t3578 = inttoptr i64 %t3577 to ptr
  %t3579 = getelementptr i64, ptr %t3578, i64 1
  %t3580 = load i64, ptr %t3579
  %t3581 = or i64 %a0, %t3580
  %t3582 = and i64 %t3581, 7
  %t3583 = icmp eq i64 %t3582, 0
  br i1 %t3583, label %fixfast832, label %fixslow833
fixfast832:
  %t3584 = icmp eq i64 %a0, %t3580
  %t3585 = select i1 %t3584, i64 257, i64 1
  br label %fixmerge834
fixslow833:
  %t3586 = call i64 @rt_num_eq(i64 %a0, i64 %t3580)
  br label %fixmerge834
fixmerge834:
  %t3587 = phi i64 [ %t3585, %fixfast832 ], [ %t3586, %fixslow833 ]
  %t3588 = icmp ne i64 %t3587, 1
  br i1 %t3588, label %then835, label %else836
then835:
  ret i64 -8
else836:
  %t3589 = and i64 %self, -8
  %t3590 = inttoptr i64 %t3589 to ptr
  %t3591 = getelementptr i64, ptr %t3590, i64 2
  %t3592 = load i64, ptr %t3591
  %t3593 = or i64 %a0, %t3592
  %t3594 = and i64 %t3593, 7
  %t3595 = icmp eq i64 %t3594, 0
  br i1 %t3595, label %fixfast837, label %fixslow838
fixfast837:
  %t3596 = icmp eq i64 %a0, %t3592
  %t3597 = select i1 %t3596, i64 257, i64 1
  br label %fixmerge839
fixslow838:
  %t3598 = call i64 @rt_num_eq(i64 %a0, i64 %t3592)
  br label %fixmerge839
fixmerge839:
  %t3599 = phi i64 [ %t3597, %fixfast837 ], [ %t3598, %fixslow838 ]
  %t3600 = icmp ne i64 %t3599, 1
  br i1 %t3600, label %then840, label %else841
then840:
  ret i64 8
else841:
  %t3601 = and i64 %self, -8
  %t3602 = inttoptr i64 %t3601 to ptr
  %t3603 = getelementptr i64, ptr %t3602, i64 3
  %t3604 = load i64, ptr %t3603
  %t3605 = call i64 @rt_string_ref(i64 %t3604, i64 %a0)
  %t3606 = call i64 @rt_char_to_integer(i64 %t3605)
  %t3607 = and i64 %self, -8
  %t3608 = inttoptr i64 %t3607 to ptr
  %t3609 = getelementptr i64, ptr %t3608, i64 4
  %t3610 = load i64, ptr %t3609
  %t3611 = call i64 @rt_string_ref(i64 %t3610, i64 %a0)
  %t3612 = call i64 @rt_char_to_integer(i64 %t3611)
  %t3613 = or i64 %t3606, %t3612
  %t3614 = and i64 %t3613, 7
  %t3615 = icmp eq i64 %t3614, 0
  br i1 %t3615, label %fixfast842, label %fixslow843
fixfast842:
  %t3616 = icmp slt i64 %t3606, %t3612
  %t3617 = select i1 %t3616, i64 257, i64 1
  br label %fixmerge844
fixslow843:
  %t3618 = call i64 @rt_lt(i64 %t3606, i64 %t3612)
  br label %fixmerge844
fixmerge844:
  %t3619 = phi i64 [ %t3617, %fixfast842 ], [ %t3618, %fixslow843 ]
  %t3620 = icmp ne i64 %t3619, 1
  br i1 %t3620, label %then845, label %else846
then845:
  ret i64 -8
else846:
  %t3621 = or i64 %t3612, %t3606
  %t3622 = and i64 %t3621, 7
  %t3623 = icmp eq i64 %t3622, 0
  br i1 %t3623, label %fixfast847, label %fixslow848
fixfast847:
  %t3624 = icmp slt i64 %t3612, %t3606
  %t3625 = select i1 %t3624, i64 257, i64 1
  br label %fixmerge849
fixslow848:
  %t3626 = call i64 @rt_lt(i64 %t3612, i64 %t3606)
  br label %fixmerge849
fixmerge849:
  %t3627 = phi i64 [ %t3625, %fixfast847 ], [ %t3626, %fixslow848 ]
  %t3628 = icmp ne i64 %t3627, 1
  br i1 %t3628, label %then850, label %else851
then850:
  ret i64 8
else851:
  %t3629 = or i64 %a0, 8
  %t3630 = and i64 %t3629, 7
  %t3631 = icmp eq i64 %t3630, 0
  br i1 %t3631, label %fixfast852, label %fixslow853
fixfast852:
  %t3632 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3633 = extractvalue {i64, i1} %t3632, 0
  %t3634 = extractvalue {i64, i1} %t3632, 1
  br i1 %t3634, label %fixslow853, label %fixmerge854
fixslow853:
  %t3635 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge854
fixmerge854:
  %t3636 = phi i64 [ %t3633, %fixfast852 ], [ %t3635, %fixslow853 ]
  %t3637 = musttail call fastcc i64 @"scheme.base:code_826"(i64 %self, i64 1, i64 %t3636, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3637
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3638 = icmp eq i64 %argc, 2
  br i1 %t3638, label %argok856, label %arityerr855
arityerr855:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok856:
  %t3639 = call i64 @rt_string_length(i64 %a0)
  %t3640 = call i64 @rt_string_length(i64 %a1)
  %t3641 = call ptr @rt_alloc_words(i64 6)
  %t3642 = ptrtoint ptr %t3641 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_826" to i64), ptr %t3641
  %t3643 = or i64 %t3642, 4
  %t3644 = getelementptr i64, ptr %t3641, i64 1
  store i64 %t3639, ptr %t3644
  %t3645 = getelementptr i64, ptr %t3641, i64 2
  store i64 %t3640, ptr %t3645
  %t3646 = getelementptr i64, ptr %t3641, i64 3
  store i64 %a0, ptr %t3646
  %t3647 = getelementptr i64, ptr %t3641, i64 4
  store i64 %a1, ptr %t3647
  %t3648 = getelementptr i64, ptr %t3641, i64 5
  store i64 %t3643, ptr %t3648
  %t3649 = musttail call fastcc i64 @"scheme.base:code_826"(i64 %t3643, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3649
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3654 = icmp eq i64 %argc, 3
  br i1 %t3654, label %argok858, label %arityerr857
arityerr857:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok858:
  %t3655 = call i64 @rt_null_p(i64 %a2)
  %t3656 = icmp ne i64 %t3655, 1
  br i1 %t3656, label %then859, label %else860
then859:
  ret i64 257
else860:
  %t3657 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3658 = and i64 %a0, -8
  %t3659 = inttoptr i64 %t3658 to ptr
  %t3660 = load i64, ptr %t3659
  %t3661 = inttoptr i64 %t3660 to ptr
  %t3662 = call fastcc i64%t3661(i64 %a0, i64 2, i64 %a1, i64 %t3657, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3663 = icmp ne i64 %t3662, 1
  br i1 %t3663, label %then861, label %else862
then861:
  %t3664 = call i64 @rt_car(i64 %a2)
  %t3665 = call i64 @rt_cdr(i64 %a2)
  %t3666 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3666)
  %t3667 = and i64 %t3666, -8
  %t3668 = inttoptr i64 %t3667 to ptr
  %t3669 = load i64, ptr %t3668
  %t3670 = inttoptr i64 %t3669 to ptr
  %t3671 = musttail call fastcc i64 %t3670(i64 %t3666, i64 3, i64 %a0, i64 %t3664, i64 %t3665, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3671
else862:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3676 = icmp eq i64 %argc, 2
  br i1 %t3676, label %argok864, label %arityerr863
arityerr863:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok864:
  %t3677 = call i64 @rt_null_p(i64 %a1)
  %t3678 = icmp ne i64 %t3677, 1
  br i1 %t3678, label %then865, label %else866
then865:
  ret i64 257
else866:
  %t3679 = call i64 @rt_car(i64 %a1)
  %t3680 = call i64 @rt_cdr(i64 %a1)
  %t3681 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3681)
  %t3682 = and i64 %t3681, -8
  %t3683 = inttoptr i64 %t3682 to ptr
  %t3684 = load i64, ptr %t3683
  %t3685 = inttoptr i64 %t3684 to ptr
  %t3686 = musttail call fastcc i64 %t3685(i64 %t3681, i64 3, i64 %a0, i64 %t3679, i64 %t3680, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3686
}

define fastcc i64 @"scheme.base:code_841"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3691 = icmp eq i64 %argc, 2
  br i1 %t3691, label %argok868, label %arityerr867
arityerr867:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok868:
  %t3692 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3692)
  %t3693 = and i64 %t3692, -8
  %t3694 = inttoptr i64 %t3693 to ptr
  %t3695 = load i64, ptr %t3694
  %t3696 = inttoptr i64 %t3695 to ptr
  %t3697 = call fastcc i64%t3696(i64 %t3692, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3698 = or i64 %t3697, 0
  %t3699 = and i64 %t3698, 7
  %t3700 = icmp eq i64 %t3699, 0
  br i1 %t3700, label %fixfast869, label %fixslow870
fixfast869:
  %t3701 = icmp slt i64 %t3697, 0
  %t3702 = select i1 %t3701, i64 257, i64 1
  br label %fixmerge871
fixslow870:
  %t3703 = call i64 @rt_lt(i64 %t3697, i64 0)
  br label %fixmerge871
fixmerge871:
  %t3704 = phi i64 [ %t3702, %fixfast869 ], [ %t3703, %fixslow870 ]
  ret i64 %t3704
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3705 = icmp sge i64 %argc, 0
  br i1 %t3705, label %argok873, label %arityerr872
arityerr872:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok873:
  %t3706 = call ptr @rt_alloc_words(i64 8)
  %t3707 = getelementptr i64, ptr %t3706, i64 0
  store i64 %a0, ptr %t3707
  %t3708 = getelementptr i64, ptr %t3706, i64 1
  store i64 %a1, ptr %t3708
  %t3709 = getelementptr i64, ptr %t3706, i64 2
  store i64 %a2, ptr %t3709
  %t3710 = getelementptr i64, ptr %t3706, i64 3
  store i64 %a3, ptr %t3710
  %t3711 = getelementptr i64, ptr %t3706, i64 4
  store i64 %a4, ptr %t3711
  %t3712 = getelementptr i64, ptr %t3706, i64 5
  store i64 %a5, ptr %t3712
  %t3713 = getelementptr i64, ptr %t3706, i64 6
  store i64 %a6, ptr %t3713
  %t3714 = getelementptr i64, ptr %t3706, i64 7
  store i64 %a7, ptr %t3714
  %t3715 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3706, ptr %overflow)
  %t3716 = call ptr @rt_alloc_words(i64 1)
  %t3717 = ptrtoint ptr %t3716 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_841" to i64), ptr %t3716
  %t3718 = or i64 %t3717, 4
  %t3719 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3719)
  %t3720 = and i64 %t3719, -8
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = load i64, ptr %t3721
  %t3723 = inttoptr i64 %t3722 to ptr
  %t3724 = musttail call fastcc i64 %t3723(i64 %t3719, i64 2, i64 %t3718, i64 %t3715, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3724
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3725 = call ptr @rt_alloc_words(i64 1)
  %t3726 = ptrtoint ptr %t3725 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_841" to i64), ptr %t3725
  %t3727 = or i64 %t3726, 4
  %t3728 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3728)
  %t3729 = and i64 %t3728, -8
  %t3730 = inttoptr i64 %t3729 to ptr
  %t3731 = load i64, ptr %t3730
  %t3732 = inttoptr i64 %t3731 to ptr
  %t3733 = musttail call fastcc i64 %t3732(i64 %t3728, i64 2, i64 %t3727, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3733
}

define fastcc i64 @"scheme.base:code_849"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3738 = icmp eq i64 %argc, 2
  br i1 %t3738, label %argok875, label %arityerr874
arityerr874:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok875:
  %t3739 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3739)
  %t3740 = and i64 %t3739, -8
  %t3741 = inttoptr i64 %t3740 to ptr
  %t3742 = load i64, ptr %t3741
  %t3743 = inttoptr i64 %t3742 to ptr
  %t3744 = call fastcc i64%t3743(i64 %t3739, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3745 = or i64 0, %t3744
  %t3746 = and i64 %t3745, 7
  %t3747 = icmp eq i64 %t3746, 0
  br i1 %t3747, label %fixfast876, label %fixslow877
fixfast876:
  %t3748 = icmp slt i64 0, %t3744
  %t3749 = select i1 %t3748, i64 257, i64 1
  br label %fixmerge878
fixslow877:
  %t3750 = call i64 @rt_lt(i64 0, i64 %t3744)
  br label %fixmerge878
fixmerge878:
  %t3751 = phi i64 [ %t3749, %fixfast876 ], [ %t3750, %fixslow877 ]
  ret i64 %t3751
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3752 = icmp sge i64 %argc, 0
  br i1 %t3752, label %argok880, label %arityerr879
arityerr879:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok880:
  %t3753 = call ptr @rt_alloc_words(i64 8)
  %t3754 = getelementptr i64, ptr %t3753, i64 0
  store i64 %a0, ptr %t3754
  %t3755 = getelementptr i64, ptr %t3753, i64 1
  store i64 %a1, ptr %t3755
  %t3756 = getelementptr i64, ptr %t3753, i64 2
  store i64 %a2, ptr %t3756
  %t3757 = getelementptr i64, ptr %t3753, i64 3
  store i64 %a3, ptr %t3757
  %t3758 = getelementptr i64, ptr %t3753, i64 4
  store i64 %a4, ptr %t3758
  %t3759 = getelementptr i64, ptr %t3753, i64 5
  store i64 %a5, ptr %t3759
  %t3760 = getelementptr i64, ptr %t3753, i64 6
  store i64 %a6, ptr %t3760
  %t3761 = getelementptr i64, ptr %t3753, i64 7
  store i64 %a7, ptr %t3761
  %t3762 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3753, ptr %overflow)
  %t3763 = call ptr @rt_alloc_words(i64 1)
  %t3764 = ptrtoint ptr %t3763 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_849" to i64), ptr %t3763
  %t3765 = or i64 %t3764, 4
  %t3766 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3766)
  %t3767 = and i64 %t3766, -8
  %t3768 = inttoptr i64 %t3767 to ptr
  %t3769 = load i64, ptr %t3768
  %t3770 = inttoptr i64 %t3769 to ptr
  %t3771 = musttail call fastcc i64 %t3770(i64 %t3766, i64 2, i64 %t3765, i64 %t3762, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3771
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3772 = call ptr @rt_alloc_words(i64 1)
  %t3773 = ptrtoint ptr %t3772 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_849" to i64), ptr %t3772
  %t3774 = or i64 %t3773, 4
  %t3775 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3775)
  %t3776 = and i64 %t3775, -8
  %t3777 = inttoptr i64 %t3776 to ptr
  %t3778 = load i64, ptr %t3777
  %t3779 = inttoptr i64 %t3778 to ptr
  %t3780 = musttail call fastcc i64 %t3779(i64 %t3775, i64 2, i64 %t3774, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3780
}

define fastcc i64 @"scheme.base:code_857"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3785 = icmp eq i64 %argc, 2
  br i1 %t3785, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok882:
  %t3786 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3786)
  %t3787 = and i64 %t3786, -8
  %t3788 = inttoptr i64 %t3787 to ptr
  %t3789 = load i64, ptr %t3788
  %t3790 = inttoptr i64 %t3789 to ptr
  %t3791 = call fastcc i64%t3790(i64 %t3786, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3792 = or i64 0, %t3791
  %t3793 = and i64 %t3792, 7
  %t3794 = icmp eq i64 %t3793, 0
  br i1 %t3794, label %fixfast883, label %fixslow884
fixfast883:
  %t3795 = icmp slt i64 0, %t3791
  %t3796 = select i1 %t3795, i64 257, i64 1
  br label %fixmerge885
fixslow884:
  %t3797 = call i64 @rt_lt(i64 0, i64 %t3791)
  br label %fixmerge885
fixmerge885:
  %t3798 = phi i64 [ %t3796, %fixfast883 ], [ %t3797, %fixslow884 ]
  %t3799 = call i64 @rt_not(i64 %t3798)
  ret i64 %t3799
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3800 = icmp sge i64 %argc, 0
  br i1 %t3800, label %argok887, label %arityerr886
arityerr886:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok887:
  %t3801 = call ptr @rt_alloc_words(i64 8)
  %t3802 = getelementptr i64, ptr %t3801, i64 0
  store i64 %a0, ptr %t3802
  %t3803 = getelementptr i64, ptr %t3801, i64 1
  store i64 %a1, ptr %t3803
  %t3804 = getelementptr i64, ptr %t3801, i64 2
  store i64 %a2, ptr %t3804
  %t3805 = getelementptr i64, ptr %t3801, i64 3
  store i64 %a3, ptr %t3805
  %t3806 = getelementptr i64, ptr %t3801, i64 4
  store i64 %a4, ptr %t3806
  %t3807 = getelementptr i64, ptr %t3801, i64 5
  store i64 %a5, ptr %t3807
  %t3808 = getelementptr i64, ptr %t3801, i64 6
  store i64 %a6, ptr %t3808
  %t3809 = getelementptr i64, ptr %t3801, i64 7
  store i64 %a7, ptr %t3809
  %t3810 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3801, ptr %overflow)
  %t3811 = call ptr @rt_alloc_words(i64 1)
  %t3812 = ptrtoint ptr %t3811 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_857" to i64), ptr %t3811
  %t3813 = or i64 %t3812, 4
  %t3814 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3814)
  %t3815 = and i64 %t3814, -8
  %t3816 = inttoptr i64 %t3815 to ptr
  %t3817 = load i64, ptr %t3816
  %t3818 = inttoptr i64 %t3817 to ptr
  %t3819 = musttail call fastcc i64 %t3818(i64 %t3814, i64 2, i64 %t3813, i64 %t3810, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3819
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3820 = call ptr @rt_alloc_words(i64 1)
  %t3821 = ptrtoint ptr %t3820 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_857" to i64), ptr %t3820
  %t3822 = or i64 %t3821, 4
  %t3823 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3823)
  %t3824 = and i64 %t3823, -8
  %t3825 = inttoptr i64 %t3824 to ptr
  %t3826 = load i64, ptr %t3825
  %t3827 = inttoptr i64 %t3826 to ptr
  %t3828 = musttail call fastcc i64 %t3827(i64 %t3823, i64 2, i64 %t3822, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3828
}

define fastcc i64 @"scheme.base:code_865"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3833 = icmp eq i64 %argc, 2
  br i1 %t3833, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok889:
  %t3834 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3834)
  %t3835 = and i64 %t3834, -8
  %t3836 = inttoptr i64 %t3835 to ptr
  %t3837 = load i64, ptr %t3836
  %t3838 = inttoptr i64 %t3837 to ptr
  %t3839 = call fastcc i64%t3838(i64 %t3834, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3840 = or i64 %t3839, 0
  %t3841 = and i64 %t3840, 7
  %t3842 = icmp eq i64 %t3841, 0
  br i1 %t3842, label %fixfast890, label %fixslow891
fixfast890:
  %t3843 = icmp slt i64 %t3839, 0
  %t3844 = select i1 %t3843, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t3845 = call i64 @rt_lt(i64 %t3839, i64 0)
  br label %fixmerge892
fixmerge892:
  %t3846 = phi i64 [ %t3844, %fixfast890 ], [ %t3845, %fixslow891 ]
  %t3847 = call i64 @rt_not(i64 %t3846)
  ret i64 %t3847
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3848 = icmp sge i64 %argc, 0
  br i1 %t3848, label %argok894, label %arityerr893
arityerr893:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok894:
  %t3849 = call ptr @rt_alloc_words(i64 8)
  %t3850 = getelementptr i64, ptr %t3849, i64 0
  store i64 %a0, ptr %t3850
  %t3851 = getelementptr i64, ptr %t3849, i64 1
  store i64 %a1, ptr %t3851
  %t3852 = getelementptr i64, ptr %t3849, i64 2
  store i64 %a2, ptr %t3852
  %t3853 = getelementptr i64, ptr %t3849, i64 3
  store i64 %a3, ptr %t3853
  %t3854 = getelementptr i64, ptr %t3849, i64 4
  store i64 %a4, ptr %t3854
  %t3855 = getelementptr i64, ptr %t3849, i64 5
  store i64 %a5, ptr %t3855
  %t3856 = getelementptr i64, ptr %t3849, i64 6
  store i64 %a6, ptr %t3856
  %t3857 = getelementptr i64, ptr %t3849, i64 7
  store i64 %a7, ptr %t3857
  %t3858 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3849, ptr %overflow)
  %t3859 = call ptr @rt_alloc_words(i64 1)
  %t3860 = ptrtoint ptr %t3859 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3859
  %t3861 = or i64 %t3860, 4
  %t3862 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3862)
  %t3863 = and i64 %t3862, -8
  %t3864 = inttoptr i64 %t3863 to ptr
  %t3865 = load i64, ptr %t3864
  %t3866 = inttoptr i64 %t3865 to ptr
  %t3867 = musttail call fastcc i64 %t3866(i64 %t3862, i64 2, i64 %t3861, i64 %t3858, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3867
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3868 = call ptr @rt_alloc_words(i64 1)
  %t3869 = ptrtoint ptr %t3868 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3868
  %t3870 = or i64 %t3869, 4
  %t3871 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3871)
  %t3872 = and i64 %t3871, -8
  %t3873 = inttoptr i64 %t3872 to ptr
  %t3874 = load i64, ptr %t3873
  %t3875 = inttoptr i64 %t3874 to ptr
  %t3876 = musttail call fastcc i64 %t3875(i64 %t3871, i64 2, i64 %t3870, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3876
}

define fastcc i64 @"scheme.base:code_878"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3881 = icmp eq i64 %argc, 2
  br i1 %t3881, label %argok896, label %arityerr895
arityerr895:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok896:
  %t3882 = and i64 %self, -8
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = getelementptr i64, ptr %t3883, i64 1
  %t3885 = load i64, ptr %t3884
  %t3886 = or i64 %a0, %t3885
  %t3887 = and i64 %t3886, 7
  %t3888 = icmp eq i64 %t3887, 0
  br i1 %t3888, label %fixfast897, label %fixslow898
fixfast897:
  %t3889 = icmp slt i64 %a0, %t3885
  %t3890 = select i1 %t3889, i64 257, i64 1
  br label %fixmerge899
fixslow898:
  %t3891 = call i64 @rt_lt(i64 %a0, i64 %t3885)
  br label %fixmerge899
fixmerge899:
  %t3892 = phi i64 [ %t3890, %fixfast897 ], [ %t3891, %fixslow898 ]
  %t3893 = icmp ne i64 %t3892, 1
  br i1 %t3893, label %then900, label %else901
then900:
  ret i64 %a1
else901:
  %t3894 = or i64 %a0, 8
  %t3895 = and i64 %t3894, 7
  %t3896 = icmp eq i64 %t3895, 0
  br i1 %t3896, label %fixfast902, label %fixslow903
fixfast902:
  %t3897 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3898 = extractvalue {i64, i1} %t3897, 0
  %t3899 = extractvalue {i64, i1} %t3897, 1
  br i1 %t3899, label %fixslow903, label %fixmerge904
fixslow903:
  %t3900 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge904
fixmerge904:
  %t3901 = phi i64 [ %t3898, %fixfast902 ], [ %t3900, %fixslow903 ]
  %t3902 = and i64 %self, -8
  %t3903 = inttoptr i64 %t3902 to ptr
  %t3904 = getelementptr i64, ptr %t3903, i64 3
  %t3905 = load i64, ptr %t3904
  %t3906 = call i64 @rt_vector_ref(i64 %t3905, i64 %a0)
  %t3907 = call i64 @rt_cons(i64 %t3906, i64 %a1)
  %t3908 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %self, i64 2, i64 %t3901, i64 %t3907, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3908
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3909 = icmp sge i64 %argc, 1
  br i1 %t3909, label %argok906, label %arityerr905
arityerr905:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok906:
  %t3910 = call ptr @rt_alloc_words(i64 8)
  %t3911 = getelementptr i64, ptr %t3910, i64 0
  store i64 %a0, ptr %t3911
  %t3912 = getelementptr i64, ptr %t3910, i64 1
  store i64 %a1, ptr %t3912
  %t3913 = getelementptr i64, ptr %t3910, i64 2
  store i64 %a2, ptr %t3913
  %t3914 = getelementptr i64, ptr %t3910, i64 3
  store i64 %a3, ptr %t3914
  %t3915 = getelementptr i64, ptr %t3910, i64 4
  store i64 %a4, ptr %t3915
  %t3916 = getelementptr i64, ptr %t3910, i64 5
  store i64 %a5, ptr %t3916
  %t3917 = getelementptr i64, ptr %t3910, i64 6
  store i64 %a6, ptr %t3917
  %t3918 = getelementptr i64, ptr %t3910, i64 7
  store i64 %a7, ptr %t3918
  %t3919 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3910, ptr %overflow)
  %t3920 = call i64 @rt_vector_length(i64 %a0)
  %t3921 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3921)
  %t3922 = and i64 %t3921, -8
  %t3923 = inttoptr i64 %t3922 to ptr
  %t3924 = load i64, ptr %t3923
  %t3925 = inttoptr i64 %t3924 to ptr
  %t3926 = call fastcc i64%t3925(i64 %t3921, i64 1, i64 %t3919, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3927 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3927)
  %t3928 = and i64 %t3927, -8
  %t3929 = inttoptr i64 %t3928 to ptr
  %t3930 = load i64, ptr %t3929
  %t3931 = inttoptr i64 %t3930 to ptr
  %t3932 = call fastcc i64%t3931(i64 %t3927, i64 2, i64 %t3919, i64 %t3920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3933 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3934 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3934)
  %t3935 = and i64 %t3934, -8
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = load i64, ptr %t3936
  %t3938 = inttoptr i64 %t3937 to ptr
  %t3939 = call fastcc i64%t3938(i64 %t3934, i64 4, i64 %t3933, i64 %t3926, i64 %t3932, i64 %t3920, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3940 = call ptr @rt_alloc_words(i64 4)
  %t3941 = ptrtoint ptr %t3940 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_878" to i64), ptr %t3940
  %t3942 = or i64 %t3941, 4
  %t3943 = getelementptr i64, ptr %t3940, i64 1
  store i64 %t3926, ptr %t3943
  %t3944 = getelementptr i64, ptr %t3940, i64 2
  store i64 %t3942, ptr %t3944
  %t3945 = getelementptr i64, ptr %t3940, i64 3
  store i64 %a0, ptr %t3945
  %t3946 = or i64 %t3932, 8
  %t3947 = and i64 %t3946, 7
  %t3948 = icmp eq i64 %t3947, 0
  br i1 %t3948, label %fixfast907, label %fixslow908
fixfast907:
  %t3949 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3932, i64 8)
  %t3950 = extractvalue {i64, i1} %t3949, 0
  %t3951 = extractvalue {i64, i1} %t3949, 1
  br i1 %t3951, label %fixslow908, label %fixmerge909
fixslow908:
  %t3952 = call i64 @rt_sub(i64 %t3932, i64 8)
  br label %fixmerge909
fixmerge909:
  %t3953 = phi i64 [ %t3950, %fixfast907 ], [ %t3952, %fixslow908 ]
  %t3954 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %t3942, i64 2, i64 %t3953, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3954
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3955 = call i64 @rt_vector_length(i64 %a0)
  %t3956 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3956)
  %t3957 = and i64 %t3956, -8
  %t3958 = inttoptr i64 %t3957 to ptr
  %t3959 = load i64, ptr %t3958
  %t3960 = inttoptr i64 %t3959 to ptr
  %t3961 = call fastcc i64%t3960(i64 %t3956, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3962 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3962)
  %t3963 = and i64 %t3962, -8
  %t3964 = inttoptr i64 %t3963 to ptr
  %t3965 = load i64, ptr %t3964
  %t3966 = inttoptr i64 %t3965 to ptr
  %t3967 = call fastcc i64%t3966(i64 %t3962, i64 2, i64 2, i64 %t3955, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3968 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3969 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3969)
  %t3970 = and i64 %t3969, -8
  %t3971 = inttoptr i64 %t3970 to ptr
  %t3972 = load i64, ptr %t3971
  %t3973 = inttoptr i64 %t3972 to ptr
  %t3974 = call fastcc i64%t3973(i64 %t3969, i64 4, i64 %t3968, i64 %t3961, i64 %t3967, i64 %t3955, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3975 = call ptr @rt_alloc_words(i64 4)
  %t3976 = ptrtoint ptr %t3975 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_878" to i64), ptr %t3975
  %t3977 = or i64 %t3976, 4
  %t3978 = getelementptr i64, ptr %t3975, i64 1
  store i64 %t3961, ptr %t3978
  %t3979 = getelementptr i64, ptr %t3975, i64 2
  store i64 %t3977, ptr %t3979
  %t3980 = getelementptr i64, ptr %t3975, i64 3
  store i64 %a0, ptr %t3980
  %t3981 = or i64 %t3967, 8
  %t3982 = and i64 %t3981, 7
  %t3983 = icmp eq i64 %t3982, 0
  br i1 %t3983, label %fixfast910, label %fixslow911
fixfast910:
  %t3984 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3967, i64 8)
  %t3985 = extractvalue {i64, i1} %t3984, 0
  %t3986 = extractvalue {i64, i1} %t3984, 1
  br i1 %t3986, label %fixslow911, label %fixmerge912
fixslow911:
  %t3987 = call i64 @rt_sub(i64 %t3967, i64 8)
  br label %fixmerge912
fixmerge912:
  %t3988 = phi i64 [ %t3985, %fixfast910 ], [ %t3987, %fixslow911 ]
  %t3989 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %t3977, i64 2, i64 %t3988, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3989
}

define fastcc i64 @"scheme.base:code_891"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3994 = icmp eq i64 %argc, 1
  br i1 %t3994, label %argok914, label %arityerr913
arityerr913:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok914:
  %t3995 = and i64 %self, -8
  %t3996 = inttoptr i64 %t3995 to ptr
  %t3997 = getelementptr i64, ptr %t3996, i64 1
  %t3998 = load i64, ptr %t3997
  %t3999 = or i64 %a0, %t3998
  %t4000 = and i64 %t3999, 7
  %t4001 = icmp eq i64 %t4000, 0
  br i1 %t4001, label %fixfast915, label %fixslow916
fixfast915:
  %t4002 = icmp eq i64 %a0, %t3998
  %t4003 = select i1 %t4002, i64 257, i64 1
  br label %fixmerge917
fixslow916:
  %t4004 = call i64 @rt_num_eq(i64 %a0, i64 %t3998)
  br label %fixmerge917
fixmerge917:
  %t4005 = phi i64 [ %t4003, %fixfast915 ], [ %t4004, %fixslow916 ]
  %t4006 = icmp ne i64 %t4005, 1
  br i1 %t4006, label %then918, label %else919
then918:
  %t4007 = and i64 %self, -8
  %t4008 = inttoptr i64 %t4007 to ptr
  %t4009 = getelementptr i64, ptr %t4008, i64 2
  %t4010 = load i64, ptr %t4009
  ret i64 %t4010
else919:
  %t4011 = and i64 %self, -8
  %t4012 = inttoptr i64 %t4011 to ptr
  %t4013 = getelementptr i64, ptr %t4012, i64 2
  %t4014 = load i64, ptr %t4013
  %t4015 = and i64 %self, -8
  %t4016 = inttoptr i64 %t4015 to ptr
  %t4017 = getelementptr i64, ptr %t4016, i64 3
  %t4018 = load i64, ptr %t4017
  %t4019 = or i64 %a0, %t4018
  %t4020 = and i64 %t4019, 7
  %t4021 = icmp eq i64 %t4020, 0
  br i1 %t4021, label %fixfast920, label %fixslow921
fixfast920:
  %t4022 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4018)
  %t4023 = extractvalue {i64, i1} %t4022, 0
  %t4024 = extractvalue {i64, i1} %t4022, 1
  br i1 %t4024, label %fixslow921, label %fixmerge922
fixslow921:
  %t4025 = call i64 @rt_sub(i64 %a0, i64 %t4018)
  br label %fixmerge922
fixmerge922:
  %t4026 = phi i64 [ %t4023, %fixfast920 ], [ %t4025, %fixslow921 ]
  %t4027 = and i64 %self, -8
  %t4028 = inttoptr i64 %t4027 to ptr
  %t4029 = getelementptr i64, ptr %t4028, i64 4
  %t4030 = load i64, ptr %t4029
  %t4031 = call i64 @rt_vector_ref(i64 %t4030, i64 %a0)
  %t4032 = call i64 @rt_vector_set(i64 %t4014, i64 %t4026, i64 %t4031)
  %t4033 = or i64 %a0, 8
  %t4034 = and i64 %t4033, 7
  %t4035 = icmp eq i64 %t4034, 0
  br i1 %t4035, label %fixfast923, label %fixslow924
fixfast923:
  %t4036 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4037 = extractvalue {i64, i1} %t4036, 0
  %t4038 = extractvalue {i64, i1} %t4036, 1
  br i1 %t4038, label %fixslow924, label %fixmerge925
fixslow924:
  %t4039 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge925
fixmerge925:
  %t4040 = phi i64 [ %t4037, %fixfast923 ], [ %t4039, %fixslow924 ]
  %t4041 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %self, i64 1, i64 %t4040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4041
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4042 = icmp sge i64 %argc, 1
  br i1 %t4042, label %argok927, label %arityerr926
arityerr926:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok927:
  %t4043 = call ptr @rt_alloc_words(i64 8)
  %t4044 = getelementptr i64, ptr %t4043, i64 0
  store i64 %a0, ptr %t4044
  %t4045 = getelementptr i64, ptr %t4043, i64 1
  store i64 %a1, ptr %t4045
  %t4046 = getelementptr i64, ptr %t4043, i64 2
  store i64 %a2, ptr %t4046
  %t4047 = getelementptr i64, ptr %t4043, i64 3
  store i64 %a3, ptr %t4047
  %t4048 = getelementptr i64, ptr %t4043, i64 4
  store i64 %a4, ptr %t4048
  %t4049 = getelementptr i64, ptr %t4043, i64 5
  store i64 %a5, ptr %t4049
  %t4050 = getelementptr i64, ptr %t4043, i64 6
  store i64 %a6, ptr %t4050
  %t4051 = getelementptr i64, ptr %t4043, i64 7
  store i64 %a7, ptr %t4051
  %t4052 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4043, ptr %overflow)
  %t4053 = call i64 @rt_vector_length(i64 %a0)
  %t4054 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4054)
  %t4055 = and i64 %t4054, -8
  %t4056 = inttoptr i64 %t4055 to ptr
  %t4057 = load i64, ptr %t4056
  %t4058 = inttoptr i64 %t4057 to ptr
  %t4059 = call fastcc i64%t4058(i64 %t4054, i64 1, i64 %t4052, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4060 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4060)
  %t4061 = and i64 %t4060, -8
  %t4062 = inttoptr i64 %t4061 to ptr
  %t4063 = load i64, ptr %t4062
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = call fastcc i64%t4064(i64 %t4060, i64 2, i64 %t4052, i64 %t4053, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4066 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4067 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4067)
  %t4068 = and i64 %t4067, -8
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = load i64, ptr %t4069
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = call fastcc i64%t4071(i64 %t4067, i64 4, i64 %t4066, i64 %t4059, i64 %t4065, i64 %t4053, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4073 = or i64 %t4065, %t4059
  %t4074 = and i64 %t4073, 7
  %t4075 = icmp eq i64 %t4074, 0
  br i1 %t4075, label %fixfast928, label %fixslow929
fixfast928:
  %t4076 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4065, i64 %t4059)
  %t4077 = extractvalue {i64, i1} %t4076, 0
  %t4078 = extractvalue {i64, i1} %t4076, 1
  br i1 %t4078, label %fixslow929, label %fixmerge930
fixslow929:
  %t4079 = call i64 @rt_sub(i64 %t4065, i64 %t4059)
  br label %fixmerge930
fixmerge930:
  %t4080 = phi i64 [ %t4077, %fixfast928 ], [ %t4079, %fixslow929 ]
  %t4081 = call i64 @rt_make_vector(i64 %t4080, i64 0)
  %t4082 = call ptr @rt_alloc_words(i64 6)
  %t4083 = ptrtoint ptr %t4082 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_891" to i64), ptr %t4082
  %t4084 = or i64 %t4083, 4
  %t4085 = getelementptr i64, ptr %t4082, i64 1
  store i64 %t4065, ptr %t4085
  %t4086 = getelementptr i64, ptr %t4082, i64 2
  store i64 %t4081, ptr %t4086
  %t4087 = getelementptr i64, ptr %t4082, i64 3
  store i64 %t4059, ptr %t4087
  %t4088 = getelementptr i64, ptr %t4082, i64 4
  store i64 %a0, ptr %t4088
  %t4089 = getelementptr i64, ptr %t4082, i64 5
  store i64 %t4084, ptr %t4089
  %t4090 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %t4084, i64 1, i64 %t4059, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4090
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4091 = call i64 @rt_vector_length(i64 %a0)
  %t4092 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4092)
  %t4093 = and i64 %t4092, -8
  %t4094 = inttoptr i64 %t4093 to ptr
  %t4095 = load i64, ptr %t4094
  %t4096 = inttoptr i64 %t4095 to ptr
  %t4097 = call fastcc i64%t4096(i64 %t4092, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4098 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4098)
  %t4099 = and i64 %t4098, -8
  %t4100 = inttoptr i64 %t4099 to ptr
  %t4101 = load i64, ptr %t4100
  %t4102 = inttoptr i64 %t4101 to ptr
  %t4103 = call fastcc i64%t4102(i64 %t4098, i64 2, i64 2, i64 %t4091, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4104 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4105 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4105)
  %t4106 = and i64 %t4105, -8
  %t4107 = inttoptr i64 %t4106 to ptr
  %t4108 = load i64, ptr %t4107
  %t4109 = inttoptr i64 %t4108 to ptr
  %t4110 = call fastcc i64%t4109(i64 %t4105, i64 4, i64 %t4104, i64 %t4097, i64 %t4103, i64 %t4091, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4111 = or i64 %t4103, %t4097
  %t4112 = and i64 %t4111, 7
  %t4113 = icmp eq i64 %t4112, 0
  br i1 %t4113, label %fixfast931, label %fixslow932
fixfast931:
  %t4114 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4103, i64 %t4097)
  %t4115 = extractvalue {i64, i1} %t4114, 0
  %t4116 = extractvalue {i64, i1} %t4114, 1
  br i1 %t4116, label %fixslow932, label %fixmerge933
fixslow932:
  %t4117 = call i64 @rt_sub(i64 %t4103, i64 %t4097)
  br label %fixmerge933
fixmerge933:
  %t4118 = phi i64 [ %t4115, %fixfast931 ], [ %t4117, %fixslow932 ]
  %t4119 = call i64 @rt_make_vector(i64 %t4118, i64 0)
  %t4120 = call ptr @rt_alloc_words(i64 6)
  %t4121 = ptrtoint ptr %t4120 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_891" to i64), ptr %t4120
  %t4122 = or i64 %t4121, 4
  %t4123 = getelementptr i64, ptr %t4120, i64 1
  store i64 %t4103, ptr %t4123
  %t4124 = getelementptr i64, ptr %t4120, i64 2
  store i64 %t4119, ptr %t4124
  %t4125 = getelementptr i64, ptr %t4120, i64 3
  store i64 %t4097, ptr %t4125
  %t4126 = getelementptr i64, ptr %t4120, i64 4
  store i64 %a0, ptr %t4126
  %t4127 = getelementptr i64, ptr %t4120, i64 5
  store i64 %t4122, ptr %t4127
  %t4128 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %t4122, i64 1, i64 %t4097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4128
}

define fastcc i64 @"scheme.base:code_907"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4133 = icmp eq i64 %argc, 1
  br i1 %t4133, label %argok935, label %arityerr934
arityerr934:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok935:
  %t4134 = and i64 %self, -8
  %t4135 = inttoptr i64 %t4134 to ptr
  %t4136 = getelementptr i64, ptr %t4135, i64 1
  %t4137 = load i64, ptr %t4136
  %t4138 = or i64 %a0, %t4137
  %t4139 = and i64 %t4138, 7
  %t4140 = icmp eq i64 %t4139, 0
  br i1 %t4140, label %fixfast936, label %fixslow937
fixfast936:
  %t4141 = icmp eq i64 %a0, %t4137
  %t4142 = select i1 %t4141, i64 257, i64 1
  br label %fixmerge938
fixslow937:
  %t4143 = call i64 @rt_num_eq(i64 %a0, i64 %t4137)
  br label %fixmerge938
fixmerge938:
  %t4144 = phi i64 [ %t4142, %fixfast936 ], [ %t4143, %fixslow937 ]
  %t4145 = icmp ne i64 %t4144, 1
  br i1 %t4145, label %then939, label %else940
then939:
  %t4146 = and i64 %self, -8
  %t4147 = inttoptr i64 %t4146 to ptr
  %t4148 = getelementptr i64, ptr %t4147, i64 3
  %t4149 = load i64, ptr %t4148
  %t4150 = call i64 @rt_cdr(i64 %t4149)
  %t4151 = and i64 %self, -8
  %t4152 = inttoptr i64 %t4151 to ptr
  %t4153 = getelementptr i64, ptr %t4152, i64 4
  %t4154 = load i64, ptr %t4153
  %t4155 = and i64 %self, -8
  %t4156 = inttoptr i64 %t4155 to ptr
  %t4157 = getelementptr i64, ptr %t4156, i64 1
  %t4158 = load i64, ptr %t4157
  %t4159 = or i64 %t4154, %t4158
  %t4160 = and i64 %t4159, 7
  %t4161 = icmp eq i64 %t4160, 0
  br i1 %t4161, label %fixfast941, label %fixslow942
fixfast941:
  %t4162 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4154, i64 %t4158)
  %t4163 = extractvalue {i64, i1} %t4162, 0
  %t4164 = extractvalue {i64, i1} %t4162, 1
  br i1 %t4164, label %fixslow942, label %fixmerge943
fixslow942:
  %t4165 = call i64 @rt_add(i64 %t4154, i64 %t4158)
  br label %fixmerge943
fixmerge943:
  %t4166 = phi i64 [ %t4163, %fixfast941 ], [ %t4165, %fixslow942 ]
  %t4167 = and i64 %self, -8
  %t4168 = inttoptr i64 %t4167 to ptr
  %t4169 = getelementptr i64, ptr %t4168, i64 2
  %t4170 = load i64, ptr %t4169
  %t4171 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4170, i64 2, i64 %t4150, i64 %t4166, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4171
else940:
  %t4172 = and i64 %self, -8
  %t4173 = inttoptr i64 %t4172 to ptr
  %t4174 = getelementptr i64, ptr %t4173, i64 5
  %t4175 = load i64, ptr %t4174
  %t4176 = and i64 %self, -8
  %t4177 = inttoptr i64 %t4176 to ptr
  %t4178 = getelementptr i64, ptr %t4177, i64 4
  %t4179 = load i64, ptr %t4178
  %t4180 = or i64 %t4179, %a0
  %t4181 = and i64 %t4180, 7
  %t4182 = icmp eq i64 %t4181, 0
  br i1 %t4182, label %fixfast944, label %fixslow945
fixfast944:
  %t4183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4179, i64 %a0)
  %t4184 = extractvalue {i64, i1} %t4183, 0
  %t4185 = extractvalue {i64, i1} %t4183, 1
  br i1 %t4185, label %fixslow945, label %fixmerge946
fixslow945:
  %t4186 = call i64 @rt_add(i64 %t4179, i64 %a0)
  br label %fixmerge946
fixmerge946:
  %t4187 = phi i64 [ %t4184, %fixfast944 ], [ %t4186, %fixslow945 ]
  %t4188 = and i64 %self, -8
  %t4189 = inttoptr i64 %t4188 to ptr
  %t4190 = getelementptr i64, ptr %t4189, i64 6
  %t4191 = load i64, ptr %t4190
  %t4192 = call i64 @rt_vector_ref(i64 %t4191, i64 %a0)
  %t4193 = call i64 @rt_vector_set(i64 %t4175, i64 %t4187, i64 %t4192)
  %t4194 = or i64 %a0, 8
  %t4195 = and i64 %t4194, 7
  %t4196 = icmp eq i64 %t4195, 0
  br i1 %t4196, label %fixfast947, label %fixslow948
fixfast947:
  %t4197 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4198 = extractvalue {i64, i1} %t4197, 0
  %t4199 = extractvalue {i64, i1} %t4197, 1
  br i1 %t4199, label %fixslow948, label %fixmerge949
fixslow948:
  %t4200 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge949
fixmerge949:
  %t4201 = phi i64 [ %t4198, %fixfast947 ], [ %t4200, %fixslow948 ]
  %t4202 = musttail call fastcc i64 @"scheme.base:code_907"(i64 %self, i64 1, i64 %t4201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4202
}

define fastcc i64 @"scheme.base:code_905"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4203 = icmp eq i64 %argc, 2
  br i1 %t4203, label %argok951, label %arityerr950
arityerr950:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok951:
  %t4204 = call i64 @rt_null_p(i64 %a0)
  %t4205 = icmp ne i64 %t4204, 1
  br i1 %t4205, label %then952, label %else953
then952:
  %t4206 = and i64 %self, -8
  %t4207 = inttoptr i64 %t4206 to ptr
  %t4208 = getelementptr i64, ptr %t4207, i64 1
  %t4209 = load i64, ptr %t4208
  ret i64 %t4209
else953:
  %t4210 = call i64 @rt_car(i64 %a0)
  %t4211 = call i64 @rt_vector_length(i64 %t4210)
  %t4212 = call ptr @rt_alloc_words(i64 8)
  %t4213 = ptrtoint ptr %t4212 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_907" to i64), ptr %t4212
  %t4214 = or i64 %t4213, 4
  %t4215 = getelementptr i64, ptr %t4212, i64 1
  store i64 %t4211, ptr %t4215
  %t4216 = and i64 %self, -8
  %t4217 = inttoptr i64 %t4216 to ptr
  %t4218 = getelementptr i64, ptr %t4217, i64 2
  %t4219 = load i64, ptr %t4218
  %t4220 = getelementptr i64, ptr %t4212, i64 2
  store i64 %t4219, ptr %t4220
  %t4221 = getelementptr i64, ptr %t4212, i64 3
  store i64 %a0, ptr %t4221
  %t4222 = getelementptr i64, ptr %t4212, i64 4
  store i64 %a1, ptr %t4222
  %t4223 = and i64 %self, -8
  %t4224 = inttoptr i64 %t4223 to ptr
  %t4225 = getelementptr i64, ptr %t4224, i64 1
  %t4226 = load i64, ptr %t4225
  %t4227 = getelementptr i64, ptr %t4212, i64 5
  store i64 %t4226, ptr %t4227
  %t4228 = getelementptr i64, ptr %t4212, i64 6
  store i64 %t4210, ptr %t4228
  %t4229 = getelementptr i64, ptr %t4212, i64 7
  store i64 %t4214, ptr %t4229
  %t4230 = musttail call fastcc i64 @"scheme.base:code_907"(i64 %t4214, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4230
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4231 = icmp sge i64 %argc, 0
  br i1 %t4231, label %argok955, label %arityerr954
arityerr954:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok955:
  %t4232 = call ptr @rt_alloc_words(i64 8)
  %t4233 = getelementptr i64, ptr %t4232, i64 0
  store i64 %a0, ptr %t4233
  %t4234 = getelementptr i64, ptr %t4232, i64 1
  store i64 %a1, ptr %t4234
  %t4235 = getelementptr i64, ptr %t4232, i64 2
  store i64 %a2, ptr %t4235
  %t4236 = getelementptr i64, ptr %t4232, i64 3
  store i64 %a3, ptr %t4236
  %t4237 = getelementptr i64, ptr %t4232, i64 4
  store i64 %a4, ptr %t4237
  %t4238 = getelementptr i64, ptr %t4232, i64 5
  store i64 %a5, ptr %t4238
  %t4239 = getelementptr i64, ptr %t4232, i64 6
  store i64 %a6, ptr %t4239
  %t4240 = getelementptr i64, ptr %t4232, i64 7
  store i64 %a7, ptr %t4240
  %t4241 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t4232, ptr %overflow)
  %t4242 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4242)
  %t4243 = and i64 %t4242, -8
  %t4244 = inttoptr i64 %t4243 to ptr
  %t4245 = load i64, ptr %t4244
  %t4246 = inttoptr i64 %t4245 to ptr
  %t4247 = call fastcc i64%t4246(i64 %t4242, i64 1, i64 %t4241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4248 = call i64 @rt_make_vector(i64 %t4247, i64 0)
  %t4249 = call ptr @rt_alloc_words(i64 3)
  %t4250 = ptrtoint ptr %t4249 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t4249
  %t4251 = or i64 %t4250, 4
  %t4252 = getelementptr i64, ptr %t4249, i64 1
  store i64 %t4248, ptr %t4252
  %t4253 = getelementptr i64, ptr %t4249, i64 2
  store i64 %t4251, ptr %t4253
  %t4254 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4251, i64 2, i64 %t4241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4254
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4255 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4255)
  %t4256 = and i64 %t4255, -8
  %t4257 = inttoptr i64 %t4256 to ptr
  %t4258 = load i64, ptr %t4257
  %t4259 = inttoptr i64 %t4258 to ptr
  %t4260 = call fastcc i64%t4259(i64 %t4255, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4261 = call i64 @rt_make_vector(i64 %t4260, i64 0)
  %t4262 = call ptr @rt_alloc_words(i64 3)
  %t4263 = ptrtoint ptr %t4262 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t4262
  %t4264 = or i64 %t4263, 4
  %t4265 = getelementptr i64, ptr %t4262, i64 1
  store i64 %t4261, ptr %t4265
  %t4266 = getelementptr i64, ptr %t4262, i64 2
  store i64 %t4264, ptr %t4266
  %t4267 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4264, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4267
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4272 = icmp eq i64 %argc, 1
  br i1 %t4272, label %argok957, label %arityerr956
arityerr956:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok957:
  %t4273 = call i64 @rt_null_p(i64 %a0)
  %t4274 = icmp ne i64 %t4273, 1
  br i1 %t4274, label %then958, label %else959
then958:
  ret i64 0
else959:
  %t4275 = call i64 @rt_car(i64 %a0)
  %t4276 = call i64 @rt_vector_length(i64 %t4275)
  %t4277 = call i64 @rt_cdr(i64 %a0)
  %t4278 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4278)
  %t4279 = and i64 %t4278, -8
  %t4280 = inttoptr i64 %t4279 to ptr
  %t4281 = load i64, ptr %t4280
  %t4282 = inttoptr i64 %t4281 to ptr
  %t4283 = call fastcc i64%t4282(i64 %t4278, i64 1, i64 %t4277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4284 = or i64 %t4276, %t4283
  %t4285 = and i64 %t4284, 7
  %t4286 = icmp eq i64 %t4285, 0
  br i1 %t4286, label %fixfast960, label %fixslow961
fixfast960:
  %t4287 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4276, i64 %t4283)
  %t4288 = extractvalue {i64, i1} %t4287, 0
  %t4289 = extractvalue {i64, i1} %t4287, 1
  br i1 %t4289, label %fixslow961, label %fixmerge962
fixslow961:
  %t4290 = call i64 @rt_add(i64 %t4276, i64 %t4283)
  br label %fixmerge962
fixmerge962:
  %t4291 = phi i64 [ %t4288, %fixfast960 ], [ %t4290, %fixslow961 ]
  ret i64 %t4291
}

define fastcc i64 @"scheme.base:code_922"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4296 = icmp eq i64 %argc, 1
  br i1 %t4296, label %argok964, label %arityerr963
arityerr963:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok964:
  %t4297 = and i64 %self, -8
  %t4298 = inttoptr i64 %t4297 to ptr
  %t4299 = getelementptr i64, ptr %t4298, i64 1
  %t4300 = load i64, ptr %t4299
  %t4301 = or i64 %a0, %t4300
  %t4302 = and i64 %t4301, 7
  %t4303 = icmp eq i64 %t4302, 0
  br i1 %t4303, label %fixfast965, label %fixslow966
fixfast965:
  %t4304 = icmp eq i64 %a0, %t4300
  %t4305 = select i1 %t4304, i64 257, i64 1
  br label %fixmerge967
fixslow966:
  %t4306 = call i64 @rt_num_eq(i64 %a0, i64 %t4300)
  br label %fixmerge967
fixmerge967:
  %t4307 = phi i64 [ %t4305, %fixfast965 ], [ %t4306, %fixslow966 ]
  %t4308 = icmp ne i64 %t4307, 1
  br i1 %t4308, label %then968, label %else969
then968:
  %t4309 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4309)
  %t4310 = and i64 %t4309, -8
  %t4311 = inttoptr i64 %t4310 to ptr
  %t4312 = load i64, ptr %t4311
  %t4313 = inttoptr i64 %t4312 to ptr
  %t4314 = musttail call fastcc i64 %t4313(i64 %t4309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4314
else969:
  %t4315 = and i64 %self, -8
  %t4316 = inttoptr i64 %t4315 to ptr
  %t4317 = getelementptr i64, ptr %t4316, i64 2
  %t4318 = load i64, ptr %t4317
  %t4319 = and i64 %self, -8
  %t4320 = inttoptr i64 %t4319 to ptr
  %t4321 = getelementptr i64, ptr %t4320, i64 3
  %t4322 = load i64, ptr %t4321
  %t4323 = call i64 @rt_vector_set(i64 %t4318, i64 %a0, i64 %t4322)
  %t4324 = or i64 %a0, 8
  %t4325 = and i64 %t4324, 7
  %t4326 = icmp eq i64 %t4325, 0
  br i1 %t4326, label %fixfast970, label %fixslow971
fixfast970:
  %t4327 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4328 = extractvalue {i64, i1} %t4327, 0
  %t4329 = extractvalue {i64, i1} %t4327, 1
  br i1 %t4329, label %fixslow971, label %fixmerge972
fixslow971:
  %t4330 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge972
fixmerge972:
  %t4331 = phi i64 [ %t4328, %fixfast970 ], [ %t4330, %fixslow971 ]
  %t4332 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %self, i64 1, i64 %t4331, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4332
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4333 = icmp sge i64 %argc, 2
  br i1 %t4333, label %argok974, label %arityerr973
arityerr973:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok974:
  %t4334 = call ptr @rt_alloc_words(i64 8)
  %t4335 = getelementptr i64, ptr %t4334, i64 0
  store i64 %a0, ptr %t4335
  %t4336 = getelementptr i64, ptr %t4334, i64 1
  store i64 %a1, ptr %t4336
  %t4337 = getelementptr i64, ptr %t4334, i64 2
  store i64 %a2, ptr %t4337
  %t4338 = getelementptr i64, ptr %t4334, i64 3
  store i64 %a3, ptr %t4338
  %t4339 = getelementptr i64, ptr %t4334, i64 4
  store i64 %a4, ptr %t4339
  %t4340 = getelementptr i64, ptr %t4334, i64 5
  store i64 %a5, ptr %t4340
  %t4341 = getelementptr i64, ptr %t4334, i64 6
  store i64 %a6, ptr %t4341
  %t4342 = getelementptr i64, ptr %t4334, i64 7
  store i64 %a7, ptr %t4342
  %t4343 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4334, ptr %overflow)
  %t4344 = call i64 @rt_vector_length(i64 %a0)
  %t4345 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4345)
  %t4346 = and i64 %t4345, -8
  %t4347 = inttoptr i64 %t4346 to ptr
  %t4348 = load i64, ptr %t4347
  %t4349 = inttoptr i64 %t4348 to ptr
  %t4350 = call fastcc i64%t4349(i64 %t4345, i64 1, i64 %t4343, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4351 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4351)
  %t4352 = and i64 %t4351, -8
  %t4353 = inttoptr i64 %t4352 to ptr
  %t4354 = load i64, ptr %t4353
  %t4355 = inttoptr i64 %t4354 to ptr
  %t4356 = call fastcc i64%t4355(i64 %t4351, i64 2, i64 %t4343, i64 %t4344, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4357 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4358 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4358)
  %t4359 = and i64 %t4358, -8
  %t4360 = inttoptr i64 %t4359 to ptr
  %t4361 = load i64, ptr %t4360
  %t4362 = inttoptr i64 %t4361 to ptr
  %t4363 = call fastcc i64%t4362(i64 %t4358, i64 4, i64 %t4357, i64 %t4350, i64 %t4356, i64 %t4344, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4364 = call ptr @rt_alloc_words(i64 5)
  %t4365 = ptrtoint ptr %t4364 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_922" to i64), ptr %t4364
  %t4366 = or i64 %t4365, 4
  %t4367 = getelementptr i64, ptr %t4364, i64 1
  store i64 %t4356, ptr %t4367
  %t4368 = getelementptr i64, ptr %t4364, i64 2
  store i64 %a0, ptr %t4368
  %t4369 = getelementptr i64, ptr %t4364, i64 3
  store i64 %a1, ptr %t4369
  %t4370 = getelementptr i64, ptr %t4364, i64 4
  store i64 %t4366, ptr %t4370
  %t4371 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %t4366, i64 1, i64 %t4350, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4371
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4372 = call i64 @rt_vector_length(i64 %a0)
  %t4373 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4373)
  %t4374 = and i64 %t4373, -8
  %t4375 = inttoptr i64 %t4374 to ptr
  %t4376 = load i64, ptr %t4375
  %t4377 = inttoptr i64 %t4376 to ptr
  %t4378 = call fastcc i64%t4377(i64 %t4373, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4379 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4379)
  %t4380 = and i64 %t4379, -8
  %t4381 = inttoptr i64 %t4380 to ptr
  %t4382 = load i64, ptr %t4381
  %t4383 = inttoptr i64 %t4382 to ptr
  %t4384 = call fastcc i64%t4383(i64 %t4379, i64 2, i64 2, i64 %t4372, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4385 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4386 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4386)
  %t4387 = and i64 %t4386, -8
  %t4388 = inttoptr i64 %t4387 to ptr
  %t4389 = load i64, ptr %t4388
  %t4390 = inttoptr i64 %t4389 to ptr
  %t4391 = call fastcc i64%t4390(i64 %t4386, i64 4, i64 %t4385, i64 %t4378, i64 %t4384, i64 %t4372, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4392 = call ptr @rt_alloc_words(i64 5)
  %t4393 = ptrtoint ptr %t4392 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_922" to i64), ptr %t4392
  %t4394 = or i64 %t4393, 4
  %t4395 = getelementptr i64, ptr %t4392, i64 1
  store i64 %t4384, ptr %t4395
  %t4396 = getelementptr i64, ptr %t4392, i64 2
  store i64 %a0, ptr %t4396
  %t4397 = getelementptr i64, ptr %t4392, i64 3
  store i64 %a1, ptr %t4397
  %t4398 = getelementptr i64, ptr %t4392, i64 4
  store i64 %t4394, ptr %t4398
  %t4399 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %t4394, i64 1, i64 %t4378, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4399
}

define fastcc i64 @"scheme.base:code_942"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4404 = icmp eq i64 %argc, 1
  br i1 %t4404, label %argok976, label %arityerr975
arityerr975:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok976:
  %t4405 = or i64 %a0, 0
  %t4406 = and i64 %t4405, 7
  %t4407 = icmp eq i64 %t4406, 0
  br i1 %t4407, label %fixfast977, label %fixslow978
fixfast977:
  %t4408 = icmp slt i64 %a0, 0
  %t4409 = select i1 %t4408, i64 257, i64 1
  br label %fixmerge979
fixslow978:
  %t4410 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge979
fixmerge979:
  %t4411 = phi i64 [ %t4409, %fixfast977 ], [ %t4410, %fixslow978 ]
  %t4412 = icmp ne i64 %t4411, 1
  br i1 %t4412, label %then980, label %else981
then980:
  %t4413 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4413)
  %t4414 = and i64 %t4413, -8
  %t4415 = inttoptr i64 %t4414 to ptr
  %t4416 = load i64, ptr %t4415
  %t4417 = inttoptr i64 %t4416 to ptr
  %t4418 = musttail call fastcc i64 %t4417(i64 %t4413, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4418
else981:
  %t4419 = and i64 %self, -8
  %t4420 = inttoptr i64 %t4419 to ptr
  %t4421 = getelementptr i64, ptr %t4420, i64 1
  %t4422 = load i64, ptr %t4421
  %t4423 = and i64 %self, -8
  %t4424 = inttoptr i64 %t4423 to ptr
  %t4425 = getelementptr i64, ptr %t4424, i64 2
  %t4426 = load i64, ptr %t4425
  %t4427 = or i64 %t4426, %a0
  %t4428 = and i64 %t4427, 7
  %t4429 = icmp eq i64 %t4428, 0
  br i1 %t4429, label %fixfast982, label %fixslow983
fixfast982:
  %t4430 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4426, i64 %a0)
  %t4431 = extractvalue {i64, i1} %t4430, 0
  %t4432 = extractvalue {i64, i1} %t4430, 1
  br i1 %t4432, label %fixslow983, label %fixmerge984
fixslow983:
  %t4433 = call i64 @rt_add(i64 %t4426, i64 %a0)
  br label %fixmerge984
fixmerge984:
  %t4434 = phi i64 [ %t4431, %fixfast982 ], [ %t4433, %fixslow983 ]
  %t4435 = and i64 %self, -8
  %t4436 = inttoptr i64 %t4435 to ptr
  %t4437 = getelementptr i64, ptr %t4436, i64 3
  %t4438 = load i64, ptr %t4437
  %t4439 = and i64 %self, -8
  %t4440 = inttoptr i64 %t4439 to ptr
  %t4441 = getelementptr i64, ptr %t4440, i64 4
  %t4442 = load i64, ptr %t4441
  %t4443 = or i64 %t4442, %a0
  %t4444 = and i64 %t4443, 7
  %t4445 = icmp eq i64 %t4444, 0
  br i1 %t4445, label %fixfast985, label %fixslow986
fixfast985:
  %t4446 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4442, i64 %a0)
  %t4447 = extractvalue {i64, i1} %t4446, 0
  %t4448 = extractvalue {i64, i1} %t4446, 1
  br i1 %t4448, label %fixslow986, label %fixmerge987
fixslow986:
  %t4449 = call i64 @rt_add(i64 %t4442, i64 %a0)
  br label %fixmerge987
fixmerge987:
  %t4450 = phi i64 [ %t4447, %fixfast985 ], [ %t4449, %fixslow986 ]
  %t4451 = call i64 @rt_vector_ref(i64 %t4438, i64 %t4450)
  %t4452 = call i64 @rt_vector_set(i64 %t4422, i64 %t4434, i64 %t4451)
  %t4453 = or i64 %a0, 8
  %t4454 = and i64 %t4453, 7
  %t4455 = icmp eq i64 %t4454, 0
  br i1 %t4455, label %fixfast988, label %fixslow989
fixfast988:
  %t4456 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4457 = extractvalue {i64, i1} %t4456, 0
  %t4458 = extractvalue {i64, i1} %t4456, 1
  br i1 %t4458, label %fixslow989, label %fixmerge990
fixslow989:
  %t4459 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge990
fixmerge990:
  %t4460 = phi i64 [ %t4457, %fixfast988 ], [ %t4459, %fixslow989 ]
  %t4461 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %self, i64 1, i64 %t4460, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4461
}

define fastcc i64 @"scheme.base:code_944"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4462 = icmp eq i64 %argc, 1
  br i1 %t4462, label %argok992, label %arityerr991
arityerr991:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok992:
  %t4463 = and i64 %self, -8
  %t4464 = inttoptr i64 %t4463 to ptr
  %t4465 = getelementptr i64, ptr %t4464, i64 1
  %t4466 = load i64, ptr %t4465
  %t4467 = and i64 %self, -8
  %t4468 = inttoptr i64 %t4467 to ptr
  %t4469 = getelementptr i64, ptr %t4468, i64 2
  %t4470 = load i64, ptr %t4469
  %t4471 = or i64 %t4466, %t4470
  %t4472 = and i64 %t4471, 7
  %t4473 = icmp eq i64 %t4472, 0
  br i1 %t4473, label %fixfast993, label %fixslow994
fixfast993:
  %t4474 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4466, i64 %t4470)
  %t4475 = extractvalue {i64, i1} %t4474, 0
  %t4476 = extractvalue {i64, i1} %t4474, 1
  br i1 %t4476, label %fixslow994, label %fixmerge995
fixslow994:
  %t4477 = call i64 @rt_sub(i64 %t4466, i64 %t4470)
  br label %fixmerge995
fixmerge995:
  %t4478 = phi i64 [ %t4475, %fixfast993 ], [ %t4477, %fixslow994 ]
  %t4479 = or i64 %a0, %t4478
  %t4480 = and i64 %t4479, 7
  %t4481 = icmp eq i64 %t4480, 0
  br i1 %t4481, label %fixfast996, label %fixslow997
fixfast996:
  %t4482 = icmp eq i64 %a0, %t4478
  %t4483 = select i1 %t4482, i64 257, i64 1
  br label %fixmerge998
fixslow997:
  %t4484 = call i64 @rt_num_eq(i64 %a0, i64 %t4478)
  br label %fixmerge998
fixmerge998:
  %t4485 = phi i64 [ %t4483, %fixfast996 ], [ %t4484, %fixslow997 ]
  %t4486 = icmp ne i64 %t4485, 1
  br i1 %t4486, label %then999, label %else1000
then999:
  %t4487 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4487)
  %t4488 = and i64 %t4487, -8
  %t4489 = inttoptr i64 %t4488 to ptr
  %t4490 = load i64, ptr %t4489
  %t4491 = inttoptr i64 %t4490 to ptr
  %t4492 = musttail call fastcc i64 %t4491(i64 %t4487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4492
else1000:
  %t4493 = and i64 %self, -8
  %t4494 = inttoptr i64 %t4493 to ptr
  %t4495 = getelementptr i64, ptr %t4494, i64 3
  %t4496 = load i64, ptr %t4495
  %t4497 = and i64 %self, -8
  %t4498 = inttoptr i64 %t4497 to ptr
  %t4499 = getelementptr i64, ptr %t4498, i64 4
  %t4500 = load i64, ptr %t4499
  %t4501 = or i64 %t4500, %a0
  %t4502 = and i64 %t4501, 7
  %t4503 = icmp eq i64 %t4502, 0
  br i1 %t4503, label %fixfast1001, label %fixslow1002
fixfast1001:
  %t4504 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4500, i64 %a0)
  %t4505 = extractvalue {i64, i1} %t4504, 0
  %t4506 = extractvalue {i64, i1} %t4504, 1
  br i1 %t4506, label %fixslow1002, label %fixmerge1003
fixslow1002:
  %t4507 = call i64 @rt_add(i64 %t4500, i64 %a0)
  br label %fixmerge1003
fixmerge1003:
  %t4508 = phi i64 [ %t4505, %fixfast1001 ], [ %t4507, %fixslow1002 ]
  %t4509 = and i64 %self, -8
  %t4510 = inttoptr i64 %t4509 to ptr
  %t4511 = getelementptr i64, ptr %t4510, i64 5
  %t4512 = load i64, ptr %t4511
  %t4513 = and i64 %self, -8
  %t4514 = inttoptr i64 %t4513 to ptr
  %t4515 = getelementptr i64, ptr %t4514, i64 2
  %t4516 = load i64, ptr %t4515
  %t4517 = or i64 %t4516, %a0
  %t4518 = and i64 %t4517, 7
  %t4519 = icmp eq i64 %t4518, 0
  br i1 %t4519, label %fixfast1004, label %fixslow1005
fixfast1004:
  %t4520 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4516, i64 %a0)
  %t4521 = extractvalue {i64, i1} %t4520, 0
  %t4522 = extractvalue {i64, i1} %t4520, 1
  br i1 %t4522, label %fixslow1005, label %fixmerge1006
fixslow1005:
  %t4523 = call i64 @rt_add(i64 %t4516, i64 %a0)
  br label %fixmerge1006
fixmerge1006:
  %t4524 = phi i64 [ %t4521, %fixfast1004 ], [ %t4523, %fixslow1005 ]
  %t4525 = call i64 @rt_vector_ref(i64 %t4512, i64 %t4524)
  %t4526 = call i64 @rt_vector_set(i64 %t4496, i64 %t4508, i64 %t4525)
  %t4527 = or i64 %a0, 8
  %t4528 = and i64 %t4527, 7
  %t4529 = icmp eq i64 %t4528, 0
  br i1 %t4529, label %fixfast1007, label %fixslow1008
fixfast1007:
  %t4530 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4531 = extractvalue {i64, i1} %t4530, 0
  %t4532 = extractvalue {i64, i1} %t4530, 1
  br i1 %t4532, label %fixslow1008, label %fixmerge1009
fixslow1008:
  %t4533 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1009
fixmerge1009:
  %t4534 = phi i64 [ %t4531, %fixfast1007 ], [ %t4533, %fixslow1008 ]
  %t4535 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %self, i64 1, i64 %t4534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4535
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4536 = icmp sge i64 %argc, 3
  br i1 %t4536, label %argok1011, label %arityerr1010
arityerr1010:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1011:
  %t4537 = call ptr @rt_alloc_words(i64 8)
  %t4538 = getelementptr i64, ptr %t4537, i64 0
  store i64 %a0, ptr %t4538
  %t4539 = getelementptr i64, ptr %t4537, i64 1
  store i64 %a1, ptr %t4539
  %t4540 = getelementptr i64, ptr %t4537, i64 2
  store i64 %a2, ptr %t4540
  %t4541 = getelementptr i64, ptr %t4537, i64 3
  store i64 %a3, ptr %t4541
  %t4542 = getelementptr i64, ptr %t4537, i64 4
  store i64 %a4, ptr %t4542
  %t4543 = getelementptr i64, ptr %t4537, i64 5
  store i64 %a5, ptr %t4543
  %t4544 = getelementptr i64, ptr %t4537, i64 6
  store i64 %a6, ptr %t4544
  %t4545 = getelementptr i64, ptr %t4537, i64 7
  store i64 %a7, ptr %t4545
  %t4546 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4537, ptr %overflow)
  %t4547 = call i64 @rt_vector_length(i64 %a2)
  %t4548 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4548)
  %t4549 = and i64 %t4548, -8
  %t4550 = inttoptr i64 %t4549 to ptr
  %t4551 = load i64, ptr %t4550
  %t4552 = inttoptr i64 %t4551 to ptr
  %t4553 = call fastcc i64%t4552(i64 %t4548, i64 1, i64 %t4546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4554 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4554)
  %t4555 = and i64 %t4554, -8
  %t4556 = inttoptr i64 %t4555 to ptr
  %t4557 = load i64, ptr %t4556
  %t4558 = inttoptr i64 %t4557 to ptr
  %t4559 = call fastcc i64%t4558(i64 %t4554, i64 2, i64 %t4546, i64 %t4547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4560 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4561 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4561)
  %t4562 = and i64 %t4561, -8
  %t4563 = inttoptr i64 %t4562 to ptr
  %t4564 = load i64, ptr %t4563
  %t4565 = inttoptr i64 %t4564 to ptr
  %t4566 = call fastcc i64%t4565(i64 %t4561, i64 4, i64 %t4560, i64 %t4553, i64 %t4559, i64 %t4547, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4567 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4568 = or i64 %t4559, %t4553
  %t4569 = and i64 %t4568, 7
  %t4570 = icmp eq i64 %t4569, 0
  br i1 %t4570, label %fixfast1012, label %fixslow1013
fixfast1012:
  %t4571 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4559, i64 %t4553)
  %t4572 = extractvalue {i64, i1} %t4571, 0
  %t4573 = extractvalue {i64, i1} %t4571, 1
  br i1 %t4573, label %fixslow1013, label %fixmerge1014
fixslow1013:
  %t4574 = call i64 @rt_sub(i64 %t4559, i64 %t4553)
  br label %fixmerge1014
fixmerge1014:
  %t4575 = phi i64 [ %t4572, %fixfast1012 ], [ %t4574, %fixslow1013 ]
  %t4576 = or i64 %a1, %t4575
  %t4577 = and i64 %t4576, 7
  %t4578 = icmp eq i64 %t4577, 0
  br i1 %t4578, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t4579 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4575)
  %t4580 = extractvalue {i64, i1} %t4579, 0
  %t4581 = extractvalue {i64, i1} %t4579, 1
  br i1 %t4581, label %fixslow1016, label %fixmerge1017
fixslow1016:
  %t4582 = call i64 @rt_add(i64 %a1, i64 %t4575)
  br label %fixmerge1017
fixmerge1017:
  %t4583 = phi i64 [ %t4580, %fixfast1015 ], [ %t4582, %fixslow1016 ]
  %t4584 = call i64 @rt_vector_length(i64 %a0)
  %t4585 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4585)
  %t4586 = and i64 %t4585, -8
  %t4587 = inttoptr i64 %t4586 to ptr
  %t4588 = load i64, ptr %t4587
  %t4589 = inttoptr i64 %t4588 to ptr
  %t4590 = call fastcc i64%t4589(i64 %t4585, i64 4, i64 %t4567, i64 %a1, i64 %t4583, i64 %t4584, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4591 = or i64 %t4553, %a1
  %t4592 = and i64 %t4591, 7
  %t4593 = icmp eq i64 %t4592, 0
  br i1 %t4593, label %fixfast1018, label %fixslow1019
fixfast1018:
  %t4594 = icmp slt i64 %t4553, %a1
  %t4595 = select i1 %t4594, i64 257, i64 1
  br label %fixmerge1020
fixslow1019:
  %t4596 = call i64 @rt_lt(i64 %t4553, i64 %a1)
  br label %fixmerge1020
fixmerge1020:
  %t4597 = phi i64 [ %t4595, %fixfast1018 ], [ %t4596, %fixslow1019 ]
  %t4598 = icmp ne i64 %t4597, 1
  br i1 %t4598, label %then1021, label %else1022
then1021:
  %t4599 = call ptr @rt_alloc_words(i64 6)
  %t4600 = ptrtoint ptr %t4599 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4599
  %t4601 = or i64 %t4600, 4
  %t4602 = getelementptr i64, ptr %t4599, i64 1
  store i64 %a0, ptr %t4602
  %t4603 = getelementptr i64, ptr %t4599, i64 2
  store i64 %a1, ptr %t4603
  %t4604 = getelementptr i64, ptr %t4599, i64 3
  store i64 %a2, ptr %t4604
  %t4605 = getelementptr i64, ptr %t4599, i64 4
  store i64 %t4553, ptr %t4605
  %t4606 = getelementptr i64, ptr %t4599, i64 5
  store i64 %t4601, ptr %t4606
  %t4607 = or i64 %t4559, %t4553
  %t4608 = and i64 %t4607, 7
  %t4609 = icmp eq i64 %t4608, 0
  br i1 %t4609, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t4610 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4559, i64 %t4553)
  %t4611 = extractvalue {i64, i1} %t4610, 0
  %t4612 = extractvalue {i64, i1} %t4610, 1
  br i1 %t4612, label %fixslow1024, label %fixmerge1025
fixslow1024:
  %t4613 = call i64 @rt_sub(i64 %t4559, i64 %t4553)
  br label %fixmerge1025
fixmerge1025:
  %t4614 = phi i64 [ %t4611, %fixfast1023 ], [ %t4613, %fixslow1024 ]
  %t4615 = or i64 %t4614, 8
  %t4616 = and i64 %t4615, 7
  %t4617 = icmp eq i64 %t4616, 0
  br i1 %t4617, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t4618 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4614, i64 8)
  %t4619 = extractvalue {i64, i1} %t4618, 0
  %t4620 = extractvalue {i64, i1} %t4618, 1
  br i1 %t4620, label %fixslow1027, label %fixmerge1028
fixslow1027:
  %t4621 = call i64 @rt_sub(i64 %t4614, i64 8)
  br label %fixmerge1028
fixmerge1028:
  %t4622 = phi i64 [ %t4619, %fixfast1026 ], [ %t4621, %fixslow1027 ]
  %t4623 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4601, i64 1, i64 %t4622, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4623
else1022:
  %t4624 = call ptr @rt_alloc_words(i64 7)
  %t4625 = ptrtoint ptr %t4624 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_944" to i64), ptr %t4624
  %t4626 = or i64 %t4625, 4
  %t4627 = getelementptr i64, ptr %t4624, i64 1
  store i64 %t4559, ptr %t4627
  %t4628 = getelementptr i64, ptr %t4624, i64 2
  store i64 %t4553, ptr %t4628
  %t4629 = getelementptr i64, ptr %t4624, i64 3
  store i64 %a0, ptr %t4629
  %t4630 = getelementptr i64, ptr %t4624, i64 4
  store i64 %a1, ptr %t4630
  %t4631 = getelementptr i64, ptr %t4624, i64 5
  store i64 %a2, ptr %t4631
  %t4632 = getelementptr i64, ptr %t4624, i64 6
  store i64 %t4626, ptr %t4632
  %t4633 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %t4626, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4633
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4634 = call i64 @rt_vector_length(i64 %a2)
  %t4635 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4635)
  %t4636 = and i64 %t4635, -8
  %t4637 = inttoptr i64 %t4636 to ptr
  %t4638 = load i64, ptr %t4637
  %t4639 = inttoptr i64 %t4638 to ptr
  %t4640 = call fastcc i64%t4639(i64 %t4635, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4641 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4641)
  %t4642 = and i64 %t4641, -8
  %t4643 = inttoptr i64 %t4642 to ptr
  %t4644 = load i64, ptr %t4643
  %t4645 = inttoptr i64 %t4644 to ptr
  %t4646 = call fastcc i64%t4645(i64 %t4641, i64 2, i64 2, i64 %t4634, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4647 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4648 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4648)
  %t4649 = and i64 %t4648, -8
  %t4650 = inttoptr i64 %t4649 to ptr
  %t4651 = load i64, ptr %t4650
  %t4652 = inttoptr i64 %t4651 to ptr
  %t4653 = call fastcc i64%t4652(i64 %t4648, i64 4, i64 %t4647, i64 %t4640, i64 %t4646, i64 %t4634, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4654 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4655 = or i64 %t4646, %t4640
  %t4656 = and i64 %t4655, 7
  %t4657 = icmp eq i64 %t4656, 0
  br i1 %t4657, label %fixfast1029, label %fixslow1030
fixfast1029:
  %t4658 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4646, i64 %t4640)
  %t4659 = extractvalue {i64, i1} %t4658, 0
  %t4660 = extractvalue {i64, i1} %t4658, 1
  br i1 %t4660, label %fixslow1030, label %fixmerge1031
fixslow1030:
  %t4661 = call i64 @rt_sub(i64 %t4646, i64 %t4640)
  br label %fixmerge1031
fixmerge1031:
  %t4662 = phi i64 [ %t4659, %fixfast1029 ], [ %t4661, %fixslow1030 ]
  %t4663 = or i64 %a1, %t4662
  %t4664 = and i64 %t4663, 7
  %t4665 = icmp eq i64 %t4664, 0
  br i1 %t4665, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t4666 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4662)
  %t4667 = extractvalue {i64, i1} %t4666, 0
  %t4668 = extractvalue {i64, i1} %t4666, 1
  br i1 %t4668, label %fixslow1033, label %fixmerge1034
fixslow1033:
  %t4669 = call i64 @rt_add(i64 %a1, i64 %t4662)
  br label %fixmerge1034
fixmerge1034:
  %t4670 = phi i64 [ %t4667, %fixfast1032 ], [ %t4669, %fixslow1033 ]
  %t4671 = call i64 @rt_vector_length(i64 %a0)
  %t4672 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4672)
  %t4673 = and i64 %t4672, -8
  %t4674 = inttoptr i64 %t4673 to ptr
  %t4675 = load i64, ptr %t4674
  %t4676 = inttoptr i64 %t4675 to ptr
  %t4677 = call fastcc i64%t4676(i64 %t4672, i64 4, i64 %t4654, i64 %a1, i64 %t4670, i64 %t4671, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4678 = or i64 %t4640, %a1
  %t4679 = and i64 %t4678, 7
  %t4680 = icmp eq i64 %t4679, 0
  br i1 %t4680, label %fixfast1035, label %fixslow1036
fixfast1035:
  %t4681 = icmp slt i64 %t4640, %a1
  %t4682 = select i1 %t4681, i64 257, i64 1
  br label %fixmerge1037
fixslow1036:
  %t4683 = call i64 @rt_lt(i64 %t4640, i64 %a1)
  br label %fixmerge1037
fixmerge1037:
  %t4684 = phi i64 [ %t4682, %fixfast1035 ], [ %t4683, %fixslow1036 ]
  %t4685 = icmp ne i64 %t4684, 1
  br i1 %t4685, label %then1038, label %else1039
then1038:
  %t4686 = call ptr @rt_alloc_words(i64 6)
  %t4687 = ptrtoint ptr %t4686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4686
  %t4688 = or i64 %t4687, 4
  %t4689 = getelementptr i64, ptr %t4686, i64 1
  store i64 %a0, ptr %t4689
  %t4690 = getelementptr i64, ptr %t4686, i64 2
  store i64 %a1, ptr %t4690
  %t4691 = getelementptr i64, ptr %t4686, i64 3
  store i64 %a2, ptr %t4691
  %t4692 = getelementptr i64, ptr %t4686, i64 4
  store i64 %t4640, ptr %t4692
  %t4693 = getelementptr i64, ptr %t4686, i64 5
  store i64 %t4688, ptr %t4693
  %t4694 = or i64 %t4646, %t4640
  %t4695 = and i64 %t4694, 7
  %t4696 = icmp eq i64 %t4695, 0
  br i1 %t4696, label %fixfast1040, label %fixslow1041
fixfast1040:
  %t4697 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4646, i64 %t4640)
  %t4698 = extractvalue {i64, i1} %t4697, 0
  %t4699 = extractvalue {i64, i1} %t4697, 1
  br i1 %t4699, label %fixslow1041, label %fixmerge1042
fixslow1041:
  %t4700 = call i64 @rt_sub(i64 %t4646, i64 %t4640)
  br label %fixmerge1042
fixmerge1042:
  %t4701 = phi i64 [ %t4698, %fixfast1040 ], [ %t4700, %fixslow1041 ]
  %t4702 = or i64 %t4701, 8
  %t4703 = and i64 %t4702, 7
  %t4704 = icmp eq i64 %t4703, 0
  br i1 %t4704, label %fixfast1043, label %fixslow1044
fixfast1043:
  %t4705 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4701, i64 8)
  %t4706 = extractvalue {i64, i1} %t4705, 0
  %t4707 = extractvalue {i64, i1} %t4705, 1
  br i1 %t4707, label %fixslow1044, label %fixmerge1045
fixslow1044:
  %t4708 = call i64 @rt_sub(i64 %t4701, i64 8)
  br label %fixmerge1045
fixmerge1045:
  %t4709 = phi i64 [ %t4706, %fixfast1043 ], [ %t4708, %fixslow1044 ]
  %t4710 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4688, i64 1, i64 %t4709, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4710
else1039:
  %t4711 = call ptr @rt_alloc_words(i64 7)
  %t4712 = ptrtoint ptr %t4711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_944" to i64), ptr %t4711
  %t4713 = or i64 %t4712, 4
  %t4714 = getelementptr i64, ptr %t4711, i64 1
  store i64 %t4646, ptr %t4714
  %t4715 = getelementptr i64, ptr %t4711, i64 2
  store i64 %t4640, ptr %t4715
  %t4716 = getelementptr i64, ptr %t4711, i64 3
  store i64 %a0, ptr %t4716
  %t4717 = getelementptr i64, ptr %t4711, i64 4
  store i64 %a1, ptr %t4717
  %t4718 = getelementptr i64, ptr %t4711, i64 5
  store i64 %a2, ptr %t4718
  %t4719 = getelementptr i64, ptr %t4711, i64 6
  store i64 %t4713, ptr %t4719
  %t4720 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %t4713, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4720
}

define fastcc i64 @"scheme.base:code_963"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4725 = icmp eq i64 %argc, 1
  br i1 %t4725, label %argok1047, label %arityerr1046
arityerr1046:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1047:
  %t4726 = and i64 %self, -8
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = getelementptr i64, ptr %t4727, i64 1
  %t4729 = load i64, ptr %t4728
  %t4730 = or i64 %a0, %t4729
  %t4731 = and i64 %t4730, 7
  %t4732 = icmp eq i64 %t4731, 0
  br i1 %t4732, label %fixfast1048, label %fixslow1049
fixfast1048:
  %t4733 = icmp eq i64 %a0, %t4729
  %t4734 = select i1 %t4733, i64 257, i64 1
  br label %fixmerge1050
fixslow1049:
  %t4735 = call i64 @rt_num_eq(i64 %a0, i64 %t4729)
  br label %fixmerge1050
fixmerge1050:
  %t4736 = phi i64 [ %t4734, %fixfast1048 ], [ %t4735, %fixslow1049 ]
  %t4737 = icmp ne i64 %t4736, 1
  br i1 %t4737, label %then1051, label %else1052
then1051:
  %t4738 = and i64 %self, -8
  %t4739 = inttoptr i64 %t4738 to ptr
  %t4740 = getelementptr i64, ptr %t4739, i64 2
  %t4741 = load i64, ptr %t4740
  ret i64 %t4741
else1052:
  %t4742 = and i64 %self, -8
  %t4743 = inttoptr i64 %t4742 to ptr
  %t4744 = getelementptr i64, ptr %t4743, i64 2
  %t4745 = load i64, ptr %t4744
  %t4746 = and i64 %self, -8
  %t4747 = inttoptr i64 %t4746 to ptr
  %t4748 = getelementptr i64, ptr %t4747, i64 4
  %t4749 = load i64, ptr %t4748
  %t4750 = call i64 @rt_vector_ref(i64 %t4749, i64 %a0)
  %t4751 = and i64 %self, -8
  %t4752 = inttoptr i64 %t4751 to ptr
  %t4753 = getelementptr i64, ptr %t4752, i64 3
  %t4754 = load i64, ptr %t4753
  call void @rt_check_callable(i64 %t4754)
  %t4755 = and i64 %t4754, -8
  %t4756 = inttoptr i64 %t4755 to ptr
  %t4757 = load i64, ptr %t4756
  %t4758 = inttoptr i64 %t4757 to ptr
  %t4759 = call fastcc i64%t4758(i64 %t4754, i64 1, i64 %t4750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4760 = call i64 @rt_vector_set(i64 %t4745, i64 %a0, i64 %t4759)
  %t4761 = or i64 %a0, 8
  %t4762 = and i64 %t4761, 7
  %t4763 = icmp eq i64 %t4762, 0
  br i1 %t4763, label %fixfast1053, label %fixslow1054
fixfast1053:
  %t4764 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4765 = extractvalue {i64, i1} %t4764, 0
  %t4766 = extractvalue {i64, i1} %t4764, 1
  br i1 %t4766, label %fixslow1054, label %fixmerge1055
fixslow1054:
  %t4767 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1055
fixmerge1055:
  %t4768 = phi i64 [ %t4765, %fixfast1053 ], [ %t4767, %fixslow1054 ]
  %t4769 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %self, i64 1, i64 %t4768, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4769
}

define fastcc i64 @"scheme.base:code_965"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4770 = icmp eq i64 %argc, 1
  br i1 %t4770, label %argok1057, label %arityerr1056
arityerr1056:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1057:
  %t4771 = and i64 %self, -8
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = getelementptr i64, ptr %t4772, i64 1
  %t4774 = load i64, ptr %t4773
  %t4775 = or i64 %a0, %t4774
  %t4776 = and i64 %t4775, 7
  %t4777 = icmp eq i64 %t4776, 0
  br i1 %t4777, label %fixfast1058, label %fixslow1059
fixfast1058:
  %t4778 = icmp eq i64 %a0, %t4774
  %t4779 = select i1 %t4778, i64 257, i64 1
  br label %fixmerge1060
fixslow1059:
  %t4780 = call i64 @rt_num_eq(i64 %a0, i64 %t4774)
  br label %fixmerge1060
fixmerge1060:
  %t4781 = phi i64 [ %t4779, %fixfast1058 ], [ %t4780, %fixslow1059 ]
  %t4782 = icmp ne i64 %t4781, 1
  br i1 %t4782, label %then1061, label %else1062
then1061:
  %t4783 = and i64 %self, -8
  %t4784 = inttoptr i64 %t4783 to ptr
  %t4785 = getelementptr i64, ptr %t4784, i64 2
  %t4786 = load i64, ptr %t4785
  ret i64 %t4786
else1062:
  %t4787 = and i64 %self, -8
  %t4788 = inttoptr i64 %t4787 to ptr
  %t4789 = getelementptr i64, ptr %t4788, i64 2
  %t4790 = load i64, ptr %t4789
  %t4791 = and i64 %self, -8
  %t4792 = inttoptr i64 %t4791 to ptr
  %t4793 = getelementptr i64, ptr %t4792, i64 4
  %t4794 = load i64, ptr %t4793
  %t4795 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4795)
  %t4796 = and i64 %t4795, -8
  %t4797 = inttoptr i64 %t4796 to ptr
  %t4798 = load i64, ptr %t4797
  %t4799 = inttoptr i64 %t4798 to ptr
  %t4800 = call fastcc i64%t4799(i64 %t4795, i64 2, i64 %t4794, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4801 = and i64 %self, -8
  %t4802 = inttoptr i64 %t4801 to ptr
  %t4803 = getelementptr i64, ptr %t4802, i64 3
  %t4804 = load i64, ptr %t4803
  call void @rt_check_callable(i64 %t4804)
  %t4805 = and i64 %t4804, -8
  %t4806 = inttoptr i64 %t4805 to ptr
  %t4807 = load i64, ptr %t4806
  %t4808 = inttoptr i64 %t4807 to ptr
  %t4809 = call i64 @rt_list_length(i64 %t4800)
  %t4810 = add i64 0, %t4809
  %t4811 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4800, i64 8)
  %t4823 = getelementptr i64, ptr %t4811, i64 0
  %t4815 = load i64, ptr %t4823
  %t4824 = getelementptr i64, ptr %t4811, i64 1
  %t4816 = load i64, ptr %t4824
  %t4825 = getelementptr i64, ptr %t4811, i64 2
  %t4817 = load i64, ptr %t4825
  %t4826 = getelementptr i64, ptr %t4811, i64 3
  %t4818 = load i64, ptr %t4826
  %t4827 = getelementptr i64, ptr %t4811, i64 4
  %t4819 = load i64, ptr %t4827
  %t4828 = getelementptr i64, ptr %t4811, i64 5
  %t4820 = load i64, ptr %t4828
  %t4829 = getelementptr i64, ptr %t4811, i64 6
  %t4821 = load i64, ptr %t4829
  %t4830 = getelementptr i64, ptr %t4811, i64 7
  %t4822 = load i64, ptr %t4830
  %t4812 = icmp sgt i64 %t4810, 8
  %t4813 = getelementptr i64, ptr %t4811, i64 8
  %t4814 = select i1 %t4812, ptr %t4813, ptr null
  %t4831 = call fastcc i64%t4808(i64 %t4804, i64 %t4810, i64 %t4815, i64 %t4816, i64 %t4817, i64 %t4818, i64 %t4819, i64 %t4820, i64 %t4821, i64 %t4822, ptr %t4814)
  %t4832 = call i64 @rt_vector_set(i64 %t4790, i64 %a0, i64 %t4831)
  %t4833 = or i64 %a0, 8
  %t4834 = and i64 %t4833, 7
  %t4835 = icmp eq i64 %t4834, 0
  br i1 %t4835, label %fixfast1063, label %fixslow1064
fixfast1063:
  %t4836 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4837 = extractvalue {i64, i1} %t4836, 0
  %t4838 = extractvalue {i64, i1} %t4836, 1
  br i1 %t4838, label %fixslow1064, label %fixmerge1065
fixslow1064:
  %t4839 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1065
fixmerge1065:
  %t4840 = phi i64 [ %t4837, %fixfast1063 ], [ %t4839, %fixslow1064 ]
  %t4841 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %self, i64 1, i64 %t4840, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4841
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4842 = icmp sge i64 %argc, 2
  br i1 %t4842, label %argok1067, label %arityerr1066
arityerr1066:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1067:
  %t4843 = call ptr @rt_alloc_words(i64 8)
  %t4844 = getelementptr i64, ptr %t4843, i64 0
  store i64 %a0, ptr %t4844
  %t4845 = getelementptr i64, ptr %t4843, i64 1
  store i64 %a1, ptr %t4845
  %t4846 = getelementptr i64, ptr %t4843, i64 2
  store i64 %a2, ptr %t4846
  %t4847 = getelementptr i64, ptr %t4843, i64 3
  store i64 %a3, ptr %t4847
  %t4848 = getelementptr i64, ptr %t4843, i64 4
  store i64 %a4, ptr %t4848
  %t4849 = getelementptr i64, ptr %t4843, i64 5
  store i64 %a5, ptr %t4849
  %t4850 = getelementptr i64, ptr %t4843, i64 6
  store i64 %a6, ptr %t4850
  %t4851 = getelementptr i64, ptr %t4843, i64 7
  store i64 %a7, ptr %t4851
  %t4852 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4843, ptr %overflow)
  %t4853 = call i64 @rt_null_p(i64 %t4852)
  %t4854 = icmp ne i64 %t4853, 1
  br i1 %t4854, label %then1068, label %else1069
then1068:
  %t4855 = call i64 @rt_vector_length(i64 %a1)
  %t4856 = call i64 @rt_make_vector(i64 %t4855, i64 0)
  %t4857 = call ptr @rt_alloc_words(i64 6)
  %t4858 = ptrtoint ptr %t4857 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4857
  %t4859 = or i64 %t4858, 4
  %t4860 = getelementptr i64, ptr %t4857, i64 1
  store i64 %t4855, ptr %t4860
  %t4861 = getelementptr i64, ptr %t4857, i64 2
  store i64 %t4856, ptr %t4861
  %t4862 = getelementptr i64, ptr %t4857, i64 3
  store i64 %a0, ptr %t4862
  %t4863 = getelementptr i64, ptr %t4857, i64 4
  store i64 %a1, ptr %t4863
  %t4864 = getelementptr i64, ptr %t4857, i64 5
  store i64 %t4859, ptr %t4864
  %t4865 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4859, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4865
else1069:
  %t4866 = call i64 @rt_cons(i64 %a1, i64 %t4852)
  %t4867 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4867)
  %t4868 = and i64 %t4867, -8
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = load i64, ptr %t4869
  %t4871 = inttoptr i64 %t4870 to ptr
  %t4872 = call fastcc i64%t4871(i64 %t4867, i64 1, i64 %t4866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4873 = call i64 @rt_make_vector(i64 %t4872, i64 0)
  %t4874 = call ptr @rt_alloc_words(i64 6)
  %t4875 = ptrtoint ptr %t4874 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_965" to i64), ptr %t4874
  %t4876 = or i64 %t4875, 4
  %t4877 = getelementptr i64, ptr %t4874, i64 1
  store i64 %t4872, ptr %t4877
  %t4878 = getelementptr i64, ptr %t4874, i64 2
  store i64 %t4873, ptr %t4878
  %t4879 = getelementptr i64, ptr %t4874, i64 3
  store i64 %a0, ptr %t4879
  %t4880 = getelementptr i64, ptr %t4874, i64 4
  store i64 %t4866, ptr %t4880
  %t4881 = getelementptr i64, ptr %t4874, i64 5
  store i64 %t4876, ptr %t4881
  %t4882 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %t4876, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4882
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4883 = call i64 @rt_null_p(i64 2)
  %t4884 = icmp ne i64 %t4883, 1
  br i1 %t4884, label %then1070, label %else1071
then1070:
  %t4885 = call i64 @rt_vector_length(i64 %a1)
  %t4886 = call i64 @rt_make_vector(i64 %t4885, i64 0)
  %t4887 = call ptr @rt_alloc_words(i64 6)
  %t4888 = ptrtoint ptr %t4887 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4887
  %t4889 = or i64 %t4888, 4
  %t4890 = getelementptr i64, ptr %t4887, i64 1
  store i64 %t4885, ptr %t4890
  %t4891 = getelementptr i64, ptr %t4887, i64 2
  store i64 %t4886, ptr %t4891
  %t4892 = getelementptr i64, ptr %t4887, i64 3
  store i64 %a0, ptr %t4892
  %t4893 = getelementptr i64, ptr %t4887, i64 4
  store i64 %a1, ptr %t4893
  %t4894 = getelementptr i64, ptr %t4887, i64 5
  store i64 %t4889, ptr %t4894
  %t4895 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4889, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4895
else1071:
  %t4896 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4897 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4897)
  %t4898 = and i64 %t4897, -8
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = load i64, ptr %t4899
  %t4901 = inttoptr i64 %t4900 to ptr
  %t4902 = call fastcc i64%t4901(i64 %t4897, i64 1, i64 %t4896, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4903 = call i64 @rt_make_vector(i64 %t4902, i64 0)
  %t4904 = call ptr @rt_alloc_words(i64 6)
  %t4905 = ptrtoint ptr %t4904 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_965" to i64), ptr %t4904
  %t4906 = or i64 %t4905, 4
  %t4907 = getelementptr i64, ptr %t4904, i64 1
  store i64 %t4902, ptr %t4907
  %t4908 = getelementptr i64, ptr %t4904, i64 2
  store i64 %t4903, ptr %t4908
  %t4909 = getelementptr i64, ptr %t4904, i64 3
  store i64 %a0, ptr %t4909
  %t4910 = getelementptr i64, ptr %t4904, i64 4
  store i64 %t4896, ptr %t4910
  %t4911 = getelementptr i64, ptr %t4904, i64 5
  store i64 %t4906, ptr %t4911
  %t4912 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %t4906, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4912
}

define fastcc i64 @"scheme.base:code_982"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4917 = icmp eq i64 %argc, 1
  br i1 %t4917, label %argok1073, label %arityerr1072
arityerr1072:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1073:
  %t4918 = and i64 %self, -8
  %t4919 = inttoptr i64 %t4918 to ptr
  %t4920 = getelementptr i64, ptr %t4919, i64 1
  %t4921 = load i64, ptr %t4920
  %t4922 = or i64 %a0, %t4921
  %t4923 = and i64 %t4922, 7
  %t4924 = icmp eq i64 %t4923, 0
  br i1 %t4924, label %fixfast1074, label %fixslow1075
fixfast1074:
  %t4925 = icmp eq i64 %a0, %t4921
  %t4926 = select i1 %t4925, i64 257, i64 1
  br label %fixmerge1076
fixslow1075:
  %t4927 = call i64 @rt_num_eq(i64 %a0, i64 %t4921)
  br label %fixmerge1076
fixmerge1076:
  %t4928 = phi i64 [ %t4926, %fixfast1074 ], [ %t4927, %fixslow1075 ]
  %t4929 = icmp ne i64 %t4928, 1
  br i1 %t4929, label %then1077, label %else1078
then1077:
  %t4930 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4930)
  %t4931 = and i64 %t4930, -8
  %t4932 = inttoptr i64 %t4931 to ptr
  %t4933 = load i64, ptr %t4932
  %t4934 = inttoptr i64 %t4933 to ptr
  %t4935 = musttail call fastcc i64 %t4934(i64 %t4930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4935
else1078:
  %t4936 = and i64 %self, -8
  %t4937 = inttoptr i64 %t4936 to ptr
  %t4938 = getelementptr i64, ptr %t4937, i64 3
  %t4939 = load i64, ptr %t4938
  %t4940 = call i64 @rt_vector_ref(i64 %t4939, i64 %a0)
  %t4941 = and i64 %self, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = getelementptr i64, ptr %t4942, i64 2
  %t4944 = load i64, ptr %t4943
  call void @rt_check_callable(i64 %t4944)
  %t4945 = and i64 %t4944, -8
  %t4946 = inttoptr i64 %t4945 to ptr
  %t4947 = load i64, ptr %t4946
  %t4948 = inttoptr i64 %t4947 to ptr
  %t4949 = call fastcc i64%t4948(i64 %t4944, i64 1, i64 %t4940, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4950 = or i64 %a0, 8
  %t4951 = and i64 %t4950, 7
  %t4952 = icmp eq i64 %t4951, 0
  br i1 %t4952, label %fixfast1079, label %fixslow1080
fixfast1079:
  %t4953 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4954 = extractvalue {i64, i1} %t4953, 0
  %t4955 = extractvalue {i64, i1} %t4953, 1
  br i1 %t4955, label %fixslow1080, label %fixmerge1081
fixslow1080:
  %t4956 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1081
fixmerge1081:
  %t4957 = phi i64 [ %t4954, %fixfast1079 ], [ %t4956, %fixslow1080 ]
  %t4958 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %self, i64 1, i64 %t4957, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4958
}

define fastcc i64 @"scheme.base:code_984"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4959 = icmp eq i64 %argc, 1
  br i1 %t4959, label %argok1083, label %arityerr1082
arityerr1082:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1083:
  %t4960 = and i64 %self, -8
  %t4961 = inttoptr i64 %t4960 to ptr
  %t4962 = getelementptr i64, ptr %t4961, i64 1
  %t4963 = load i64, ptr %t4962
  %t4964 = or i64 %a0, %t4963
  %t4965 = and i64 %t4964, 7
  %t4966 = icmp eq i64 %t4965, 0
  br i1 %t4966, label %fixfast1084, label %fixslow1085
fixfast1084:
  %t4967 = icmp eq i64 %a0, %t4963
  %t4968 = select i1 %t4967, i64 257, i64 1
  br label %fixmerge1086
fixslow1085:
  %t4969 = call i64 @rt_num_eq(i64 %a0, i64 %t4963)
  br label %fixmerge1086
fixmerge1086:
  %t4970 = phi i64 [ %t4968, %fixfast1084 ], [ %t4969, %fixslow1085 ]
  %t4971 = icmp ne i64 %t4970, 1
  br i1 %t4971, label %then1087, label %else1088
then1087:
  %t4972 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4972)
  %t4973 = and i64 %t4972, -8
  %t4974 = inttoptr i64 %t4973 to ptr
  %t4975 = load i64, ptr %t4974
  %t4976 = inttoptr i64 %t4975 to ptr
  %t4977 = musttail call fastcc i64 %t4976(i64 %t4972, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4977
else1088:
  %t4978 = and i64 %self, -8
  %t4979 = inttoptr i64 %t4978 to ptr
  %t4980 = getelementptr i64, ptr %t4979, i64 3
  %t4981 = load i64, ptr %t4980
  %t4982 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4982)
  %t4983 = and i64 %t4982, -8
  %t4984 = inttoptr i64 %t4983 to ptr
  %t4985 = load i64, ptr %t4984
  %t4986 = inttoptr i64 %t4985 to ptr
  %t4987 = call fastcc i64%t4986(i64 %t4982, i64 2, i64 %t4981, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4988 = and i64 %self, -8
  %t4989 = inttoptr i64 %t4988 to ptr
  %t4990 = getelementptr i64, ptr %t4989, i64 2
  %t4991 = load i64, ptr %t4990
  call void @rt_check_callable(i64 %t4991)
  %t4992 = and i64 %t4991, -8
  %t4993 = inttoptr i64 %t4992 to ptr
  %t4994 = load i64, ptr %t4993
  %t4995 = inttoptr i64 %t4994 to ptr
  %t4996 = call i64 @rt_list_length(i64 %t4987)
  %t4997 = add i64 0, %t4996
  %t4998 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4987, i64 8)
  %t5010 = getelementptr i64, ptr %t4998, i64 0
  %t5002 = load i64, ptr %t5010
  %t5011 = getelementptr i64, ptr %t4998, i64 1
  %t5003 = load i64, ptr %t5011
  %t5012 = getelementptr i64, ptr %t4998, i64 2
  %t5004 = load i64, ptr %t5012
  %t5013 = getelementptr i64, ptr %t4998, i64 3
  %t5005 = load i64, ptr %t5013
  %t5014 = getelementptr i64, ptr %t4998, i64 4
  %t5006 = load i64, ptr %t5014
  %t5015 = getelementptr i64, ptr %t4998, i64 5
  %t5007 = load i64, ptr %t5015
  %t5016 = getelementptr i64, ptr %t4998, i64 6
  %t5008 = load i64, ptr %t5016
  %t5017 = getelementptr i64, ptr %t4998, i64 7
  %t5009 = load i64, ptr %t5017
  %t4999 = icmp sgt i64 %t4997, 8
  %t5000 = getelementptr i64, ptr %t4998, i64 8
  %t5001 = select i1 %t4999, ptr %t5000, ptr null
  %t5018 = call fastcc i64%t4995(i64 %t4991, i64 %t4997, i64 %t5002, i64 %t5003, i64 %t5004, i64 %t5005, i64 %t5006, i64 %t5007, i64 %t5008, i64 %t5009, ptr %t5001)
  %t5019 = or i64 %a0, 8
  %t5020 = and i64 %t5019, 7
  %t5021 = icmp eq i64 %t5020, 0
  br i1 %t5021, label %fixfast1089, label %fixslow1090
fixfast1089:
  %t5022 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5023 = extractvalue {i64, i1} %t5022, 0
  %t5024 = extractvalue {i64, i1} %t5022, 1
  br i1 %t5024, label %fixslow1090, label %fixmerge1091
fixslow1090:
  %t5025 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1091
fixmerge1091:
  %t5026 = phi i64 [ %t5023, %fixfast1089 ], [ %t5025, %fixslow1090 ]
  %t5027 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %self, i64 1, i64 %t5026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5027
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5028 = icmp sge i64 %argc, 2
  br i1 %t5028, label %argok1093, label %arityerr1092
arityerr1092:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1093:
  %t5029 = call ptr @rt_alloc_words(i64 8)
  %t5030 = getelementptr i64, ptr %t5029, i64 0
  store i64 %a0, ptr %t5030
  %t5031 = getelementptr i64, ptr %t5029, i64 1
  store i64 %a1, ptr %t5031
  %t5032 = getelementptr i64, ptr %t5029, i64 2
  store i64 %a2, ptr %t5032
  %t5033 = getelementptr i64, ptr %t5029, i64 3
  store i64 %a3, ptr %t5033
  %t5034 = getelementptr i64, ptr %t5029, i64 4
  store i64 %a4, ptr %t5034
  %t5035 = getelementptr i64, ptr %t5029, i64 5
  store i64 %a5, ptr %t5035
  %t5036 = getelementptr i64, ptr %t5029, i64 6
  store i64 %a6, ptr %t5036
  %t5037 = getelementptr i64, ptr %t5029, i64 7
  store i64 %a7, ptr %t5037
  %t5038 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5029, ptr %overflow)
  %t5039 = call i64 @rt_null_p(i64 %t5038)
  %t5040 = icmp ne i64 %t5039, 1
  br i1 %t5040, label %then1094, label %else1095
then1094:
  %t5041 = call i64 @rt_vector_length(i64 %a1)
  %t5042 = call ptr @rt_alloc_words(i64 5)
  %t5043 = ptrtoint ptr %t5042 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t5042
  %t5044 = or i64 %t5043, 4
  %t5045 = getelementptr i64, ptr %t5042, i64 1
  store i64 %t5041, ptr %t5045
  %t5046 = getelementptr i64, ptr %t5042, i64 2
  store i64 %a0, ptr %t5046
  %t5047 = getelementptr i64, ptr %t5042, i64 3
  store i64 %a1, ptr %t5047
  %t5048 = getelementptr i64, ptr %t5042, i64 4
  store i64 %t5044, ptr %t5048
  %t5049 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t5044, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5049
else1095:
  %t5050 = call i64 @rt_cons(i64 %a1, i64 %t5038)
  %t5051 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5051)
  %t5052 = and i64 %t5051, -8
  %t5053 = inttoptr i64 %t5052 to ptr
  %t5054 = load i64, ptr %t5053
  %t5055 = inttoptr i64 %t5054 to ptr
  %t5056 = call fastcc i64%t5055(i64 %t5051, i64 1, i64 %t5050, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5057 = call ptr @rt_alloc_words(i64 5)
  %t5058 = ptrtoint ptr %t5057 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_984" to i64), ptr %t5057
  %t5059 = or i64 %t5058, 4
  %t5060 = getelementptr i64, ptr %t5057, i64 1
  store i64 %t5056, ptr %t5060
  %t5061 = getelementptr i64, ptr %t5057, i64 2
  store i64 %a0, ptr %t5061
  %t5062 = getelementptr i64, ptr %t5057, i64 3
  store i64 %t5050, ptr %t5062
  %t5063 = getelementptr i64, ptr %t5057, i64 4
  store i64 %t5059, ptr %t5063
  %t5064 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %t5059, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5064
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5065 = call i64 @rt_null_p(i64 2)
  %t5066 = icmp ne i64 %t5065, 1
  br i1 %t5066, label %then1096, label %else1097
then1096:
  %t5067 = call i64 @rt_vector_length(i64 %a1)
  %t5068 = call ptr @rt_alloc_words(i64 5)
  %t5069 = ptrtoint ptr %t5068 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t5068
  %t5070 = or i64 %t5069, 4
  %t5071 = getelementptr i64, ptr %t5068, i64 1
  store i64 %t5067, ptr %t5071
  %t5072 = getelementptr i64, ptr %t5068, i64 2
  store i64 %a0, ptr %t5072
  %t5073 = getelementptr i64, ptr %t5068, i64 3
  store i64 %a1, ptr %t5073
  %t5074 = getelementptr i64, ptr %t5068, i64 4
  store i64 %t5070, ptr %t5074
  %t5075 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t5070, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5075
else1097:
  %t5076 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5077 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5077)
  %t5078 = and i64 %t5077, -8
  %t5079 = inttoptr i64 %t5078 to ptr
  %t5080 = load i64, ptr %t5079
  %t5081 = inttoptr i64 %t5080 to ptr
  %t5082 = call fastcc i64%t5081(i64 %t5077, i64 1, i64 %t5076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5083 = call ptr @rt_alloc_words(i64 5)
  %t5084 = ptrtoint ptr %t5083 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_984" to i64), ptr %t5083
  %t5085 = or i64 %t5084, 4
  %t5086 = getelementptr i64, ptr %t5083, i64 1
  store i64 %t5082, ptr %t5086
  %t5087 = getelementptr i64, ptr %t5083, i64 2
  store i64 %a0, ptr %t5087
  %t5088 = getelementptr i64, ptr %t5083, i64 3
  store i64 %t5076, ptr %t5088
  %t5089 = getelementptr i64, ptr %t5083, i64 4
  store i64 %t5085, ptr %t5089
  %t5090 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %t5085, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5090
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5095 = icmp eq i64 %argc, 1
  br i1 %t5095, label %argok1099, label %arityerr1098
arityerr1098:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1099:
  %t5096 = call i64 @rt_cdr(i64 %a0)
  %t5097 = call i64 @rt_null_p(i64 %t5096)
  %t5098 = icmp ne i64 %t5097, 1
  br i1 %t5098, label %then1100, label %else1101
then1100:
  %t5099 = call i64 @rt_car(i64 %a0)
  %t5100 = call i64 @rt_vector_length(i64 %t5099)
  ret i64 %t5100
else1101:
  %t5101 = call i64 @rt_car(i64 %a0)
  %t5102 = call i64 @rt_vector_length(i64 %t5101)
  %t5103 = call i64 @rt_cdr(i64 %a0)
  %t5104 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5104)
  %t5105 = and i64 %t5104, -8
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = load i64, ptr %t5106
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = call fastcc i64%t5108(i64 %t5104, i64 1, i64 %t5103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5110 = or i64 %t5102, %t5109
  %t5111 = and i64 %t5110, 7
  %t5112 = icmp eq i64 %t5111, 0
  br i1 %t5112, label %fixfast1102, label %fixslow1103
fixfast1102:
  %t5113 = icmp slt i64 %t5102, %t5109
  %t5114 = select i1 %t5113, i64 257, i64 1
  br label %fixmerge1104
fixslow1103:
  %t5115 = call i64 @rt_lt(i64 %t5102, i64 %t5109)
  br label %fixmerge1104
fixmerge1104:
  %t5116 = phi i64 [ %t5114, %fixfast1102 ], [ %t5115, %fixslow1103 ]
  %t5117 = icmp ne i64 %t5116, 1
  br i1 %t5117, label %then1105, label %else1106
then1105:
  ret i64 %t5102
else1106:
  ret i64 %t5109
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5122 = icmp eq i64 %argc, 2
  br i1 %t5122, label %argok1108, label %arityerr1107
arityerr1107:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1108:
  %t5123 = call i64 @rt_null_p(i64 %a0)
  %t5124 = icmp ne i64 %t5123, 1
  br i1 %t5124, label %then1109, label %else1110
then1109:
  ret i64 2
else1110:
  %t5125 = call i64 @rt_car(i64 %a0)
  %t5126 = call i64 @rt_vector_ref(i64 %t5125, i64 %a1)
  %t5127 = call i64 @rt_cdr(i64 %a0)
  %t5128 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5128)
  %t5129 = and i64 %t5128, -8
  %t5130 = inttoptr i64 %t5129 to ptr
  %t5131 = load i64, ptr %t5130
  %t5132 = inttoptr i64 %t5131 to ptr
  %t5133 = call fastcc i64%t5132(i64 %t5128, i64 2, i64 %t5127, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5134 = call i64 @rt_cons(i64 %t5126, i64 %t5133)
  ret i64 %t5134
}

define fastcc i64 @"scheme.base:code_1006"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5139 = icmp eq i64 %argc, 1
  br i1 %t5139, label %argok1112, label %arityerr1111
arityerr1111:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1112:
  %t5140 = and i64 %self, -8
  %t5141 = inttoptr i64 %t5140 to ptr
  %t5142 = getelementptr i64, ptr %t5141, i64 1
  %t5143 = load i64, ptr %t5142
  %t5144 = or i64 %a0, %t5143
  %t5145 = and i64 %t5144, 7
  %t5146 = icmp eq i64 %t5145, 0
  br i1 %t5146, label %fixfast1113, label %fixslow1114
fixfast1113:
  %t5147 = icmp eq i64 %a0, %t5143
  %t5148 = select i1 %t5147, i64 257, i64 1
  br label %fixmerge1115
fixslow1114:
  %t5149 = call i64 @rt_num_eq(i64 %a0, i64 %t5143)
  br label %fixmerge1115
fixmerge1115:
  %t5150 = phi i64 [ %t5148, %fixfast1113 ], [ %t5149, %fixslow1114 ]
  %t5151 = icmp ne i64 %t5150, 1
  br i1 %t5151, label %then1116, label %else1117
then1116:
  %t5152 = and i64 %self, -8
  %t5153 = inttoptr i64 %t5152 to ptr
  %t5154 = getelementptr i64, ptr %t5153, i64 2
  %t5155 = load i64, ptr %t5154
  ret i64 %t5155
else1117:
  %t5156 = and i64 %self, -8
  %t5157 = inttoptr i64 %t5156 to ptr
  %t5158 = getelementptr i64, ptr %t5157, i64 2
  %t5159 = load i64, ptr %t5158
  %t5160 = and i64 %self, -8
  %t5161 = inttoptr i64 %t5160 to ptr
  %t5162 = getelementptr i64, ptr %t5161, i64 3
  %t5163 = load i64, ptr %t5162
  %t5164 = or i64 %a0, %t5163
  %t5165 = and i64 %t5164, 7
  %t5166 = icmp eq i64 %t5165, 0
  br i1 %t5166, label %fixfast1118, label %fixslow1119
fixfast1118:
  %t5167 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5163)
  %t5168 = extractvalue {i64, i1} %t5167, 0
  %t5169 = extractvalue {i64, i1} %t5167, 1
  br i1 %t5169, label %fixslow1119, label %fixmerge1120
fixslow1119:
  %t5170 = call i64 @rt_sub(i64 %a0, i64 %t5163)
  br label %fixmerge1120
fixmerge1120:
  %t5171 = phi i64 [ %t5168, %fixfast1118 ], [ %t5170, %fixslow1119 ]
  %t5172 = and i64 %self, -8
  %t5173 = inttoptr i64 %t5172 to ptr
  %t5174 = getelementptr i64, ptr %t5173, i64 4
  %t5175 = load i64, ptr %t5174
  %t5176 = call i64 @rt_string_ref(i64 %t5175, i64 %a0)
  %t5177 = call i64 @rt_vector_set(i64 %t5159, i64 %t5171, i64 %t5176)
  %t5178 = or i64 %a0, 8
  %t5179 = and i64 %t5178, 7
  %t5180 = icmp eq i64 %t5179, 0
  br i1 %t5180, label %fixfast1121, label %fixslow1122
fixfast1121:
  %t5181 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5182 = extractvalue {i64, i1} %t5181, 0
  %t5183 = extractvalue {i64, i1} %t5181, 1
  br i1 %t5183, label %fixslow1122, label %fixmerge1123
fixslow1122:
  %t5184 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1123
fixmerge1123:
  %t5185 = phi i64 [ %t5182, %fixfast1121 ], [ %t5184, %fixslow1122 ]
  %t5186 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %self, i64 1, i64 %t5185, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5186
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5187 = icmp sge i64 %argc, 1
  br i1 %t5187, label %argok1125, label %arityerr1124
arityerr1124:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1125:
  %t5188 = call ptr @rt_alloc_words(i64 8)
  %t5189 = getelementptr i64, ptr %t5188, i64 0
  store i64 %a0, ptr %t5189
  %t5190 = getelementptr i64, ptr %t5188, i64 1
  store i64 %a1, ptr %t5190
  %t5191 = getelementptr i64, ptr %t5188, i64 2
  store i64 %a2, ptr %t5191
  %t5192 = getelementptr i64, ptr %t5188, i64 3
  store i64 %a3, ptr %t5192
  %t5193 = getelementptr i64, ptr %t5188, i64 4
  store i64 %a4, ptr %t5193
  %t5194 = getelementptr i64, ptr %t5188, i64 5
  store i64 %a5, ptr %t5194
  %t5195 = getelementptr i64, ptr %t5188, i64 6
  store i64 %a6, ptr %t5195
  %t5196 = getelementptr i64, ptr %t5188, i64 7
  store i64 %a7, ptr %t5196
  %t5197 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5188, ptr %overflow)
  %t5198 = call i64 @rt_string_length(i64 %a0)
  %t5199 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5199)
  %t5200 = and i64 %t5199, -8
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = load i64, ptr %t5201
  %t5203 = inttoptr i64 %t5202 to ptr
  %t5204 = call fastcc i64%t5203(i64 %t5199, i64 1, i64 %t5197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5205 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5205)
  %t5206 = and i64 %t5205, -8
  %t5207 = inttoptr i64 %t5206 to ptr
  %t5208 = load i64, ptr %t5207
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = call fastcc i64%t5209(i64 %t5205, i64 2, i64 %t5197, i64 %t5198, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5211 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5212 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5212)
  %t5213 = and i64 %t5212, -8
  %t5214 = inttoptr i64 %t5213 to ptr
  %t5215 = load i64, ptr %t5214
  %t5216 = inttoptr i64 %t5215 to ptr
  %t5217 = call fastcc i64%t5216(i64 %t5212, i64 4, i64 %t5211, i64 %t5204, i64 %t5210, i64 %t5198, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5218 = or i64 %t5210, %t5204
  %t5219 = and i64 %t5218, 7
  %t5220 = icmp eq i64 %t5219, 0
  br i1 %t5220, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t5221 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5210, i64 %t5204)
  %t5222 = extractvalue {i64, i1} %t5221, 0
  %t5223 = extractvalue {i64, i1} %t5221, 1
  br i1 %t5223, label %fixslow1127, label %fixmerge1128
fixslow1127:
  %t5224 = call i64 @rt_sub(i64 %t5210, i64 %t5204)
  br label %fixmerge1128
fixmerge1128:
  %t5225 = phi i64 [ %t5222, %fixfast1126 ], [ %t5224, %fixslow1127 ]
  %t5226 = call i64 @rt_make_vector(i64 %t5225, i64 0)
  %t5227 = call ptr @rt_alloc_words(i64 6)
  %t5228 = ptrtoint ptr %t5227 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1006" to i64), ptr %t5227
  %t5229 = or i64 %t5228, 4
  %t5230 = getelementptr i64, ptr %t5227, i64 1
  store i64 %t5210, ptr %t5230
  %t5231 = getelementptr i64, ptr %t5227, i64 2
  store i64 %t5226, ptr %t5231
  %t5232 = getelementptr i64, ptr %t5227, i64 3
  store i64 %t5204, ptr %t5232
  %t5233 = getelementptr i64, ptr %t5227, i64 4
  store i64 %a0, ptr %t5233
  %t5234 = getelementptr i64, ptr %t5227, i64 5
  store i64 %t5229, ptr %t5234
  %t5235 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %t5229, i64 1, i64 %t5204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5235
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5236 = call i64 @rt_string_length(i64 %a0)
  %t5237 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5237)
  %t5238 = and i64 %t5237, -8
  %t5239 = inttoptr i64 %t5238 to ptr
  %t5240 = load i64, ptr %t5239
  %t5241 = inttoptr i64 %t5240 to ptr
  %t5242 = call fastcc i64%t5241(i64 %t5237, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5243 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5243)
  %t5244 = and i64 %t5243, -8
  %t5245 = inttoptr i64 %t5244 to ptr
  %t5246 = load i64, ptr %t5245
  %t5247 = inttoptr i64 %t5246 to ptr
  %t5248 = call fastcc i64%t5247(i64 %t5243, i64 2, i64 2, i64 %t5236, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5249 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5250 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5250)
  %t5251 = and i64 %t5250, -8
  %t5252 = inttoptr i64 %t5251 to ptr
  %t5253 = load i64, ptr %t5252
  %t5254 = inttoptr i64 %t5253 to ptr
  %t5255 = call fastcc i64%t5254(i64 %t5250, i64 4, i64 %t5249, i64 %t5242, i64 %t5248, i64 %t5236, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5256 = or i64 %t5248, %t5242
  %t5257 = and i64 %t5256, 7
  %t5258 = icmp eq i64 %t5257, 0
  br i1 %t5258, label %fixfast1129, label %fixslow1130
fixfast1129:
  %t5259 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5248, i64 %t5242)
  %t5260 = extractvalue {i64, i1} %t5259, 0
  %t5261 = extractvalue {i64, i1} %t5259, 1
  br i1 %t5261, label %fixslow1130, label %fixmerge1131
fixslow1130:
  %t5262 = call i64 @rt_sub(i64 %t5248, i64 %t5242)
  br label %fixmerge1131
fixmerge1131:
  %t5263 = phi i64 [ %t5260, %fixfast1129 ], [ %t5262, %fixslow1130 ]
  %t5264 = call i64 @rt_make_vector(i64 %t5263, i64 0)
  %t5265 = call ptr @rt_alloc_words(i64 6)
  %t5266 = ptrtoint ptr %t5265 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1006" to i64), ptr %t5265
  %t5267 = or i64 %t5266, 4
  %t5268 = getelementptr i64, ptr %t5265, i64 1
  store i64 %t5248, ptr %t5268
  %t5269 = getelementptr i64, ptr %t5265, i64 2
  store i64 %t5264, ptr %t5269
  %t5270 = getelementptr i64, ptr %t5265, i64 3
  store i64 %t5242, ptr %t5270
  %t5271 = getelementptr i64, ptr %t5265, i64 4
  store i64 %a0, ptr %t5271
  %t5272 = getelementptr i64, ptr %t5265, i64 5
  store i64 %t5267, ptr %t5272
  %t5273 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %t5267, i64 1, i64 %t5242, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5273
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5278 = icmp sge i64 %argc, 1
  br i1 %t5278, label %argok1133, label %arityerr1132
arityerr1132:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1133:
  %t5279 = call ptr @rt_alloc_words(i64 8)
  %t5280 = getelementptr i64, ptr %t5279, i64 0
  store i64 %a0, ptr %t5280
  %t5281 = getelementptr i64, ptr %t5279, i64 1
  store i64 %a1, ptr %t5281
  %t5282 = getelementptr i64, ptr %t5279, i64 2
  store i64 %a2, ptr %t5282
  %t5283 = getelementptr i64, ptr %t5279, i64 3
  store i64 %a3, ptr %t5283
  %t5284 = getelementptr i64, ptr %t5279, i64 4
  store i64 %a4, ptr %t5284
  %t5285 = getelementptr i64, ptr %t5279, i64 5
  store i64 %a5, ptr %t5285
  %t5286 = getelementptr i64, ptr %t5279, i64 6
  store i64 %a6, ptr %t5286
  %t5287 = getelementptr i64, ptr %t5279, i64 7
  store i64 %a7, ptr %t5287
  %t5288 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5279, ptr %overflow)
  %t5289 = call i64 @rt_vector_length(i64 %a0)
  %t5290 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5290)
  %t5291 = and i64 %t5290, -8
  %t5292 = inttoptr i64 %t5291 to ptr
  %t5293 = load i64, ptr %t5292
  %t5294 = inttoptr i64 %t5293 to ptr
  %t5295 = call fastcc i64%t5294(i64 %t5290, i64 1, i64 %t5288, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5296 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5296)
  %t5297 = and i64 %t5296, -8
  %t5298 = inttoptr i64 %t5297 to ptr
  %t5299 = load i64, ptr %t5298
  %t5300 = inttoptr i64 %t5299 to ptr
  %t5301 = call fastcc i64%t5300(i64 %t5296, i64 2, i64 %t5288, i64 %t5289, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5302 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5303 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5303)
  %t5304 = and i64 %t5303, -8
  %t5305 = inttoptr i64 %t5304 to ptr
  %t5306 = load i64, ptr %t5305
  %t5307 = inttoptr i64 %t5306 to ptr
  %t5308 = call fastcc i64%t5307(i64 %t5303, i64 4, i64 %t5302, i64 %t5295, i64 %t5301, i64 %t5289, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5309 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5309)
  %t5310 = and i64 %t5309, -8
  %t5311 = inttoptr i64 %t5310 to ptr
  %t5312 = load i64, ptr %t5311
  %t5313 = inttoptr i64 %t5312 to ptr
  %t5314 = call fastcc i64%t5313(i64 %t5309, i64 3, i64 %a0, i64 %t5295, i64 %t5301, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5315 = call i64 @rt_list_to_string(i64 %t5314)
  ret i64 %t5315
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5316 = call i64 @rt_vector_length(i64 %a0)
  %t5317 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5317)
  %t5318 = and i64 %t5317, -8
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = load i64, ptr %t5319
  %t5321 = inttoptr i64 %t5320 to ptr
  %t5322 = call fastcc i64%t5321(i64 %t5317, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5323 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5323)
  %t5324 = and i64 %t5323, -8
  %t5325 = inttoptr i64 %t5324 to ptr
  %t5326 = load i64, ptr %t5325
  %t5327 = inttoptr i64 %t5326 to ptr
  %t5328 = call fastcc i64%t5327(i64 %t5323, i64 2, i64 2, i64 %t5316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5329 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5330 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5330)
  %t5331 = and i64 %t5330, -8
  %t5332 = inttoptr i64 %t5331 to ptr
  %t5333 = load i64, ptr %t5332
  %t5334 = inttoptr i64 %t5333 to ptr
  %t5335 = call fastcc i64%t5334(i64 %t5330, i64 4, i64 %t5329, i64 %t5322, i64 %t5328, i64 %t5316, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5336 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5336)
  %t5337 = and i64 %t5336, -8
  %t5338 = inttoptr i64 %t5337 to ptr
  %t5339 = load i64, ptr %t5338
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = call fastcc i64%t5340(i64 %t5336, i64 3, i64 %a0, i64 %t5322, i64 %t5328, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5342 = call i64 @rt_list_to_string(i64 %t5341)
  ret i64 %t5342
}

define fastcc i64 @"scheme.base:code_1026"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5347 = icmp eq i64 %argc, 1
  br i1 %t5347, label %argok1135, label %arityerr1134
arityerr1134:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1135:
  %t5348 = and i64 %self, -8
  %t5349 = inttoptr i64 %t5348 to ptr
  %t5350 = getelementptr i64, ptr %t5349, i64 1
  %t5351 = load i64, ptr %t5350
  %t5352 = or i64 %a0, %t5351
  %t5353 = and i64 %t5352, 7
  %t5354 = icmp eq i64 %t5353, 0
  br i1 %t5354, label %fixfast1136, label %fixslow1137
fixfast1136:
  %t5355 = icmp eq i64 %a0, %t5351
  %t5356 = select i1 %t5355, i64 257, i64 1
  br label %fixmerge1138
fixslow1137:
  %t5357 = call i64 @rt_num_eq(i64 %a0, i64 %t5351)
  br label %fixmerge1138
fixmerge1138:
  %t5358 = phi i64 [ %t5356, %fixfast1136 ], [ %t5357, %fixslow1137 ]
  %t5359 = icmp ne i64 %t5358, 1
  br i1 %t5359, label %then1139, label %else1140
then1139:
  %t5360 = and i64 %self, -8
  %t5361 = inttoptr i64 %t5360 to ptr
  %t5362 = getelementptr i64, ptr %t5361, i64 2
  %t5363 = load i64, ptr %t5362
  ret i64 %t5363
else1140:
  %t5364 = and i64 %self, -8
  %t5365 = inttoptr i64 %t5364 to ptr
  %t5366 = getelementptr i64, ptr %t5365, i64 3
  %t5367 = load i64, ptr %t5366
  %t5368 = and i64 %self, -8
  %t5369 = inttoptr i64 %t5368 to ptr
  %t5370 = getelementptr i64, ptr %t5369, i64 4
  %t5371 = load i64, ptr %t5370
  %t5372 = and i64 %self, -8
  %t5373 = inttoptr i64 %t5372 to ptr
  %t5374 = getelementptr i64, ptr %t5373, i64 5
  %t5375 = load i64, ptr %t5374
  %t5376 = and i64 %self, -8
  %t5377 = inttoptr i64 %t5376 to ptr
  %t5378 = getelementptr i64, ptr %t5377, i64 6
  %t5379 = load i64, ptr %t5378
  %t5380 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5380)
  %t5381 = and i64 %t5380, -8
  %t5382 = inttoptr i64 %t5381 to ptr
  %t5383 = load i64, ptr %t5382
  %t5384 = inttoptr i64 %t5383 to ptr
  %t5385 = call fastcc i64%t5384(i64 %t5380, i64 5, i64 %t5367, i64 %t5371, i64 %t5375, i64 %t5379, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5386 = call i64 @rt_char_p(i64 %t5385)
  %t5387 = icmp ne i64 %t5386, 1
  br i1 %t5387, label %then1141, label %else1142
then1141:
  %t5388 = and i64 %self, -8
  %t5389 = inttoptr i64 %t5388 to ptr
  %t5390 = getelementptr i64, ptr %t5389, i64 2
  %t5391 = load i64, ptr %t5390
  %t5392 = call i64 @rt_string_set(i64 %t5391, i64 %a0, i64 %t5385)
  %t5393 = or i64 %a0, 8
  %t5394 = and i64 %t5393, 7
  %t5395 = icmp eq i64 %t5394, 0
  br i1 %t5395, label %fixfast1143, label %fixslow1144
fixfast1143:
  %t5396 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5397 = extractvalue {i64, i1} %t5396, 0
  %t5398 = extractvalue {i64, i1} %t5396, 1
  br i1 %t5398, label %fixslow1144, label %fixmerge1145
fixslow1144:
  %t5399 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1145
fixmerge1145:
  %t5400 = phi i64 [ %t5397, %fixfast1143 ], [ %t5399, %fixslow1144 ]
  %t5401 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %self, i64 1, i64 %t5400, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5401
else1142:
  %t5402 = and i64 %self, -8
  %t5403 = inttoptr i64 %t5402 to ptr
  %t5404 = getelementptr i64, ptr %t5403, i64 3
  %t5405 = load i64, ptr %t5404
  %t5406 = and i64 %self, -8
  %t5407 = inttoptr i64 %t5406 to ptr
  %t5408 = getelementptr i64, ptr %t5407, i64 4
  %t5409 = load i64, ptr %t5408
  %t5410 = and i64 %self, -8
  %t5411 = inttoptr i64 %t5410 to ptr
  %t5412 = getelementptr i64, ptr %t5411, i64 5
  %t5413 = load i64, ptr %t5412
  %t5414 = and i64 %self, -8
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = getelementptr i64, ptr %t5415, i64 6
  %t5417 = load i64, ptr %t5416
  %t5418 = and i64 %self, -8
  %t5419 = inttoptr i64 %t5418 to ptr
  %t5420 = getelementptr i64, ptr %t5419, i64 1
  %t5421 = load i64, ptr %t5420
  %t5422 = or i64 %a0, 8
  %t5423 = and i64 %t5422, 7
  %t5424 = icmp eq i64 %t5423, 0
  br i1 %t5424, label %fixfast1146, label %fixslow1147
fixfast1146:
  %t5425 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5426 = extractvalue {i64, i1} %t5425, 0
  %t5427 = extractvalue {i64, i1} %t5425, 1
  br i1 %t5427, label %fixslow1147, label %fixmerge1148
fixslow1147:
  %t5428 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1148
fixmerge1148:
  %t5429 = phi i64 [ %t5426, %fixfast1146 ], [ %t5428, %fixslow1147 ]
  %t5430 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5430)
  %t5431 = and i64 %t5430, -8
  %t5432 = inttoptr i64 %t5431 to ptr
  %t5433 = load i64, ptr %t5432
  %t5434 = inttoptr i64 %t5433 to ptr
  %t5435 = call fastcc i64%t5434(i64 %t5430, i64 1, i64 %t5385, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5436 = and i64 %self, -8
  %t5437 = inttoptr i64 %t5436 to ptr
  %t5438 = getelementptr i64, ptr %t5437, i64 2
  %t5439 = load i64, ptr %t5438
  %t5440 = call i64 @rt_substring(i64 %t5439, i64 0, i64 %a0)
  %t5441 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5441)
  %t5442 = and i64 %t5441, -8
  %t5443 = inttoptr i64 %t5442 to ptr
  %t5444 = load i64, ptr %t5443
  %t5445 = inttoptr i64 %t5444 to ptr
  %t5446 = call fastcc i64%t5445(i64 %t5441, i64 2, i64 %t5435, i64 %t5440, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5447 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5447)
  %t5448 = and i64 %t5447, -8
  %t5449 = inttoptr i64 %t5448 to ptr
  %t5450 = load i64, ptr %t5449
  %t5451 = inttoptr i64 %t5450 to ptr
  %t5452 = musttail call fastcc i64 %t5451(i64 %t5447, i64 7, i64 %t5405, i64 %t5409, i64 %t5413, i64 %t5417, i64 %t5421, i64 %t5429, i64 %t5446, i64 0, ptr null)
  ret i64 %t5452
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5453 = icmp sge i64 %argc, 2
  br i1 %t5453, label %argok1150, label %arityerr1149
arityerr1149:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1150:
  %t5454 = call ptr @rt_alloc_words(i64 8)
  %t5455 = getelementptr i64, ptr %t5454, i64 0
  store i64 %a0, ptr %t5455
  %t5456 = getelementptr i64, ptr %t5454, i64 1
  store i64 %a1, ptr %t5456
  %t5457 = getelementptr i64, ptr %t5454, i64 2
  store i64 %a2, ptr %t5457
  %t5458 = getelementptr i64, ptr %t5454, i64 3
  store i64 %a3, ptr %t5458
  %t5459 = getelementptr i64, ptr %t5454, i64 4
  store i64 %a4, ptr %t5459
  %t5460 = getelementptr i64, ptr %t5454, i64 5
  store i64 %a5, ptr %t5460
  %t5461 = getelementptr i64, ptr %t5454, i64 6
  store i64 %a6, ptr %t5461
  %t5462 = getelementptr i64, ptr %t5454, i64 7
  store i64 %a7, ptr %t5462
  %t5463 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5454, ptr %overflow)
  %t5464 = call i64 @rt_cons(i64 %a1, i64 %t5463)
  %t5465 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5465)
  %t5466 = and i64 %t5465, -8
  %t5467 = inttoptr i64 %t5466 to ptr
  %t5468 = load i64, ptr %t5467
  %t5469 = inttoptr i64 %t5468 to ptr
  %t5470 = call fastcc i64%t5469(i64 %t5465, i64 1, i64 %t5464, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5471 = call i64 @rt_make_string_fill(i64 %t5470, i64 8201)
  %t5472 = call ptr @rt_alloc_words(i64 8)
  %t5473 = ptrtoint ptr %t5472 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1026" to i64), ptr %t5472
  %t5474 = or i64 %t5473, 4
  %t5475 = getelementptr i64, ptr %t5472, i64 1
  store i64 %t5470, ptr %t5475
  %t5476 = getelementptr i64, ptr %t5472, i64 2
  store i64 %t5471, ptr %t5476
  %t5477 = getelementptr i64, ptr %t5472, i64 3
  store i64 %a0, ptr %t5477
  %t5478 = getelementptr i64, ptr %t5472, i64 4
  store i64 %a1, ptr %t5478
  %t5479 = getelementptr i64, ptr %t5472, i64 5
  store i64 %t5463, ptr %t5479
  %t5480 = getelementptr i64, ptr %t5472, i64 6
  store i64 %t5464, ptr %t5480
  %t5481 = getelementptr i64, ptr %t5472, i64 7
  store i64 %t5474, ptr %t5481
  %t5482 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %t5474, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5482
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5483 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5484 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5484)
  %t5485 = and i64 %t5484, -8
  %t5486 = inttoptr i64 %t5485 to ptr
  %t5487 = load i64, ptr %t5486
  %t5488 = inttoptr i64 %t5487 to ptr
  %t5489 = call fastcc i64%t5488(i64 %t5484, i64 1, i64 %t5483, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5490 = call i64 @rt_make_string_fill(i64 %t5489, i64 8201)
  %t5491 = call ptr @rt_alloc_words(i64 8)
  %t5492 = ptrtoint ptr %t5491 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1026" to i64), ptr %t5491
  %t5493 = or i64 %t5492, 4
  %t5494 = getelementptr i64, ptr %t5491, i64 1
  store i64 %t5489, ptr %t5494
  %t5495 = getelementptr i64, ptr %t5491, i64 2
  store i64 %t5490, ptr %t5495
  %t5496 = getelementptr i64, ptr %t5491, i64 3
  store i64 %a0, ptr %t5496
  %t5497 = getelementptr i64, ptr %t5491, i64 4
  store i64 %a1, ptr %t5497
  %t5498 = getelementptr i64, ptr %t5491, i64 5
  store i64 2, ptr %t5498
  %t5499 = getelementptr i64, ptr %t5491, i64 6
  store i64 %t5483, ptr %t5499
  %t5500 = getelementptr i64, ptr %t5491, i64 7
  store i64 %t5493, ptr %t5500
  %t5501 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %t5493, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5501
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5506 = icmp eq i64 %argc, 5
  br i1 %t5506, label %argok1152, label %arityerr1151
arityerr1151:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok1152:
  %t5507 = call i64 @rt_null_p(i64 %a2)
  %t5508 = icmp ne i64 %t5507, 1
  br i1 %t5508, label %then1153, label %else1154
then1153:
  %t5509 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5510 = and i64 %a0, -8
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = load i64, ptr %t5511
  %t5513 = inttoptr i64 %t5512 to ptr
  %t5514 = musttail call fastcc i64 %t5513(i64 %a0, i64 1, i64 %t5509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5514
else1154:
  %t5515 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5515)
  %t5516 = and i64 %t5515, -8
  %t5517 = inttoptr i64 %t5516 to ptr
  %t5518 = load i64, ptr %t5517
  %t5519 = inttoptr i64 %t5518 to ptr
  %t5520 = call fastcc i64%t5519(i64 %t5515, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5521 = and i64 %a0, -8
  %t5522 = inttoptr i64 %t5521 to ptr
  %t5523 = load i64, ptr %t5522
  %t5524 = inttoptr i64 %t5523 to ptr
  %t5525 = call i64 @rt_list_length(i64 %t5520)
  %t5526 = add i64 0, %t5525
  %t5527 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5520, i64 8)
  %t5539 = getelementptr i64, ptr %t5527, i64 0
  %t5531 = load i64, ptr %t5539
  %t5540 = getelementptr i64, ptr %t5527, i64 1
  %t5532 = load i64, ptr %t5540
  %t5541 = getelementptr i64, ptr %t5527, i64 2
  %t5533 = load i64, ptr %t5541
  %t5542 = getelementptr i64, ptr %t5527, i64 3
  %t5534 = load i64, ptr %t5542
  %t5543 = getelementptr i64, ptr %t5527, i64 4
  %t5535 = load i64, ptr %t5543
  %t5544 = getelementptr i64, ptr %t5527, i64 5
  %t5536 = load i64, ptr %t5544
  %t5545 = getelementptr i64, ptr %t5527, i64 6
  %t5537 = load i64, ptr %t5545
  %t5546 = getelementptr i64, ptr %t5527, i64 7
  %t5538 = load i64, ptr %t5546
  %t5528 = icmp sgt i64 %t5526, 8
  %t5529 = getelementptr i64, ptr %t5527, i64 8
  %t5530 = select i1 %t5528, ptr %t5529, ptr null
  %t5547 = musttail call fastcc i64 %t5524(i64 %a0, i64 %t5526, i64 %t5531, i64 %t5532, i64 %t5533, i64 %t5534, i64 %t5535, i64 %t5536, i64 %t5537, i64 %t5538, ptr %t5530)
  ret i64 %t5547
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5552 = icmp eq i64 %argc, 1
  br i1 %t5552, label %argok1156, label %arityerr1155
arityerr1155:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1156:
  %t5553 = call i64 @rt_char_p(i64 %a0)
  %t5554 = icmp ne i64 %t5553, 1
  br i1 %t5554, label %then1157, label %else1158
then1157:
  %t5555 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5555)
  %t5556 = and i64 %t5555, -8
  %t5557 = inttoptr i64 %t5556 to ptr
  %t5558 = load i64, ptr %t5557
  %t5559 = inttoptr i64 %t5558 to ptr
  %t5560 = musttail call fastcc i64 %t5559(i64 %t5555, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5560
else1158:
  %t5561 = call i64 @rt_string_p(i64 %a0)
  %t5562 = icmp ne i64 %t5561, 1
  br i1 %t5562, label %then1159, label %else1160
then1159:
  ret i64 %a0
else1160:
  %t5563 = call i64 @rt_make_string(ptr @.str.lit.40, i64 64)
  %t5564 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5564)
  %t5565 = and i64 %t5564, -8
  %t5566 = inttoptr i64 %t5565 to ptr
  %t5567 = load i64, ptr %t5566
  %t5568 = inttoptr i64 %t5567 to ptr
  %t5569 = musttail call fastcc i64 %t5568(i64 %t5564, i64 2, i64 %t5563, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5569
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5574 = icmp eq i64 %argc, 7
  br i1 %t5574, label %argok1162, label %arityerr1161
arityerr1161:
  call void @rt_arity_error(i64 7, i64 %argc)
  unreachable
argok1162:
  %t5575 = or i64 %a5, %a4
  %t5576 = and i64 %t5575, 7
  %t5577 = icmp eq i64 %t5576, 0
  br i1 %t5577, label %fixfast1163, label %fixslow1164
fixfast1163:
  %t5578 = icmp eq i64 %a5, %a4
  %t5579 = select i1 %t5578, i64 257, i64 1
  br label %fixmerge1165
fixslow1164:
  %t5580 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1165
fixmerge1165:
  %t5581 = phi i64 [ %t5579, %fixfast1163 ], [ %t5580, %fixslow1164 ]
  %t5582 = icmp ne i64 %t5581, 1
  br i1 %t5582, label %then1166, label %else1167
then1166:
  %t5583 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5583)
  %t5584 = and i64 %t5583, -8
  %t5585 = inttoptr i64 %t5584 to ptr
  %t5586 = load i64, ptr %t5585
  %t5587 = inttoptr i64 %t5586 to ptr
  %t5588 = musttail call fastcc i64 %t5587(i64 %t5583, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5588
else1167:
  %t5589 = or i64 %a5, 8
  %t5590 = and i64 %t5589, 7
  %t5591 = icmp eq i64 %t5590, 0
  br i1 %t5591, label %fixfast1168, label %fixslow1169
fixfast1168:
  %t5592 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5593 = extractvalue {i64, i1} %t5592, 0
  %t5594 = extractvalue {i64, i1} %t5592, 1
  br i1 %t5594, label %fixslow1169, label %fixmerge1170
fixslow1169:
  %t5595 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1170
fixmerge1170:
  %t5596 = phi i64 [ %t5593, %fixfast1168 ], [ %t5595, %fixslow1169 ]
  %t5597 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5597)
  %t5598 = and i64 %t5597, -8
  %t5599 = inttoptr i64 %t5598 to ptr
  %t5600 = load i64, ptr %t5599
  %t5601 = inttoptr i64 %t5600 to ptr
  %t5602 = call fastcc i64%t5601(i64 %t5597, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5603 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5603)
  %t5604 = and i64 %t5603, -8
  %t5605 = inttoptr i64 %t5604 to ptr
  %t5606 = load i64, ptr %t5605
  %t5607 = inttoptr i64 %t5606 to ptr
  %t5608 = call fastcc i64%t5607(i64 %t5603, i64 1, i64 %t5602, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5609 = call i64 @rt_cons(i64 %t5608, i64 %a6)
  %t5610 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5610)
  %t5611 = and i64 %t5610, -8
  %t5612 = inttoptr i64 %t5611 to ptr
  %t5613 = load i64, ptr %t5612
  %t5614 = inttoptr i64 %t5613 to ptr
  %t5615 = musttail call fastcc i64 %t5614(i64 %t5610, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5596, i64 %t5609, i64 0, ptr null)
  ret i64 %t5615
}

define fastcc i64 @"scheme.base:code_1061"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5620 = icmp eq i64 %argc, 1
  br i1 %t5620, label %argok1172, label %arityerr1171
arityerr1171:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1172:
  %t5621 = and i64 %self, -8
  %t5622 = inttoptr i64 %t5621 to ptr
  %t5623 = getelementptr i64, ptr %t5622, i64 1
  %t5624 = load i64, ptr %t5623
  %t5625 = or i64 %a0, %t5624
  %t5626 = and i64 %t5625, 7
  %t5627 = icmp eq i64 %t5626, 0
  br i1 %t5627, label %fixfast1173, label %fixslow1174
fixfast1173:
  %t5628 = icmp eq i64 %a0, %t5624
  %t5629 = select i1 %t5628, i64 257, i64 1
  br label %fixmerge1175
fixslow1174:
  %t5630 = call i64 @rt_num_eq(i64 %a0, i64 %t5624)
  br label %fixmerge1175
fixmerge1175:
  %t5631 = phi i64 [ %t5629, %fixfast1173 ], [ %t5630, %fixslow1174 ]
  %t5632 = icmp ne i64 %t5631, 1
  br i1 %t5632, label %then1176, label %else1177
then1176:
  %t5633 = and i64 %self, -8
  %t5634 = inttoptr i64 %t5633 to ptr
  %t5635 = getelementptr i64, ptr %t5634, i64 3
  %t5636 = load i64, ptr %t5635
  %t5637 = call i64 @rt_cdr(i64 %t5636)
  %t5638 = and i64 %self, -8
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = getelementptr i64, ptr %t5639, i64 4
  %t5641 = load i64, ptr %t5640
  %t5642 = and i64 %self, -8
  %t5643 = inttoptr i64 %t5642 to ptr
  %t5644 = getelementptr i64, ptr %t5643, i64 2
  %t5645 = load i64, ptr %t5644
  %t5646 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5645, i64 2, i64 %t5637, i64 %t5641, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5646
else1177:
  %t5647 = and i64 %self, -8
  %t5648 = inttoptr i64 %t5647 to ptr
  %t5649 = getelementptr i64, ptr %t5648, i64 5
  %t5650 = load i64, ptr %t5649
  %t5651 = and i64 %self, -8
  %t5652 = inttoptr i64 %t5651 to ptr
  %t5653 = getelementptr i64, ptr %t5652, i64 4
  %t5654 = load i64, ptr %t5653
  %t5655 = or i64 %t5654, %a0
  %t5656 = and i64 %t5655, 7
  %t5657 = icmp eq i64 %t5656, 0
  br i1 %t5657, label %fixfast1178, label %fixslow1179
fixfast1178:
  %t5658 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5654, i64 %a0)
  %t5659 = extractvalue {i64, i1} %t5658, 0
  %t5660 = extractvalue {i64, i1} %t5658, 1
  br i1 %t5660, label %fixslow1179, label %fixmerge1180
fixslow1179:
  %t5661 = call i64 @rt_add(i64 %t5654, i64 %a0)
  br label %fixmerge1180
fixmerge1180:
  %t5662 = phi i64 [ %t5659, %fixfast1178 ], [ %t5661, %fixslow1179 ]
  %t5663 = and i64 %self, -8
  %t5664 = inttoptr i64 %t5663 to ptr
  %t5665 = getelementptr i64, ptr %t5664, i64 6
  %t5666 = load i64, ptr %t5665
  %t5667 = call i64 @rt_string_ref(i64 %t5666, i64 %a0)
  %t5668 = call i64 @rt_string_set(i64 %t5650, i64 %t5662, i64 %t5667)
  %t5669 = or i64 %a0, 8
  %t5670 = and i64 %t5669, 7
  %t5671 = icmp eq i64 %t5670, 0
  br i1 %t5671, label %fixfast1181, label %fixslow1182
fixfast1181:
  %t5672 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5673 = extractvalue {i64, i1} %t5672, 0
  %t5674 = extractvalue {i64, i1} %t5672, 1
  br i1 %t5674, label %fixslow1182, label %fixmerge1183
fixslow1182:
  %t5675 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1183
fixmerge1183:
  %t5676 = phi i64 [ %t5673, %fixfast1181 ], [ %t5675, %fixslow1182 ]
  %t5677 = musttail call fastcc i64 @"scheme.base:code_1061"(i64 %self, i64 1, i64 %t5676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5677
}

define fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5678 = icmp eq i64 %argc, 2
  br i1 %t5678, label %argok1185, label %arityerr1184
arityerr1184:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1185:
  %t5679 = call i64 @rt_null_p(i64 %a0)
  %t5680 = icmp ne i64 %t5679, 1
  br i1 %t5680, label %then1186, label %else1187
then1186:
  %t5681 = and i64 %self, -8
  %t5682 = inttoptr i64 %t5681 to ptr
  %t5683 = getelementptr i64, ptr %t5682, i64 1
  %t5684 = load i64, ptr %t5683
  ret i64 %t5684
else1187:
  %t5685 = call i64 @rt_car(i64 %a0)
  %t5686 = call i64 @rt_string_length(i64 %t5685)
  %t5687 = or i64 %a1, %t5686
  %t5688 = and i64 %t5687, 7
  %t5689 = icmp eq i64 %t5688, 0
  br i1 %t5689, label %fixfast1188, label %fixslow1189
fixfast1188:
  %t5690 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5686)
  %t5691 = extractvalue {i64, i1} %t5690, 0
  %t5692 = extractvalue {i64, i1} %t5690, 1
  br i1 %t5692, label %fixslow1189, label %fixmerge1190
fixslow1189:
  %t5693 = call i64 @rt_sub(i64 %a1, i64 %t5686)
  br label %fixmerge1190
fixmerge1190:
  %t5694 = phi i64 [ %t5691, %fixfast1188 ], [ %t5693, %fixslow1189 ]
  %t5695 = call ptr @rt_alloc_words(i64 8)
  %t5696 = ptrtoint ptr %t5695 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1061" to i64), ptr %t5695
  %t5697 = or i64 %t5696, 4
  %t5698 = getelementptr i64, ptr %t5695, i64 1
  store i64 %t5686, ptr %t5698
  %t5699 = and i64 %self, -8
  %t5700 = inttoptr i64 %t5699 to ptr
  %t5701 = getelementptr i64, ptr %t5700, i64 2
  %t5702 = load i64, ptr %t5701
  %t5703 = getelementptr i64, ptr %t5695, i64 2
  store i64 %t5702, ptr %t5703
  %t5704 = getelementptr i64, ptr %t5695, i64 3
  store i64 %a0, ptr %t5704
  %t5705 = getelementptr i64, ptr %t5695, i64 4
  store i64 %t5694, ptr %t5705
  %t5706 = and i64 %self, -8
  %t5707 = inttoptr i64 %t5706 to ptr
  %t5708 = getelementptr i64, ptr %t5707, i64 1
  %t5709 = load i64, ptr %t5708
  %t5710 = getelementptr i64, ptr %t5695, i64 5
  store i64 %t5709, ptr %t5710
  %t5711 = getelementptr i64, ptr %t5695, i64 6
  store i64 %t5685, ptr %t5711
  %t5712 = getelementptr i64, ptr %t5695, i64 7
  store i64 %t5697, ptr %t5712
  %t5713 = musttail call fastcc i64 @"scheme.base:code_1061"(i64 %t5697, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5713
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5714 = icmp eq i64 %argc, 1
  br i1 %t5714, label %argok1192, label %arityerr1191
arityerr1191:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1192:
  %t5715 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5715)
  %t5716 = and i64 %t5715, -8
  %t5717 = inttoptr i64 %t5716 to ptr
  %t5718 = load i64, ptr %t5717
  %t5719 = inttoptr i64 %t5718 to ptr
  %t5720 = call fastcc i64%t5719(i64 %t5715, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5721 = call i64 @rt_make_string_fill(i64 %t5720, i64 8201)
  %t5722 = call ptr @rt_alloc_words(i64 3)
  %t5723 = ptrtoint ptr %t5722 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t5722
  %t5724 = or i64 %t5723, 4
  %t5725 = getelementptr i64, ptr %t5722, i64 1
  store i64 %t5721, ptr %t5725
  %t5726 = getelementptr i64, ptr %t5722, i64 2
  store i64 %t5724, ptr %t5726
  %t5727 = call i64 @rt_string_length(i64 %t5721)
  %t5728 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5724, i64 2, i64 %a0, i64 %t5727, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5728
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5733 = icmp eq i64 %argc, 2
  br i1 %t5733, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1194:
  %t5734 = call i64 @rt_null_p(i64 %a0)
  %t5735 = icmp ne i64 %t5734, 1
  br i1 %t5735, label %then1195, label %else1196
then1195:
  ret i64 %a1
else1196:
  %t5736 = call i64 @rt_cdr(i64 %a0)
  %t5737 = call i64 @rt_car(i64 %a0)
  %t5738 = call i64 @rt_string_length(i64 %t5737)
  %t5739 = or i64 %a1, %t5738
  %t5740 = and i64 %t5739, 7
  %t5741 = icmp eq i64 %t5740, 0
  br i1 %t5741, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t5742 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5738)
  %t5743 = extractvalue {i64, i1} %t5742, 0
  %t5744 = extractvalue {i64, i1} %t5742, 1
  br i1 %t5744, label %fixslow1198, label %fixmerge1199
fixslow1198:
  %t5745 = call i64 @rt_add(i64 %a1, i64 %t5738)
  br label %fixmerge1199
fixmerge1199:
  %t5746 = phi i64 [ %t5743, %fixfast1197 ], [ %t5745, %fixslow1198 ]
  %t5747 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5747)
  %t5748 = and i64 %t5747, -8
  %t5749 = inttoptr i64 %t5748 to ptr
  %t5750 = load i64, ptr %t5749
  %t5751 = inttoptr i64 %t5750 to ptr
  %t5752 = musttail call fastcc i64 %t5751(i64 %t5747, i64 2, i64 %t5736, i64 %t5746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5752
}

define fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5757 = icmp eq i64 %argc, 1
  br i1 %t5757, label %argok1201, label %arityerr1200
arityerr1200:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1201:
  %t5758 = and i64 %self, -8
  %t5759 = inttoptr i64 %t5758 to ptr
  %t5760 = getelementptr i64, ptr %t5759, i64 1
  %t5761 = load i64, ptr %t5760
  %t5762 = or i64 %a0, %t5761
  %t5763 = and i64 %t5762, 7
  %t5764 = icmp eq i64 %t5763, 0
  br i1 %t5764, label %fixfast1202, label %fixslow1203
fixfast1202:
  %t5765 = icmp eq i64 %a0, %t5761
  %t5766 = select i1 %t5765, i64 257, i64 1
  br label %fixmerge1204
fixslow1203:
  %t5767 = call i64 @rt_num_eq(i64 %a0, i64 %t5761)
  br label %fixmerge1204
fixmerge1204:
  %t5768 = phi i64 [ %t5766, %fixfast1202 ], [ %t5767, %fixslow1203 ]
  %t5769 = icmp ne i64 %t5768, 1
  br i1 %t5769, label %then1205, label %else1206
then1205:
  %t5770 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5770)
  %t5771 = and i64 %t5770, -8
  %t5772 = inttoptr i64 %t5771 to ptr
  %t5773 = load i64, ptr %t5772
  %t5774 = inttoptr i64 %t5773 to ptr
  %t5775 = musttail call fastcc i64 %t5774(i64 %t5770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5775
else1206:
  %t5776 = and i64 %self, -8
  %t5777 = inttoptr i64 %t5776 to ptr
  %t5778 = getelementptr i64, ptr %t5777, i64 3
  %t5779 = load i64, ptr %t5778
  %t5780 = call i64 @rt_string_ref(i64 %t5779, i64 %a0)
  %t5781 = and i64 %self, -8
  %t5782 = inttoptr i64 %t5781 to ptr
  %t5783 = getelementptr i64, ptr %t5782, i64 2
  %t5784 = load i64, ptr %t5783
  call void @rt_check_callable(i64 %t5784)
  %t5785 = and i64 %t5784, -8
  %t5786 = inttoptr i64 %t5785 to ptr
  %t5787 = load i64, ptr %t5786
  %t5788 = inttoptr i64 %t5787 to ptr
  %t5789 = call fastcc i64%t5788(i64 %t5784, i64 1, i64 %t5780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5790 = or i64 %a0, 8
  %t5791 = and i64 %t5790, 7
  %t5792 = icmp eq i64 %t5791, 0
  br i1 %t5792, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t5793 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5794 = extractvalue {i64, i1} %t5793, 0
  %t5795 = extractvalue {i64, i1} %t5793, 1
  br i1 %t5795, label %fixslow1208, label %fixmerge1209
fixslow1208:
  %t5796 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1209
fixmerge1209:
  %t5797 = phi i64 [ %t5794, %fixfast1207 ], [ %t5796, %fixslow1208 ]
  %t5798 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 1, i64 %t5797, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5798
}

define fastcc i64 @"scheme.base:code_1083"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5799 = icmp eq i64 %argc, 1
  br i1 %t5799, label %argok1211, label %arityerr1210
arityerr1210:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1211:
  %t5800 = and i64 %self, -8
  %t5801 = inttoptr i64 %t5800 to ptr
  %t5802 = getelementptr i64, ptr %t5801, i64 1
  %t5803 = load i64, ptr %t5802
  %t5804 = or i64 %a0, %t5803
  %t5805 = and i64 %t5804, 7
  %t5806 = icmp eq i64 %t5805, 0
  br i1 %t5806, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t5807 = icmp eq i64 %a0, %t5803
  %t5808 = select i1 %t5807, i64 257, i64 1
  br label %fixmerge1214
fixslow1213:
  %t5809 = call i64 @rt_num_eq(i64 %a0, i64 %t5803)
  br label %fixmerge1214
fixmerge1214:
  %t5810 = phi i64 [ %t5808, %fixfast1212 ], [ %t5809, %fixslow1213 ]
  %t5811 = icmp ne i64 %t5810, 1
  br i1 %t5811, label %then1215, label %else1216
then1215:
  %t5812 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5812)
  %t5813 = and i64 %t5812, -8
  %t5814 = inttoptr i64 %t5813 to ptr
  %t5815 = load i64, ptr %t5814
  %t5816 = inttoptr i64 %t5815 to ptr
  %t5817 = musttail call fastcc i64 %t5816(i64 %t5812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5817
else1216:
  %t5818 = and i64 %self, -8
  %t5819 = inttoptr i64 %t5818 to ptr
  %t5820 = getelementptr i64, ptr %t5819, i64 3
  %t5821 = load i64, ptr %t5820
  %t5822 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5822)
  %t5823 = and i64 %t5822, -8
  %t5824 = inttoptr i64 %t5823 to ptr
  %t5825 = load i64, ptr %t5824
  %t5826 = inttoptr i64 %t5825 to ptr
  %t5827 = call fastcc i64%t5826(i64 %t5822, i64 2, i64 %t5821, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5828 = and i64 %self, -8
  %t5829 = inttoptr i64 %t5828 to ptr
  %t5830 = getelementptr i64, ptr %t5829, i64 2
  %t5831 = load i64, ptr %t5830
  call void @rt_check_callable(i64 %t5831)
  %t5832 = and i64 %t5831, -8
  %t5833 = inttoptr i64 %t5832 to ptr
  %t5834 = load i64, ptr %t5833
  %t5835 = inttoptr i64 %t5834 to ptr
  %t5836 = call i64 @rt_list_length(i64 %t5827)
  %t5837 = add i64 0, %t5836
  %t5838 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5827, i64 8)
  %t5850 = getelementptr i64, ptr %t5838, i64 0
  %t5842 = load i64, ptr %t5850
  %t5851 = getelementptr i64, ptr %t5838, i64 1
  %t5843 = load i64, ptr %t5851
  %t5852 = getelementptr i64, ptr %t5838, i64 2
  %t5844 = load i64, ptr %t5852
  %t5853 = getelementptr i64, ptr %t5838, i64 3
  %t5845 = load i64, ptr %t5853
  %t5854 = getelementptr i64, ptr %t5838, i64 4
  %t5846 = load i64, ptr %t5854
  %t5855 = getelementptr i64, ptr %t5838, i64 5
  %t5847 = load i64, ptr %t5855
  %t5856 = getelementptr i64, ptr %t5838, i64 6
  %t5848 = load i64, ptr %t5856
  %t5857 = getelementptr i64, ptr %t5838, i64 7
  %t5849 = load i64, ptr %t5857
  %t5839 = icmp sgt i64 %t5837, 8
  %t5840 = getelementptr i64, ptr %t5838, i64 8
  %t5841 = select i1 %t5839, ptr %t5840, ptr null
  %t5858 = call fastcc i64%t5835(i64 %t5831, i64 %t5837, i64 %t5842, i64 %t5843, i64 %t5844, i64 %t5845, i64 %t5846, i64 %t5847, i64 %t5848, i64 %t5849, ptr %t5841)
  %t5859 = or i64 %a0, 8
  %t5860 = and i64 %t5859, 7
  %t5861 = icmp eq i64 %t5860, 0
  br i1 %t5861, label %fixfast1217, label %fixslow1218
fixfast1217:
  %t5862 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5863 = extractvalue {i64, i1} %t5862, 0
  %t5864 = extractvalue {i64, i1} %t5862, 1
  br i1 %t5864, label %fixslow1218, label %fixmerge1219
fixslow1218:
  %t5865 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1219
fixmerge1219:
  %t5866 = phi i64 [ %t5863, %fixfast1217 ], [ %t5865, %fixslow1218 ]
  %t5867 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %self, i64 1, i64 %t5866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5867
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5868 = icmp sge i64 %argc, 2
  br i1 %t5868, label %argok1221, label %arityerr1220
arityerr1220:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1221:
  %t5869 = call ptr @rt_alloc_words(i64 8)
  %t5870 = getelementptr i64, ptr %t5869, i64 0
  store i64 %a0, ptr %t5870
  %t5871 = getelementptr i64, ptr %t5869, i64 1
  store i64 %a1, ptr %t5871
  %t5872 = getelementptr i64, ptr %t5869, i64 2
  store i64 %a2, ptr %t5872
  %t5873 = getelementptr i64, ptr %t5869, i64 3
  store i64 %a3, ptr %t5873
  %t5874 = getelementptr i64, ptr %t5869, i64 4
  store i64 %a4, ptr %t5874
  %t5875 = getelementptr i64, ptr %t5869, i64 5
  store i64 %a5, ptr %t5875
  %t5876 = getelementptr i64, ptr %t5869, i64 6
  store i64 %a6, ptr %t5876
  %t5877 = getelementptr i64, ptr %t5869, i64 7
  store i64 %a7, ptr %t5877
  %t5878 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5869, ptr %overflow)
  %t5879 = call i64 @rt_null_p(i64 %t5878)
  %t5880 = icmp ne i64 %t5879, 1
  br i1 %t5880, label %then1222, label %else1223
then1222:
  %t5881 = call i64 @rt_string_length(i64 %a1)
  %t5882 = call ptr @rt_alloc_words(i64 5)
  %t5883 = ptrtoint ptr %t5882 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5882
  %t5884 = or i64 %t5883, 4
  %t5885 = getelementptr i64, ptr %t5882, i64 1
  store i64 %t5881, ptr %t5885
  %t5886 = getelementptr i64, ptr %t5882, i64 2
  store i64 %a0, ptr %t5886
  %t5887 = getelementptr i64, ptr %t5882, i64 3
  store i64 %a1, ptr %t5887
  %t5888 = getelementptr i64, ptr %t5882, i64 4
  store i64 %t5884, ptr %t5888
  %t5889 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5884, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5889
else1223:
  %t5890 = call i64 @rt_cons(i64 %a1, i64 %t5878)
  %t5891 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5891)
  %t5892 = and i64 %t5891, -8
  %t5893 = inttoptr i64 %t5892 to ptr
  %t5894 = load i64, ptr %t5893
  %t5895 = inttoptr i64 %t5894 to ptr
  %t5896 = call fastcc i64%t5895(i64 %t5891, i64 1, i64 %t5890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5897 = call ptr @rt_alloc_words(i64 5)
  %t5898 = ptrtoint ptr %t5897 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1083" to i64), ptr %t5897
  %t5899 = or i64 %t5898, 4
  %t5900 = getelementptr i64, ptr %t5897, i64 1
  store i64 %t5896, ptr %t5900
  %t5901 = getelementptr i64, ptr %t5897, i64 2
  store i64 %a0, ptr %t5901
  %t5902 = getelementptr i64, ptr %t5897, i64 3
  store i64 %t5890, ptr %t5902
  %t5903 = getelementptr i64, ptr %t5897, i64 4
  store i64 %t5899, ptr %t5903
  %t5904 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %t5899, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5904
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5905 = call i64 @rt_null_p(i64 2)
  %t5906 = icmp ne i64 %t5905, 1
  br i1 %t5906, label %then1224, label %else1225
then1224:
  %t5907 = call i64 @rt_string_length(i64 %a1)
  %t5908 = call ptr @rt_alloc_words(i64 5)
  %t5909 = ptrtoint ptr %t5908 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5908
  %t5910 = or i64 %t5909, 4
  %t5911 = getelementptr i64, ptr %t5908, i64 1
  store i64 %t5907, ptr %t5911
  %t5912 = getelementptr i64, ptr %t5908, i64 2
  store i64 %a0, ptr %t5912
  %t5913 = getelementptr i64, ptr %t5908, i64 3
  store i64 %a1, ptr %t5913
  %t5914 = getelementptr i64, ptr %t5908, i64 4
  store i64 %t5910, ptr %t5914
  %t5915 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5910, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5915
else1225:
  %t5916 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5917 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5917)
  %t5918 = and i64 %t5917, -8
  %t5919 = inttoptr i64 %t5918 to ptr
  %t5920 = load i64, ptr %t5919
  %t5921 = inttoptr i64 %t5920 to ptr
  %t5922 = call fastcc i64%t5921(i64 %t5917, i64 1, i64 %t5916, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5923 = call ptr @rt_alloc_words(i64 5)
  %t5924 = ptrtoint ptr %t5923 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1083" to i64), ptr %t5923
  %t5925 = or i64 %t5924, 4
  %t5926 = getelementptr i64, ptr %t5923, i64 1
  store i64 %t5922, ptr %t5926
  %t5927 = getelementptr i64, ptr %t5923, i64 2
  store i64 %a0, ptr %t5927
  %t5928 = getelementptr i64, ptr %t5923, i64 3
  store i64 %t5916, ptr %t5928
  %t5929 = getelementptr i64, ptr %t5923, i64 4
  store i64 %t5925, ptr %t5929
  %t5930 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %t5925, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5930
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5935 = icmp eq i64 %argc, 1
  br i1 %t5935, label %argok1227, label %arityerr1226
arityerr1226:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1227:
  %t5936 = call i64 @rt_cdr(i64 %a0)
  %t5937 = call i64 @rt_null_p(i64 %t5936)
  %t5938 = icmp ne i64 %t5937, 1
  br i1 %t5938, label %then1228, label %else1229
then1228:
  %t5939 = call i64 @rt_car(i64 %a0)
  %t5940 = call i64 @rt_string_length(i64 %t5939)
  ret i64 %t5940
else1229:
  %t5941 = call i64 @rt_car(i64 %a0)
  %t5942 = call i64 @rt_string_length(i64 %t5941)
  %t5943 = call i64 @rt_cdr(i64 %a0)
  %t5944 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5944)
  %t5945 = and i64 %t5944, -8
  %t5946 = inttoptr i64 %t5945 to ptr
  %t5947 = load i64, ptr %t5946
  %t5948 = inttoptr i64 %t5947 to ptr
  %t5949 = call fastcc i64%t5948(i64 %t5944, i64 1, i64 %t5943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5950 = or i64 %t5942, %t5949
  %t5951 = and i64 %t5950, 7
  %t5952 = icmp eq i64 %t5951, 0
  br i1 %t5952, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t5953 = icmp slt i64 %t5942, %t5949
  %t5954 = select i1 %t5953, i64 257, i64 1
  br label %fixmerge1232
fixslow1231:
  %t5955 = call i64 @rt_lt(i64 %t5942, i64 %t5949)
  br label %fixmerge1232
fixmerge1232:
  %t5956 = phi i64 [ %t5954, %fixfast1230 ], [ %t5955, %fixslow1231 ]
  %t5957 = icmp ne i64 %t5956, 1
  br i1 %t5957, label %then1233, label %else1234
then1233:
  ret i64 %t5942
else1234:
  ret i64 %t5949
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5962 = icmp eq i64 %argc, 2
  br i1 %t5962, label %argok1236, label %arityerr1235
arityerr1235:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1236:
  %t5963 = call i64 @rt_null_p(i64 %a0)
  %t5964 = icmp ne i64 %t5963, 1
  br i1 %t5964, label %then1237, label %else1238
then1237:
  ret i64 2
else1238:
  %t5965 = call i64 @rt_car(i64 %a0)
  %t5966 = call i64 @rt_string_ref(i64 %t5965, i64 %a1)
  %t5967 = call i64 @rt_cdr(i64 %a0)
  %t5968 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5968)
  %t5969 = and i64 %t5968, -8
  %t5970 = inttoptr i64 %t5969 to ptr
  %t5971 = load i64, ptr %t5970
  %t5972 = inttoptr i64 %t5971 to ptr
  %t5973 = call fastcc i64%t5972(i64 %t5968, i64 2, i64 %t5967, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5974 = call i64 @rt_cons(i64 %t5966, i64 %t5973)
  ret i64 %t5974
}

define fastcc i64 @"scheme.base:code_1105"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5979 = icmp eq i64 %argc, 1
  br i1 %t5979, label %argok1240, label %arityerr1239
arityerr1239:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1240:
  %t5980 = and i64 %self, -8
  %t5981 = inttoptr i64 %t5980 to ptr
  %t5982 = getelementptr i64, ptr %t5981, i64 1
  %t5983 = load i64, ptr %t5982
  %t5984 = or i64 %a0, %t5983
  %t5985 = and i64 %t5984, 7
  %t5986 = icmp eq i64 %t5985, 0
  br i1 %t5986, label %fixfast1241, label %fixslow1242
fixfast1241:
  %t5987 = icmp eq i64 %a0, %t5983
  %t5988 = select i1 %t5987, i64 257, i64 1
  br label %fixmerge1243
fixslow1242:
  %t5989 = call i64 @rt_num_eq(i64 %a0, i64 %t5983)
  br label %fixmerge1243
fixmerge1243:
  %t5990 = phi i64 [ %t5988, %fixfast1241 ], [ %t5989, %fixslow1242 ]
  %t5991 = icmp ne i64 %t5990, 1
  br i1 %t5991, label %then1244, label %else1245
then1244:
  %t5992 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5992)
  %t5993 = and i64 %t5992, -8
  %t5994 = inttoptr i64 %t5993 to ptr
  %t5995 = load i64, ptr %t5994
  %t5996 = inttoptr i64 %t5995 to ptr
  %t5997 = musttail call fastcc i64 %t5996(i64 %t5992, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5997
else1245:
  %t5998 = and i64 %self, -8
  %t5999 = inttoptr i64 %t5998 to ptr
  %t6000 = getelementptr i64, ptr %t5999, i64 2
  %t6001 = load i64, ptr %t6000
  %t6002 = and i64 %self, -8
  %t6003 = inttoptr i64 %t6002 to ptr
  %t6004 = getelementptr i64, ptr %t6003, i64 3
  %t6005 = load i64, ptr %t6004
  %t6006 = call i64 @rt_string_set(i64 %t6001, i64 %a0, i64 %t6005)
  %t6007 = or i64 %a0, 8
  %t6008 = and i64 %t6007, 7
  %t6009 = icmp eq i64 %t6008, 0
  br i1 %t6009, label %fixfast1246, label %fixslow1247
fixfast1246:
  %t6010 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6011 = extractvalue {i64, i1} %t6010, 0
  %t6012 = extractvalue {i64, i1} %t6010, 1
  br i1 %t6012, label %fixslow1247, label %fixmerge1248
fixslow1247:
  %t6013 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1248
fixmerge1248:
  %t6014 = phi i64 [ %t6011, %fixfast1246 ], [ %t6013, %fixslow1247 ]
  %t6015 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %self, i64 1, i64 %t6014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6015
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6016 = icmp sge i64 %argc, 2
  br i1 %t6016, label %argok1250, label %arityerr1249
arityerr1249:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1250:
  %t6017 = call ptr @rt_alloc_words(i64 8)
  %t6018 = getelementptr i64, ptr %t6017, i64 0
  store i64 %a0, ptr %t6018
  %t6019 = getelementptr i64, ptr %t6017, i64 1
  store i64 %a1, ptr %t6019
  %t6020 = getelementptr i64, ptr %t6017, i64 2
  store i64 %a2, ptr %t6020
  %t6021 = getelementptr i64, ptr %t6017, i64 3
  store i64 %a3, ptr %t6021
  %t6022 = getelementptr i64, ptr %t6017, i64 4
  store i64 %a4, ptr %t6022
  %t6023 = getelementptr i64, ptr %t6017, i64 5
  store i64 %a5, ptr %t6023
  %t6024 = getelementptr i64, ptr %t6017, i64 6
  store i64 %a6, ptr %t6024
  %t6025 = getelementptr i64, ptr %t6017, i64 7
  store i64 %a7, ptr %t6025
  %t6026 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t6017, ptr %overflow)
  %t6027 = call i64 @rt_string_length(i64 %a0)
  %t6028 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6028)
  %t6029 = and i64 %t6028, -8
  %t6030 = inttoptr i64 %t6029 to ptr
  %t6031 = load i64, ptr %t6030
  %t6032 = inttoptr i64 %t6031 to ptr
  %t6033 = call fastcc i64%t6032(i64 %t6028, i64 1, i64 %t6026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6034 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6034)
  %t6035 = and i64 %t6034, -8
  %t6036 = inttoptr i64 %t6035 to ptr
  %t6037 = load i64, ptr %t6036
  %t6038 = inttoptr i64 %t6037 to ptr
  %t6039 = call fastcc i64%t6038(i64 %t6034, i64 2, i64 %t6026, i64 %t6027, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6040 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6041 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6041)
  %t6042 = and i64 %t6041, -8
  %t6043 = inttoptr i64 %t6042 to ptr
  %t6044 = load i64, ptr %t6043
  %t6045 = inttoptr i64 %t6044 to ptr
  %t6046 = call fastcc i64%t6045(i64 %t6041, i64 4, i64 %t6040, i64 %t6033, i64 %t6039, i64 %t6027, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6047 = call ptr @rt_alloc_words(i64 5)
  %t6048 = ptrtoint ptr %t6047 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1105" to i64), ptr %t6047
  %t6049 = or i64 %t6048, 4
  %t6050 = getelementptr i64, ptr %t6047, i64 1
  store i64 %t6039, ptr %t6050
  %t6051 = getelementptr i64, ptr %t6047, i64 2
  store i64 %a0, ptr %t6051
  %t6052 = getelementptr i64, ptr %t6047, i64 3
  store i64 %a1, ptr %t6052
  %t6053 = getelementptr i64, ptr %t6047, i64 4
  store i64 %t6049, ptr %t6053
  %t6054 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %t6049, i64 1, i64 %t6033, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6054
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6055 = call i64 @rt_string_length(i64 %a0)
  %t6056 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6056)
  %t6057 = and i64 %t6056, -8
  %t6058 = inttoptr i64 %t6057 to ptr
  %t6059 = load i64, ptr %t6058
  %t6060 = inttoptr i64 %t6059 to ptr
  %t6061 = call fastcc i64%t6060(i64 %t6056, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6062 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6062)
  %t6063 = and i64 %t6062, -8
  %t6064 = inttoptr i64 %t6063 to ptr
  %t6065 = load i64, ptr %t6064
  %t6066 = inttoptr i64 %t6065 to ptr
  %t6067 = call fastcc i64%t6066(i64 %t6062, i64 2, i64 2, i64 %t6055, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6068 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6069 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6069)
  %t6070 = and i64 %t6069, -8
  %t6071 = inttoptr i64 %t6070 to ptr
  %t6072 = load i64, ptr %t6071
  %t6073 = inttoptr i64 %t6072 to ptr
  %t6074 = call fastcc i64%t6073(i64 %t6069, i64 4, i64 %t6068, i64 %t6061, i64 %t6067, i64 %t6055, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6075 = call ptr @rt_alloc_words(i64 5)
  %t6076 = ptrtoint ptr %t6075 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1105" to i64), ptr %t6075
  %t6077 = or i64 %t6076, 4
  %t6078 = getelementptr i64, ptr %t6075, i64 1
  store i64 %t6067, ptr %t6078
  %t6079 = getelementptr i64, ptr %t6075, i64 2
  store i64 %a0, ptr %t6079
  %t6080 = getelementptr i64, ptr %t6075, i64 3
  store i64 %a1, ptr %t6080
  %t6081 = getelementptr i64, ptr %t6075, i64 4
  store i64 %t6077, ptr %t6081
  %t6082 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %t6077, i64 1, i64 %t6061, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6082
}

define fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6087 = icmp eq i64 %argc, 1
  br i1 %t6087, label %argok1252, label %arityerr1251
arityerr1251:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1252:
  %t6088 = or i64 %a0, 0
  %t6089 = and i64 %t6088, 7
  %t6090 = icmp eq i64 %t6089, 0
  br i1 %t6090, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t6091 = icmp slt i64 %a0, 0
  %t6092 = select i1 %t6091, i64 257, i64 1
  br label %fixmerge1255
fixslow1254:
  %t6093 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1255
fixmerge1255:
  %t6094 = phi i64 [ %t6092, %fixfast1253 ], [ %t6093, %fixslow1254 ]
  %t6095 = icmp ne i64 %t6094, 1
  br i1 %t6095, label %then1256, label %else1257
then1256:
  %t6096 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6096)
  %t6097 = and i64 %t6096, -8
  %t6098 = inttoptr i64 %t6097 to ptr
  %t6099 = load i64, ptr %t6098
  %t6100 = inttoptr i64 %t6099 to ptr
  %t6101 = musttail call fastcc i64 %t6100(i64 %t6096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6101
else1257:
  %t6102 = and i64 %self, -8
  %t6103 = inttoptr i64 %t6102 to ptr
  %t6104 = getelementptr i64, ptr %t6103, i64 1
  %t6105 = load i64, ptr %t6104
  %t6106 = and i64 %self, -8
  %t6107 = inttoptr i64 %t6106 to ptr
  %t6108 = getelementptr i64, ptr %t6107, i64 2
  %t6109 = load i64, ptr %t6108
  %t6110 = or i64 %t6109, %a0
  %t6111 = and i64 %t6110, 7
  %t6112 = icmp eq i64 %t6111, 0
  br i1 %t6112, label %fixfast1258, label %fixslow1259
fixfast1258:
  %t6113 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6109, i64 %a0)
  %t6114 = extractvalue {i64, i1} %t6113, 0
  %t6115 = extractvalue {i64, i1} %t6113, 1
  br i1 %t6115, label %fixslow1259, label %fixmerge1260
fixslow1259:
  %t6116 = call i64 @rt_add(i64 %t6109, i64 %a0)
  br label %fixmerge1260
fixmerge1260:
  %t6117 = phi i64 [ %t6114, %fixfast1258 ], [ %t6116, %fixslow1259 ]
  %t6118 = and i64 %self, -8
  %t6119 = inttoptr i64 %t6118 to ptr
  %t6120 = getelementptr i64, ptr %t6119, i64 3
  %t6121 = load i64, ptr %t6120
  %t6122 = and i64 %self, -8
  %t6123 = inttoptr i64 %t6122 to ptr
  %t6124 = getelementptr i64, ptr %t6123, i64 4
  %t6125 = load i64, ptr %t6124
  %t6126 = or i64 %t6125, %a0
  %t6127 = and i64 %t6126, 7
  %t6128 = icmp eq i64 %t6127, 0
  br i1 %t6128, label %fixfast1261, label %fixslow1262
fixfast1261:
  %t6129 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6125, i64 %a0)
  %t6130 = extractvalue {i64, i1} %t6129, 0
  %t6131 = extractvalue {i64, i1} %t6129, 1
  br i1 %t6131, label %fixslow1262, label %fixmerge1263
fixslow1262:
  %t6132 = call i64 @rt_add(i64 %t6125, i64 %a0)
  br label %fixmerge1263
fixmerge1263:
  %t6133 = phi i64 [ %t6130, %fixfast1261 ], [ %t6132, %fixslow1262 ]
  %t6134 = call i64 @rt_string_ref(i64 %t6121, i64 %t6133)
  %t6135 = call i64 @rt_string_set(i64 %t6105, i64 %t6117, i64 %t6134)
  %t6136 = or i64 %a0, 8
  %t6137 = and i64 %t6136, 7
  %t6138 = icmp eq i64 %t6137, 0
  br i1 %t6138, label %fixfast1264, label %fixslow1265
fixfast1264:
  %t6139 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6140 = extractvalue {i64, i1} %t6139, 0
  %t6141 = extractvalue {i64, i1} %t6139, 1
  br i1 %t6141, label %fixslow1265, label %fixmerge1266
fixslow1265:
  %t6142 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1266
fixmerge1266:
  %t6143 = phi i64 [ %t6140, %fixfast1264 ], [ %t6142, %fixslow1265 ]
  %t6144 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 1, i64 %t6143, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6144
}

define fastcc i64 @"scheme.base:code_1127"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6145 = icmp eq i64 %argc, 1
  br i1 %t6145, label %argok1268, label %arityerr1267
arityerr1267:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1268:
  %t6146 = and i64 %self, -8
  %t6147 = inttoptr i64 %t6146 to ptr
  %t6148 = getelementptr i64, ptr %t6147, i64 1
  %t6149 = load i64, ptr %t6148
  %t6150 = and i64 %self, -8
  %t6151 = inttoptr i64 %t6150 to ptr
  %t6152 = getelementptr i64, ptr %t6151, i64 2
  %t6153 = load i64, ptr %t6152
  %t6154 = or i64 %t6149, %t6153
  %t6155 = and i64 %t6154, 7
  %t6156 = icmp eq i64 %t6155, 0
  br i1 %t6156, label %fixfast1269, label %fixslow1270
fixfast1269:
  %t6157 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6149, i64 %t6153)
  %t6158 = extractvalue {i64, i1} %t6157, 0
  %t6159 = extractvalue {i64, i1} %t6157, 1
  br i1 %t6159, label %fixslow1270, label %fixmerge1271
fixslow1270:
  %t6160 = call i64 @rt_sub(i64 %t6149, i64 %t6153)
  br label %fixmerge1271
fixmerge1271:
  %t6161 = phi i64 [ %t6158, %fixfast1269 ], [ %t6160, %fixslow1270 ]
  %t6162 = or i64 %a0, %t6161
  %t6163 = and i64 %t6162, 7
  %t6164 = icmp eq i64 %t6163, 0
  br i1 %t6164, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t6165 = icmp eq i64 %a0, %t6161
  %t6166 = select i1 %t6165, i64 257, i64 1
  br label %fixmerge1274
fixslow1273:
  %t6167 = call i64 @rt_num_eq(i64 %a0, i64 %t6161)
  br label %fixmerge1274
fixmerge1274:
  %t6168 = phi i64 [ %t6166, %fixfast1272 ], [ %t6167, %fixslow1273 ]
  %t6169 = icmp ne i64 %t6168, 1
  br i1 %t6169, label %then1275, label %else1276
then1275:
  %t6170 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6170)
  %t6171 = and i64 %t6170, -8
  %t6172 = inttoptr i64 %t6171 to ptr
  %t6173 = load i64, ptr %t6172
  %t6174 = inttoptr i64 %t6173 to ptr
  %t6175 = musttail call fastcc i64 %t6174(i64 %t6170, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6175
else1276:
  %t6176 = and i64 %self, -8
  %t6177 = inttoptr i64 %t6176 to ptr
  %t6178 = getelementptr i64, ptr %t6177, i64 3
  %t6179 = load i64, ptr %t6178
  %t6180 = and i64 %self, -8
  %t6181 = inttoptr i64 %t6180 to ptr
  %t6182 = getelementptr i64, ptr %t6181, i64 4
  %t6183 = load i64, ptr %t6182
  %t6184 = or i64 %t6183, %a0
  %t6185 = and i64 %t6184, 7
  %t6186 = icmp eq i64 %t6185, 0
  br i1 %t6186, label %fixfast1277, label %fixslow1278
fixfast1277:
  %t6187 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6183, i64 %a0)
  %t6188 = extractvalue {i64, i1} %t6187, 0
  %t6189 = extractvalue {i64, i1} %t6187, 1
  br i1 %t6189, label %fixslow1278, label %fixmerge1279
fixslow1278:
  %t6190 = call i64 @rt_add(i64 %t6183, i64 %a0)
  br label %fixmerge1279
fixmerge1279:
  %t6191 = phi i64 [ %t6188, %fixfast1277 ], [ %t6190, %fixslow1278 ]
  %t6192 = and i64 %self, -8
  %t6193 = inttoptr i64 %t6192 to ptr
  %t6194 = getelementptr i64, ptr %t6193, i64 5
  %t6195 = load i64, ptr %t6194
  %t6196 = and i64 %self, -8
  %t6197 = inttoptr i64 %t6196 to ptr
  %t6198 = getelementptr i64, ptr %t6197, i64 2
  %t6199 = load i64, ptr %t6198
  %t6200 = or i64 %t6199, %a0
  %t6201 = and i64 %t6200, 7
  %t6202 = icmp eq i64 %t6201, 0
  br i1 %t6202, label %fixfast1280, label %fixslow1281
fixfast1280:
  %t6203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6199, i64 %a0)
  %t6204 = extractvalue {i64, i1} %t6203, 0
  %t6205 = extractvalue {i64, i1} %t6203, 1
  br i1 %t6205, label %fixslow1281, label %fixmerge1282
fixslow1281:
  %t6206 = call i64 @rt_add(i64 %t6199, i64 %a0)
  br label %fixmerge1282
fixmerge1282:
  %t6207 = phi i64 [ %t6204, %fixfast1280 ], [ %t6206, %fixslow1281 ]
  %t6208 = call i64 @rt_string_ref(i64 %t6195, i64 %t6207)
  %t6209 = call i64 @rt_string_set(i64 %t6179, i64 %t6191, i64 %t6208)
  %t6210 = or i64 %a0, 8
  %t6211 = and i64 %t6210, 7
  %t6212 = icmp eq i64 %t6211, 0
  br i1 %t6212, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t6213 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6214 = extractvalue {i64, i1} %t6213, 0
  %t6215 = extractvalue {i64, i1} %t6213, 1
  br i1 %t6215, label %fixslow1284, label %fixmerge1285
fixslow1284:
  %t6216 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1285
fixmerge1285:
  %t6217 = phi i64 [ %t6214, %fixfast1283 ], [ %t6216, %fixslow1284 ]
  %t6218 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %self, i64 1, i64 %t6217, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6218
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6219 = icmp sge i64 %argc, 3
  br i1 %t6219, label %argok1287, label %arityerr1286
arityerr1286:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1287:
  %t6220 = call ptr @rt_alloc_words(i64 8)
  %t6221 = getelementptr i64, ptr %t6220, i64 0
  store i64 %a0, ptr %t6221
  %t6222 = getelementptr i64, ptr %t6220, i64 1
  store i64 %a1, ptr %t6222
  %t6223 = getelementptr i64, ptr %t6220, i64 2
  store i64 %a2, ptr %t6223
  %t6224 = getelementptr i64, ptr %t6220, i64 3
  store i64 %a3, ptr %t6224
  %t6225 = getelementptr i64, ptr %t6220, i64 4
  store i64 %a4, ptr %t6225
  %t6226 = getelementptr i64, ptr %t6220, i64 5
  store i64 %a5, ptr %t6226
  %t6227 = getelementptr i64, ptr %t6220, i64 6
  store i64 %a6, ptr %t6227
  %t6228 = getelementptr i64, ptr %t6220, i64 7
  store i64 %a7, ptr %t6228
  %t6229 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6220, ptr %overflow)
  %t6230 = call i64 @rt_string_length(i64 %a2)
  %t6231 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6231)
  %t6232 = and i64 %t6231, -8
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = load i64, ptr %t6233
  %t6235 = inttoptr i64 %t6234 to ptr
  %t6236 = call fastcc i64%t6235(i64 %t6231, i64 1, i64 %t6229, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6237 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6237)
  %t6238 = and i64 %t6237, -8
  %t6239 = inttoptr i64 %t6238 to ptr
  %t6240 = load i64, ptr %t6239
  %t6241 = inttoptr i64 %t6240 to ptr
  %t6242 = call fastcc i64%t6241(i64 %t6237, i64 2, i64 %t6229, i64 %t6230, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6243 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6244 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6244)
  %t6245 = and i64 %t6244, -8
  %t6246 = inttoptr i64 %t6245 to ptr
  %t6247 = load i64, ptr %t6246
  %t6248 = inttoptr i64 %t6247 to ptr
  %t6249 = call fastcc i64%t6248(i64 %t6244, i64 4, i64 %t6243, i64 %t6236, i64 %t6242, i64 %t6230, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6250 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6251 = or i64 %t6242, %t6236
  %t6252 = and i64 %t6251, 7
  %t6253 = icmp eq i64 %t6252, 0
  br i1 %t6253, label %fixfast1288, label %fixslow1289
fixfast1288:
  %t6254 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6242, i64 %t6236)
  %t6255 = extractvalue {i64, i1} %t6254, 0
  %t6256 = extractvalue {i64, i1} %t6254, 1
  br i1 %t6256, label %fixslow1289, label %fixmerge1290
fixslow1289:
  %t6257 = call i64 @rt_sub(i64 %t6242, i64 %t6236)
  br label %fixmerge1290
fixmerge1290:
  %t6258 = phi i64 [ %t6255, %fixfast1288 ], [ %t6257, %fixslow1289 ]
  %t6259 = or i64 %a1, %t6258
  %t6260 = and i64 %t6259, 7
  %t6261 = icmp eq i64 %t6260, 0
  br i1 %t6261, label %fixfast1291, label %fixslow1292
fixfast1291:
  %t6262 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6258)
  %t6263 = extractvalue {i64, i1} %t6262, 0
  %t6264 = extractvalue {i64, i1} %t6262, 1
  br i1 %t6264, label %fixslow1292, label %fixmerge1293
fixslow1292:
  %t6265 = call i64 @rt_add(i64 %a1, i64 %t6258)
  br label %fixmerge1293
fixmerge1293:
  %t6266 = phi i64 [ %t6263, %fixfast1291 ], [ %t6265, %fixslow1292 ]
  %t6267 = call i64 @rt_string_length(i64 %a0)
  %t6268 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6268)
  %t6269 = and i64 %t6268, -8
  %t6270 = inttoptr i64 %t6269 to ptr
  %t6271 = load i64, ptr %t6270
  %t6272 = inttoptr i64 %t6271 to ptr
  %t6273 = call fastcc i64%t6272(i64 %t6268, i64 4, i64 %t6250, i64 %a1, i64 %t6266, i64 %t6267, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6274 = or i64 %t6236, %a1
  %t6275 = and i64 %t6274, 7
  %t6276 = icmp eq i64 %t6275, 0
  br i1 %t6276, label %fixfast1294, label %fixslow1295
fixfast1294:
  %t6277 = icmp slt i64 %t6236, %a1
  %t6278 = select i1 %t6277, i64 257, i64 1
  br label %fixmerge1296
fixslow1295:
  %t6279 = call i64 @rt_lt(i64 %t6236, i64 %a1)
  br label %fixmerge1296
fixmerge1296:
  %t6280 = phi i64 [ %t6278, %fixfast1294 ], [ %t6279, %fixslow1295 ]
  %t6281 = icmp ne i64 %t6280, 1
  br i1 %t6281, label %then1297, label %else1298
then1297:
  %t6282 = call ptr @rt_alloc_words(i64 6)
  %t6283 = ptrtoint ptr %t6282 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6282
  %t6284 = or i64 %t6283, 4
  %t6285 = getelementptr i64, ptr %t6282, i64 1
  store i64 %a0, ptr %t6285
  %t6286 = getelementptr i64, ptr %t6282, i64 2
  store i64 %a1, ptr %t6286
  %t6287 = getelementptr i64, ptr %t6282, i64 3
  store i64 %a2, ptr %t6287
  %t6288 = getelementptr i64, ptr %t6282, i64 4
  store i64 %t6236, ptr %t6288
  %t6289 = getelementptr i64, ptr %t6282, i64 5
  store i64 %t6284, ptr %t6289
  %t6290 = or i64 %t6242, %t6236
  %t6291 = and i64 %t6290, 7
  %t6292 = icmp eq i64 %t6291, 0
  br i1 %t6292, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t6293 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6242, i64 %t6236)
  %t6294 = extractvalue {i64, i1} %t6293, 0
  %t6295 = extractvalue {i64, i1} %t6293, 1
  br i1 %t6295, label %fixslow1300, label %fixmerge1301
fixslow1300:
  %t6296 = call i64 @rt_sub(i64 %t6242, i64 %t6236)
  br label %fixmerge1301
fixmerge1301:
  %t6297 = phi i64 [ %t6294, %fixfast1299 ], [ %t6296, %fixslow1300 ]
  %t6298 = or i64 %t6297, 8
  %t6299 = and i64 %t6298, 7
  %t6300 = icmp eq i64 %t6299, 0
  br i1 %t6300, label %fixfast1302, label %fixslow1303
fixfast1302:
  %t6301 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6297, i64 8)
  %t6302 = extractvalue {i64, i1} %t6301, 0
  %t6303 = extractvalue {i64, i1} %t6301, 1
  br i1 %t6303, label %fixslow1303, label %fixmerge1304
fixslow1303:
  %t6304 = call i64 @rt_sub(i64 %t6297, i64 8)
  br label %fixmerge1304
fixmerge1304:
  %t6305 = phi i64 [ %t6302, %fixfast1302 ], [ %t6304, %fixslow1303 ]
  %t6306 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6284, i64 1, i64 %t6305, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6306
else1298:
  %t6307 = call ptr @rt_alloc_words(i64 7)
  %t6308 = ptrtoint ptr %t6307 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1127" to i64), ptr %t6307
  %t6309 = or i64 %t6308, 4
  %t6310 = getelementptr i64, ptr %t6307, i64 1
  store i64 %t6242, ptr %t6310
  %t6311 = getelementptr i64, ptr %t6307, i64 2
  store i64 %t6236, ptr %t6311
  %t6312 = getelementptr i64, ptr %t6307, i64 3
  store i64 %a0, ptr %t6312
  %t6313 = getelementptr i64, ptr %t6307, i64 4
  store i64 %a1, ptr %t6313
  %t6314 = getelementptr i64, ptr %t6307, i64 5
  store i64 %a2, ptr %t6314
  %t6315 = getelementptr i64, ptr %t6307, i64 6
  store i64 %t6309, ptr %t6315
  %t6316 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %t6309, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6316
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6317 = call i64 @rt_string_length(i64 %a2)
  %t6318 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6318)
  %t6319 = and i64 %t6318, -8
  %t6320 = inttoptr i64 %t6319 to ptr
  %t6321 = load i64, ptr %t6320
  %t6322 = inttoptr i64 %t6321 to ptr
  %t6323 = call fastcc i64%t6322(i64 %t6318, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6324 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6324)
  %t6325 = and i64 %t6324, -8
  %t6326 = inttoptr i64 %t6325 to ptr
  %t6327 = load i64, ptr %t6326
  %t6328 = inttoptr i64 %t6327 to ptr
  %t6329 = call fastcc i64%t6328(i64 %t6324, i64 2, i64 2, i64 %t6317, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6330 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6331 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6331)
  %t6332 = and i64 %t6331, -8
  %t6333 = inttoptr i64 %t6332 to ptr
  %t6334 = load i64, ptr %t6333
  %t6335 = inttoptr i64 %t6334 to ptr
  %t6336 = call fastcc i64%t6335(i64 %t6331, i64 4, i64 %t6330, i64 %t6323, i64 %t6329, i64 %t6317, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6337 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6338 = or i64 %t6329, %t6323
  %t6339 = and i64 %t6338, 7
  %t6340 = icmp eq i64 %t6339, 0
  br i1 %t6340, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t6341 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6329, i64 %t6323)
  %t6342 = extractvalue {i64, i1} %t6341, 0
  %t6343 = extractvalue {i64, i1} %t6341, 1
  br i1 %t6343, label %fixslow1306, label %fixmerge1307
fixslow1306:
  %t6344 = call i64 @rt_sub(i64 %t6329, i64 %t6323)
  br label %fixmerge1307
fixmerge1307:
  %t6345 = phi i64 [ %t6342, %fixfast1305 ], [ %t6344, %fixslow1306 ]
  %t6346 = or i64 %a1, %t6345
  %t6347 = and i64 %t6346, 7
  %t6348 = icmp eq i64 %t6347, 0
  br i1 %t6348, label %fixfast1308, label %fixslow1309
fixfast1308:
  %t6349 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6345)
  %t6350 = extractvalue {i64, i1} %t6349, 0
  %t6351 = extractvalue {i64, i1} %t6349, 1
  br i1 %t6351, label %fixslow1309, label %fixmerge1310
fixslow1309:
  %t6352 = call i64 @rt_add(i64 %a1, i64 %t6345)
  br label %fixmerge1310
fixmerge1310:
  %t6353 = phi i64 [ %t6350, %fixfast1308 ], [ %t6352, %fixslow1309 ]
  %t6354 = call i64 @rt_string_length(i64 %a0)
  %t6355 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6355)
  %t6356 = and i64 %t6355, -8
  %t6357 = inttoptr i64 %t6356 to ptr
  %t6358 = load i64, ptr %t6357
  %t6359 = inttoptr i64 %t6358 to ptr
  %t6360 = call fastcc i64%t6359(i64 %t6355, i64 4, i64 %t6337, i64 %a1, i64 %t6353, i64 %t6354, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6361 = or i64 %t6323, %a1
  %t6362 = and i64 %t6361, 7
  %t6363 = icmp eq i64 %t6362, 0
  br i1 %t6363, label %fixfast1311, label %fixslow1312
fixfast1311:
  %t6364 = icmp slt i64 %t6323, %a1
  %t6365 = select i1 %t6364, i64 257, i64 1
  br label %fixmerge1313
fixslow1312:
  %t6366 = call i64 @rt_lt(i64 %t6323, i64 %a1)
  br label %fixmerge1313
fixmerge1313:
  %t6367 = phi i64 [ %t6365, %fixfast1311 ], [ %t6366, %fixslow1312 ]
  %t6368 = icmp ne i64 %t6367, 1
  br i1 %t6368, label %then1314, label %else1315
then1314:
  %t6369 = call ptr @rt_alloc_words(i64 6)
  %t6370 = ptrtoint ptr %t6369 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6369
  %t6371 = or i64 %t6370, 4
  %t6372 = getelementptr i64, ptr %t6369, i64 1
  store i64 %a0, ptr %t6372
  %t6373 = getelementptr i64, ptr %t6369, i64 2
  store i64 %a1, ptr %t6373
  %t6374 = getelementptr i64, ptr %t6369, i64 3
  store i64 %a2, ptr %t6374
  %t6375 = getelementptr i64, ptr %t6369, i64 4
  store i64 %t6323, ptr %t6375
  %t6376 = getelementptr i64, ptr %t6369, i64 5
  store i64 %t6371, ptr %t6376
  %t6377 = or i64 %t6329, %t6323
  %t6378 = and i64 %t6377, 7
  %t6379 = icmp eq i64 %t6378, 0
  br i1 %t6379, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t6380 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6329, i64 %t6323)
  %t6381 = extractvalue {i64, i1} %t6380, 0
  %t6382 = extractvalue {i64, i1} %t6380, 1
  br i1 %t6382, label %fixslow1317, label %fixmerge1318
fixslow1317:
  %t6383 = call i64 @rt_sub(i64 %t6329, i64 %t6323)
  br label %fixmerge1318
fixmerge1318:
  %t6384 = phi i64 [ %t6381, %fixfast1316 ], [ %t6383, %fixslow1317 ]
  %t6385 = or i64 %t6384, 8
  %t6386 = and i64 %t6385, 7
  %t6387 = icmp eq i64 %t6386, 0
  br i1 %t6387, label %fixfast1319, label %fixslow1320
fixfast1319:
  %t6388 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6384, i64 8)
  %t6389 = extractvalue {i64, i1} %t6388, 0
  %t6390 = extractvalue {i64, i1} %t6388, 1
  br i1 %t6390, label %fixslow1320, label %fixmerge1321
fixslow1320:
  %t6391 = call i64 @rt_sub(i64 %t6384, i64 8)
  br label %fixmerge1321
fixmerge1321:
  %t6392 = phi i64 [ %t6389, %fixfast1319 ], [ %t6391, %fixslow1320 ]
  %t6393 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6371, i64 1, i64 %t6392, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6393
else1315:
  %t6394 = call ptr @rt_alloc_words(i64 7)
  %t6395 = ptrtoint ptr %t6394 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1127" to i64), ptr %t6394
  %t6396 = or i64 %t6395, 4
  %t6397 = getelementptr i64, ptr %t6394, i64 1
  store i64 %t6329, ptr %t6397
  %t6398 = getelementptr i64, ptr %t6394, i64 2
  store i64 %t6323, ptr %t6398
  %t6399 = getelementptr i64, ptr %t6394, i64 3
  store i64 %a0, ptr %t6399
  %t6400 = getelementptr i64, ptr %t6394, i64 4
  store i64 %a1, ptr %t6400
  %t6401 = getelementptr i64, ptr %t6394, i64 5
  store i64 %a2, ptr %t6401
  %t6402 = getelementptr i64, ptr %t6394, i64 6
  store i64 %t6396, ptr %t6402
  %t6403 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %t6396, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6403
}

define fastcc i64 @"scheme.base:code_1140"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6408 = icmp eq i64 %argc, 1
  br i1 %t6408, label %argok1323, label %arityerr1322
arityerr1322:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1323:
  %t6409 = and i64 %self, -8
  %t6410 = inttoptr i64 %t6409 to ptr
  %t6411 = getelementptr i64, ptr %t6410, i64 1
  %t6412 = load i64, ptr %t6411
  %t6413 = or i64 %a0, %t6412
  %t6414 = and i64 %t6413, 7
  %t6415 = icmp eq i64 %t6414, 0
  br i1 %t6415, label %fixfast1324, label %fixslow1325
fixfast1324:
  %t6416 = icmp eq i64 %a0, %t6412
  %t6417 = select i1 %t6416, i64 257, i64 1
  br label %fixmerge1326
fixslow1325:
  %t6418 = call i64 @rt_num_eq(i64 %a0, i64 %t6412)
  br label %fixmerge1326
fixmerge1326:
  %t6419 = phi i64 [ %t6417, %fixfast1324 ], [ %t6418, %fixslow1325 ]
  %t6420 = icmp ne i64 %t6419, 1
  br i1 %t6420, label %then1327, label %else1328
then1327:
  %t6421 = and i64 %self, -8
  %t6422 = inttoptr i64 %t6421 to ptr
  %t6423 = getelementptr i64, ptr %t6422, i64 2
  %t6424 = load i64, ptr %t6423
  ret i64 %t6424
else1328:
  %t6425 = and i64 %self, -8
  %t6426 = inttoptr i64 %t6425 to ptr
  %t6427 = getelementptr i64, ptr %t6426, i64 2
  %t6428 = load i64, ptr %t6427
  %t6429 = and i64 %self, -8
  %t6430 = inttoptr i64 %t6429 to ptr
  %t6431 = getelementptr i64, ptr %t6430, i64 3
  %t6432 = load i64, ptr %t6431
  %t6433 = or i64 %a0, %t6432
  %t6434 = and i64 %t6433, 7
  %t6435 = icmp eq i64 %t6434, 0
  br i1 %t6435, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t6436 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6432)
  %t6437 = extractvalue {i64, i1} %t6436, 0
  %t6438 = extractvalue {i64, i1} %t6436, 1
  br i1 %t6438, label %fixslow1330, label %fixmerge1331
fixslow1330:
  %t6439 = call i64 @rt_sub(i64 %a0, i64 %t6432)
  br label %fixmerge1331
fixmerge1331:
  %t6440 = phi i64 [ %t6437, %fixfast1329 ], [ %t6439, %fixslow1330 ]
  %t6441 = and i64 %self, -8
  %t6442 = inttoptr i64 %t6441 to ptr
  %t6443 = getelementptr i64, ptr %t6442, i64 4
  %t6444 = load i64, ptr %t6443
  %t6445 = call i64 @rt_bytevector_u8_ref(i64 %t6444, i64 %a0)
  %t6446 = call i64 @rt_bytevector_u8_set(i64 %t6428, i64 %t6440, i64 %t6445)
  %t6447 = or i64 %a0, 8
  %t6448 = and i64 %t6447, 7
  %t6449 = icmp eq i64 %t6448, 0
  br i1 %t6449, label %fixfast1332, label %fixslow1333
fixfast1332:
  %t6450 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6451 = extractvalue {i64, i1} %t6450, 0
  %t6452 = extractvalue {i64, i1} %t6450, 1
  br i1 %t6452, label %fixslow1333, label %fixmerge1334
fixslow1333:
  %t6453 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1334
fixmerge1334:
  %t6454 = phi i64 [ %t6451, %fixfast1332 ], [ %t6453, %fixslow1333 ]
  %t6455 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %self, i64 1, i64 %t6454, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6455
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6456 = icmp sge i64 %argc, 1
  br i1 %t6456, label %argok1336, label %arityerr1335
arityerr1335:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1336:
  %t6457 = call ptr @rt_alloc_words(i64 8)
  %t6458 = getelementptr i64, ptr %t6457, i64 0
  store i64 %a0, ptr %t6458
  %t6459 = getelementptr i64, ptr %t6457, i64 1
  store i64 %a1, ptr %t6459
  %t6460 = getelementptr i64, ptr %t6457, i64 2
  store i64 %a2, ptr %t6460
  %t6461 = getelementptr i64, ptr %t6457, i64 3
  store i64 %a3, ptr %t6461
  %t6462 = getelementptr i64, ptr %t6457, i64 4
  store i64 %a4, ptr %t6462
  %t6463 = getelementptr i64, ptr %t6457, i64 5
  store i64 %a5, ptr %t6463
  %t6464 = getelementptr i64, ptr %t6457, i64 6
  store i64 %a6, ptr %t6464
  %t6465 = getelementptr i64, ptr %t6457, i64 7
  store i64 %a7, ptr %t6465
  %t6466 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6457, ptr %overflow)
  %t6467 = call i64 @rt_bytevector_length(i64 %a0)
  %t6468 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6468)
  %t6469 = and i64 %t6468, -8
  %t6470 = inttoptr i64 %t6469 to ptr
  %t6471 = load i64, ptr %t6470
  %t6472 = inttoptr i64 %t6471 to ptr
  %t6473 = call fastcc i64%t6472(i64 %t6468, i64 1, i64 %t6466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6474 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6474)
  %t6475 = and i64 %t6474, -8
  %t6476 = inttoptr i64 %t6475 to ptr
  %t6477 = load i64, ptr %t6476
  %t6478 = inttoptr i64 %t6477 to ptr
  %t6479 = call fastcc i64%t6478(i64 %t6474, i64 2, i64 %t6466, i64 %t6467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6480 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6481 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6481)
  %t6482 = and i64 %t6481, -8
  %t6483 = inttoptr i64 %t6482 to ptr
  %t6484 = load i64, ptr %t6483
  %t6485 = inttoptr i64 %t6484 to ptr
  %t6486 = call fastcc i64%t6485(i64 %t6481, i64 4, i64 %t6480, i64 %t6473, i64 %t6479, i64 %t6467, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6487 = or i64 %t6479, %t6473
  %t6488 = and i64 %t6487, 7
  %t6489 = icmp eq i64 %t6488, 0
  br i1 %t6489, label %fixfast1337, label %fixslow1338
fixfast1337:
  %t6490 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6479, i64 %t6473)
  %t6491 = extractvalue {i64, i1} %t6490, 0
  %t6492 = extractvalue {i64, i1} %t6490, 1
  br i1 %t6492, label %fixslow1338, label %fixmerge1339
fixslow1338:
  %t6493 = call i64 @rt_sub(i64 %t6479, i64 %t6473)
  br label %fixmerge1339
fixmerge1339:
  %t6494 = phi i64 [ %t6491, %fixfast1337 ], [ %t6493, %fixslow1338 ]
  %t6495 = call i64 @rt_make_bytevector(i64 %t6494, i64 0)
  %t6496 = call ptr @rt_alloc_words(i64 6)
  %t6497 = ptrtoint ptr %t6496 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1140" to i64), ptr %t6496
  %t6498 = or i64 %t6497, 4
  %t6499 = getelementptr i64, ptr %t6496, i64 1
  store i64 %t6479, ptr %t6499
  %t6500 = getelementptr i64, ptr %t6496, i64 2
  store i64 %t6495, ptr %t6500
  %t6501 = getelementptr i64, ptr %t6496, i64 3
  store i64 %t6473, ptr %t6501
  %t6502 = getelementptr i64, ptr %t6496, i64 4
  store i64 %a0, ptr %t6502
  %t6503 = getelementptr i64, ptr %t6496, i64 5
  store i64 %t6498, ptr %t6503
  %t6504 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %t6498, i64 1, i64 %t6473, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6504
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6505 = call i64 @rt_bytevector_length(i64 %a0)
  %t6506 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6506)
  %t6507 = and i64 %t6506, -8
  %t6508 = inttoptr i64 %t6507 to ptr
  %t6509 = load i64, ptr %t6508
  %t6510 = inttoptr i64 %t6509 to ptr
  %t6511 = call fastcc i64%t6510(i64 %t6506, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6512 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6512)
  %t6513 = and i64 %t6512, -8
  %t6514 = inttoptr i64 %t6513 to ptr
  %t6515 = load i64, ptr %t6514
  %t6516 = inttoptr i64 %t6515 to ptr
  %t6517 = call fastcc i64%t6516(i64 %t6512, i64 2, i64 2, i64 %t6505, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6518 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6519 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6519)
  %t6520 = and i64 %t6519, -8
  %t6521 = inttoptr i64 %t6520 to ptr
  %t6522 = load i64, ptr %t6521
  %t6523 = inttoptr i64 %t6522 to ptr
  %t6524 = call fastcc i64%t6523(i64 %t6519, i64 4, i64 %t6518, i64 %t6511, i64 %t6517, i64 %t6505, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6525 = or i64 %t6517, %t6511
  %t6526 = and i64 %t6525, 7
  %t6527 = icmp eq i64 %t6526, 0
  br i1 %t6527, label %fixfast1340, label %fixslow1341
fixfast1340:
  %t6528 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6517, i64 %t6511)
  %t6529 = extractvalue {i64, i1} %t6528, 0
  %t6530 = extractvalue {i64, i1} %t6528, 1
  br i1 %t6530, label %fixslow1341, label %fixmerge1342
fixslow1341:
  %t6531 = call i64 @rt_sub(i64 %t6517, i64 %t6511)
  br label %fixmerge1342
fixmerge1342:
  %t6532 = phi i64 [ %t6529, %fixfast1340 ], [ %t6531, %fixslow1341 ]
  %t6533 = call i64 @rt_make_bytevector(i64 %t6532, i64 0)
  %t6534 = call ptr @rt_alloc_words(i64 6)
  %t6535 = ptrtoint ptr %t6534 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1140" to i64), ptr %t6534
  %t6536 = or i64 %t6535, 4
  %t6537 = getelementptr i64, ptr %t6534, i64 1
  store i64 %t6517, ptr %t6537
  %t6538 = getelementptr i64, ptr %t6534, i64 2
  store i64 %t6533, ptr %t6538
  %t6539 = getelementptr i64, ptr %t6534, i64 3
  store i64 %t6511, ptr %t6539
  %t6540 = getelementptr i64, ptr %t6534, i64 4
  store i64 %a0, ptr %t6540
  %t6541 = getelementptr i64, ptr %t6534, i64 5
  store i64 %t6536, ptr %t6541
  %t6542 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %t6536, i64 1, i64 %t6511, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6542
}

define fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6547 = icmp eq i64 %argc, 1
  br i1 %t6547, label %argok1344, label %arityerr1343
arityerr1343:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1344:
  %t6548 = or i64 %a0, 0
  %t6549 = and i64 %t6548, 7
  %t6550 = icmp eq i64 %t6549, 0
  br i1 %t6550, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t6551 = icmp slt i64 %a0, 0
  %t6552 = select i1 %t6551, i64 257, i64 1
  br label %fixmerge1347
fixslow1346:
  %t6553 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1347
fixmerge1347:
  %t6554 = phi i64 [ %t6552, %fixfast1345 ], [ %t6553, %fixslow1346 ]
  %t6555 = icmp ne i64 %t6554, 1
  br i1 %t6555, label %then1348, label %else1349
then1348:
  %t6556 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6556)
  %t6557 = and i64 %t6556, -8
  %t6558 = inttoptr i64 %t6557 to ptr
  %t6559 = load i64, ptr %t6558
  %t6560 = inttoptr i64 %t6559 to ptr
  %t6561 = musttail call fastcc i64 %t6560(i64 %t6556, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6561
else1349:
  %t6562 = and i64 %self, -8
  %t6563 = inttoptr i64 %t6562 to ptr
  %t6564 = getelementptr i64, ptr %t6563, i64 1
  %t6565 = load i64, ptr %t6564
  %t6566 = and i64 %self, -8
  %t6567 = inttoptr i64 %t6566 to ptr
  %t6568 = getelementptr i64, ptr %t6567, i64 2
  %t6569 = load i64, ptr %t6568
  %t6570 = or i64 %t6569, %a0
  %t6571 = and i64 %t6570, 7
  %t6572 = icmp eq i64 %t6571, 0
  br i1 %t6572, label %fixfast1350, label %fixslow1351
fixfast1350:
  %t6573 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6569, i64 %a0)
  %t6574 = extractvalue {i64, i1} %t6573, 0
  %t6575 = extractvalue {i64, i1} %t6573, 1
  br i1 %t6575, label %fixslow1351, label %fixmerge1352
fixslow1351:
  %t6576 = call i64 @rt_add(i64 %t6569, i64 %a0)
  br label %fixmerge1352
fixmerge1352:
  %t6577 = phi i64 [ %t6574, %fixfast1350 ], [ %t6576, %fixslow1351 ]
  %t6578 = and i64 %self, -8
  %t6579 = inttoptr i64 %t6578 to ptr
  %t6580 = getelementptr i64, ptr %t6579, i64 3
  %t6581 = load i64, ptr %t6580
  %t6582 = and i64 %self, -8
  %t6583 = inttoptr i64 %t6582 to ptr
  %t6584 = getelementptr i64, ptr %t6583, i64 4
  %t6585 = load i64, ptr %t6584
  %t6586 = or i64 %t6585, %a0
  %t6587 = and i64 %t6586, 7
  %t6588 = icmp eq i64 %t6587, 0
  br i1 %t6588, label %fixfast1353, label %fixslow1354
fixfast1353:
  %t6589 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6585, i64 %a0)
  %t6590 = extractvalue {i64, i1} %t6589, 0
  %t6591 = extractvalue {i64, i1} %t6589, 1
  br i1 %t6591, label %fixslow1354, label %fixmerge1355
fixslow1354:
  %t6592 = call i64 @rt_add(i64 %t6585, i64 %a0)
  br label %fixmerge1355
fixmerge1355:
  %t6593 = phi i64 [ %t6590, %fixfast1353 ], [ %t6592, %fixslow1354 ]
  %t6594 = call i64 @rt_bytevector_u8_ref(i64 %t6581, i64 %t6593)
  %t6595 = call i64 @rt_bytevector_u8_set(i64 %t6565, i64 %t6577, i64 %t6594)
  %t6596 = or i64 %a0, 8
  %t6597 = and i64 %t6596, 7
  %t6598 = icmp eq i64 %t6597, 0
  br i1 %t6598, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t6599 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6600 = extractvalue {i64, i1} %t6599, 0
  %t6601 = extractvalue {i64, i1} %t6599, 1
  br i1 %t6601, label %fixslow1357, label %fixmerge1358
fixslow1357:
  %t6602 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1358
fixmerge1358:
  %t6603 = phi i64 [ %t6600, %fixfast1356 ], [ %t6602, %fixslow1357 ]
  %t6604 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 1, i64 %t6603, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6604
}

define fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6605 = icmp eq i64 %argc, 1
  br i1 %t6605, label %argok1360, label %arityerr1359
arityerr1359:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1360:
  %t6606 = and i64 %self, -8
  %t6607 = inttoptr i64 %t6606 to ptr
  %t6608 = getelementptr i64, ptr %t6607, i64 1
  %t6609 = load i64, ptr %t6608
  %t6610 = and i64 %self, -8
  %t6611 = inttoptr i64 %t6610 to ptr
  %t6612 = getelementptr i64, ptr %t6611, i64 2
  %t6613 = load i64, ptr %t6612
  %t6614 = or i64 %t6609, %t6613
  %t6615 = and i64 %t6614, 7
  %t6616 = icmp eq i64 %t6615, 0
  br i1 %t6616, label %fixfast1361, label %fixslow1362
fixfast1361:
  %t6617 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6609, i64 %t6613)
  %t6618 = extractvalue {i64, i1} %t6617, 0
  %t6619 = extractvalue {i64, i1} %t6617, 1
  br i1 %t6619, label %fixslow1362, label %fixmerge1363
fixslow1362:
  %t6620 = call i64 @rt_sub(i64 %t6609, i64 %t6613)
  br label %fixmerge1363
fixmerge1363:
  %t6621 = phi i64 [ %t6618, %fixfast1361 ], [ %t6620, %fixslow1362 ]
  %t6622 = or i64 %a0, %t6621
  %t6623 = and i64 %t6622, 7
  %t6624 = icmp eq i64 %t6623, 0
  br i1 %t6624, label %fixfast1364, label %fixslow1365
fixfast1364:
  %t6625 = icmp eq i64 %a0, %t6621
  %t6626 = select i1 %t6625, i64 257, i64 1
  br label %fixmerge1366
fixslow1365:
  %t6627 = call i64 @rt_num_eq(i64 %a0, i64 %t6621)
  br label %fixmerge1366
fixmerge1366:
  %t6628 = phi i64 [ %t6626, %fixfast1364 ], [ %t6627, %fixslow1365 ]
  %t6629 = icmp ne i64 %t6628, 1
  br i1 %t6629, label %then1367, label %else1368
then1367:
  %t6630 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6630)
  %t6631 = and i64 %t6630, -8
  %t6632 = inttoptr i64 %t6631 to ptr
  %t6633 = load i64, ptr %t6632
  %t6634 = inttoptr i64 %t6633 to ptr
  %t6635 = musttail call fastcc i64 %t6634(i64 %t6630, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6635
else1368:
  %t6636 = and i64 %self, -8
  %t6637 = inttoptr i64 %t6636 to ptr
  %t6638 = getelementptr i64, ptr %t6637, i64 3
  %t6639 = load i64, ptr %t6638
  %t6640 = and i64 %self, -8
  %t6641 = inttoptr i64 %t6640 to ptr
  %t6642 = getelementptr i64, ptr %t6641, i64 4
  %t6643 = load i64, ptr %t6642
  %t6644 = or i64 %t6643, %a0
  %t6645 = and i64 %t6644, 7
  %t6646 = icmp eq i64 %t6645, 0
  br i1 %t6646, label %fixfast1369, label %fixslow1370
fixfast1369:
  %t6647 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6643, i64 %a0)
  %t6648 = extractvalue {i64, i1} %t6647, 0
  %t6649 = extractvalue {i64, i1} %t6647, 1
  br i1 %t6649, label %fixslow1370, label %fixmerge1371
fixslow1370:
  %t6650 = call i64 @rt_add(i64 %t6643, i64 %a0)
  br label %fixmerge1371
fixmerge1371:
  %t6651 = phi i64 [ %t6648, %fixfast1369 ], [ %t6650, %fixslow1370 ]
  %t6652 = and i64 %self, -8
  %t6653 = inttoptr i64 %t6652 to ptr
  %t6654 = getelementptr i64, ptr %t6653, i64 5
  %t6655 = load i64, ptr %t6654
  %t6656 = and i64 %self, -8
  %t6657 = inttoptr i64 %t6656 to ptr
  %t6658 = getelementptr i64, ptr %t6657, i64 2
  %t6659 = load i64, ptr %t6658
  %t6660 = or i64 %t6659, %a0
  %t6661 = and i64 %t6660, 7
  %t6662 = icmp eq i64 %t6661, 0
  br i1 %t6662, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t6663 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6659, i64 %a0)
  %t6664 = extractvalue {i64, i1} %t6663, 0
  %t6665 = extractvalue {i64, i1} %t6663, 1
  br i1 %t6665, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t6666 = call i64 @rt_add(i64 %t6659, i64 %a0)
  br label %fixmerge1374
fixmerge1374:
  %t6667 = phi i64 [ %t6664, %fixfast1372 ], [ %t6666, %fixslow1373 ]
  %t6668 = call i64 @rt_bytevector_u8_ref(i64 %t6655, i64 %t6667)
  %t6669 = call i64 @rt_bytevector_u8_set(i64 %t6639, i64 %t6651, i64 %t6668)
  %t6670 = or i64 %a0, 8
  %t6671 = and i64 %t6670, 7
  %t6672 = icmp eq i64 %t6671, 0
  br i1 %t6672, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t6673 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6674 = extractvalue {i64, i1} %t6673, 0
  %t6675 = extractvalue {i64, i1} %t6673, 1
  br i1 %t6675, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t6676 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1377
fixmerge1377:
  %t6677 = phi i64 [ %t6674, %fixfast1375 ], [ %t6676, %fixslow1376 ]
  %t6678 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 1, i64 %t6677, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6678
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6679 = icmp sge i64 %argc, 3
  br i1 %t6679, label %argok1379, label %arityerr1378
arityerr1378:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1379:
  %t6680 = call ptr @rt_alloc_words(i64 8)
  %t6681 = getelementptr i64, ptr %t6680, i64 0
  store i64 %a0, ptr %t6681
  %t6682 = getelementptr i64, ptr %t6680, i64 1
  store i64 %a1, ptr %t6682
  %t6683 = getelementptr i64, ptr %t6680, i64 2
  store i64 %a2, ptr %t6683
  %t6684 = getelementptr i64, ptr %t6680, i64 3
  store i64 %a3, ptr %t6684
  %t6685 = getelementptr i64, ptr %t6680, i64 4
  store i64 %a4, ptr %t6685
  %t6686 = getelementptr i64, ptr %t6680, i64 5
  store i64 %a5, ptr %t6686
  %t6687 = getelementptr i64, ptr %t6680, i64 6
  store i64 %a6, ptr %t6687
  %t6688 = getelementptr i64, ptr %t6680, i64 7
  store i64 %a7, ptr %t6688
  %t6689 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6680, ptr %overflow)
  %t6690 = call i64 @rt_bytevector_length(i64 %a2)
  %t6691 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6691)
  %t6692 = and i64 %t6691, -8
  %t6693 = inttoptr i64 %t6692 to ptr
  %t6694 = load i64, ptr %t6693
  %t6695 = inttoptr i64 %t6694 to ptr
  %t6696 = call fastcc i64%t6695(i64 %t6691, i64 1, i64 %t6689, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6697 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6697)
  %t6698 = and i64 %t6697, -8
  %t6699 = inttoptr i64 %t6698 to ptr
  %t6700 = load i64, ptr %t6699
  %t6701 = inttoptr i64 %t6700 to ptr
  %t6702 = call fastcc i64%t6701(i64 %t6697, i64 2, i64 %t6689, i64 %t6690, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6703 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6704 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6704)
  %t6705 = and i64 %t6704, -8
  %t6706 = inttoptr i64 %t6705 to ptr
  %t6707 = load i64, ptr %t6706
  %t6708 = inttoptr i64 %t6707 to ptr
  %t6709 = call fastcc i64%t6708(i64 %t6704, i64 4, i64 %t6703, i64 %t6696, i64 %t6702, i64 %t6690, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6710 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6711 = or i64 %t6702, %t6696
  %t6712 = and i64 %t6711, 7
  %t6713 = icmp eq i64 %t6712, 0
  br i1 %t6713, label %fixfast1380, label %fixslow1381
fixfast1380:
  %t6714 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6702, i64 %t6696)
  %t6715 = extractvalue {i64, i1} %t6714, 0
  %t6716 = extractvalue {i64, i1} %t6714, 1
  br i1 %t6716, label %fixslow1381, label %fixmerge1382
fixslow1381:
  %t6717 = call i64 @rt_sub(i64 %t6702, i64 %t6696)
  br label %fixmerge1382
fixmerge1382:
  %t6718 = phi i64 [ %t6715, %fixfast1380 ], [ %t6717, %fixslow1381 ]
  %t6719 = or i64 %a1, %t6718
  %t6720 = and i64 %t6719, 7
  %t6721 = icmp eq i64 %t6720, 0
  br i1 %t6721, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t6722 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6718)
  %t6723 = extractvalue {i64, i1} %t6722, 0
  %t6724 = extractvalue {i64, i1} %t6722, 1
  br i1 %t6724, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t6725 = call i64 @rt_add(i64 %a1, i64 %t6718)
  br label %fixmerge1385
fixmerge1385:
  %t6726 = phi i64 [ %t6723, %fixfast1383 ], [ %t6725, %fixslow1384 ]
  %t6727 = call i64 @rt_bytevector_length(i64 %a0)
  %t6728 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6728)
  %t6729 = and i64 %t6728, -8
  %t6730 = inttoptr i64 %t6729 to ptr
  %t6731 = load i64, ptr %t6730
  %t6732 = inttoptr i64 %t6731 to ptr
  %t6733 = call fastcc i64%t6732(i64 %t6728, i64 4, i64 %t6710, i64 %a1, i64 %t6726, i64 %t6727, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6734 = or i64 %t6696, %a1
  %t6735 = and i64 %t6734, 7
  %t6736 = icmp eq i64 %t6735, 0
  br i1 %t6736, label %fixfast1386, label %fixslow1387
fixfast1386:
  %t6737 = icmp slt i64 %t6696, %a1
  %t6738 = select i1 %t6737, i64 257, i64 1
  br label %fixmerge1388
fixslow1387:
  %t6739 = call i64 @rt_lt(i64 %t6696, i64 %a1)
  br label %fixmerge1388
fixmerge1388:
  %t6740 = phi i64 [ %t6738, %fixfast1386 ], [ %t6739, %fixslow1387 ]
  %t6741 = icmp ne i64 %t6740, 1
  br i1 %t6741, label %then1389, label %else1390
then1389:
  %t6742 = call ptr @rt_alloc_words(i64 6)
  %t6743 = ptrtoint ptr %t6742 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6742
  %t6744 = or i64 %t6743, 4
  %t6745 = getelementptr i64, ptr %t6742, i64 1
  store i64 %a0, ptr %t6745
  %t6746 = getelementptr i64, ptr %t6742, i64 2
  store i64 %a1, ptr %t6746
  %t6747 = getelementptr i64, ptr %t6742, i64 3
  store i64 %a2, ptr %t6747
  %t6748 = getelementptr i64, ptr %t6742, i64 4
  store i64 %t6696, ptr %t6748
  %t6749 = getelementptr i64, ptr %t6742, i64 5
  store i64 %t6744, ptr %t6749
  %t6750 = or i64 %t6702, %t6696
  %t6751 = and i64 %t6750, 7
  %t6752 = icmp eq i64 %t6751, 0
  br i1 %t6752, label %fixfast1391, label %fixslow1392
fixfast1391:
  %t6753 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6702, i64 %t6696)
  %t6754 = extractvalue {i64, i1} %t6753, 0
  %t6755 = extractvalue {i64, i1} %t6753, 1
  br i1 %t6755, label %fixslow1392, label %fixmerge1393
fixslow1392:
  %t6756 = call i64 @rt_sub(i64 %t6702, i64 %t6696)
  br label %fixmerge1393
fixmerge1393:
  %t6757 = phi i64 [ %t6754, %fixfast1391 ], [ %t6756, %fixslow1392 ]
  %t6758 = or i64 %t6757, 8
  %t6759 = and i64 %t6758, 7
  %t6760 = icmp eq i64 %t6759, 0
  br i1 %t6760, label %fixfast1394, label %fixslow1395
fixfast1394:
  %t6761 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6757, i64 8)
  %t6762 = extractvalue {i64, i1} %t6761, 0
  %t6763 = extractvalue {i64, i1} %t6761, 1
  br i1 %t6763, label %fixslow1395, label %fixmerge1396
fixslow1395:
  %t6764 = call i64 @rt_sub(i64 %t6757, i64 8)
  br label %fixmerge1396
fixmerge1396:
  %t6765 = phi i64 [ %t6762, %fixfast1394 ], [ %t6764, %fixslow1395 ]
  %t6766 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6744, i64 1, i64 %t6765, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6766
else1390:
  %t6767 = call ptr @rt_alloc_words(i64 7)
  %t6768 = ptrtoint ptr %t6767 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1162" to i64), ptr %t6767
  %t6769 = or i64 %t6768, 4
  %t6770 = getelementptr i64, ptr %t6767, i64 1
  store i64 %t6702, ptr %t6770
  %t6771 = getelementptr i64, ptr %t6767, i64 2
  store i64 %t6696, ptr %t6771
  %t6772 = getelementptr i64, ptr %t6767, i64 3
  store i64 %a0, ptr %t6772
  %t6773 = getelementptr i64, ptr %t6767, i64 4
  store i64 %a1, ptr %t6773
  %t6774 = getelementptr i64, ptr %t6767, i64 5
  store i64 %a2, ptr %t6774
  %t6775 = getelementptr i64, ptr %t6767, i64 6
  store i64 %t6769, ptr %t6775
  %t6776 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %t6769, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6776
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6777 = call i64 @rt_bytevector_length(i64 %a2)
  %t6778 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6778)
  %t6779 = and i64 %t6778, -8
  %t6780 = inttoptr i64 %t6779 to ptr
  %t6781 = load i64, ptr %t6780
  %t6782 = inttoptr i64 %t6781 to ptr
  %t6783 = call fastcc i64%t6782(i64 %t6778, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6784 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6784)
  %t6785 = and i64 %t6784, -8
  %t6786 = inttoptr i64 %t6785 to ptr
  %t6787 = load i64, ptr %t6786
  %t6788 = inttoptr i64 %t6787 to ptr
  %t6789 = call fastcc i64%t6788(i64 %t6784, i64 2, i64 2, i64 %t6777, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6790 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6791 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6791)
  %t6792 = and i64 %t6791, -8
  %t6793 = inttoptr i64 %t6792 to ptr
  %t6794 = load i64, ptr %t6793
  %t6795 = inttoptr i64 %t6794 to ptr
  %t6796 = call fastcc i64%t6795(i64 %t6791, i64 4, i64 %t6790, i64 %t6783, i64 %t6789, i64 %t6777, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6797 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6798 = or i64 %t6789, %t6783
  %t6799 = and i64 %t6798, 7
  %t6800 = icmp eq i64 %t6799, 0
  br i1 %t6800, label %fixfast1397, label %fixslow1398
fixfast1397:
  %t6801 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6789, i64 %t6783)
  %t6802 = extractvalue {i64, i1} %t6801, 0
  %t6803 = extractvalue {i64, i1} %t6801, 1
  br i1 %t6803, label %fixslow1398, label %fixmerge1399
fixslow1398:
  %t6804 = call i64 @rt_sub(i64 %t6789, i64 %t6783)
  br label %fixmerge1399
fixmerge1399:
  %t6805 = phi i64 [ %t6802, %fixfast1397 ], [ %t6804, %fixslow1398 ]
  %t6806 = or i64 %a1, %t6805
  %t6807 = and i64 %t6806, 7
  %t6808 = icmp eq i64 %t6807, 0
  br i1 %t6808, label %fixfast1400, label %fixslow1401
fixfast1400:
  %t6809 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6805)
  %t6810 = extractvalue {i64, i1} %t6809, 0
  %t6811 = extractvalue {i64, i1} %t6809, 1
  br i1 %t6811, label %fixslow1401, label %fixmerge1402
fixslow1401:
  %t6812 = call i64 @rt_add(i64 %a1, i64 %t6805)
  br label %fixmerge1402
fixmerge1402:
  %t6813 = phi i64 [ %t6810, %fixfast1400 ], [ %t6812, %fixslow1401 ]
  %t6814 = call i64 @rt_bytevector_length(i64 %a0)
  %t6815 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6815)
  %t6816 = and i64 %t6815, -8
  %t6817 = inttoptr i64 %t6816 to ptr
  %t6818 = load i64, ptr %t6817
  %t6819 = inttoptr i64 %t6818 to ptr
  %t6820 = call fastcc i64%t6819(i64 %t6815, i64 4, i64 %t6797, i64 %a1, i64 %t6813, i64 %t6814, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6821 = or i64 %t6783, %a1
  %t6822 = and i64 %t6821, 7
  %t6823 = icmp eq i64 %t6822, 0
  br i1 %t6823, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t6824 = icmp slt i64 %t6783, %a1
  %t6825 = select i1 %t6824, i64 257, i64 1
  br label %fixmerge1405
fixslow1404:
  %t6826 = call i64 @rt_lt(i64 %t6783, i64 %a1)
  br label %fixmerge1405
fixmerge1405:
  %t6827 = phi i64 [ %t6825, %fixfast1403 ], [ %t6826, %fixslow1404 ]
  %t6828 = icmp ne i64 %t6827, 1
  br i1 %t6828, label %then1406, label %else1407
then1406:
  %t6829 = call ptr @rt_alloc_words(i64 6)
  %t6830 = ptrtoint ptr %t6829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6829
  %t6831 = or i64 %t6830, 4
  %t6832 = getelementptr i64, ptr %t6829, i64 1
  store i64 %a0, ptr %t6832
  %t6833 = getelementptr i64, ptr %t6829, i64 2
  store i64 %a1, ptr %t6833
  %t6834 = getelementptr i64, ptr %t6829, i64 3
  store i64 %a2, ptr %t6834
  %t6835 = getelementptr i64, ptr %t6829, i64 4
  store i64 %t6783, ptr %t6835
  %t6836 = getelementptr i64, ptr %t6829, i64 5
  store i64 %t6831, ptr %t6836
  %t6837 = or i64 %t6789, %t6783
  %t6838 = and i64 %t6837, 7
  %t6839 = icmp eq i64 %t6838, 0
  br i1 %t6839, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6840 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6789, i64 %t6783)
  %t6841 = extractvalue {i64, i1} %t6840, 0
  %t6842 = extractvalue {i64, i1} %t6840, 1
  br i1 %t6842, label %fixslow1409, label %fixmerge1410
fixslow1409:
  %t6843 = call i64 @rt_sub(i64 %t6789, i64 %t6783)
  br label %fixmerge1410
fixmerge1410:
  %t6844 = phi i64 [ %t6841, %fixfast1408 ], [ %t6843, %fixslow1409 ]
  %t6845 = or i64 %t6844, 8
  %t6846 = and i64 %t6845, 7
  %t6847 = icmp eq i64 %t6846, 0
  br i1 %t6847, label %fixfast1411, label %fixslow1412
fixfast1411:
  %t6848 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6844, i64 8)
  %t6849 = extractvalue {i64, i1} %t6848, 0
  %t6850 = extractvalue {i64, i1} %t6848, 1
  br i1 %t6850, label %fixslow1412, label %fixmerge1413
fixslow1412:
  %t6851 = call i64 @rt_sub(i64 %t6844, i64 8)
  br label %fixmerge1413
fixmerge1413:
  %t6852 = phi i64 [ %t6849, %fixfast1411 ], [ %t6851, %fixslow1412 ]
  %t6853 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6831, i64 1, i64 %t6852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6853
else1407:
  %t6854 = call ptr @rt_alloc_words(i64 7)
  %t6855 = ptrtoint ptr %t6854 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1162" to i64), ptr %t6854
  %t6856 = or i64 %t6855, 4
  %t6857 = getelementptr i64, ptr %t6854, i64 1
  store i64 %t6789, ptr %t6857
  %t6858 = getelementptr i64, ptr %t6854, i64 2
  store i64 %t6783, ptr %t6858
  %t6859 = getelementptr i64, ptr %t6854, i64 3
  store i64 %a0, ptr %t6859
  %t6860 = getelementptr i64, ptr %t6854, i64 4
  store i64 %a1, ptr %t6860
  %t6861 = getelementptr i64, ptr %t6854, i64 5
  store i64 %a2, ptr %t6861
  %t6862 = getelementptr i64, ptr %t6854, i64 6
  store i64 %t6856, ptr %t6862
  %t6863 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %t6856, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6863
}

define fastcc i64 @"scheme.base:code_1178"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6868 = icmp eq i64 %argc, 1
  br i1 %t6868, label %argok1415, label %arityerr1414
arityerr1414:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1415:
  %t6869 = and i64 %self, -8
  %t6870 = inttoptr i64 %t6869 to ptr
  %t6871 = getelementptr i64, ptr %t6870, i64 1
  %t6872 = load i64, ptr %t6871
  %t6873 = or i64 %a0, %t6872
  %t6874 = and i64 %t6873, 7
  %t6875 = icmp eq i64 %t6874, 0
  br i1 %t6875, label %fixfast1416, label %fixslow1417
fixfast1416:
  %t6876 = icmp eq i64 %a0, %t6872
  %t6877 = select i1 %t6876, i64 257, i64 1
  br label %fixmerge1418
fixslow1417:
  %t6878 = call i64 @rt_num_eq(i64 %a0, i64 %t6872)
  br label %fixmerge1418
fixmerge1418:
  %t6879 = phi i64 [ %t6877, %fixfast1416 ], [ %t6878, %fixslow1417 ]
  %t6880 = icmp ne i64 %t6879, 1
  br i1 %t6880, label %then1419, label %else1420
then1419:
  %t6881 = and i64 %self, -8
  %t6882 = inttoptr i64 %t6881 to ptr
  %t6883 = getelementptr i64, ptr %t6882, i64 3
  %t6884 = load i64, ptr %t6883
  %t6885 = call i64 @rt_cdr(i64 %t6884)
  %t6886 = and i64 %self, -8
  %t6887 = inttoptr i64 %t6886 to ptr
  %t6888 = getelementptr i64, ptr %t6887, i64 4
  %t6889 = load i64, ptr %t6888
  %t6890 = and i64 %self, -8
  %t6891 = inttoptr i64 %t6890 to ptr
  %t6892 = getelementptr i64, ptr %t6891, i64 1
  %t6893 = load i64, ptr %t6892
  %t6894 = or i64 %t6889, %t6893
  %t6895 = and i64 %t6894, 7
  %t6896 = icmp eq i64 %t6895, 0
  br i1 %t6896, label %fixfast1421, label %fixslow1422
fixfast1421:
  %t6897 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6889, i64 %t6893)
  %t6898 = extractvalue {i64, i1} %t6897, 0
  %t6899 = extractvalue {i64, i1} %t6897, 1
  br i1 %t6899, label %fixslow1422, label %fixmerge1423
fixslow1422:
  %t6900 = call i64 @rt_add(i64 %t6889, i64 %t6893)
  br label %fixmerge1423
fixmerge1423:
  %t6901 = phi i64 [ %t6898, %fixfast1421 ], [ %t6900, %fixslow1422 ]
  %t6902 = and i64 %self, -8
  %t6903 = inttoptr i64 %t6902 to ptr
  %t6904 = getelementptr i64, ptr %t6903, i64 2
  %t6905 = load i64, ptr %t6904
  %t6906 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6905, i64 2, i64 %t6885, i64 %t6901, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6906
else1420:
  %t6907 = and i64 %self, -8
  %t6908 = inttoptr i64 %t6907 to ptr
  %t6909 = getelementptr i64, ptr %t6908, i64 5
  %t6910 = load i64, ptr %t6909
  %t6911 = and i64 %self, -8
  %t6912 = inttoptr i64 %t6911 to ptr
  %t6913 = getelementptr i64, ptr %t6912, i64 4
  %t6914 = load i64, ptr %t6913
  %t6915 = or i64 %t6914, %a0
  %t6916 = and i64 %t6915, 7
  %t6917 = icmp eq i64 %t6916, 0
  br i1 %t6917, label %fixfast1424, label %fixslow1425
fixfast1424:
  %t6918 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6914, i64 %a0)
  %t6919 = extractvalue {i64, i1} %t6918, 0
  %t6920 = extractvalue {i64, i1} %t6918, 1
  br i1 %t6920, label %fixslow1425, label %fixmerge1426
fixslow1425:
  %t6921 = call i64 @rt_add(i64 %t6914, i64 %a0)
  br label %fixmerge1426
fixmerge1426:
  %t6922 = phi i64 [ %t6919, %fixfast1424 ], [ %t6921, %fixslow1425 ]
  %t6923 = and i64 %self, -8
  %t6924 = inttoptr i64 %t6923 to ptr
  %t6925 = getelementptr i64, ptr %t6924, i64 6
  %t6926 = load i64, ptr %t6925
  %t6927 = call i64 @rt_bytevector_u8_ref(i64 %t6926, i64 %a0)
  %t6928 = call i64 @rt_bytevector_u8_set(i64 %t6910, i64 %t6922, i64 %t6927)
  %t6929 = or i64 %a0, 8
  %t6930 = and i64 %t6929, 7
  %t6931 = icmp eq i64 %t6930, 0
  br i1 %t6931, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t6932 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6933 = extractvalue {i64, i1} %t6932, 0
  %t6934 = extractvalue {i64, i1} %t6932, 1
  br i1 %t6934, label %fixslow1428, label %fixmerge1429
fixslow1428:
  %t6935 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1429
fixmerge1429:
  %t6936 = phi i64 [ %t6933, %fixfast1427 ], [ %t6935, %fixslow1428 ]
  %t6937 = musttail call fastcc i64 @"scheme.base:code_1178"(i64 %self, i64 1, i64 %t6936, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6937
}

define fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6938 = icmp eq i64 %argc, 2
  br i1 %t6938, label %argok1431, label %arityerr1430
arityerr1430:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1431:
  %t6939 = call i64 @rt_null_p(i64 %a0)
  %t6940 = icmp ne i64 %t6939, 1
  br i1 %t6940, label %then1432, label %else1433
then1432:
  %t6941 = and i64 %self, -8
  %t6942 = inttoptr i64 %t6941 to ptr
  %t6943 = getelementptr i64, ptr %t6942, i64 1
  %t6944 = load i64, ptr %t6943
  ret i64 %t6944
else1433:
  %t6945 = call i64 @rt_car(i64 %a0)
  %t6946 = call i64 @rt_bytevector_length(i64 %t6945)
  %t6947 = call ptr @rt_alloc_words(i64 8)
  %t6948 = ptrtoint ptr %t6947 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1178" to i64), ptr %t6947
  %t6949 = or i64 %t6948, 4
  %t6950 = getelementptr i64, ptr %t6947, i64 1
  store i64 %t6946, ptr %t6950
  %t6951 = and i64 %self, -8
  %t6952 = inttoptr i64 %t6951 to ptr
  %t6953 = getelementptr i64, ptr %t6952, i64 2
  %t6954 = load i64, ptr %t6953
  %t6955 = getelementptr i64, ptr %t6947, i64 2
  store i64 %t6954, ptr %t6955
  %t6956 = getelementptr i64, ptr %t6947, i64 3
  store i64 %a0, ptr %t6956
  %t6957 = getelementptr i64, ptr %t6947, i64 4
  store i64 %a1, ptr %t6957
  %t6958 = and i64 %self, -8
  %t6959 = inttoptr i64 %t6958 to ptr
  %t6960 = getelementptr i64, ptr %t6959, i64 1
  %t6961 = load i64, ptr %t6960
  %t6962 = getelementptr i64, ptr %t6947, i64 5
  store i64 %t6961, ptr %t6962
  %t6963 = getelementptr i64, ptr %t6947, i64 6
  store i64 %t6945, ptr %t6963
  %t6964 = getelementptr i64, ptr %t6947, i64 7
  store i64 %t6949, ptr %t6964
  %t6965 = musttail call fastcc i64 @"scheme.base:code_1178"(i64 %t6949, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6965
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6966 = icmp sge i64 %argc, 0
  br i1 %t6966, label %argok1435, label %arityerr1434
arityerr1434:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1435:
  %t6967 = call ptr @rt_alloc_words(i64 8)
  %t6968 = getelementptr i64, ptr %t6967, i64 0
  store i64 %a0, ptr %t6968
  %t6969 = getelementptr i64, ptr %t6967, i64 1
  store i64 %a1, ptr %t6969
  %t6970 = getelementptr i64, ptr %t6967, i64 2
  store i64 %a2, ptr %t6970
  %t6971 = getelementptr i64, ptr %t6967, i64 3
  store i64 %a3, ptr %t6971
  %t6972 = getelementptr i64, ptr %t6967, i64 4
  store i64 %a4, ptr %t6972
  %t6973 = getelementptr i64, ptr %t6967, i64 5
  store i64 %a5, ptr %t6973
  %t6974 = getelementptr i64, ptr %t6967, i64 6
  store i64 %a6, ptr %t6974
  %t6975 = getelementptr i64, ptr %t6967, i64 7
  store i64 %a7, ptr %t6975
  %t6976 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6967, ptr %overflow)
  %t6977 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6977)
  %t6978 = and i64 %t6977, -8
  %t6979 = inttoptr i64 %t6978 to ptr
  %t6980 = load i64, ptr %t6979
  %t6981 = inttoptr i64 %t6980 to ptr
  %t6982 = call fastcc i64%t6981(i64 %t6977, i64 1, i64 %t6976, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6983 = call i64 @rt_make_bytevector(i64 %t6982, i64 0)
  %t6984 = call ptr @rt_alloc_words(i64 3)
  %t6985 = ptrtoint ptr %t6984 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t6984
  %t6986 = or i64 %t6985, 4
  %t6987 = getelementptr i64, ptr %t6984, i64 1
  store i64 %t6983, ptr %t6987
  %t6988 = getelementptr i64, ptr %t6984, i64 2
  store i64 %t6986, ptr %t6988
  %t6989 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6986, i64 2, i64 %t6976, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6989
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6990 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6990)
  %t6991 = and i64 %t6990, -8
  %t6992 = inttoptr i64 %t6991 to ptr
  %t6993 = load i64, ptr %t6992
  %t6994 = inttoptr i64 %t6993 to ptr
  %t6995 = call fastcc i64%t6994(i64 %t6990, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6996 = call i64 @rt_make_bytevector(i64 %t6995, i64 0)
  %t6997 = call ptr @rt_alloc_words(i64 3)
  %t6998 = ptrtoint ptr %t6997 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t6997
  %t6999 = or i64 %t6998, 4
  %t7000 = getelementptr i64, ptr %t6997, i64 1
  store i64 %t6996, ptr %t7000
  %t7001 = getelementptr i64, ptr %t6997, i64 2
  store i64 %t6999, ptr %t7001
  %t7002 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6999, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7002
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7007 = icmp eq i64 %argc, 1
  br i1 %t7007, label %argok1437, label %arityerr1436
arityerr1436:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1437:
  %t7008 = call i64 @rt_null_p(i64 %a0)
  %t7009 = icmp ne i64 %t7008, 1
  br i1 %t7009, label %then1438, label %else1439
then1438:
  ret i64 0
else1439:
  %t7010 = call i64 @rt_car(i64 %a0)
  %t7011 = call i64 @rt_bytevector_length(i64 %t7010)
  %t7012 = call i64 @rt_cdr(i64 %a0)
  %t7013 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t7013)
  %t7014 = and i64 %t7013, -8
  %t7015 = inttoptr i64 %t7014 to ptr
  %t7016 = load i64, ptr %t7015
  %t7017 = inttoptr i64 %t7016 to ptr
  %t7018 = call fastcc i64%t7017(i64 %t7013, i64 1, i64 %t7012, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7019 = or i64 %t7011, %t7018
  %t7020 = and i64 %t7019, 7
  %t7021 = icmp eq i64 %t7020, 0
  br i1 %t7021, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t7022 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7011, i64 %t7018)
  %t7023 = extractvalue {i64, i1} %t7022, 0
  %t7024 = extractvalue {i64, i1} %t7022, 1
  br i1 %t7024, label %fixslow1441, label %fixmerge1442
fixslow1441:
  %t7025 = call i64 @rt_add(i64 %t7011, i64 %t7018)
  br label %fixmerge1442
fixmerge1442:
  %t7026 = phi i64 [ %t7023, %fixfast1440 ], [ %t7025, %fixslow1441 ]
  ret i64 %t7026
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7032 = icmp eq i64 %argc, 2
  br i1 %t7032, label %argok1444, label %arityerr1443
arityerr1443:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1444:
  %t7033 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7033)
  %t7034 = and i64 %t7033, -8
  %t7035 = inttoptr i64 %t7034 to ptr
  %t7036 = load i64, ptr %t7035
  %t7037 = inttoptr i64 %t7036 to ptr
  %t7038 = call fastcc i64%t7037(i64 %t7033, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7039 = or i64 %a0, %t7038
  %t7040 = and i64 %t7039, 7
  %t7041 = icmp eq i64 %t7040, 0
  br i1 %t7041, label %fixfast1445, label %fixslow1446
fixfast1445:
  %t7042 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t7038)
  %t7043 = extractvalue {i64, i1} %t7042, 0
  %t7044 = extractvalue {i64, i1} %t7042, 1
  br i1 %t7044, label %fixslow1446, label %fixmerge1447
fixslow1446:
  %t7045 = call i64 @rt_sub(i64 %a0, i64 %t7038)
  br label %fixmerge1447
fixmerge1447:
  %t7046 = phi i64 [ %t7043, %fixfast1445 ], [ %t7045, %fixslow1446 ]
  %t7047 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7047)
  %t7048 = and i64 %t7047, -8
  %t7049 = inttoptr i64 %t7048 to ptr
  %t7050 = load i64, ptr %t7049
  %t7051 = inttoptr i64 %t7050 to ptr
  %t7052 = call fastcc i64%t7051(i64 %t7047, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7053 = or i64 %a0, %t7052
  %t7054 = and i64 %t7053, 7
  %t7055 = icmp eq i64 %t7054, 0
  br i1 %t7055, label %fixfast1448, label %fixslow1449
fixfast1448:
  %t7056 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t7052)
  %t7057 = extractvalue {i64, i1} %t7056, 0
  %t7058 = extractvalue {i64, i1} %t7056, 1
  br i1 %t7058, label %fixslow1449, label %fixmerge1450
fixslow1449:
  %t7059 = call i64 @rt_add(i64 %a0, i64 %t7052)
  br label %fixmerge1450
fixmerge1450:
  %t7060 = phi i64 [ %t7057, %fixfast1448 ], [ %t7059, %fixslow1449 ]
  %t7061 = call i64 @rt_exact_p(i64 %a0)
  %t7062 = icmp ne i64 %t7061, 1
  br i1 %t7062, label %then1451, label %else1452
then1451:
  %t7063 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1453
else1452:
  br label %merge1453
merge1453:
  %t7064 = phi i64 [ %t7063, %then1451 ], [ 1, %else1452 ]
  %t7065 = icmp ne i64 %t7064, 1
  br i1 %t7065, label %then1454, label %else1455
then1454:
  %t7066 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t7066)
  %t7067 = and i64 %t7066, -8
  %t7068 = inttoptr i64 %t7067 to ptr
  %t7069 = load i64, ptr %t7068
  %t7070 = inttoptr i64 %t7069 to ptr
  %t7071 = musttail call fastcc i64 %t7070(i64 %t7066, i64 2, i64 %t7046, i64 %t7060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7071
else1455:
  %t7072 = call i64 @rt_exact_to_inexact(i64 %t7046)
  %t7073 = call i64 @rt_exact_to_inexact(i64 %t7060)
  %t7074 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t7074)
  %t7075 = and i64 %t7074, -8
  %t7076 = inttoptr i64 %t7075 to ptr
  %t7077 = load i64, ptr %t7076
  %t7078 = inttoptr i64 %t7077 to ptr
  %t7079 = musttail call fastcc i64 %t7078(i64 %t7074, i64 2, i64 %t7072, i64 %t7073, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7079
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7084 = icmp eq i64 %argc, 2
  br i1 %t7084, label %argok1457, label %arityerr1456
arityerr1456:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1457:
  %t7085 = or i64 %a0, 0
  %t7086 = and i64 %t7085, 7
  %t7087 = icmp eq i64 %t7086, 0
  br i1 %t7087, label %fixfast1458, label %fixslow1459
fixfast1458:
  %t7088 = icmp slt i64 %a0, 0
  %t7089 = select i1 %t7088, i64 257, i64 1
  br label %fixmerge1460
fixslow1459:
  %t7090 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1460
fixmerge1460:
  %t7091 = phi i64 [ %t7089, %fixfast1458 ], [ %t7090, %fixslow1459 ]
  %t7092 = icmp ne i64 %t7091, 1
  br i1 %t7092, label %then1461, label %else1462
then1461:
  br label %merge1463
else1462:
  %t7093 = or i64 %a0, 0
  %t7094 = and i64 %t7093, 7
  %t7095 = icmp eq i64 %t7094, 0
  br i1 %t7095, label %fixfast1464, label %fixslow1465
fixfast1464:
  %t7096 = icmp eq i64 %a0, 0
  %t7097 = select i1 %t7096, i64 257, i64 1
  br label %fixmerge1466
fixslow1465:
  %t7098 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1466
fixmerge1466:
  %t7099 = phi i64 [ %t7097, %fixfast1464 ], [ %t7098, %fixslow1465 ]
  br label %merge1463
merge1463:
  %t7100 = phi i64 [ 257, %then1461 ], [ %t7099, %fixmerge1466 ]
  %t7101 = icmp ne i64 %t7100, 1
  br i1 %t7101, label %then1467, label %else1468
then1467:
  %t7102 = or i64 0, %a1
  %t7103 = and i64 %t7102, 7
  %t7104 = icmp eq i64 %t7103, 0
  br i1 %t7104, label %fixfast1470, label %fixslow1471
fixfast1470:
  %t7105 = icmp slt i64 0, %a1
  %t7106 = select i1 %t7105, i64 257, i64 1
  br label %fixmerge1472
fixslow1471:
  %t7107 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1472
fixmerge1472:
  %t7108 = phi i64 [ %t7106, %fixfast1470 ], [ %t7107, %fixslow1471 ]
  %t7109 = icmp ne i64 %t7108, 1
  br i1 %t7109, label %then1473, label %else1474
then1473:
  br label %merge1475
else1474:
  %t7110 = or i64 0, %a1
  %t7111 = and i64 %t7110, 7
  %t7112 = icmp eq i64 %t7111, 0
  br i1 %t7112, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t7113 = icmp eq i64 0, %a1
  %t7114 = select i1 %t7113, i64 257, i64 1
  br label %fixmerge1478
fixslow1477:
  %t7115 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1478
fixmerge1478:
  %t7116 = phi i64 [ %t7114, %fixfast1476 ], [ %t7115, %fixslow1477 ]
  br label %merge1475
merge1475:
  %t7117 = phi i64 [ 257, %then1473 ], [ %t7116, %fixmerge1478 ]
  br label %merge1469
else1468:
  br label %merge1469
merge1469:
  %t7118 = phi i64 [ %t7117, %merge1475 ], [ 1, %else1468 ]
  %t7119 = icmp ne i64 %t7118, 1
  br i1 %t7119, label %then1479, label %else1480
then1479:
  ret i64 0
else1480:
  %t7120 = or i64 0, %a0
  %t7121 = and i64 %t7120, 7
  %t7122 = icmp eq i64 %t7121, 0
  br i1 %t7122, label %fixfast1481, label %fixslow1482
fixfast1481:
  %t7123 = icmp slt i64 0, %a0
  %t7124 = select i1 %t7123, i64 257, i64 1
  br label %fixmerge1483
fixslow1482:
  %t7125 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1483
fixmerge1483:
  %t7126 = phi i64 [ %t7124, %fixfast1481 ], [ %t7125, %fixslow1482 ]
  %t7127 = icmp ne i64 %t7126, 1
  br i1 %t7127, label %then1484, label %else1485
then1484:
  %t7128 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7128)
  %t7129 = and i64 %t7128, -8
  %t7130 = inttoptr i64 %t7129 to ptr
  %t7131 = load i64, ptr %t7130
  %t7132 = inttoptr i64 %t7131 to ptr
  %t7133 = call fastcc i64%t7132(i64 %t7128, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7134 = or i64 %t7133, %a1
  %t7135 = and i64 %t7134, 7
  %t7136 = icmp eq i64 %t7135, 0
  br i1 %t7136, label %fixfast1486, label %fixslow1487
fixfast1486:
  %t7137 = icmp slt i64 %t7133, %a1
  %t7138 = select i1 %t7137, i64 257, i64 1
  br label %fixmerge1488
fixslow1487:
  %t7139 = call i64 @rt_lt(i64 %t7133, i64 %a1)
  br label %fixmerge1488
fixmerge1488:
  %t7140 = phi i64 [ %t7138, %fixfast1486 ], [ %t7139, %fixslow1487 ]
  %t7141 = icmp ne i64 %t7140, 1
  br i1 %t7141, label %then1489, label %else1490
then1489:
  br label %merge1491
else1490:
  %t7142 = or i64 %t7133, %a1
  %t7143 = and i64 %t7142, 7
  %t7144 = icmp eq i64 %t7143, 0
  br i1 %t7144, label %fixfast1492, label %fixslow1493
fixfast1492:
  %t7145 = icmp eq i64 %t7133, %a1
  %t7146 = select i1 %t7145, i64 257, i64 1
  br label %fixmerge1494
fixslow1493:
  %t7147 = call i64 @rt_num_eq(i64 %t7133, i64 %a1)
  br label %fixmerge1494
fixmerge1494:
  %t7148 = phi i64 [ %t7146, %fixfast1492 ], [ %t7147, %fixslow1493 ]
  br label %merge1491
merge1491:
  %t7149 = phi i64 [ 257, %then1489 ], [ %t7148, %fixmerge1494 ]
  %t7150 = icmp ne i64 %t7149, 1
  br i1 %t7150, label %then1495, label %else1496
then1495:
  %t7151 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7151)
  %t7152 = and i64 %t7151, -8
  %t7153 = inttoptr i64 %t7152 to ptr
  %t7154 = load i64, ptr %t7153
  %t7155 = inttoptr i64 %t7154 to ptr
  %t7156 = musttail call fastcc i64 %t7155(i64 %t7151, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7156
else1496:
  %t7157 = call i64 @rt_make_string(ptr @.str.lit.45, i64 69)
  %t7158 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7158)
  %t7159 = and i64 %t7158, -8
  %t7160 = inttoptr i64 %t7159 to ptr
  %t7161 = load i64, ptr %t7160
  %t7162 = inttoptr i64 %t7161 to ptr
  %t7163 = musttail call fastcc i64 %t7162(i64 %t7158, i64 3, i64 %t7157, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7163
else1485:
  %t7164 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7164)
  %t7165 = and i64 %t7164, -8
  %t7166 = inttoptr i64 %t7165 to ptr
  %t7167 = load i64, ptr %t7166
  %t7168 = inttoptr i64 %t7167 to ptr
  %t7169 = call fastcc i64%t7168(i64 %t7164, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7170 = or i64 %a0, %t7169
  %t7171 = and i64 %t7170, 7
  %t7172 = icmp eq i64 %t7171, 0
  br i1 %t7172, label %fixfast1497, label %fixslow1498
fixfast1497:
  %t7173 = icmp slt i64 %a0, %t7169
  %t7174 = select i1 %t7173, i64 257, i64 1
  br label %fixmerge1499
fixslow1498:
  %t7175 = call i64 @rt_lt(i64 %a0, i64 %t7169)
  br label %fixmerge1499
fixmerge1499:
  %t7176 = phi i64 [ %t7174, %fixfast1497 ], [ %t7175, %fixslow1498 ]
  %t7177 = icmp ne i64 %t7176, 1
  br i1 %t7177, label %then1500, label %else1501
then1500:
  br label %merge1502
else1501:
  %t7178 = or i64 %a0, %t7169
  %t7179 = and i64 %t7178, 7
  %t7180 = icmp eq i64 %t7179, 0
  br i1 %t7180, label %fixfast1503, label %fixslow1504
fixfast1503:
  %t7181 = icmp eq i64 %a0, %t7169
  %t7182 = select i1 %t7181, i64 257, i64 1
  br label %fixmerge1505
fixslow1504:
  %t7183 = call i64 @rt_num_eq(i64 %a0, i64 %t7169)
  br label %fixmerge1505
fixmerge1505:
  %t7184 = phi i64 [ %t7182, %fixfast1503 ], [ %t7183, %fixslow1504 ]
  br label %merge1502
merge1502:
  %t7185 = phi i64 [ 257, %then1500 ], [ %t7184, %fixmerge1505 ]
  %t7186 = icmp ne i64 %t7185, 1
  br i1 %t7186, label %then1506, label %else1507
then1506:
  %t7187 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7187)
  %t7188 = and i64 %t7187, -8
  %t7189 = inttoptr i64 %t7188 to ptr
  %t7190 = load i64, ptr %t7189
  %t7191 = inttoptr i64 %t7190 to ptr
  %t7192 = musttail call fastcc i64 %t7191(i64 %t7187, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7192
else1507:
  %t7193 = call i64 @rt_make_string(ptr @.str.lit.46, i64 69)
  %t7194 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7194)
  %t7195 = and i64 %t7194, -8
  %t7196 = inttoptr i64 %t7195 to ptr
  %t7197 = load i64, ptr %t7196
  %t7198 = inttoptr i64 %t7197 to ptr
  %t7199 = musttail call fastcc i64 %t7198(i64 %t7194, i64 3, i64 %t7193, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7199
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7204 = icmp eq i64 %argc, 1
  br i1 %t7204, label %argok1509, label %arityerr1508
arityerr1508:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1509:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7209 = icmp eq i64 %argc, 1
  br i1 %t7209, label %argok1511, label %arityerr1510
arityerr1510:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1511:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1216"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7214 = icmp eq i64 %argc, 1
  br i1 %t7214, label %argok1513, label %arityerr1512
arityerr1512:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1513:
  %t7215 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7216 = or i64 %t7215, %a0
  %t7217 = and i64 %t7216, 7
  %t7218 = icmp eq i64 %t7217, 0
  br i1 %t7218, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t7219 = icmp slt i64 %t7215, %a0
  %t7220 = select i1 %t7219, i64 257, i64 1
  br label %fixmerge1516
fixslow1515:
  %t7221 = call i64 @rt_lt(i64 %t7215, i64 %a0)
  br label %fixmerge1516
fixmerge1516:
  %t7222 = phi i64 [ %t7220, %fixfast1514 ], [ %t7221, %fixslow1515 ]
  %t7223 = icmp ne i64 %t7222, 1
  br i1 %t7223, label %then1517, label %else1518
then1517:
  %t7224 = call i64 @rt_make_string(ptr @.str.lit.47, i64 59)
  %t7225 = and i64 %self, -8
  %t7226 = inttoptr i64 %t7225 to ptr
  %t7227 = getelementptr i64, ptr %t7226, i64 1
  %t7228 = load i64, ptr %t7227
  %t7229 = and i64 %self, -8
  %t7230 = inttoptr i64 %t7229 to ptr
  %t7231 = getelementptr i64, ptr %t7230, i64 2
  %t7232 = load i64, ptr %t7231
  %t7233 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7233)
  %t7234 = and i64 %t7233, -8
  %t7235 = inttoptr i64 %t7234 to ptr
  %t7236 = load i64, ptr %t7235
  %t7237 = inttoptr i64 %t7236 to ptr
  %t7238 = musttail call fastcc i64 %t7237(i64 %t7233, i64 3, i64 %t7224, i64 %t7228, i64 %t7232, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7238
else1518:
  %t7239 = and i64 %self, -8
  %t7240 = inttoptr i64 %t7239 to ptr
  %t7241 = getelementptr i64, ptr %t7240, i64 1
  %t7242 = load i64, ptr %t7241
  %t7243 = or i64 %t7242, %a0
  %t7244 = and i64 %t7243, 7
  %t7245 = icmp eq i64 %t7244, 0
  br i1 %t7245, label %fixfast1519, label %fixslow1520
fixfast1519:
  %t7246 = ashr i64 %t7242, 3
  %t7247 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7246, i64 %a0)
  %t7248 = extractvalue {i64, i1} %t7247, 0
  %t7249 = extractvalue {i64, i1} %t7247, 1
  br i1 %t7249, label %fixslow1520, label %fixmerge1521
fixslow1520:
  %t7250 = call i64 @rt_mul(i64 %t7242, i64 %a0)
  br label %fixmerge1521
fixmerge1521:
  %t7251 = phi i64 [ %t7248, %fixfast1519 ], [ %t7250, %fixslow1520 ]
  %t7252 = and i64 %self, -8
  %t7253 = inttoptr i64 %t7252 to ptr
  %t7254 = getelementptr i64, ptr %t7253, i64 2
  %t7255 = load i64, ptr %t7254
  %t7256 = or i64 %t7255, %a0
  %t7257 = and i64 %t7256, 7
  %t7258 = icmp eq i64 %t7257, 0
  br i1 %t7258, label %fixfast1522, label %fixslow1523
fixfast1522:
  %t7259 = ashr i64 %t7255, 3
  %t7260 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7259, i64 %a0)
  %t7261 = extractvalue {i64, i1} %t7260, 0
  %t7262 = extractvalue {i64, i1} %t7260, 1
  br i1 %t7262, label %fixslow1523, label %fixmerge1524
fixslow1523:
  %t7263 = call i64 @rt_mul(i64 %t7255, i64 %a0)
  br label %fixmerge1524
fixmerge1524:
  %t7264 = phi i64 [ %t7261, %fixfast1522 ], [ %t7263, %fixslow1523 ]
  %t7265 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7265)
  %t7266 = and i64 %t7265, -8
  %t7267 = inttoptr i64 %t7266 to ptr
  %t7268 = load i64, ptr %t7267
  %t7269 = inttoptr i64 %t7268 to ptr
  %t7270 = call fastcc i64%t7269(i64 %t7265, i64 2, i64 %t7251, i64 %t7264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7271 = icmp ne i64 %t7270, 1
  br i1 %t7271, label %then1525, label %else1526
then1525:
  %t7272 = call i64 @rt_exact_to_inexact(i64 %t7270)
  %t7273 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7274 = call i64 @rt_div(i64 %t7272, i64 %t7273)
  ret i64 %t7274
else1526:
  %t7275 = or i64 %a0, 8
  %t7276 = and i64 %t7275, 7
  %t7277 = icmp eq i64 %t7276, 0
  br i1 %t7277, label %fixfast1527, label %fixslow1528
fixfast1527:
  %t7278 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7279 = extractvalue {i64, i1} %t7278, 0
  %t7280 = extractvalue {i64, i1} %t7278, 1
  br i1 %t7280, label %fixslow1528, label %fixmerge1529
fixslow1528:
  %t7281 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1529
fixmerge1529:
  %t7282 = phi i64 [ %t7279, %fixfast1527 ], [ %t7281, %fixslow1528 ]
  %t7283 = musttail call fastcc i64 @"scheme.base:code_1216"(i64 %self, i64 1, i64 %t7282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7283
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7284 = icmp eq i64 %argc, 2
  br i1 %t7284, label %argok1531, label %arityerr1530
arityerr1530:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1531:
  %t7285 = call i64 @rt_flonum_lit(ptr @.flo.lit.48)
  %t7286 = or i64 %a0, %t7285
  %t7287 = and i64 %t7286, 7
  %t7288 = icmp eq i64 %t7287, 0
  br i1 %t7288, label %fixfast1532, label %fixslow1533
fixfast1532:
  %t7289 = icmp slt i64 %a0, %t7285
  %t7290 = select i1 %t7289, i64 257, i64 1
  br label %fixmerge1534
fixslow1533:
  %t7291 = call i64 @rt_lt(i64 %a0, i64 %t7285)
  br label %fixmerge1534
fixmerge1534:
  %t7292 = phi i64 [ %t7290, %fixfast1532 ], [ %t7291, %fixslow1533 ]
  %t7293 = icmp ne i64 %t7292, 1
  br i1 %t7293, label %then1535, label %else1536
then1535:
  br label %merge1537
else1536:
  %t7294 = or i64 %a0, %t7285
  %t7295 = and i64 %t7294, 7
  %t7296 = icmp eq i64 %t7295, 0
  br i1 %t7296, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t7297 = icmp eq i64 %a0, %t7285
  %t7298 = select i1 %t7297, i64 257, i64 1
  br label %fixmerge1540
fixslow1539:
  %t7299 = call i64 @rt_num_eq(i64 %a0, i64 %t7285)
  br label %fixmerge1540
fixmerge1540:
  %t7300 = phi i64 [ %t7298, %fixfast1538 ], [ %t7299, %fixslow1539 ]
  br label %merge1537
merge1537:
  %t7301 = phi i64 [ 257, %then1535 ], [ %t7300, %fixmerge1540 ]
  %t7302 = icmp ne i64 %t7301, 1
  br i1 %t7302, label %then1541, label %else1542
then1541:
  %t7303 = call i64 @rt_flonum_lit(ptr @.flo.lit.49)
  %t7304 = or i64 %t7303, %a1
  %t7305 = and i64 %t7304, 7
  %t7306 = icmp eq i64 %t7305, 0
  br i1 %t7306, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t7307 = icmp slt i64 %t7303, %a1
  %t7308 = select i1 %t7307, i64 257, i64 1
  br label %fixmerge1546
fixslow1545:
  %t7309 = call i64 @rt_lt(i64 %t7303, i64 %a1)
  br label %fixmerge1546
fixmerge1546:
  %t7310 = phi i64 [ %t7308, %fixfast1544 ], [ %t7309, %fixslow1545 ]
  %t7311 = icmp ne i64 %t7310, 1
  br i1 %t7311, label %then1547, label %else1548
then1547:
  br label %merge1549
else1548:
  %t7312 = or i64 %t7303, %a1
  %t7313 = and i64 %t7312, 7
  %t7314 = icmp eq i64 %t7313, 0
  br i1 %t7314, label %fixfast1550, label %fixslow1551
fixfast1550:
  %t7315 = icmp eq i64 %t7303, %a1
  %t7316 = select i1 %t7315, i64 257, i64 1
  br label %fixmerge1552
fixslow1551:
  %t7317 = call i64 @rt_num_eq(i64 %t7303, i64 %a1)
  br label %fixmerge1552
fixmerge1552:
  %t7318 = phi i64 [ %t7316, %fixfast1550 ], [ %t7317, %fixslow1551 ]
  br label %merge1549
merge1549:
  %t7319 = phi i64 [ 257, %then1547 ], [ %t7318, %fixmerge1552 ]
  br label %merge1543
else1542:
  br label %merge1543
merge1543:
  %t7320 = phi i64 [ %t7319, %merge1549 ], [ 1, %else1542 ]
  %t7321 = icmp ne i64 %t7320, 1
  br i1 %t7321, label %then1553, label %else1554
then1553:
  %t7322 = call i64 @rt_flonum_lit(ptr @.flo.lit.50)
  ret i64 %t7322
else1554:
  %t7323 = call ptr @rt_alloc_words(i64 4)
  %t7324 = ptrtoint ptr %t7323 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1216" to i64), ptr %t7323
  %t7325 = or i64 %t7324, 4
  %t7326 = getelementptr i64, ptr %t7323, i64 1
  store i64 %a0, ptr %t7326
  %t7327 = getelementptr i64, ptr %t7323, i64 2
  store i64 %a1, ptr %t7327
  %t7328 = getelementptr i64, ptr %t7323, i64 3
  store i64 %t7325, ptr %t7328
  %t7329 = musttail call fastcc i64 @"scheme.base:code_1216"(i64 %t7325, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7329
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7334 = icmp eq i64 %argc, 2
  br i1 %t7334, label %argok1556, label %arityerr1555
arityerr1555:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1556:
  %t7335 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7335)
  %t7336 = and i64 %t7335, -8
  %t7337 = inttoptr i64 %t7336 to ptr
  %t7338 = load i64, ptr %t7337
  %t7339 = inttoptr i64 %t7338 to ptr
  %t7340 = call fastcc i64%t7339(i64 %t7335, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7341 = call i64 @rt_exact_to_inexact(i64 %t7340)
  %t7342 = or i64 %t7341, %a1
  %t7343 = and i64 %t7342, 7
  %t7344 = icmp eq i64 %t7343, 0
  br i1 %t7344, label %fixfast1557, label %fixslow1558
fixfast1557:
  %t7345 = icmp slt i64 %t7341, %a1
  %t7346 = select i1 %t7345, i64 257, i64 1
  br label %fixmerge1559
fixslow1558:
  %t7347 = call i64 @rt_lt(i64 %t7341, i64 %a1)
  br label %fixmerge1559
fixmerge1559:
  %t7348 = phi i64 [ %t7346, %fixfast1557 ], [ %t7347, %fixslow1558 ]
  %t7349 = icmp ne i64 %t7348, 1
  br i1 %t7349, label %then1560, label %else1561
then1560:
  br label %merge1562
else1561:
  %t7350 = or i64 %t7341, %a1
  %t7351 = and i64 %t7350, 7
  %t7352 = icmp eq i64 %t7351, 0
  br i1 %t7352, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t7353 = icmp eq i64 %t7341, %a1
  %t7354 = select i1 %t7353, i64 257, i64 1
  br label %fixmerge1565
fixslow1564:
  %t7355 = call i64 @rt_num_eq(i64 %t7341, i64 %a1)
  br label %fixmerge1565
fixmerge1565:
  %t7356 = phi i64 [ %t7354, %fixfast1563 ], [ %t7355, %fixslow1564 ]
  br label %merge1562
merge1562:
  %t7357 = phi i64 [ 257, %then1560 ], [ %t7356, %fixmerge1565 ]
  %t7358 = icmp ne i64 %t7357, 1
  br i1 %t7358, label %then1566, label %else1567
then1566:
  ret i64 %t7340
else1567:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7363 = icmp eq i64 %argc, 1
  br i1 %t7363, label %argok1569, label %arityerr1568
arityerr1568:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1569:
  %t7364 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7364)
  %t7365 = and i64 %t7364, -8
  %t7366 = inttoptr i64 %t7365 to ptr
  %t7367 = load i64, ptr %t7366
  %t7368 = inttoptr i64 %t7367 to ptr
  %t7369 = call fastcc i64%t7368(i64 %t7364, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7370 = call i64 @rt_inexact_to_exact(i64 %t7369)
  %t7371 = call i64 @rt_exact_to_inexact(i64 %t7370)
  %t7372 = or i64 %t7371, %a0
  %t7373 = and i64 %t7372, 7
  %t7374 = icmp eq i64 %t7373, 0
  br i1 %t7374, label %fixfast1570, label %fixslow1571
fixfast1570:
  %t7375 = icmp slt i64 %t7371, %a0
  %t7376 = select i1 %t7375, i64 257, i64 1
  br label %fixmerge1572
fixslow1571:
  %t7377 = call i64 @rt_lt(i64 %t7371, i64 %a0)
  br label %fixmerge1572
fixmerge1572:
  %t7378 = phi i64 [ %t7376, %fixfast1570 ], [ %t7377, %fixslow1571 ]
  %t7379 = icmp ne i64 %t7378, 1
  br i1 %t7379, label %then1573, label %else1574
then1573:
  %t7380 = or i64 %t7370, 8
  %t7381 = and i64 %t7380, 7
  %t7382 = icmp eq i64 %t7381, 0
  br i1 %t7382, label %fixfast1575, label %fixslow1576
fixfast1575:
  %t7383 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7370, i64 8)
  %t7384 = extractvalue {i64, i1} %t7383, 0
  %t7385 = extractvalue {i64, i1} %t7383, 1
  br i1 %t7385, label %fixslow1576, label %fixmerge1577
fixslow1576:
  %t7386 = call i64 @rt_add(i64 %t7370, i64 8)
  br label %fixmerge1577
fixmerge1577:
  %t7387 = phi i64 [ %t7384, %fixfast1575 ], [ %t7386, %fixslow1576 ]
  ret i64 %t7387
else1574:
  ret i64 %t7370
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7392 = icmp sge i64 %argc, 0
  br i1 %t7392, label %argok1579, label %arityerr1578
arityerr1578:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1579:
  %t7393 = call ptr @rt_alloc_words(i64 8)
  %t7394 = getelementptr i64, ptr %t7393, i64 0
  store i64 %a0, ptr %t7394
  %t7395 = getelementptr i64, ptr %t7393, i64 1
  store i64 %a1, ptr %t7395
  %t7396 = getelementptr i64, ptr %t7393, i64 2
  store i64 %a2, ptr %t7396
  %t7397 = getelementptr i64, ptr %t7393, i64 3
  store i64 %a3, ptr %t7397
  %t7398 = getelementptr i64, ptr %t7393, i64 4
  store i64 %a4, ptr %t7398
  %t7399 = getelementptr i64, ptr %t7393, i64 5
  store i64 %a5, ptr %t7399
  %t7400 = getelementptr i64, ptr %t7393, i64 6
  store i64 %a6, ptr %t7400
  %t7401 = getelementptr i64, ptr %t7393, i64 7
  store i64 %a7, ptr %t7401
  %t7402 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7393, ptr %overflow)
  %t7403 = call i64 @rt_pair_p(i64 %t7402)
  %t7404 = icmp ne i64 %t7403, 1
  br i1 %t7404, label %then1580, label %else1581
then1580:
  %t7405 = call i64 @rt_cdr(i64 %t7402)
  %t7406 = call i64 @rt_null_p(i64 %t7405)
  br label %merge1582
else1581:
  br label %merge1582
merge1582:
  %t7407 = phi i64 [ %t7406, %then1580 ], [ 1, %else1581 ]
  %t7408 = icmp ne i64 %t7407, 1
  br i1 %t7408, label %then1583, label %else1584
then1583:
  %t7409 = call i64 @rt_car(i64 %t7402)
  ret i64 %t7409
else1584:
  %t7410 = call i64 @rt_list_to_mv(i64 %t7402)
  ret i64 %t7410
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7411 = call i64 @rt_pair_p(i64 2)
  %t7412 = icmp ne i64 %t7411, 1
  br i1 %t7412, label %then1585, label %else1586
then1585:
  %t7413 = call i64 @rt_cdr(i64 2)
  %t7414 = call i64 @rt_null_p(i64 %t7413)
  br label %merge1587
else1586:
  br label %merge1587
merge1587:
  %t7415 = phi i64 [ %t7414, %then1585 ], [ 1, %else1586 ]
  %t7416 = icmp ne i64 %t7415, 1
  br i1 %t7416, label %then1588, label %else1589
then1588:
  %t7417 = call i64 @rt_car(i64 2)
  ret i64 %t7417
else1589:
  %t7418 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7418
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7423 = icmp eq i64 %argc, 2
  br i1 %t7423, label %argok1591, label %arityerr1590
arityerr1590:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1591:
  call void @rt_check_callable(i64 %a0)
  %t7424 = and i64 %a0, -8
  %t7425 = inttoptr i64 %t7424 to ptr
  %t7426 = load i64, ptr %t7425
  %t7427 = inttoptr i64 %t7426 to ptr
  %t7428 = call fastcc i64%t7427(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7429 = call i64 @rt_mv_p(i64 %t7428)
  %t7430 = icmp ne i64 %t7429, 1
  br i1 %t7430, label %then1592, label %else1593
then1592:
  %t7431 = call i64 @rt_mv_to_list(i64 %t7428)
  call void @rt_check_callable(i64 %a1)
  %t7432 = and i64 %a1, -8
  %t7433 = inttoptr i64 %t7432 to ptr
  %t7434 = load i64, ptr %t7433
  %t7435 = inttoptr i64 %t7434 to ptr
  %t7436 = call i64 @rt_list_length(i64 %t7431)
  %t7437 = add i64 0, %t7436
  %t7438 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7431, i64 8)
  %t7450 = getelementptr i64, ptr %t7438, i64 0
  %t7442 = load i64, ptr %t7450
  %t7451 = getelementptr i64, ptr %t7438, i64 1
  %t7443 = load i64, ptr %t7451
  %t7452 = getelementptr i64, ptr %t7438, i64 2
  %t7444 = load i64, ptr %t7452
  %t7453 = getelementptr i64, ptr %t7438, i64 3
  %t7445 = load i64, ptr %t7453
  %t7454 = getelementptr i64, ptr %t7438, i64 4
  %t7446 = load i64, ptr %t7454
  %t7455 = getelementptr i64, ptr %t7438, i64 5
  %t7447 = load i64, ptr %t7455
  %t7456 = getelementptr i64, ptr %t7438, i64 6
  %t7448 = load i64, ptr %t7456
  %t7457 = getelementptr i64, ptr %t7438, i64 7
  %t7449 = load i64, ptr %t7457
  %t7439 = icmp sgt i64 %t7437, 8
  %t7440 = getelementptr i64, ptr %t7438, i64 8
  %t7441 = select i1 %t7439, ptr %t7440, ptr null
  %t7458 = musttail call fastcc i64 %t7435(i64 %a1, i64 %t7437, i64 %t7442, i64 %t7443, i64 %t7444, i64 %t7445, i64 %t7446, i64 %t7447, i64 %t7448, i64 %t7449, ptr %t7441)
  ret i64 %t7458
else1593:
  call void @rt_check_callable(i64 %a1)
  %t7459 = and i64 %a1, -8
  %t7460 = inttoptr i64 %t7459 to ptr
  %t7461 = load i64, ptr %t7460
  %t7462 = inttoptr i64 %t7461 to ptr
  %t7463 = musttail call fastcc i64 %t7462(i64 %a1, i64 1, i64 %t7428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7463
}

define fastcc i64 @"scheme.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7470 = icmp eq i64 %argc, 0
  br i1 %t7470, label %argok1595, label %arityerr1594
arityerr1594:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1595:
  %t7471 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7472 = call i64 @rt_make_vector(i64 %t7471, i64 2)
  %t7473 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7473)
  %t7474 = and i64 %t7473, -8
  %t7475 = inttoptr i64 %t7474 to ptr
  %t7476 = load i64, ptr %t7475
  %t7477 = inttoptr i64 %t7476 to ptr
  %t7478 = call fastcc i64%t7477(i64 %t7473, i64 3, i64 0, i64 %t7472, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7479 = call i64 @rt_make_hash_table(i64 %t7478)
  ret i64 %t7479
}

define fastcc i64 @"scheme.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7484 = icmp eq i64 %argc, 0
  br i1 %t7484, label %argok1597, label %arityerr1596
arityerr1596:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1597:
  %t7485 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7486 = call i64 @rt_make_vector(i64 %t7485, i64 2)
  %t7487 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7487)
  %t7488 = and i64 %t7487, -8
  %t7489 = inttoptr i64 %t7488 to ptr
  %t7490 = load i64, ptr %t7489
  %t7491 = inttoptr i64 %t7490 to ptr
  %t7492 = call fastcc i64%t7491(i64 %t7487, i64 3, i64 0, i64 %t7486, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7493 = call i64 @rt_make_hash_table(i64 %t7492)
  ret i64 %t7493
}

define fastcc i64 @"scheme.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7498 = icmp eq i64 %argc, 1
  br i1 %t7498, label %argok1599, label %arityerr1598
arityerr1598:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1599:
  %t7499 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t7499
}

define fastcc i64 @"scheme.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7504 = icmp eq i64 %argc, 1
  br i1 %t7504, label %argok1601, label %arityerr1600
arityerr1600:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1601:
  %t7505 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7506 = call i64 @rt_vector_ref(i64 %t7505, i64 0)
  ret i64 %t7506
}

define fastcc i64 @"scheme.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7511 = icmp eq i64 %argc, 1
  br i1 %t7511, label %argok1603, label %arityerr1602
arityerr1602:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1603:
  %t7512 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7513 = call i64 @rt_vector_ref(i64 %t7512, i64 8)
  ret i64 %t7513
}

define fastcc i64 @"scheme.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7518 = icmp eq i64 %argc, 1
  br i1 %t7518, label %argok1605, label %arityerr1604
arityerr1604:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1605:
  %t7519 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7520 = call i64 @rt_vector_ref(i64 %t7519, i64 16)
  ret i64 %t7520
}

define fastcc i64 @"scheme.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7525 = icmp eq i64 %argc, 2
  br i1 %t7525, label %argok1607, label %arityerr1606
arityerr1606:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1607:
  %t7526 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7527 = call i64 @rt_vector_set(i64 %t7526, i64 0, i64 %a1)
  ret i64 %t7527
}

define fastcc i64 @"scheme.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7532 = icmp eq i64 %argc, 2
  br i1 %t7532, label %argok1609, label %arityerr1608
arityerr1608:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1609:
  %t7533 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7534 = call i64 @rt_vector_set(i64 %t7533, i64 8, i64 %a1)
  ret i64 %t7534
}

define fastcc i64 @"scheme.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7539 = icmp eq i64 %argc, 2
  br i1 %t7539, label %argok1611, label %arityerr1610
arityerr1610:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1611:
  %t7540 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7540)
  %t7541 = and i64 %t7540, -8
  %t7542 = inttoptr i64 %t7541 to ptr
  %t7543 = load i64, ptr %t7542
  %t7544 = inttoptr i64 %t7543 to ptr
  %t7545 = call fastcc i64%t7544(i64 %t7540, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7546 = icmp ne i64 %t7545, 1
  br i1 %t7546, label %then1612, label %else1613
then1612:
  %t7547 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t7547
else1613:
  %t7548 = call i64 @rt_hash(i64 %a1)
  ret i64 %t7548
}

define fastcc i64 @"scheme.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7553 = icmp eq i64 %argc, 3
  br i1 %t7553, label %argok1615, label %arityerr1614
arityerr1614:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1615:
  %t7554 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7554)
  %t7555 = and i64 %t7554, -8
  %t7556 = inttoptr i64 %t7555 to ptr
  %t7557 = load i64, ptr %t7556
  %t7558 = inttoptr i64 %t7557 to ptr
  %t7559 = call fastcc i64%t7558(i64 %t7554, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7560 = icmp ne i64 %t7559, 1
  br i1 %t7560, label %then1616, label %else1617
then1616:
  %t7561 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t7561
else1617:
  %t7562 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t7562
}

define fastcc i64 @"scheme.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7567 = icmp eq i64 %argc, 3
  br i1 %t7567, label %argok1619, label %arityerr1618
arityerr1618:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1619:
  %t7568 = load i64, ptr @"scheme.base:%ht-hash"
  call void @rt_check_callable(i64 %t7568)
  %t7569 = and i64 %t7568, -8
  %t7570 = inttoptr i64 %t7569 to ptr
  %t7571 = load i64, ptr %t7570
  %t7572 = inttoptr i64 %t7571 to ptr
  %t7573 = call fastcc i64%t7572(i64 %t7568, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7574 = call i64 @rt_remainder(i64 %t7573, i64 %a2)
  ret i64 %t7574
}

define fastcc i64 @"scheme.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7579 = icmp eq i64 %argc, 3
  br i1 %t7579, label %argok1621, label %arityerr1620
arityerr1620:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1621:
  %t7580 = call i64 @rt_null_p(i64 %a2)
  %t7581 = icmp ne i64 %t7580, 1
  br i1 %t7581, label %then1622, label %else1623
then1622:
  ret i64 1
else1623:
  %t7582 = call i64 @rt_car(i64 %a2)
  %t7583 = call i64 @rt_car(i64 %t7582)
  %t7584 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7584)
  %t7585 = and i64 %t7584, -8
  %t7586 = inttoptr i64 %t7585 to ptr
  %t7587 = load i64, ptr %t7586
  %t7588 = inttoptr i64 %t7587 to ptr
  %t7589 = call fastcc i64%t7588(i64 %t7584, i64 3, i64 %a0, i64 %a1, i64 %t7583, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7590 = icmp ne i64 %t7589, 1
  br i1 %t7590, label %then1624, label %else1625
then1624:
  %t7591 = call i64 @rt_car(i64 %a2)
  ret i64 %t7591
else1625:
  %t7592 = call i64 @rt_cdr(i64 %a2)
  %t7593 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7593)
  %t7594 = and i64 %t7593, -8
  %t7595 = inttoptr i64 %t7594 to ptr
  %t7596 = load i64, ptr %t7595
  %t7597 = inttoptr i64 %t7596 to ptr
  %t7598 = musttail call fastcc i64 %t7597(i64 %t7593, i64 3, i64 %a0, i64 %a1, i64 %t7592, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7598
}

define fastcc i64 @"scheme.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7603 = icmp eq i64 %argc, 3
  br i1 %t7603, label %argok1627, label %arityerr1626
arityerr1626:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1627:
  %t7604 = call i64 @rt_null_p(i64 %a2)
  %t7605 = icmp ne i64 %t7604, 1
  br i1 %t7605, label %then1628, label %else1629
then1628:
  ret i64 2
else1629:
  %t7606 = call i64 @rt_car(i64 %a2)
  %t7607 = call i64 @rt_car(i64 %t7606)
  %t7608 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7608)
  %t7609 = and i64 %t7608, -8
  %t7610 = inttoptr i64 %t7609 to ptr
  %t7611 = load i64, ptr %t7610
  %t7612 = inttoptr i64 %t7611 to ptr
  %t7613 = call fastcc i64%t7612(i64 %t7608, i64 3, i64 %a0, i64 %a1, i64 %t7607, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7614 = icmp ne i64 %t7613, 1
  br i1 %t7614, label %then1630, label %else1631
then1630:
  %t7615 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t7615
else1631:
  %t7616 = call i64 @rt_car(i64 %a2)
  %t7617 = call i64 @rt_cdr(i64 %a2)
  %t7618 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7618)
  %t7619 = and i64 %t7618, -8
  %t7620 = inttoptr i64 %t7619 to ptr
  %t7621 = load i64, ptr %t7620
  %t7622 = inttoptr i64 %t7621 to ptr
  %t7623 = call fastcc i64%t7622(i64 %t7618, i64 3, i64 %a0, i64 %a1, i64 %t7617, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7624 = call i64 @rt_cons(i64 %t7616, i64 %t7623)
  ret i64 %t7624
}

define fastcc i64 @"scheme.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7629 = icmp eq i64 %argc, 3
  br i1 %t7629, label %argok1633, label %arityerr1632
arityerr1632:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1633:
  %t7630 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7630)
  %t7631 = and i64 %t7630, -8
  %t7632 = inttoptr i64 %t7631 to ptr
  %t7633 = load i64, ptr %t7632
  %t7634 = inttoptr i64 %t7633 to ptr
  %t7635 = call fastcc i64%t7634(i64 %t7630, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7636 = call i64 @rt_vector_length(i64 %t7635)
  %t7637 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7637)
  %t7638 = and i64 %t7637, -8
  %t7639 = inttoptr i64 %t7638 to ptr
  %t7640 = load i64, ptr %t7639
  %t7641 = inttoptr i64 %t7640 to ptr
  %t7642 = call fastcc i64%t7641(i64 %t7637, i64 3, i64 %a0, i64 %a1, i64 %t7636, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7643 = call i64 @rt_vector_ref(i64 %t7635, i64 %t7642)
  %t7644 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7644)
  %t7645 = and i64 %t7644, -8
  %t7646 = inttoptr i64 %t7645 to ptr
  %t7647 = load i64, ptr %t7646
  %t7648 = inttoptr i64 %t7647 to ptr
  %t7649 = call fastcc i64%t7648(i64 %t7644, i64 3, i64 %a0, i64 %a1, i64 %t7643, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7650 = icmp ne i64 %t7649, 1
  br i1 %t7650, label %then1634, label %else1635
then1634:
  %t7651 = call i64 @rt_cdr(i64 %t7649)
  ret i64 %t7651
else1635:
  ret i64 %a2
}

define fastcc i64 @"scheme.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7656 = icmp eq i64 %argc, 2
  br i1 %t7656, label %argok1637, label %arityerr1636
arityerr1636:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1637:
  %t7657 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7657)
  %t7658 = and i64 %t7657, -8
  %t7659 = inttoptr i64 %t7658 to ptr
  %t7660 = load i64, ptr %t7659
  %t7661 = inttoptr i64 %t7660 to ptr
  %t7662 = call fastcc i64%t7661(i64 %t7657, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7663 = call i64 @rt_vector_length(i64 %t7662)
  %t7664 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7664)
  %t7665 = and i64 %t7664, -8
  %t7666 = inttoptr i64 %t7665 to ptr
  %t7667 = load i64, ptr %t7666
  %t7668 = inttoptr i64 %t7667 to ptr
  %t7669 = call fastcc i64%t7668(i64 %t7664, i64 3, i64 %a0, i64 %a1, i64 %t7663, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7670 = call i64 @rt_vector_ref(i64 %t7662, i64 %t7669)
  %t7671 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7671)
  %t7672 = and i64 %t7671, -8
  %t7673 = inttoptr i64 %t7672 to ptr
  %t7674 = load i64, ptr %t7673
  %t7675 = inttoptr i64 %t7674 to ptr
  %t7676 = call fastcc i64%t7675(i64 %t7671, i64 3, i64 %a0, i64 %a1, i64 %t7670, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7677 = icmp ne i64 %t7676, 1
  br i1 %t7677, label %then1638, label %else1639
then1638:
  ret i64 257
else1639:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7682 = icmp eq i64 %argc, 2
  br i1 %t7682, label %argok1641, label %arityerr1640
arityerr1640:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1641:
  %t7683 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7683)
  %t7684 = and i64 %t7683, -8
  %t7685 = inttoptr i64 %t7684 to ptr
  %t7686 = load i64, ptr %t7685
  %t7687 = inttoptr i64 %t7686 to ptr
  %t7688 = call fastcc i64%t7687(i64 %t7683, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7689 = call i64 @rt_vector_length(i64 %t7688)
  %t7690 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7690)
  %t7691 = and i64 %t7690, -8
  %t7692 = inttoptr i64 %t7691 to ptr
  %t7693 = load i64, ptr %t7692
  %t7694 = inttoptr i64 %t7693 to ptr
  %t7695 = call fastcc i64%t7694(i64 %t7690, i64 3, i64 %a0, i64 %a1, i64 %t7689, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7696 = call i64 @rt_vector_ref(i64 %t7688, i64 %t7695)
  %t7697 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7697)
  %t7698 = and i64 %t7697, -8
  %t7699 = inttoptr i64 %t7698 to ptr
  %t7700 = load i64, ptr %t7699
  %t7701 = inttoptr i64 %t7700 to ptr
  %t7702 = call fastcc i64%t7701(i64 %t7697, i64 3, i64 %a0, i64 %a1, i64 %t7696, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7703 = icmp ne i64 %t7702, 1
  br i1 %t7703, label %then1642, label %else1643
then1642:
  %t7704 = call i64 @rt_cdr(i64 %t7702)
  ret i64 %t7704
else1643:
  %t7705 = call i64 @rt_make_string(ptr @.str.lit.51, i64 29)
  %t7706 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7706)
  %t7707 = and i64 %t7706, -8
  %t7708 = inttoptr i64 %t7707 to ptr
  %t7709 = load i64, ptr %t7708
  %t7710 = inttoptr i64 %t7709 to ptr
  %t7711 = musttail call fastcc i64 %t7710(i64 %t7706, i64 2, i64 %t7705, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7711
}

define fastcc i64 @"scheme.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7716 = icmp eq i64 %argc, 3
  br i1 %t7716, label %argok1645, label %arityerr1644
arityerr1644:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1645:
  %t7717 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7717)
  %t7718 = and i64 %t7717, -8
  %t7719 = inttoptr i64 %t7718 to ptr
  %t7720 = load i64, ptr %t7719
  %t7721 = inttoptr i64 %t7720 to ptr
  %t7722 = call fastcc i64%t7721(i64 %t7717, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7723 = call i64 @rt_vector_length(i64 %t7722)
  %t7724 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7724)
  %t7725 = and i64 %t7724, -8
  %t7726 = inttoptr i64 %t7725 to ptr
  %t7727 = load i64, ptr %t7726
  %t7728 = inttoptr i64 %t7727 to ptr
  %t7729 = call fastcc i64%t7728(i64 %t7724, i64 3, i64 %a0, i64 %a1, i64 %t7723, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7730 = call i64 @rt_vector_ref(i64 %t7722, i64 %t7729)
  %t7731 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7731)
  %t7732 = and i64 %t7731, -8
  %t7733 = inttoptr i64 %t7732 to ptr
  %t7734 = load i64, ptr %t7733
  %t7735 = inttoptr i64 %t7734 to ptr
  %t7736 = call fastcc i64%t7735(i64 %t7731, i64 3, i64 %a0, i64 %a1, i64 %t7730, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7737 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t7738 = icmp ne i64 %t7736, 1
  br i1 %t7738, label %then1646, label %else1647
then1646:
  %t7739 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7739)
  %t7740 = and i64 %t7739, -8
  %t7741 = inttoptr i64 %t7740 to ptr
  %t7742 = load i64, ptr %t7741
  %t7743 = inttoptr i64 %t7742 to ptr
  %t7744 = call fastcc i64%t7743(i64 %t7739, i64 3, i64 %a0, i64 %a1, i64 %t7730, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1648
else1647:
  br label %merge1648
merge1648:
  %t7745 = phi i64 [ %t7744, %then1646 ], [ %t7730, %else1647 ]
  %t7746 = call i64 @rt_cons(i64 %t7737, i64 %t7745)
  %t7747 = call i64 @rt_vector_set(i64 %t7722, i64 %t7729, i64 %t7746)
  %t7748 = icmp ne i64 %t7736, 1
  br i1 %t7748, label %then1649, label %else1650
then1649:
  ret i64 1
else1650:
  %t7749 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7749)
  %t7750 = and i64 %t7749, -8
  %t7751 = inttoptr i64 %t7750 to ptr
  %t7752 = load i64, ptr %t7751
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = call fastcc i64%t7753(i64 %t7749, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7755 = or i64 %t7754, 8
  %t7756 = and i64 %t7755, 7
  %t7757 = icmp eq i64 %t7756, 0
  br i1 %t7757, label %fixfast1651, label %fixslow1652
fixfast1651:
  %t7758 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7754, i64 8)
  %t7759 = extractvalue {i64, i1} %t7758, 0
  %t7760 = extractvalue {i64, i1} %t7758, 1
  br i1 %t7760, label %fixslow1652, label %fixmerge1653
fixslow1652:
  %t7761 = call i64 @rt_add(i64 %t7754, i64 8)
  br label %fixmerge1653
fixmerge1653:
  %t7762 = phi i64 [ %t7759, %fixfast1651 ], [ %t7761, %fixslow1652 ]
  %t7763 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7763)
  %t7764 = and i64 %t7763, -8
  %t7765 = inttoptr i64 %t7764 to ptr
  %t7766 = load i64, ptr %t7765
  %t7767 = inttoptr i64 %t7766 to ptr
  %t7768 = call fastcc i64%t7767(i64 %t7763, i64 2, i64 %a0, i64 %t7762, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7769 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7769)
  %t7770 = and i64 %t7769, -8
  %t7771 = inttoptr i64 %t7770 to ptr
  %t7772 = load i64, ptr %t7771
  %t7773 = inttoptr i64 %t7772 to ptr
  %t7774 = call fastcc i64%t7773(i64 %t7769, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7775 = load i64, ptr @"scheme.base:%ht-load-factor"
  %t7776 = or i64 %t7775, %t7723
  %t7777 = and i64 %t7776, 7
  %t7778 = icmp eq i64 %t7777, 0
  br i1 %t7778, label %fixfast1654, label %fixslow1655
fixfast1654:
  %t7779 = ashr i64 %t7775, 3
  %t7780 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7779, i64 %t7723)
  %t7781 = extractvalue {i64, i1} %t7780, 0
  %t7782 = extractvalue {i64, i1} %t7780, 1
  br i1 %t7782, label %fixslow1655, label %fixmerge1656
fixslow1655:
  %t7783 = call i64 @rt_mul(i64 %t7775, i64 %t7723)
  br label %fixmerge1656
fixmerge1656:
  %t7784 = phi i64 [ %t7781, %fixfast1654 ], [ %t7783, %fixslow1655 ]
  %t7785 = or i64 %t7784, %t7774
  %t7786 = and i64 %t7785, 7
  %t7787 = icmp eq i64 %t7786, 0
  br i1 %t7787, label %fixfast1657, label %fixslow1658
fixfast1657:
  %t7788 = icmp slt i64 %t7784, %t7774
  %t7789 = select i1 %t7788, i64 257, i64 1
  br label %fixmerge1659
fixslow1658:
  %t7790 = call i64 @rt_lt(i64 %t7784, i64 %t7774)
  br label %fixmerge1659
fixmerge1659:
  %t7791 = phi i64 [ %t7789, %fixfast1657 ], [ %t7790, %fixslow1658 ]
  %t7792 = icmp ne i64 %t7791, 1
  br i1 %t7792, label %then1660, label %else1661
then1660:
  %t7793 = load i64, ptr @"scheme.base:%ht-grow!"
  call void @rt_check_callable(i64 %t7793)
  %t7794 = and i64 %t7793, -8
  %t7795 = inttoptr i64 %t7794 to ptr
  %t7796 = load i64, ptr %t7795
  %t7797 = inttoptr i64 %t7796 to ptr
  %t7798 = musttail call fastcc i64 %t7797(i64 %t7793, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7798
else1661:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7803 = icmp eq i64 %argc, 2
  br i1 %t7803, label %argok1663, label %arityerr1662
arityerr1662:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1663:
  %t7804 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7804)
  %t7805 = and i64 %t7804, -8
  %t7806 = inttoptr i64 %t7805 to ptr
  %t7807 = load i64, ptr %t7806
  %t7808 = inttoptr i64 %t7807 to ptr
  %t7809 = call fastcc i64%t7808(i64 %t7804, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7810 = call i64 @rt_vector_length(i64 %t7809)
  %t7811 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7811)
  %t7812 = and i64 %t7811, -8
  %t7813 = inttoptr i64 %t7812 to ptr
  %t7814 = load i64, ptr %t7813
  %t7815 = inttoptr i64 %t7814 to ptr
  %t7816 = call fastcc i64%t7815(i64 %t7811, i64 3, i64 %a0, i64 %a1, i64 %t7810, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7817 = call i64 @rt_vector_ref(i64 %t7809, i64 %t7816)
  %t7818 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7818)
  %t7819 = and i64 %t7818, -8
  %t7820 = inttoptr i64 %t7819 to ptr
  %t7821 = load i64, ptr %t7820
  %t7822 = inttoptr i64 %t7821 to ptr
  %t7823 = call fastcc i64%t7822(i64 %t7818, i64 3, i64 %a0, i64 %a1, i64 %t7817, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7824 = icmp ne i64 %t7823, 1
  br i1 %t7824, label %then1664, label %else1665
then1664:
  %t7825 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7825)
  %t7826 = and i64 %t7825, -8
  %t7827 = inttoptr i64 %t7826 to ptr
  %t7828 = load i64, ptr %t7827
  %t7829 = inttoptr i64 %t7828 to ptr
  %t7830 = call fastcc i64%t7829(i64 %t7825, i64 3, i64 %a0, i64 %a1, i64 %t7817, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7831 = call i64 @rt_vector_set(i64 %t7809, i64 %t7816, i64 %t7830)
  %t7832 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7832)
  %t7833 = and i64 %t7832, -8
  %t7834 = inttoptr i64 %t7833 to ptr
  %t7835 = load i64, ptr %t7834
  %t7836 = inttoptr i64 %t7835 to ptr
  %t7837 = call fastcc i64%t7836(i64 %t7832, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7838 = or i64 %t7837, 8
  %t7839 = and i64 %t7838, 7
  %t7840 = icmp eq i64 %t7839, 0
  br i1 %t7840, label %fixfast1666, label %fixslow1667
fixfast1666:
  %t7841 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7837, i64 8)
  %t7842 = extractvalue {i64, i1} %t7841, 0
  %t7843 = extractvalue {i64, i1} %t7841, 1
  br i1 %t7843, label %fixslow1667, label %fixmerge1668
fixslow1667:
  %t7844 = call i64 @rt_sub(i64 %t7837, i64 8)
  br label %fixmerge1668
fixmerge1668:
  %t7845 = phi i64 [ %t7842, %fixfast1666 ], [ %t7844, %fixslow1667 ]
  %t7846 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7846)
  %t7847 = and i64 %t7846, -8
  %t7848 = inttoptr i64 %t7847 to ptr
  %t7849 = load i64, ptr %t7848
  %t7850 = inttoptr i64 %t7849 to ptr
  %t7851 = musttail call fastcc i64 %t7850(i64 %t7846, i64 2, i64 %a0, i64 %t7845, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7851
else1665:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1319"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7856 = icmp eq i64 %argc, 1
  br i1 %t7856, label %argok1670, label %arityerr1669
arityerr1669:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1670:
  %t7857 = call i64 @rt_null_p(i64 %a0)
  %t7858 = icmp ne i64 %t7857, 1
  br i1 %t7858, label %then1671, label %else1672
then1671:
  ret i64 1
else1672:
  %t7859 = call i64 @rt_car(i64 %a0)
  %t7860 = and i64 %self, -8
  %t7861 = inttoptr i64 %t7860 to ptr
  %t7862 = getelementptr i64, ptr %t7861, i64 1
  %t7863 = load i64, ptr %t7862
  %t7864 = call i64 @rt_car(i64 %t7859)
  %t7865 = and i64 %self, -8
  %t7866 = inttoptr i64 %t7865 to ptr
  %t7867 = getelementptr i64, ptr %t7866, i64 2
  %t7868 = load i64, ptr %t7867
  %t7869 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7869)
  %t7870 = and i64 %t7869, -8
  %t7871 = inttoptr i64 %t7870 to ptr
  %t7872 = load i64, ptr %t7871
  %t7873 = inttoptr i64 %t7872 to ptr
  %t7874 = call fastcc i64%t7873(i64 %t7869, i64 3, i64 %t7863, i64 %t7864, i64 %t7868, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7875 = and i64 %self, -8
  %t7876 = inttoptr i64 %t7875 to ptr
  %t7877 = getelementptr i64, ptr %t7876, i64 3
  %t7878 = load i64, ptr %t7877
  %t7879 = and i64 %self, -8
  %t7880 = inttoptr i64 %t7879 to ptr
  %t7881 = getelementptr i64, ptr %t7880, i64 3
  %t7882 = load i64, ptr %t7881
  %t7883 = call i64 @rt_vector_ref(i64 %t7882, i64 %t7874)
  %t7884 = call i64 @rt_cons(i64 %t7859, i64 %t7883)
  %t7885 = call i64 @rt_vector_set(i64 %t7878, i64 %t7874, i64 %t7884)
  %t7886 = call i64 @rt_cdr(i64 %a0)
  %t7887 = musttail call fastcc i64 @"scheme.base:code_1319"(i64 %self, i64 1, i64 %t7886, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7887
}

define fastcc i64 @"scheme.base:code_1317"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7888 = icmp eq i64 %argc, 1
  br i1 %t7888, label %argok1674, label %arityerr1673
arityerr1673:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1674:
  %t7889 = and i64 %self, -8
  %t7890 = inttoptr i64 %t7889 to ptr
  %t7891 = getelementptr i64, ptr %t7890, i64 1
  %t7892 = load i64, ptr %t7891
  %t7893 = call i64 @rt_vector_length(i64 %t7892)
  %t7894 = or i64 %a0, %t7893
  %t7895 = and i64 %t7894, 7
  %t7896 = icmp eq i64 %t7895, 0
  br i1 %t7896, label %fixfast1675, label %fixslow1676
fixfast1675:
  %t7897 = icmp slt i64 %a0, %t7893
  %t7898 = select i1 %t7897, i64 257, i64 1
  br label %fixmerge1677
fixslow1676:
  %t7899 = call i64 @rt_lt(i64 %a0, i64 %t7893)
  br label %fixmerge1677
fixmerge1677:
  %t7900 = phi i64 [ %t7898, %fixfast1675 ], [ %t7899, %fixslow1676 ]
  %t7901 = icmp ne i64 %t7900, 1
  br i1 %t7901, label %then1678, label %else1679
then1678:
  %t7902 = call ptr @rt_alloc_words(i64 5)
  %t7903 = ptrtoint ptr %t7902 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1319" to i64), ptr %t7902
  %t7904 = or i64 %t7903, 4
  %t7905 = and i64 %self, -8
  %t7906 = inttoptr i64 %t7905 to ptr
  %t7907 = getelementptr i64, ptr %t7906, i64 2
  %t7908 = load i64, ptr %t7907
  %t7909 = getelementptr i64, ptr %t7902, i64 1
  store i64 %t7908, ptr %t7909
  %t7910 = and i64 %self, -8
  %t7911 = inttoptr i64 %t7910 to ptr
  %t7912 = getelementptr i64, ptr %t7911, i64 3
  %t7913 = load i64, ptr %t7912
  %t7914 = getelementptr i64, ptr %t7902, i64 2
  store i64 %t7913, ptr %t7914
  %t7915 = and i64 %self, -8
  %t7916 = inttoptr i64 %t7915 to ptr
  %t7917 = getelementptr i64, ptr %t7916, i64 4
  %t7918 = load i64, ptr %t7917
  %t7919 = getelementptr i64, ptr %t7902, i64 3
  store i64 %t7918, ptr %t7919
  %t7920 = getelementptr i64, ptr %t7902, i64 4
  store i64 %t7904, ptr %t7920
  %t7921 = and i64 %self, -8
  %t7922 = inttoptr i64 %t7921 to ptr
  %t7923 = getelementptr i64, ptr %t7922, i64 1
  %t7924 = load i64, ptr %t7923
  %t7925 = call i64 @rt_vector_ref(i64 %t7924, i64 %a0)
  %t7926 = call fastcc i64 @"scheme.base:code_1319"(i64 %t7904, i64 1, i64 %t7925, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7927 = or i64 %a0, 8
  %t7928 = and i64 %t7927, 7
  %t7929 = icmp eq i64 %t7928, 0
  br i1 %t7929, label %fixfast1680, label %fixslow1681
fixfast1680:
  %t7930 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7931 = extractvalue {i64, i1} %t7930, 0
  %t7932 = extractvalue {i64, i1} %t7930, 1
  br i1 %t7932, label %fixslow1681, label %fixmerge1682
fixslow1681:
  %t7933 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1682
fixmerge1682:
  %t7934 = phi i64 [ %t7931, %fixfast1680 ], [ %t7933, %fixslow1681 ]
  %t7935 = musttail call fastcc i64 @"scheme.base:code_1317"(i64 %self, i64 1, i64 %t7934, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7935
else1679:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7936 = icmp eq i64 %argc, 1
  br i1 %t7936, label %argok1684, label %arityerr1683
arityerr1683:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1684:
  %t7937 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7937)
  %t7938 = and i64 %t7937, -8
  %t7939 = inttoptr i64 %t7938 to ptr
  %t7940 = load i64, ptr %t7939
  %t7941 = inttoptr i64 %t7940 to ptr
  %t7942 = call fastcc i64%t7941(i64 %t7937, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7943 = call i64 @rt_vector_length(i64 %t7942)
  %t7944 = or i64 16, %t7943
  %t7945 = and i64 %t7944, 7
  %t7946 = icmp eq i64 %t7945, 0
  br i1 %t7946, label %fixfast1685, label %fixslow1686
fixfast1685:
  %t7947 = ashr i64 16, 3
  %t7948 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7947, i64 %t7943)
  %t7949 = extractvalue {i64, i1} %t7948, 0
  %t7950 = extractvalue {i64, i1} %t7948, 1
  br i1 %t7950, label %fixslow1686, label %fixmerge1687
fixslow1686:
  %t7951 = call i64 @rt_mul(i64 16, i64 %t7943)
  br label %fixmerge1687
fixmerge1687:
  %t7952 = phi i64 [ %t7949, %fixfast1685 ], [ %t7951, %fixslow1686 ]
  %t7953 = call i64 @rt_make_vector(i64 %t7952, i64 2)
  %t7954 = call ptr @rt_alloc_words(i64 6)
  %t7955 = ptrtoint ptr %t7954 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1317" to i64), ptr %t7954
  %t7956 = or i64 %t7955, 4
  %t7957 = getelementptr i64, ptr %t7954, i64 1
  store i64 %t7942, ptr %t7957
  %t7958 = getelementptr i64, ptr %t7954, i64 2
  store i64 %a0, ptr %t7958
  %t7959 = getelementptr i64, ptr %t7954, i64 3
  store i64 %t7952, ptr %t7959
  %t7960 = getelementptr i64, ptr %t7954, i64 4
  store i64 %t7953, ptr %t7960
  %t7961 = getelementptr i64, ptr %t7954, i64 5
  store i64 %t7956, ptr %t7961
  %t7962 = call fastcc i64 @"scheme.base:code_1317"(i64 %t7956, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7963 = load i64, ptr @"scheme.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t7963)
  %t7964 = and i64 %t7963, -8
  %t7965 = inttoptr i64 %t7964 to ptr
  %t7966 = load i64, ptr %t7965
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = musttail call fastcc i64 %t7967(i64 %t7963, i64 2, i64 %a0, i64 %t7953, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7968
}

define fastcc i64 @"scheme.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7973 = icmp eq i64 %argc, 1
  br i1 %t7973, label %argok1689, label %arityerr1688
arityerr1688:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1689:
  %t7974 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7974)
  %t7975 = and i64 %t7974, -8
  %t7976 = inttoptr i64 %t7975 to ptr
  %t7977 = load i64, ptr %t7976
  %t7978 = inttoptr i64 %t7977 to ptr
  %t7979 = musttail call fastcc i64 %t7978(i64 %t7974, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7979
}

define fastcc i64 @"scheme.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7984 = icmp eq i64 %argc, 2
  br i1 %t7984, label %argok1691, label %arityerr1690
arityerr1690:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1691:
  %t7985 = call i64 @rt_null_p(i64 %a0)
  %t7986 = icmp ne i64 %t7985, 1
  br i1 %t7986, label %then1692, label %else1693
then1692:
  ret i64 %a1
else1693:
  %t7987 = call i64 @rt_car(i64 %a0)
  %t7988 = call i64 @rt_car(i64 %t7987)
  %t7989 = call i64 @rt_car(i64 %a0)
  %t7990 = call i64 @rt_cdr(i64 %t7989)
  %t7991 = call i64 @rt_cons(i64 %t7988, i64 %t7990)
  %t7992 = call i64 @rt_cdr(i64 %a0)
  %t7993 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7993)
  %t7994 = and i64 %t7993, -8
  %t7995 = inttoptr i64 %t7994 to ptr
  %t7996 = load i64, ptr %t7995
  %t7997 = inttoptr i64 %t7996 to ptr
  %t7998 = call fastcc i64%t7997(i64 %t7993, i64 2, i64 %t7992, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7999 = call i64 @rt_cons(i64 %t7991, i64 %t7998)
  ret i64 %t7999
}

define fastcc i64 @"scheme.base:code_1334"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8004 = icmp eq i64 %argc, 2
  br i1 %t8004, label %argok1695, label %arityerr1694
arityerr1694:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1695:
  %t8005 = and i64 %self, -8
  %t8006 = inttoptr i64 %t8005 to ptr
  %t8007 = getelementptr i64, ptr %t8006, i64 1
  %t8008 = load i64, ptr %t8007
  %t8009 = call i64 @rt_vector_length(i64 %t8008)
  %t8010 = or i64 %a0, %t8009
  %t8011 = and i64 %t8010, 7
  %t8012 = icmp eq i64 %t8011, 0
  br i1 %t8012, label %fixfast1696, label %fixslow1697
fixfast1696:
  %t8013 = icmp slt i64 %a0, %t8009
  %t8014 = select i1 %t8013, i64 257, i64 1
  br label %fixmerge1698
fixslow1697:
  %t8015 = call i64 @rt_lt(i64 %a0, i64 %t8009)
  br label %fixmerge1698
fixmerge1698:
  %t8016 = phi i64 [ %t8014, %fixfast1696 ], [ %t8015, %fixslow1697 ]
  %t8017 = icmp ne i64 %t8016, 1
  br i1 %t8017, label %then1699, label %else1700
then1699:
  %t8018 = or i64 %a0, 8
  %t8019 = and i64 %t8018, 7
  %t8020 = icmp eq i64 %t8019, 0
  br i1 %t8020, label %fixfast1701, label %fixslow1702
fixfast1701:
  %t8021 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8022 = extractvalue {i64, i1} %t8021, 0
  %t8023 = extractvalue {i64, i1} %t8021, 1
  br i1 %t8023, label %fixslow1702, label %fixmerge1703
fixslow1702:
  %t8024 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1703
fixmerge1703:
  %t8025 = phi i64 [ %t8022, %fixfast1701 ], [ %t8024, %fixslow1702 ]
  %t8026 = and i64 %self, -8
  %t8027 = inttoptr i64 %t8026 to ptr
  %t8028 = getelementptr i64, ptr %t8027, i64 1
  %t8029 = load i64, ptr %t8028
  %t8030 = call i64 @rt_vector_ref(i64 %t8029, i64 %a0)
  %t8031 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t8031)
  %t8032 = and i64 %t8031, -8
  %t8033 = inttoptr i64 %t8032 to ptr
  %t8034 = load i64, ptr %t8033
  %t8035 = inttoptr i64 %t8034 to ptr
  %t8036 = call fastcc i64%t8035(i64 %t8031, i64 2, i64 %t8030, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8037 = musttail call fastcc i64 @"scheme.base:code_1334"(i64 %self, i64 2, i64 %t8025, i64 %t8036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8037
else1700:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8038 = icmp eq i64 %argc, 1
  br i1 %t8038, label %argok1705, label %arityerr1704
arityerr1704:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1705:
  %t8039 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t8039)
  %t8040 = and i64 %t8039, -8
  %t8041 = inttoptr i64 %t8040 to ptr
  %t8042 = load i64, ptr %t8041
  %t8043 = inttoptr i64 %t8042 to ptr
  %t8044 = call fastcc i64%t8043(i64 %t8039, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8045 = call ptr @rt_alloc_words(i64 3)
  %t8046 = ptrtoint ptr %t8045 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1334" to i64), ptr %t8045
  %t8047 = or i64 %t8046, 4
  %t8048 = getelementptr i64, ptr %t8045, i64 1
  store i64 %t8044, ptr %t8048
  %t8049 = getelementptr i64, ptr %t8045, i64 2
  store i64 %t8047, ptr %t8049
  %t8050 = musttail call fastcc i64 @"scheme.base:code_1334"(i64 %t8047, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8050
}

define fastcc i64 @"scheme.base:code_1339"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8055 = icmp eq i64 %argc, 1
  br i1 %t8055, label %argok1707, label %arityerr1706
arityerr1706:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1707:
  %t8056 = call i64 @rt_car(i64 %a0)
  ret i64 %t8056
}

define fastcc i64 @"scheme.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8057 = icmp eq i64 %argc, 1
  br i1 %t8057, label %argok1709, label %arityerr1708
arityerr1708:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1709:
  %t8058 = call ptr @rt_alloc_words(i64 1)
  %t8059 = ptrtoint ptr %t8058 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1339" to i64), ptr %t8058
  %t8060 = or i64 %t8059, 4
  %t8061 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8061)
  %t8062 = and i64 %t8061, -8
  %t8063 = inttoptr i64 %t8062 to ptr
  %t8064 = load i64, ptr %t8063
  %t8065 = inttoptr i64 %t8064 to ptr
  %t8066 = call fastcc i64%t8065(i64 %t8061, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8067 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8067)
  %t8068 = and i64 %t8067, -8
  %t8069 = inttoptr i64 %t8068 to ptr
  %t8070 = load i64, ptr %t8069
  %t8071 = inttoptr i64 %t8070 to ptr
  %t8072 = musttail call fastcc i64 %t8071(i64 %t8067, i64 2, i64 %t8060, i64 %t8066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8072
}

define fastcc i64 @"scheme.base:code_1344"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8077 = icmp eq i64 %argc, 1
  br i1 %t8077, label %argok1711, label %arityerr1710
arityerr1710:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1711:
  %t8078 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t8078
}

define fastcc i64 @"scheme.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8079 = icmp eq i64 %argc, 1
  br i1 %t8079, label %argok1713, label %arityerr1712
arityerr1712:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1713:
  %t8080 = call ptr @rt_alloc_words(i64 1)
  %t8081 = ptrtoint ptr %t8080 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1344" to i64), ptr %t8080
  %t8082 = or i64 %t8081, 4
  %t8083 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8083)
  %t8084 = and i64 %t8083, -8
  %t8085 = inttoptr i64 %t8084 to ptr
  %t8086 = load i64, ptr %t8085
  %t8087 = inttoptr i64 %t8086 to ptr
  %t8088 = call fastcc i64%t8087(i64 %t8083, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8089 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8089)
  %t8090 = and i64 %t8089, -8
  %t8091 = inttoptr i64 %t8090 to ptr
  %t8092 = load i64, ptr %t8091
  %t8093 = inttoptr i64 %t8092 to ptr
  %t8094 = musttail call fastcc i64 %t8093(i64 %t8089, i64 2, i64 %t8082, i64 %t8088, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8094
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8099 = icmp eq i64 %argc, 3
  br i1 %t8099, label %argok1715, label %arityerr1714
arityerr1714:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1715:
  %t8100 = call i64 @rt_car(i64 %a2)
  %t8101 = call i64 @rt_cdr(i64 %a2)
  %t8102 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t8103 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t8102, i64 1, i64 %t8101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8104 = call i64 @rt_intern(ptr @.str.sym.52)
  %t8105 = call i64 @rt_eq_p(i64 %t8100, i64 %t8104)
  %t8106 = icmp ne i64 %t8105, 1
  br i1 %t8106, label %then1716, label %else1717
then1716:
  %t8107 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8108 = call i64 @rt_make_string(ptr @.str.lit.53, i64 45)
  %t8109 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8109)
  %t8110 = and i64 %t8109, -8
  %t8111 = inttoptr i64 %t8110 to ptr
  %t8112 = load i64, ptr %t8111
  %t8113 = inttoptr i64 %t8112 to ptr
  %t8114 = musttail call fastcc i64 %t8113(i64 %t8109, i64 3, i64 %t8107, i64 %t8108, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8114
else1717:
  %t8115 = call i64 @rt_intern(ptr @.str.sym.54)
  %t8116 = call i64 @rt_eq_p(i64 %t8100, i64 %t8115)
  %t8117 = icmp ne i64 %t8116, 1
  br i1 %t8117, label %then1718, label %else1719
then1718:
  %t8118 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8119 = call i64 @rt_make_string(ptr @.str.lit.55, i64 41)
  %t8120 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8120)
  %t8121 = and i64 %t8120, -8
  %t8122 = inttoptr i64 %t8121 to ptr
  %t8123 = load i64, ptr %t8122
  %t8124 = inttoptr i64 %t8123 to ptr
  %t8125 = musttail call fastcc i64 %t8124(i64 %t8120, i64 3, i64 %t8118, i64 %t8119, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8125
else1719:
  %t8126 = call i64 @rt_intern(ptr @.str.sym.56)
  %t8127 = call i64 @rt_eq_p(i64 %t8100, i64 %t8126)
  %t8128 = icmp ne i64 %t8127, 1
  br i1 %t8128, label %then1720, label %else1721
then1720:
  %t8129 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8130 = call i64 @rt_make_string(ptr @.str.lit.57, i64 13)
  %t8131 = call i64 @rt_string_ref(i64 %a0, i64 %t8103)
  %t8132 = call i64 @rt_char_to_integer(i64 %t8131)
  %t8133 = or i64 %t8132, 728
  %t8134 = and i64 %t8133, 7
  %t8135 = icmp eq i64 %t8134, 0
  br i1 %t8135, label %fixfast1722, label %fixslow1723
fixfast1722:
  %t8136 = icmp eq i64 %t8132, 728
  %t8137 = select i1 %t8136, i64 257, i64 1
  br label %fixmerge1724
fixslow1723:
  %t8138 = call i64 @rt_num_eq(i64 %t8132, i64 728)
  br label %fixmerge1724
fixmerge1724:
  %t8139 = phi i64 [ %t8137, %fixfast1722 ], [ %t8138, %fixslow1723 ]
  %t8140 = icmp ne i64 %t8139, 1
  br i1 %t8140, label %then1725, label %else1726
then1725:
  %t8141 = call i64 @rt_make_string(ptr @.str.lit.58, i64 6)
  br label %merge1727
else1726:
  %t8142 = or i64 %t8132, 280
  %t8143 = and i64 %t8142, 7
  %t8144 = icmp eq i64 %t8143, 0
  br i1 %t8144, label %fixfast1728, label %fixslow1729
fixfast1728:
  %t8145 = icmp eq i64 %t8132, 280
  %t8146 = select i1 %t8145, i64 257, i64 1
  br label %fixmerge1730
fixslow1729:
  %t8147 = call i64 @rt_num_eq(i64 %t8132, i64 280)
  br label %fixmerge1730
fixmerge1730:
  %t8148 = phi i64 [ %t8146, %fixfast1728 ], [ %t8147, %fixslow1729 ]
  %t8149 = icmp ne i64 %t8148, 1
  br i1 %t8149, label %then1731, label %else1732
then1731:
  %t8150 = or i64 %t8103, 8
  %t8151 = and i64 %t8150, 7
  %t8152 = icmp eq i64 %t8151, 0
  br i1 %t8152, label %fixfast1734, label %fixslow1735
fixfast1734:
  %t8153 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8103, i64 8)
  %t8154 = extractvalue {i64, i1} %t8153, 0
  %t8155 = extractvalue {i64, i1} %t8153, 1
  br i1 %t8155, label %fixslow1735, label %fixmerge1736
fixslow1735:
  %t8156 = call i64 @rt_add(i64 %t8103, i64 8)
  br label %fixmerge1736
fixmerge1736:
  %t8157 = phi i64 [ %t8154, %fixfast1734 ], [ %t8156, %fixslow1735 ]
  %t8158 = or i64 %t8157, %a1
  %t8159 = and i64 %t8158, 7
  %t8160 = icmp eq i64 %t8159, 0
  br i1 %t8160, label %fixfast1737, label %fixslow1738
fixfast1737:
  %t8161 = icmp slt i64 %t8157, %a1
  %t8162 = select i1 %t8161, i64 257, i64 1
  br label %fixmerge1739
fixslow1738:
  %t8163 = call i64 @rt_lt(i64 %t8157, i64 %a1)
  br label %fixmerge1739
fixmerge1739:
  %t8164 = phi i64 [ %t8162, %fixfast1737 ], [ %t8163, %fixslow1738 ]
  %t8165 = icmp ne i64 %t8164, 1
  br i1 %t8165, label %then1740, label %else1741
then1740:
  %t8166 = or i64 %t8103, 8
  %t8167 = and i64 %t8166, 7
  %t8168 = icmp eq i64 %t8167, 0
  br i1 %t8168, label %fixfast1743, label %fixslow1744
fixfast1743:
  %t8169 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8103, i64 8)
  %t8170 = extractvalue {i64, i1} %t8169, 0
  %t8171 = extractvalue {i64, i1} %t8169, 1
  br i1 %t8171, label %fixslow1744, label %fixmerge1745
fixslow1744:
  %t8172 = call i64 @rt_add(i64 %t8103, i64 8)
  br label %fixmerge1745
fixmerge1745:
  %t8173 = phi i64 [ %t8170, %fixfast1743 ], [ %t8172, %fixslow1744 ]
  %t8174 = call i64 @rt_string_ref(i64 %a0, i64 %t8173)
  %t8175 = call i64 @rt_char_to_integer(i64 %t8174)
  %t8176 = or i64 %t8175, 936
  %t8177 = and i64 %t8176, 7
  %t8178 = icmp eq i64 %t8177, 0
  br i1 %t8178, label %fixfast1746, label %fixslow1747
fixfast1746:
  %t8179 = icmp eq i64 %t8175, 936
  %t8180 = select i1 %t8179, i64 257, i64 1
  br label %fixmerge1748
fixslow1747:
  %t8181 = call i64 @rt_num_eq(i64 %t8175, i64 936)
  br label %fixmerge1748
fixmerge1748:
  %t8182 = phi i64 [ %t8180, %fixfast1746 ], [ %t8181, %fixslow1747 ]
  br label %merge1742
else1741:
  br label %merge1742
merge1742:
  %t8183 = phi i64 [ %t8182, %fixmerge1748 ], [ 1, %else1741 ]
  br label %merge1733
else1732:
  br label %merge1733
merge1733:
  %t8184 = phi i64 [ %t8183, %merge1742 ], [ 1, %else1732 ]
  %t8185 = icmp ne i64 %t8184, 1
  br i1 %t8185, label %then1749, label %else1750
then1749:
  %t8186 = call i64 @rt_make_string(ptr @.str.lit.59, i64 15)
  br label %merge1751
else1750:
  %t8187 = or i64 %t8132, 280
  %t8188 = and i64 %t8187, 7
  %t8189 = icmp eq i64 %t8188, 0
  br i1 %t8189, label %fixfast1752, label %fixslow1753
fixfast1752:
  %t8190 = icmp eq i64 %t8132, 280
  %t8191 = select i1 %t8190, i64 257, i64 1
  br label %fixmerge1754
fixslow1753:
  %t8192 = call i64 @rt_num_eq(i64 %t8132, i64 280)
  br label %fixmerge1754
fixmerge1754:
  %t8193 = phi i64 [ %t8191, %fixfast1752 ], [ %t8192, %fixslow1753 ]
  %t8194 = icmp ne i64 %t8193, 1
  br i1 %t8194, label %then1755, label %else1756
then1755:
  %t8195 = call i64 @rt_make_string(ptr @.str.lit.60, i64 9)
  br label %merge1757
else1756:
  %t8196 = call i64 @rt_make_string(ptr @.str.lit.61, i64 6)
  br label %merge1757
merge1757:
  %t8197 = phi i64 [ %t8195, %then1755 ], [ %t8196, %else1756 ]
  br label %merge1751
merge1751:
  %t8198 = phi i64 [ %t8186, %then1749 ], [ %t8197, %merge1757 ]
  br label %merge1727
merge1727:
  %t8199 = phi i64 [ %t8141, %then1725 ], [ %t8198, %merge1751 ]
  %t8200 = call i64 @rt_string_append(i64 %t8130, i64 %t8199)
  %t8201 = call i64 @rt_make_string(ptr @.str.lit.62, i64 16)
  %t8202 = call i64 @rt_string_append(i64 %t8200, i64 %t8201)
  %t8203 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8203)
  %t8204 = and i64 %t8203, -8
  %t8205 = inttoptr i64 %t8204 to ptr
  %t8206 = load i64, ptr %t8205
  %t8207 = inttoptr i64 %t8206 to ptr
  %t8208 = musttail call fastcc i64 %t8207(i64 %t8203, i64 3, i64 %t8129, i64 %t8202, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8208
else1721:
  %t8209 = call i64 @rt_intern(ptr @.str.sym.63)
  %t8210 = call i64 @rt_eq_p(i64 %t8100, i64 %t8209)
  %t8211 = icmp ne i64 %t8210, 1
  br i1 %t8211, label %then1758, label %else1759
then1758:
  %t8212 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8213 = call i64 @rt_make_string(ptr @.str.lit.64, i64 37)
  %t8214 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8214)
  %t8215 = and i64 %t8214, -8
  %t8216 = inttoptr i64 %t8215 to ptr
  %t8217 = load i64, ptr %t8216
  %t8218 = inttoptr i64 %t8217 to ptr
  %t8219 = musttail call fastcc i64 %t8218(i64 %t8214, i64 3, i64 %t8212, i64 %t8213, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8219
else1759:
  %t8220 = call i64 @rt_intern(ptr @.str.sym.65)
  %t8221 = call i64 @rt_eq_p(i64 %t8100, i64 %t8220)
  %t8222 = icmp ne i64 %t8221, 1
  br i1 %t8222, label %then1760, label %else1761
then1760:
  %t8223 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8224 = call i64 @rt_make_string(ptr @.str.lit.66, i64 22)
  %t8225 = load i64, ptr @"emit.internal:rd-token-at"
  %t8226 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8225, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8227 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8227)
  %t8228 = and i64 %t8227, -8
  %t8229 = inttoptr i64 %t8228 to ptr
  %t8230 = load i64, ptr %t8229
  %t8231 = inttoptr i64 %t8230 to ptr
  %t8232 = musttail call fastcc i64 %t8231(i64 %t8227, i64 3, i64 %t8223, i64 %t8224, i64 %t8226, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8232
else1761:
  %t8233 = call i64 @rt_intern(ptr @.str.sym.67)
  %t8234 = call i64 @rt_eq_p(i64 %t8100, i64 %t8233)
  %t8235 = icmp ne i64 %t8234, 1
  br i1 %t8235, label %then1762, label %else1763
then1762:
  %t8236 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8237 = call i64 @rt_make_string(ptr @.str.lit.68, i64 44)
  %t8238 = load i64, ptr @"emit.internal:rd-token-at"
  %t8239 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8238, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8240 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8240)
  %t8241 = and i64 %t8240, -8
  %t8242 = inttoptr i64 %t8241 to ptr
  %t8243 = load i64, ptr %t8242
  %t8244 = inttoptr i64 %t8243 to ptr
  %t8245 = musttail call fastcc i64 %t8244(i64 %t8240, i64 3, i64 %t8236, i64 %t8237, i64 %t8239, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8245
else1763:
  %t8246 = call i64 @rt_intern(ptr @.str.sym.69)
  %t8247 = call i64 @rt_eq_p(i64 %t8100, i64 %t8246)
  %t8248 = icmp ne i64 %t8247, 1
  br i1 %t8248, label %then1764, label %else1765
then1764:
  %t8249 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8250 = call i64 @rt_make_string(ptr @.str.lit.70, i64 21)
  %t8251 = load i64, ptr @"emit.internal:rd-token-at"
  %t8252 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8251, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8253 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8253)
  %t8254 = and i64 %t8253, -8
  %t8255 = inttoptr i64 %t8254 to ptr
  %t8256 = load i64, ptr %t8255
  %t8257 = inttoptr i64 %t8256 to ptr
  %t8258 = musttail call fastcc i64 %t8257(i64 %t8253, i64 3, i64 %t8249, i64 %t8250, i64 %t8252, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8258
else1765:
  %t8259 = call i64 @rt_intern(ptr @.str.sym.71)
  %t8260 = call i64 @rt_eq_p(i64 %t8100, i64 %t8259)
  %t8261 = icmp ne i64 %t8260, 1
  br i1 %t8261, label %then1766, label %else1767
then1766:
  %t8262 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8263 = call i64 @rt_make_string(ptr @.str.lit.72, i64 47)
  %t8264 = load i64, ptr @"emit.internal:rd-token-at"
  %t8265 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8264, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8266 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8266)
  %t8267 = and i64 %t8266, -8
  %t8268 = inttoptr i64 %t8267 to ptr
  %t8269 = load i64, ptr %t8268
  %t8270 = inttoptr i64 %t8269 to ptr
  %t8271 = musttail call fastcc i64 %t8270(i64 %t8266, i64 3, i64 %t8262, i64 %t8263, i64 %t8265, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8271
else1767:
  %t8272 = call i64 @rt_intern(ptr @.str.sym.73)
  %t8273 = call i64 @rt_eq_p(i64 %t8100, i64 %t8272)
  %t8274 = icmp ne i64 %t8273, 1
  br i1 %t8274, label %then1768, label %else1769
then1768:
  %t8275 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8276 = call i64 @rt_make_string(ptr @.str.lit.74, i64 55)
  %t8277 = load i64, ptr @"emit.internal:rd-token-at"
  %t8278 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8277, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8279 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8279)
  %t8280 = and i64 %t8279, -8
  %t8281 = inttoptr i64 %t8280 to ptr
  %t8282 = load i64, ptr %t8281
  %t8283 = inttoptr i64 %t8282 to ptr
  %t8284 = musttail call fastcc i64 %t8283(i64 %t8279, i64 3, i64 %t8275, i64 %t8276, i64 %t8278, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8284
else1769:
  %t8285 = call i64 @rt_intern(ptr @.str.sym.75)
  %t8286 = call i64 @rt_eq_p(i64 %t8100, i64 %t8285)
  %t8287 = icmp ne i64 %t8286, 1
  br i1 %t8287, label %then1770, label %else1771
then1770:
  %t8288 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8289 = call i64 @rt_make_string(ptr @.str.lit.76, i64 21)
  %t8290 = load i64, ptr @"emit.internal:rd-token-at"
  %t8291 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8290, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8292 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8292)
  %t8293 = and i64 %t8292, -8
  %t8294 = inttoptr i64 %t8293 to ptr
  %t8295 = load i64, ptr %t8294
  %t8296 = inttoptr i64 %t8295 to ptr
  %t8297 = musttail call fastcc i64 %t8296(i64 %t8292, i64 3, i64 %t8288, i64 %t8289, i64 %t8291, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8297
else1771:
  %t8298 = call i64 @rt_intern(ptr @.str.sym.77)
  %t8299 = call i64 @rt_eq_p(i64 %t8100, i64 %t8298)
  %t8300 = icmp ne i64 %t8299, 1
  br i1 %t8300, label %then1772, label %else1773
then1772:
  %t8301 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8302 = call i64 @rt_make_string(ptr @.str.lit.78, i64 49)
  %t8303 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8303)
  %t8304 = and i64 %t8303, -8
  %t8305 = inttoptr i64 %t8304 to ptr
  %t8306 = load i64, ptr %t8305
  %t8307 = inttoptr i64 %t8306 to ptr
  %t8308 = musttail call fastcc i64 %t8307(i64 %t8303, i64 3, i64 %t8301, i64 %t8302, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8308
else1773:
  %t8309 = call i64 @rt_intern(ptr @.str.sym.79)
  %t8310 = call i64 @rt_eq_p(i64 %t8100, i64 %t8309)
  %t8311 = icmp ne i64 %t8310, 1
  br i1 %t8311, label %then1774, label %else1775
then1774:
  %t8312 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8313 = call i64 @rt_make_string(ptr @.str.lit.80, i64 23)
  %t8314 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8314)
  %t8315 = and i64 %t8314, -8
  %t8316 = inttoptr i64 %t8315 to ptr
  %t8317 = load i64, ptr %t8316
  %t8318 = inttoptr i64 %t8317 to ptr
  %t8319 = musttail call fastcc i64 %t8318(i64 %t8314, i64 3, i64 %t8312, i64 %t8313, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8319
else1775:
  %t8320 = call i64 @rt_intern(ptr @.str.sym.81)
  %t8321 = call i64 @rt_eq_p(i64 %t8100, i64 %t8320)
  %t8322 = icmp ne i64 %t8321, 1
  br i1 %t8322, label %then1776, label %else1777
then1776:
  %t8323 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8324 = call i64 @rt_make_string(ptr @.str.lit.82, i64 56)
  %t8325 = call i64 @rt_make_string(ptr @.str.lit.83, i64 38)
  %t8326 = call i64 @rt_string_append(i64 %t8324, i64 %t8325)
  %t8327 = load i64, ptr @"emit.internal:rd-token-at"
  %t8328 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8327, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8329 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8329)
  %t8330 = and i64 %t8329, -8
  %t8331 = inttoptr i64 %t8330 to ptr
  %t8332 = load i64, ptr %t8331
  %t8333 = inttoptr i64 %t8332 to ptr
  %t8334 = musttail call fastcc i64 %t8333(i64 %t8329, i64 3, i64 %t8323, i64 %t8326, i64 %t8328, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8334
else1777:
  %t8335 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8336 = call i64 @rt_make_string(ptr @.str.lit.84, i64 19)
  %t8337 = load i64, ptr @"emit.internal:rd-token-at"
  %t8338 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8337, i64 3, i64 %a0, i64 %a1, i64 %t8103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8339 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8339)
  %t8340 = and i64 %t8339, -8
  %t8341 = inttoptr i64 %t8340 to ptr
  %t8342 = load i64, ptr %t8341
  %t8343 = inttoptr i64 %t8342 to ptr
  %t8344 = musttail call fastcc i64 %t8343(i64 %t8339, i64 3, i64 %t8335, i64 %t8336, i64 %t8338, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8344
}

define fastcc i64 @"scheme.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8349 = icmp eq i64 %argc, 1
  br i1 %t8349, label %argok1779, label %arityerr1778
arityerr1778:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1779:
  %t8350 = call i64 @rt_string_length(i64 %a0)
  %t8351 = load i64, ptr @"emit.internal:rd-state"
  %t8352 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8351, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8353 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8354 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8353, i64 4, i64 %a0, i64 %t8350, i64 0, i64 %t8352, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8355 = load i64, ptr @"emit.internal:rd-datum"
  %t8356 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8355, i64 4, i64 %a0, i64 %t8350, i64 %t8354, i64 %t8352, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8357 = load i64, ptr @"emit.internal:rd-finish"
  %t8358 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8357, i64 2, i64 %t8352, i64 %t8356, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8359 = call i64 @rt_cdr(i64 %t8358)
  %t8360 = load i64, ptr @"emit.internal:rd-fail?"
  %t8361 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8360, i64 1, i64 %t8359, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8362 = icmp ne i64 %t8361, 1
  br i1 %t8362, label %then1780, label %else1781
then1780:
  %t8363 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8363)
  %t8364 = and i64 %t8363, -8
  %t8365 = inttoptr i64 %t8364 to ptr
  %t8366 = load i64, ptr %t8365
  %t8367 = inttoptr i64 %t8366 to ptr
  %t8368 = musttail call fastcc i64 %t8367(i64 %t8363, i64 3, i64 %a0, i64 %t8350, i64 %t8358, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8368
else1781:
  %t8369 = call i64 @rt_car(i64 %t8358)
  ret i64 %t8369
}

define fastcc i64 @"scheme.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8374 = icmp eq i64 %argc, 1
  br i1 %t8374, label %argok1783, label %arityerr1782
arityerr1782:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1783:
  %t8375 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8375)
  %t8376 = and i64 %t8375, -8
  %t8377 = inttoptr i64 %t8376 to ptr
  %t8378 = load i64, ptr %t8377
  %t8379 = inttoptr i64 %t8378 to ptr
  %t8380 = musttail call fastcc i64 %t8379(i64 %t8375, i64 2, i64 %a0, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8380
}

define fastcc i64 @"scheme.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8385 = icmp eq i64 %argc, 1
  br i1 %t8385, label %argok1785, label %arityerr1784
arityerr1784:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1785:
  %t8386 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8386)
  %t8387 = and i64 %t8386, -8
  %t8388 = inttoptr i64 %t8387 to ptr
  %t8389 = load i64, ptr %t8388
  %t8390 = inttoptr i64 %t8389 to ptr
  %t8391 = musttail call fastcc i64 %t8390(i64 %t8386, i64 2, i64 %a0, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8391
}

define fastcc i64 @"scheme.base:code_1410"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8396 = icmp eq i64 %argc, 2
  br i1 %t8396, label %argok1787, label %arityerr1786
arityerr1786:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1787:
  %t8397 = load i64, ptr @"emit.internal:rd-fail?"
  %t8398 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8397, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8399 = icmp ne i64 %t8398, 1
  br i1 %t8399, label %then1788, label %else1789
then1788:
  %t8400 = and i64 %self, -8
  %t8401 = inttoptr i64 %t8400 to ptr
  %t8402 = getelementptr i64, ptr %t8401, i64 1
  %t8403 = load i64, ptr %t8402
  %t8404 = and i64 %self, -8
  %t8405 = inttoptr i64 %t8404 to ptr
  %t8406 = getelementptr i64, ptr %t8405, i64 2
  %t8407 = load i64, ptr %t8406
  %t8408 = call i64 @rt_intern(ptr @.str.sym.52)
  %t8409 = call i64 @rt_cons(i64 %t8408, i64 %a0)
  %t8410 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8410)
  %t8411 = and i64 %t8410, -8
  %t8412 = inttoptr i64 %t8411 to ptr
  %t8413 = load i64, ptr %t8412
  %t8414 = inttoptr i64 %t8413 to ptr
  %t8415 = musttail call fastcc i64 %t8414(i64 %t8410, i64 3, i64 %t8403, i64 %t8407, i64 %t8409, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8415
else1789:
  %t8416 = and i64 %self, -8
  %t8417 = inttoptr i64 %t8416 to ptr
  %t8418 = getelementptr i64, ptr %t8417, i64 2
  %t8419 = load i64, ptr %t8418
  %t8420 = or i64 %a0, %t8419
  %t8421 = and i64 %t8420, 7
  %t8422 = icmp eq i64 %t8421, 0
  br i1 %t8422, label %fixfast1790, label %fixslow1791
fixfast1790:
  %t8423 = icmp slt i64 %a0, %t8419
  %t8424 = select i1 %t8423, i64 257, i64 1
  br label %fixmerge1792
fixslow1791:
  %t8425 = call i64 @rt_lt(i64 %a0, i64 %t8419)
  br label %fixmerge1792
fixmerge1792:
  %t8426 = phi i64 [ %t8424, %fixfast1790 ], [ %t8425, %fixslow1791 ]
  %t8427 = icmp ne i64 %t8426, 1
  br i1 %t8427, label %then1793, label %else1794
then1793:
  %t8428 = and i64 %self, -8
  %t8429 = inttoptr i64 %t8428 to ptr
  %t8430 = getelementptr i64, ptr %t8429, i64 3
  %t8431 = load i64, ptr %t8430
  %t8432 = load i64, ptr @"emit.internal:rd-state-child"
  %t8433 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t8432, i64 1, i64 %t8431, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8434 = and i64 %self, -8
  %t8435 = inttoptr i64 %t8434 to ptr
  %t8436 = getelementptr i64, ptr %t8435, i64 1
  %t8437 = load i64, ptr %t8436
  %t8438 = and i64 %self, -8
  %t8439 = inttoptr i64 %t8438 to ptr
  %t8440 = getelementptr i64, ptr %t8439, i64 2
  %t8441 = load i64, ptr %t8440
  %t8442 = load i64, ptr @"emit.internal:rd-datum"
  %t8443 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8442, i64 4, i64 %t8437, i64 %t8441, i64 %a0, i64 %t8433, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8444 = load i64, ptr @"emit.internal:rd-finish"
  %t8445 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8444, i64 2, i64 %t8433, i64 %t8443, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8446 = call i64 @rt_cdr(i64 %t8445)
  %t8447 = load i64, ptr @"emit.internal:rd-fail?"
  %t8448 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8447, i64 1, i64 %t8446, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8449 = icmp ne i64 %t8448, 1
  br i1 %t8449, label %then1795, label %else1796
then1795:
  %t8450 = and i64 %self, -8
  %t8451 = inttoptr i64 %t8450 to ptr
  %t8452 = getelementptr i64, ptr %t8451, i64 1
  %t8453 = load i64, ptr %t8452
  %t8454 = and i64 %self, -8
  %t8455 = inttoptr i64 %t8454 to ptr
  %t8456 = getelementptr i64, ptr %t8455, i64 2
  %t8457 = load i64, ptr %t8456
  %t8458 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8458)
  %t8459 = and i64 %t8458, -8
  %t8460 = inttoptr i64 %t8459 to ptr
  %t8461 = load i64, ptr %t8460
  %t8462 = inttoptr i64 %t8461 to ptr
  %t8463 = musttail call fastcc i64 %t8462(i64 %t8458, i64 3, i64 %t8453, i64 %t8457, i64 %t8445, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8463
else1796:
  %t8464 = and i64 %self, -8
  %t8465 = inttoptr i64 %t8464 to ptr
  %t8466 = getelementptr i64, ptr %t8465, i64 1
  %t8467 = load i64, ptr %t8466
  %t8468 = and i64 %self, -8
  %t8469 = inttoptr i64 %t8468 to ptr
  %t8470 = getelementptr i64, ptr %t8469, i64 2
  %t8471 = load i64, ptr %t8470
  %t8472 = call i64 @rt_cdr(i64 %t8445)
  %t8473 = and i64 %self, -8
  %t8474 = inttoptr i64 %t8473 to ptr
  %t8475 = getelementptr i64, ptr %t8474, i64 3
  %t8476 = load i64, ptr %t8475
  %t8477 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8478 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8477, i64 4, i64 %t8467, i64 %t8471, i64 %t8472, i64 %t8476, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8479 = call i64 @rt_car(i64 %t8445)
  %t8480 = call i64 @rt_cons(i64 %t8479, i64 %a1)
  %t8481 = musttail call fastcc i64 @"scheme.base:code_1410"(i64 %self, i64 2, i64 %t8478, i64 %t8480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8481
else1794:
  %t8482 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t8482)
  %t8483 = and i64 %t8482, -8
  %t8484 = inttoptr i64 %t8483 to ptr
  %t8485 = load i64, ptr %t8484
  %t8486 = inttoptr i64 %t8485 to ptr
  %t8487 = musttail call fastcc i64 %t8486(i64 %t8482, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8487
}

define fastcc i64 @"scheme.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8488 = icmp eq i64 %argc, 2
  br i1 %t8488, label %argok1798, label %arityerr1797
arityerr1797:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1798:
  %t8489 = call i64 @rt_string_length(i64 %a0)
  %t8490 = load i64, ptr @"emit.internal:rd-state"
  %t8491 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8490, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8492 = call ptr @rt_alloc_words(i64 5)
  %t8493 = ptrtoint ptr %t8492 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1410" to i64), ptr %t8492
  %t8494 = or i64 %t8493, 4
  %t8495 = getelementptr i64, ptr %t8492, i64 1
  store i64 %a0, ptr %t8495
  %t8496 = getelementptr i64, ptr %t8492, i64 2
  store i64 %t8489, ptr %t8496
  %t8497 = getelementptr i64, ptr %t8492, i64 3
  store i64 %t8491, ptr %t8497
  %t8498 = getelementptr i64, ptr %t8492, i64 4
  store i64 %t8494, ptr %t8498
  %t8499 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8500 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8499, i64 4, i64 %a0, i64 %t8489, i64 0, i64 %t8491, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8501 = musttail call fastcc i64 @"scheme.base:code_1410"(i64 %t8494, i64 2, i64 %t8500, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8501
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8506 = icmp eq i64 %argc, 1
  br i1 %t8506, label %argok1800, label %arityerr1799
arityerr1799:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1800:
  %t8507 = load i64, ptr @"emit.internal:%port-rtd"
  %t8508 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t8507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8509 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t8508)
  ret i64 %t8509
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8514 = icmp eq i64 %argc, 1
  br i1 %t8514, label %argok1802, label %arityerr1801
arityerr1801:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1802:
  %t8515 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8515)
  %t8516 = and i64 %t8515, -8
  %t8517 = inttoptr i64 %t8516 to ptr
  %t8518 = load i64, ptr %t8517
  %t8519 = inttoptr i64 %t8518 to ptr
  %t8520 = call fastcc i64%t8519(i64 %t8515, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8521 = icmp ne i64 %t8520, 1
  br i1 %t8521, label %then1803, label %else1804
then1803:
  %t8522 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t8522
else1804:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8527 = icmp eq i64 %argc, 1
  br i1 %t8527, label %argok1806, label %arityerr1805
arityerr1805:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1806:
  %t8528 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8528)
  %t8529 = and i64 %t8528, -8
  %t8530 = inttoptr i64 %t8529 to ptr
  %t8531 = load i64, ptr %t8530
  %t8532 = inttoptr i64 %t8531 to ptr
  %t8533 = call fastcc i64%t8532(i64 %t8528, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8534 = icmp ne i64 %t8533, 1
  br i1 %t8534, label %then1807, label %else1808
then1807:
  %t8535 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8536 = call i64 @rt_not(i64 %t8535)
  ret i64 %t8536
else1808:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8541 = icmp eq i64 %argc, 1
  br i1 %t8541, label %argok1810, label %arityerr1809
arityerr1809:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1810:
  %t8542 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8542)
  %t8543 = and i64 %t8542, -8
  %t8544 = inttoptr i64 %t8543 to ptr
  %t8545 = load i64, ptr %t8544
  %t8546 = inttoptr i64 %t8545 to ptr
  %t8547 = musttail call fastcc i64 %t8546(i64 %t8542, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8547
}

define fastcc i64 @"scheme.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8552 = icmp eq i64 %argc, 1
  br i1 %t8552, label %argok1812, label %arityerr1811
arityerr1811:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1812:
  %t8553 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t8553
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8558 = icmp eq i64 %argc, 1
  br i1 %t8558, label %argok1814, label %arityerr1813
arityerr1813:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1814:
  %t8559 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8559)
  %t8560 = and i64 %t8559, -8
  %t8561 = inttoptr i64 %t8560 to ptr
  %t8562 = load i64, ptr %t8561
  %t8563 = inttoptr i64 %t8562 to ptr
  %t8564 = call fastcc i64%t8563(i64 %t8559, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8565 = icmp ne i64 %t8564, 1
  br i1 %t8565, label %then1815, label %else1816
then1815:
  %t8566 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8567 = call i64 @rt_not(i64 %t8566)
  ret i64 %t8567
else1816:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8572 = icmp eq i64 %argc, 1
  br i1 %t8572, label %argok1818, label %arityerr1817
arityerr1817:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1818:
  %t8573 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8573)
  %t8574 = and i64 %t8573, -8
  %t8575 = inttoptr i64 %t8574 to ptr
  %t8576 = load i64, ptr %t8575
  %t8577 = inttoptr i64 %t8576 to ptr
  %t8578 = call fastcc i64%t8577(i64 %t8573, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8579 = icmp ne i64 %t8578, 1
  br i1 %t8579, label %then1819, label %else1820
then1819:
  %t8580 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8581 = call i64 @rt_not(i64 %t8580)
  ret i64 %t8581
else1820:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8586 = icmp eq i64 %argc, 2
  br i1 %t8586, label %argok1822, label %arityerr1821
arityerr1821:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1822:
  %t8587 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8587)
  %t8588 = and i64 %t8587, -8
  %t8589 = inttoptr i64 %t8588 to ptr
  %t8590 = load i64, ptr %t8589
  %t8591 = inttoptr i64 %t8590 to ptr
  %t8592 = call fastcc i64%t8591(i64 %t8587, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8593 = call i64 @rt_not(i64 %t8592)
  %t8594 = icmp ne i64 %t8593, 1
  br i1 %t8594, label %then1823, label %else1824
then1823:
  %t8595 = call i64 @rt_make_string(ptr @.str.lit.85, i64 17)
  %t8596 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8596)
  %t8597 = and i64 %t8596, -8
  %t8598 = inttoptr i64 %t8597 to ptr
  %t8599 = load i64, ptr %t8598
  %t8600 = inttoptr i64 %t8599 to ptr
  %t8601 = musttail call fastcc i64 %t8600(i64 %t8596, i64 3, i64 %a1, i64 %t8595, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8601
else1824:
  %t8602 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8603 = icmp ne i64 %t8602, 1
  br i1 %t8603, label %then1825, label %else1826
then1825:
  %t8604 = call i64 @rt_make_string(ptr @.str.lit.86, i64 14)
  %t8605 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8605)
  %t8606 = and i64 %t8605, -8
  %t8607 = inttoptr i64 %t8606 to ptr
  %t8608 = load i64, ptr %t8607
  %t8609 = inttoptr i64 %t8608 to ptr
  %t8610 = musttail call fastcc i64 %t8609(i64 %t8605, i64 3, i64 %a1, i64 %t8604, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8610
else1826:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8615 = icmp eq i64 %argc, 2
  br i1 %t8615, label %argok1828, label %arityerr1827
arityerr1827:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1828:
  %t8616 = call i64 @rt_null_p(i64 %a0)
  %t8617 = icmp ne i64 %t8616, 1
  br i1 %t8617, label %then1829, label %else1830
then1829:
  %t8618 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8618)
  %t8619 = and i64 %t8618, -8
  %t8620 = inttoptr i64 %t8619 to ptr
  %t8621 = load i64, ptr %t8620
  %t8622 = inttoptr i64 %t8621 to ptr
  %t8623 = call fastcc i64%t8622(i64 %t8618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8624 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8624)
  %t8625 = and i64 %t8624, -8
  %t8626 = inttoptr i64 %t8625 to ptr
  %t8627 = load i64, ptr %t8626
  %t8628 = inttoptr i64 %t8627 to ptr
  %t8629 = musttail call fastcc i64 %t8628(i64 %t8624, i64 2, i64 %t8623, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8629
else1830:
  %t8630 = call i64 @rt_cdr(i64 %a0)
  %t8631 = call i64 @rt_null_p(i64 %t8630)
  %t8632 = icmp ne i64 %t8631, 1
  br i1 %t8632, label %then1831, label %else1832
then1831:
  %t8633 = call i64 @rt_car(i64 %a0)
  %t8634 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8634)
  %t8635 = and i64 %t8634, -8
  %t8636 = inttoptr i64 %t8635 to ptr
  %t8637 = load i64, ptr %t8636
  %t8638 = inttoptr i64 %t8637 to ptr
  %t8639 = musttail call fastcc i64 %t8638(i64 %t8634, i64 2, i64 %t8633, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8639
else1832:
  %t8640 = call i64 @rt_make_string(ptr @.str.lit.87, i64 18)
  %t8641 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8641)
  %t8642 = and i64 %t8641, -8
  %t8643 = inttoptr i64 %t8642 to ptr
  %t8644 = load i64, ptr %t8643
  %t8645 = inttoptr i64 %t8644 to ptr
  %t8646 = musttail call fastcc i64 %t8645(i64 %t8641, i64 3, i64 %a1, i64 %t8640, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8646
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8651 = icmp eq i64 %argc, 2
  br i1 %t8651, label %argok1834, label %arityerr1833
arityerr1833:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1834:
  %t8652 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8652)
  %t8653 = and i64 %t8652, -8
  %t8654 = inttoptr i64 %t8653 to ptr
  %t8655 = load i64, ptr %t8654
  %t8656 = inttoptr i64 %t8655 to ptr
  %t8657 = call fastcc i64%t8656(i64 %t8652, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8658 = call i64 @rt_not(i64 %t8657)
  %t8659 = icmp ne i64 %t8658, 1
  br i1 %t8659, label %then1835, label %else1836
then1835:
  %t8660 = call i64 @rt_make_string(ptr @.str.lit.88, i64 18)
  %t8661 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8661)
  %t8662 = and i64 %t8661, -8
  %t8663 = inttoptr i64 %t8662 to ptr
  %t8664 = load i64, ptr %t8663
  %t8665 = inttoptr i64 %t8664 to ptr
  %t8666 = musttail call fastcc i64 %t8665(i64 %t8661, i64 3, i64 %a1, i64 %t8660, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8666
else1836:
  %t8667 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8668 = icmp ne i64 %t8667, 1
  br i1 %t8668, label %then1837, label %else1838
then1837:
  %t8669 = call i64 @rt_make_string(ptr @.str.lit.89, i64 14)
  %t8670 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8670)
  %t8671 = and i64 %t8670, -8
  %t8672 = inttoptr i64 %t8671 to ptr
  %t8673 = load i64, ptr %t8672
  %t8674 = inttoptr i64 %t8673 to ptr
  %t8675 = musttail call fastcc i64 %t8674(i64 %t8670, i64 3, i64 %a1, i64 %t8669, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8675
else1838:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8680 = icmp eq i64 %argc, 1
  br i1 %t8680, label %argok1840, label %arityerr1839
arityerr1839:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1840:
  %t8681 = load i64, ptr @"emit.internal:%make-port"
  %t8682 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8681, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8682
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8687 = icmp eq i64 %argc, 1
  br i1 %t8687, label %argok1842, label %arityerr1841
arityerr1841:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1842:
  %t8688 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8689 = load i64, ptr @"emit.internal:%port-buf"
  %t8690 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8689, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8691 = call i64 @rt_string_length(i64 %t8690)
  %t8692 = or i64 %t8691, %t8688
  %t8693 = and i64 %t8692, 7
  %t8694 = icmp eq i64 %t8693, 0
  br i1 %t8694, label %fixfast1843, label %fixslow1844
fixfast1843:
  %t8695 = icmp slt i64 %t8691, %t8688
  %t8696 = select i1 %t8695, i64 257, i64 1
  br label %fixmerge1845
fixslow1844:
  %t8697 = call i64 @rt_lt(i64 %t8691, i64 %t8688)
  br label %fixmerge1845
fixmerge1845:
  %t8698 = phi i64 [ %t8696, %fixfast1843 ], [ %t8697, %fixslow1844 ]
  %t8699 = icmp ne i64 %t8698, 1
  br i1 %t8699, label %then1846, label %else1847
then1846:
  ret i64 257
else1847:
  %t8700 = or i64 %t8688, %t8691
  %t8701 = and i64 %t8700, 7
  %t8702 = icmp eq i64 %t8701, 0
  br i1 %t8702, label %fixfast1848, label %fixslow1849
fixfast1848:
  %t8703 = icmp eq i64 %t8688, %t8691
  %t8704 = select i1 %t8703, i64 257, i64 1
  br label %fixmerge1850
fixslow1849:
  %t8705 = call i64 @rt_num_eq(i64 %t8688, i64 %t8691)
  br label %fixmerge1850
fixmerge1850:
  %t8706 = phi i64 [ %t8704, %fixfast1848 ], [ %t8705, %fixslow1849 ]
  ret i64 %t8706
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8711 = icmp sge i64 %argc, 0
  br i1 %t8711, label %argok1852, label %arityerr1851
arityerr1851:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1852:
  %t8712 = call ptr @rt_alloc_words(i64 8)
  %t8713 = getelementptr i64, ptr %t8712, i64 0
  store i64 %a0, ptr %t8713
  %t8714 = getelementptr i64, ptr %t8712, i64 1
  store i64 %a1, ptr %t8714
  %t8715 = getelementptr i64, ptr %t8712, i64 2
  store i64 %a2, ptr %t8715
  %t8716 = getelementptr i64, ptr %t8712, i64 3
  store i64 %a3, ptr %t8716
  %t8717 = getelementptr i64, ptr %t8712, i64 4
  store i64 %a4, ptr %t8717
  %t8718 = getelementptr i64, ptr %t8712, i64 5
  store i64 %a5, ptr %t8718
  %t8719 = getelementptr i64, ptr %t8712, i64 6
  store i64 %a6, ptr %t8719
  %t8720 = getelementptr i64, ptr %t8712, i64 7
  store i64 %a7, ptr %t8720
  %t8721 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8712, ptr %overflow)
  %t8722 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8723 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8723)
  %t8724 = and i64 %t8723, -8
  %t8725 = inttoptr i64 %t8724 to ptr
  %t8726 = load i64, ptr %t8725
  %t8727 = inttoptr i64 %t8726 to ptr
  %t8728 = call fastcc i64%t8727(i64 %t8723, i64 2, i64 %t8721, i64 %t8722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8729 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8729)
  %t8730 = and i64 %t8729, -8
  %t8731 = inttoptr i64 %t8730 to ptr
  %t8732 = load i64, ptr %t8731
  %t8733 = inttoptr i64 %t8732 to ptr
  %t8734 = call fastcc i64%t8733(i64 %t8729, i64 1, i64 %t8728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8735 = icmp ne i64 %t8734, 1
  br i1 %t8735, label %then1853, label %else1854
then1853:
  %t8736 = call i64 @rt_eof_object()
  ret i64 %t8736
else1854:
  %t8737 = call i64 @rt_record_ref(i64 %t8728, i64 24)
  %t8738 = or i64 %t8737, 8
  %t8739 = and i64 %t8738, 7
  %t8740 = icmp eq i64 %t8739, 0
  br i1 %t8740, label %fixfast1855, label %fixslow1856
fixfast1855:
  %t8741 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8737, i64 8)
  %t8742 = extractvalue {i64, i1} %t8741, 0
  %t8743 = extractvalue {i64, i1} %t8741, 1
  br i1 %t8743, label %fixslow1856, label %fixmerge1857
fixslow1856:
  %t8744 = call i64 @rt_add(i64 %t8737, i64 8)
  br label %fixmerge1857
fixmerge1857:
  %t8745 = phi i64 [ %t8742, %fixfast1855 ], [ %t8744, %fixslow1856 ]
  %t8746 = call i64 @rt_record_set(i64 %t8728, i64 24, i64 %t8745)
  %t8747 = load i64, ptr @"emit.internal:%port-buf"
  %t8748 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8747, i64 1, i64 %t8728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8749 = call i64 @rt_string_ref(i64 %t8748, i64 %t8737)
  ret i64 %t8749
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8750 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8751 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8751)
  %t8752 = and i64 %t8751, -8
  %t8753 = inttoptr i64 %t8752 to ptr
  %t8754 = load i64, ptr %t8753
  %t8755 = inttoptr i64 %t8754 to ptr
  %t8756 = call fastcc i64%t8755(i64 %t8751, i64 2, i64 2, i64 %t8750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8757 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8757)
  %t8758 = and i64 %t8757, -8
  %t8759 = inttoptr i64 %t8758 to ptr
  %t8760 = load i64, ptr %t8759
  %t8761 = inttoptr i64 %t8760 to ptr
  %t8762 = call fastcc i64%t8761(i64 %t8757, i64 1, i64 %t8756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8763 = icmp ne i64 %t8762, 1
  br i1 %t8763, label %then1858, label %else1859
then1858:
  %t8764 = call i64 @rt_eof_object()
  ret i64 %t8764
else1859:
  %t8765 = call i64 @rt_record_ref(i64 %t8756, i64 24)
  %t8766 = or i64 %t8765, 8
  %t8767 = and i64 %t8766, 7
  %t8768 = icmp eq i64 %t8767, 0
  br i1 %t8768, label %fixfast1860, label %fixslow1861
fixfast1860:
  %t8769 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8765, i64 8)
  %t8770 = extractvalue {i64, i1} %t8769, 0
  %t8771 = extractvalue {i64, i1} %t8769, 1
  br i1 %t8771, label %fixslow1861, label %fixmerge1862
fixslow1861:
  %t8772 = call i64 @rt_add(i64 %t8765, i64 8)
  br label %fixmerge1862
fixmerge1862:
  %t8773 = phi i64 [ %t8770, %fixfast1860 ], [ %t8772, %fixslow1861 ]
  %t8774 = call i64 @rt_record_set(i64 %t8756, i64 24, i64 %t8773)
  %t8775 = load i64, ptr @"emit.internal:%port-buf"
  %t8776 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8775, i64 1, i64 %t8756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8777 = call i64 @rt_string_ref(i64 %t8776, i64 %t8765)
  ret i64 %t8777
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8782 = icmp sge i64 %argc, 0
  br i1 %t8782, label %argok1864, label %arityerr1863
arityerr1863:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1864:
  %t8783 = call ptr @rt_alloc_words(i64 8)
  %t8784 = getelementptr i64, ptr %t8783, i64 0
  store i64 %a0, ptr %t8784
  %t8785 = getelementptr i64, ptr %t8783, i64 1
  store i64 %a1, ptr %t8785
  %t8786 = getelementptr i64, ptr %t8783, i64 2
  store i64 %a2, ptr %t8786
  %t8787 = getelementptr i64, ptr %t8783, i64 3
  store i64 %a3, ptr %t8787
  %t8788 = getelementptr i64, ptr %t8783, i64 4
  store i64 %a4, ptr %t8788
  %t8789 = getelementptr i64, ptr %t8783, i64 5
  store i64 %a5, ptr %t8789
  %t8790 = getelementptr i64, ptr %t8783, i64 6
  store i64 %a6, ptr %t8790
  %t8791 = getelementptr i64, ptr %t8783, i64 7
  store i64 %a7, ptr %t8791
  %t8792 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8783, ptr %overflow)
  %t8793 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8794 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8794)
  %t8795 = and i64 %t8794, -8
  %t8796 = inttoptr i64 %t8795 to ptr
  %t8797 = load i64, ptr %t8796
  %t8798 = inttoptr i64 %t8797 to ptr
  %t8799 = call fastcc i64%t8798(i64 %t8794, i64 2, i64 %t8792, i64 %t8793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8800 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8800)
  %t8801 = and i64 %t8800, -8
  %t8802 = inttoptr i64 %t8801 to ptr
  %t8803 = load i64, ptr %t8802
  %t8804 = inttoptr i64 %t8803 to ptr
  %t8805 = call fastcc i64%t8804(i64 %t8800, i64 1, i64 %t8799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8806 = icmp ne i64 %t8805, 1
  br i1 %t8806, label %then1865, label %else1866
then1865:
  %t8807 = call i64 @rt_eof_object()
  ret i64 %t8807
else1866:
  %t8808 = load i64, ptr @"emit.internal:%port-buf"
  %t8809 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8808, i64 1, i64 %t8799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8810 = call i64 @rt_record_ref(i64 %t8799, i64 24)
  %t8811 = call i64 @rt_string_ref(i64 %t8809, i64 %t8810)
  ret i64 %t8811
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8812 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8813 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8813)
  %t8814 = and i64 %t8813, -8
  %t8815 = inttoptr i64 %t8814 to ptr
  %t8816 = load i64, ptr %t8815
  %t8817 = inttoptr i64 %t8816 to ptr
  %t8818 = call fastcc i64%t8817(i64 %t8813, i64 2, i64 2, i64 %t8812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8819 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8819)
  %t8820 = and i64 %t8819, -8
  %t8821 = inttoptr i64 %t8820 to ptr
  %t8822 = load i64, ptr %t8821
  %t8823 = inttoptr i64 %t8822 to ptr
  %t8824 = call fastcc i64%t8823(i64 %t8819, i64 1, i64 %t8818, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8825 = icmp ne i64 %t8824, 1
  br i1 %t8825, label %then1867, label %else1868
then1867:
  %t8826 = call i64 @rt_eof_object()
  ret i64 %t8826
else1868:
  %t8827 = load i64, ptr @"emit.internal:%port-buf"
  %t8828 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8827, i64 1, i64 %t8818, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8829 = call i64 @rt_record_ref(i64 %t8818, i64 24)
  %t8830 = call i64 @rt_string_ref(i64 %t8828, i64 %t8829)
  ret i64 %t8830
}

define fastcc i64 @"scheme.base:code_1459"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8835 = icmp eq i64 %argc, 1
  br i1 %t8835, label %argok1870, label %arityerr1869
arityerr1869:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1870:
  %t8836 = and i64 %self, -8
  %t8837 = inttoptr i64 %t8836 to ptr
  %t8838 = getelementptr i64, ptr %t8837, i64 1
  %t8839 = load i64, ptr %t8838
  %t8840 = or i64 %t8839, %a0
  %t8841 = and i64 %t8840, 7
  %t8842 = icmp eq i64 %t8841, 0
  br i1 %t8842, label %fixfast1871, label %fixslow1872
fixfast1871:
  %t8843 = icmp slt i64 %t8839, %a0
  %t8844 = select i1 %t8843, i64 257, i64 1
  br label %fixmerge1873
fixslow1872:
  %t8845 = call i64 @rt_lt(i64 %t8839, i64 %a0)
  br label %fixmerge1873
fixmerge1873:
  %t8846 = phi i64 [ %t8844, %fixfast1871 ], [ %t8845, %fixslow1872 ]
  %t8847 = icmp ne i64 %t8846, 1
  br i1 %t8847, label %then1874, label %else1875
then1874:
  br label %merge1876
else1875:
  %t8848 = or i64 %a0, %t8839
  %t8849 = and i64 %t8848, 7
  %t8850 = icmp eq i64 %t8849, 0
  br i1 %t8850, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t8851 = icmp eq i64 %a0, %t8839
  %t8852 = select i1 %t8851, i64 257, i64 1
  br label %fixmerge1879
fixslow1878:
  %t8853 = call i64 @rt_num_eq(i64 %a0, i64 %t8839)
  br label %fixmerge1879
fixmerge1879:
  %t8854 = phi i64 [ %t8852, %fixfast1877 ], [ %t8853, %fixslow1878 ]
  br label %merge1876
merge1876:
  %t8855 = phi i64 [ 257, %then1874 ], [ %t8854, %fixmerge1879 ]
  %t8856 = icmp ne i64 %t8855, 1
  br i1 %t8856, label %then1880, label %else1881
then1880:
  %t8857 = and i64 %self, -8
  %t8858 = inttoptr i64 %t8857 to ptr
  %t8859 = getelementptr i64, ptr %t8858, i64 2
  %t8860 = load i64, ptr %t8859
  %t8861 = call i64 @rt_record_ref(i64 %t8860, i64 24)
  %t8862 = and i64 %self, -8
  %t8863 = inttoptr i64 %t8862 to ptr
  %t8864 = getelementptr i64, ptr %t8863, i64 2
  %t8865 = load i64, ptr %t8864
  %t8866 = and i64 %self, -8
  %t8867 = inttoptr i64 %t8866 to ptr
  %t8868 = getelementptr i64, ptr %t8867, i64 1
  %t8869 = load i64, ptr %t8868
  %t8870 = call i64 @rt_record_set(i64 %t8865, i64 24, i64 %t8869)
  %t8871 = and i64 %self, -8
  %t8872 = inttoptr i64 %t8871 to ptr
  %t8873 = getelementptr i64, ptr %t8872, i64 3
  %t8874 = load i64, ptr %t8873
  %t8875 = and i64 %self, -8
  %t8876 = inttoptr i64 %t8875 to ptr
  %t8877 = getelementptr i64, ptr %t8876, i64 1
  %t8878 = load i64, ptr %t8877
  %t8879 = call i64 @rt_substring(i64 %t8874, i64 %t8861, i64 %t8878)
  ret i64 %t8879
else1881:
  %t8880 = and i64 %self, -8
  %t8881 = inttoptr i64 %t8880 to ptr
  %t8882 = getelementptr i64, ptr %t8881, i64 3
  %t8883 = load i64, ptr %t8882
  %t8884 = call i64 @rt_string_ref(i64 %t8883, i64 %a0)
  %t8885 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8885)
  %t8886 = and i64 %t8885, -8
  %t8887 = inttoptr i64 %t8886 to ptr
  %t8888 = load i64, ptr %t8887
  %t8889 = inttoptr i64 %t8888 to ptr
  %t8890 = call fastcc i64%t8889(i64 %t8885, i64 2, i64 %t8884, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8891 = icmp ne i64 %t8890, 1
  br i1 %t8891, label %then1882, label %else1883
then1882:
  %t8892 = and i64 %self, -8
  %t8893 = inttoptr i64 %t8892 to ptr
  %t8894 = getelementptr i64, ptr %t8893, i64 2
  %t8895 = load i64, ptr %t8894
  %t8896 = call i64 @rt_record_ref(i64 %t8895, i64 24)
  %t8897 = and i64 %self, -8
  %t8898 = inttoptr i64 %t8897 to ptr
  %t8899 = getelementptr i64, ptr %t8898, i64 2
  %t8900 = load i64, ptr %t8899
  %t8901 = or i64 %a0, 8
  %t8902 = and i64 %t8901, 7
  %t8903 = icmp eq i64 %t8902, 0
  br i1 %t8903, label %fixfast1884, label %fixslow1885
fixfast1884:
  %t8904 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8905 = extractvalue {i64, i1} %t8904, 0
  %t8906 = extractvalue {i64, i1} %t8904, 1
  br i1 %t8906, label %fixslow1885, label %fixmerge1886
fixslow1885:
  %t8907 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1886
fixmerge1886:
  %t8908 = phi i64 [ %t8905, %fixfast1884 ], [ %t8907, %fixslow1885 ]
  %t8909 = call i64 @rt_record_set(i64 %t8900, i64 24, i64 %t8908)
  %t8910 = and i64 %self, -8
  %t8911 = inttoptr i64 %t8910 to ptr
  %t8912 = getelementptr i64, ptr %t8911, i64 3
  %t8913 = load i64, ptr %t8912
  %t8914 = call i64 @rt_substring(i64 %t8913, i64 %t8896, i64 %a0)
  ret i64 %t8914
else1883:
  %t8915 = or i64 %a0, 8
  %t8916 = and i64 %t8915, 7
  %t8917 = icmp eq i64 %t8916, 0
  br i1 %t8917, label %fixfast1887, label %fixslow1888
fixfast1887:
  %t8918 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8919 = extractvalue {i64, i1} %t8918, 0
  %t8920 = extractvalue {i64, i1} %t8918, 1
  br i1 %t8920, label %fixslow1888, label %fixmerge1889
fixslow1888:
  %t8921 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1889
fixmerge1889:
  %t8922 = phi i64 [ %t8919, %fixfast1887 ], [ %t8921, %fixslow1888 ]
  %t8923 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %self, i64 1, i64 %t8922, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8923
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8924 = icmp sge i64 %argc, 0
  br i1 %t8924, label %argok1891, label %arityerr1890
arityerr1890:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1891:
  %t8925 = call ptr @rt_alloc_words(i64 8)
  %t8926 = getelementptr i64, ptr %t8925, i64 0
  store i64 %a0, ptr %t8926
  %t8927 = getelementptr i64, ptr %t8925, i64 1
  store i64 %a1, ptr %t8927
  %t8928 = getelementptr i64, ptr %t8925, i64 2
  store i64 %a2, ptr %t8928
  %t8929 = getelementptr i64, ptr %t8925, i64 3
  store i64 %a3, ptr %t8929
  %t8930 = getelementptr i64, ptr %t8925, i64 4
  store i64 %a4, ptr %t8930
  %t8931 = getelementptr i64, ptr %t8925, i64 5
  store i64 %a5, ptr %t8931
  %t8932 = getelementptr i64, ptr %t8925, i64 6
  store i64 %a6, ptr %t8932
  %t8933 = getelementptr i64, ptr %t8925, i64 7
  store i64 %a7, ptr %t8933
  %t8934 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8925, ptr %overflow)
  %t8935 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8936 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8936)
  %t8937 = and i64 %t8936, -8
  %t8938 = inttoptr i64 %t8937 to ptr
  %t8939 = load i64, ptr %t8938
  %t8940 = inttoptr i64 %t8939 to ptr
  %t8941 = call fastcc i64%t8940(i64 %t8936, i64 2, i64 %t8934, i64 %t8935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8942 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8942)
  %t8943 = and i64 %t8942, -8
  %t8944 = inttoptr i64 %t8943 to ptr
  %t8945 = load i64, ptr %t8944
  %t8946 = inttoptr i64 %t8945 to ptr
  %t8947 = call fastcc i64%t8946(i64 %t8942, i64 1, i64 %t8941, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8948 = icmp ne i64 %t8947, 1
  br i1 %t8948, label %then1892, label %else1893
then1892:
  %t8949 = call i64 @rt_eof_object()
  ret i64 %t8949
else1893:
  %t8950 = load i64, ptr @"emit.internal:%port-buf"
  %t8951 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8950, i64 1, i64 %t8941, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8952 = call i64 @rt_string_length(i64 %t8951)
  %t8953 = call ptr @rt_alloc_words(i64 5)
  %t8954 = ptrtoint ptr %t8953 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1459" to i64), ptr %t8953
  %t8955 = or i64 %t8954, 4
  %t8956 = getelementptr i64, ptr %t8953, i64 1
  store i64 %t8952, ptr %t8956
  %t8957 = getelementptr i64, ptr %t8953, i64 2
  store i64 %t8941, ptr %t8957
  %t8958 = getelementptr i64, ptr %t8953, i64 3
  store i64 %t8951, ptr %t8958
  %t8959 = getelementptr i64, ptr %t8953, i64 4
  store i64 %t8955, ptr %t8959
  %t8960 = call i64 @rt_record_ref(i64 %t8941, i64 24)
  %t8961 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %t8955, i64 1, i64 %t8960, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8961
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8962 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8963 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8963)
  %t8964 = and i64 %t8963, -8
  %t8965 = inttoptr i64 %t8964 to ptr
  %t8966 = load i64, ptr %t8965
  %t8967 = inttoptr i64 %t8966 to ptr
  %t8968 = call fastcc i64%t8967(i64 %t8963, i64 2, i64 2, i64 %t8962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8969 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8969)
  %t8970 = and i64 %t8969, -8
  %t8971 = inttoptr i64 %t8970 to ptr
  %t8972 = load i64, ptr %t8971
  %t8973 = inttoptr i64 %t8972 to ptr
  %t8974 = call fastcc i64%t8973(i64 %t8969, i64 1, i64 %t8968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8975 = icmp ne i64 %t8974, 1
  br i1 %t8975, label %then1894, label %else1895
then1894:
  %t8976 = call i64 @rt_eof_object()
  ret i64 %t8976
else1895:
  %t8977 = load i64, ptr @"emit.internal:%port-buf"
  %t8978 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8977, i64 1, i64 %t8968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8979 = call i64 @rt_string_length(i64 %t8978)
  %t8980 = call ptr @rt_alloc_words(i64 5)
  %t8981 = ptrtoint ptr %t8980 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1459" to i64), ptr %t8980
  %t8982 = or i64 %t8981, 4
  %t8983 = getelementptr i64, ptr %t8980, i64 1
  store i64 %t8979, ptr %t8983
  %t8984 = getelementptr i64, ptr %t8980, i64 2
  store i64 %t8968, ptr %t8984
  %t8985 = getelementptr i64, ptr %t8980, i64 3
  store i64 %t8978, ptr %t8985
  %t8986 = getelementptr i64, ptr %t8980, i64 4
  store i64 %t8982, ptr %t8986
  %t8987 = call i64 @rt_record_ref(i64 %t8968, i64 24)
  %t8988 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %t8982, i64 1, i64 %t8987, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8988
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8993 = icmp sge i64 %argc, 1
  br i1 %t8993, label %argok1897, label %arityerr1896
arityerr1896:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1897:
  %t8994 = call ptr @rt_alloc_words(i64 8)
  %t8995 = getelementptr i64, ptr %t8994, i64 0
  store i64 %a0, ptr %t8995
  %t8996 = getelementptr i64, ptr %t8994, i64 1
  store i64 %a1, ptr %t8996
  %t8997 = getelementptr i64, ptr %t8994, i64 2
  store i64 %a2, ptr %t8997
  %t8998 = getelementptr i64, ptr %t8994, i64 3
  store i64 %a3, ptr %t8998
  %t8999 = getelementptr i64, ptr %t8994, i64 4
  store i64 %a4, ptr %t8999
  %t9000 = getelementptr i64, ptr %t8994, i64 5
  store i64 %a5, ptr %t9000
  %t9001 = getelementptr i64, ptr %t8994, i64 6
  store i64 %a6, ptr %t9001
  %t9002 = getelementptr i64, ptr %t8994, i64 7
  store i64 %a7, ptr %t9002
  %t9003 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8994, ptr %overflow)
  %t9004 = call i64 @rt_intern(ptr @.str.sym.93)
  %t9005 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t9005)
  %t9006 = and i64 %t9005, -8
  %t9007 = inttoptr i64 %t9006 to ptr
  %t9008 = load i64, ptr %t9007
  %t9009 = inttoptr i64 %t9008 to ptr
  %t9010 = call fastcc i64%t9009(i64 %t9005, i64 2, i64 %t9003, i64 %t9004, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9011 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t9011)
  %t9012 = and i64 %t9011, -8
  %t9013 = inttoptr i64 %t9012 to ptr
  %t9014 = load i64, ptr %t9013
  %t9015 = inttoptr i64 %t9014 to ptr
  %t9016 = call fastcc i64%t9015(i64 %t9011, i64 1, i64 %t9010, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9017 = icmp ne i64 %t9016, 1
  br i1 %t9017, label %then1898, label %else1899
then1898:
  %t9018 = call i64 @rt_eof_object()
  ret i64 %t9018
else1899:
  %t9019 = load i64, ptr @"emit.internal:%port-buf"
  %t9020 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9019, i64 1, i64 %t9010, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9021 = call i64 @rt_string_length(i64 %t9020)
  %t9022 = call i64 @rt_record_ref(i64 %t9010, i64 24)
  %t9023 = or i64 %t9022, %a0
  %t9024 = and i64 %t9023, 7
  %t9025 = icmp eq i64 %t9024, 0
  br i1 %t9025, label %fixfast1900, label %fixslow1901
fixfast1900:
  %t9026 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9022, i64 %a0)
  %t9027 = extractvalue {i64, i1} %t9026, 0
  %t9028 = extractvalue {i64, i1} %t9026, 1
  br i1 %t9028, label %fixslow1901, label %fixmerge1902
fixslow1901:
  %t9029 = call i64 @rt_add(i64 %t9022, i64 %a0)
  br label %fixmerge1902
fixmerge1902:
  %t9030 = phi i64 [ %t9027, %fixfast1900 ], [ %t9029, %fixslow1901 ]
  %t9031 = or i64 %t9021, %t9030
  %t9032 = and i64 %t9031, 7
  %t9033 = icmp eq i64 %t9032, 0
  br i1 %t9033, label %fixfast1903, label %fixslow1904
fixfast1903:
  %t9034 = icmp slt i64 %t9021, %t9030
  %t9035 = select i1 %t9034, i64 257, i64 1
  br label %fixmerge1905
fixslow1904:
  %t9036 = call i64 @rt_lt(i64 %t9021, i64 %t9030)
  br label %fixmerge1905
fixmerge1905:
  %t9037 = phi i64 [ %t9035, %fixfast1903 ], [ %t9036, %fixslow1904 ]
  %t9038 = icmp ne i64 %t9037, 1
  br i1 %t9038, label %then1906, label %else1907
then1906:
  br label %merge1908
else1907:
  %t9039 = or i64 %t9022, %a0
  %t9040 = and i64 %t9039, 7
  %t9041 = icmp eq i64 %t9040, 0
  br i1 %t9041, label %fixfast1909, label %fixslow1910
fixfast1909:
  %t9042 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9022, i64 %a0)
  %t9043 = extractvalue {i64, i1} %t9042, 0
  %t9044 = extractvalue {i64, i1} %t9042, 1
  br i1 %t9044, label %fixslow1910, label %fixmerge1911
fixslow1910:
  %t9045 = call i64 @rt_add(i64 %t9022, i64 %a0)
  br label %fixmerge1911
fixmerge1911:
  %t9046 = phi i64 [ %t9043, %fixfast1909 ], [ %t9045, %fixslow1910 ]
  br label %merge1908
merge1908:
  %t9047 = phi i64 [ %t9021, %then1906 ], [ %t9046, %fixmerge1911 ]
  %t9048 = call i64 @rt_record_set(i64 %t9010, i64 24, i64 %t9047)
  %t9049 = call i64 @rt_substring(i64 %t9020, i64 %t9022, i64 %t9047)
  ret i64 %t9049
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9050 = call i64 @rt_intern(ptr @.str.sym.93)
  %t9051 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t9051)
  %t9052 = and i64 %t9051, -8
  %t9053 = inttoptr i64 %t9052 to ptr
  %t9054 = load i64, ptr %t9053
  %t9055 = inttoptr i64 %t9054 to ptr
  %t9056 = call fastcc i64%t9055(i64 %t9051, i64 2, i64 2, i64 %t9050, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9057 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t9057)
  %t9058 = and i64 %t9057, -8
  %t9059 = inttoptr i64 %t9058 to ptr
  %t9060 = load i64, ptr %t9059
  %t9061 = inttoptr i64 %t9060 to ptr
  %t9062 = call fastcc i64%t9061(i64 %t9057, i64 1, i64 %t9056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9063 = icmp ne i64 %t9062, 1
  br i1 %t9063, label %then1912, label %else1913
then1912:
  %t9064 = call i64 @rt_eof_object()
  ret i64 %t9064
else1913:
  %t9065 = load i64, ptr @"emit.internal:%port-buf"
  %t9066 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9065, i64 1, i64 %t9056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9067 = call i64 @rt_string_length(i64 %t9066)
  %t9068 = call i64 @rt_record_ref(i64 %t9056, i64 24)
  %t9069 = or i64 %t9068, %a0
  %t9070 = and i64 %t9069, 7
  %t9071 = icmp eq i64 %t9070, 0
  br i1 %t9071, label %fixfast1914, label %fixslow1915
fixfast1914:
  %t9072 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9068, i64 %a0)
  %t9073 = extractvalue {i64, i1} %t9072, 0
  %t9074 = extractvalue {i64, i1} %t9072, 1
  br i1 %t9074, label %fixslow1915, label %fixmerge1916
fixslow1915:
  %t9075 = call i64 @rt_add(i64 %t9068, i64 %a0)
  br label %fixmerge1916
fixmerge1916:
  %t9076 = phi i64 [ %t9073, %fixfast1914 ], [ %t9075, %fixslow1915 ]
  %t9077 = or i64 %t9067, %t9076
  %t9078 = and i64 %t9077, 7
  %t9079 = icmp eq i64 %t9078, 0
  br i1 %t9079, label %fixfast1917, label %fixslow1918
fixfast1917:
  %t9080 = icmp slt i64 %t9067, %t9076
  %t9081 = select i1 %t9080, i64 257, i64 1
  br label %fixmerge1919
fixslow1918:
  %t9082 = call i64 @rt_lt(i64 %t9067, i64 %t9076)
  br label %fixmerge1919
fixmerge1919:
  %t9083 = phi i64 [ %t9081, %fixfast1917 ], [ %t9082, %fixslow1918 ]
  %t9084 = icmp ne i64 %t9083, 1
  br i1 %t9084, label %then1920, label %else1921
then1920:
  br label %merge1922
else1921:
  %t9085 = or i64 %t9068, %a0
  %t9086 = and i64 %t9085, 7
  %t9087 = icmp eq i64 %t9086, 0
  br i1 %t9087, label %fixfast1923, label %fixslow1924
fixfast1923:
  %t9088 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9068, i64 %a0)
  %t9089 = extractvalue {i64, i1} %t9088, 0
  %t9090 = extractvalue {i64, i1} %t9088, 1
  br i1 %t9090, label %fixslow1924, label %fixmerge1925
fixslow1924:
  %t9091 = call i64 @rt_add(i64 %t9068, i64 %a0)
  br label %fixmerge1925
fixmerge1925:
  %t9092 = phi i64 [ %t9089, %fixfast1923 ], [ %t9091, %fixslow1924 ]
  br label %merge1922
merge1922:
  %t9093 = phi i64 [ %t9067, %then1920 ], [ %t9092, %fixmerge1925 ]
  %t9094 = call i64 @rt_record_set(i64 %t9056, i64 24, i64 %t9093)
  %t9095 = call i64 @rt_substring(i64 %t9066, i64 %t9068, i64 %t9093)
  ret i64 %t9095
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9100 = icmp eq i64 %argc, 0
  br i1 %t9100, label %argok1927, label %arityerr1926
arityerr1926:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1927:
  %t9101 = call i64 @rt_port_open_output_string()
  %t9102 = icmp ne i64 %t9101, 1
  br i1 %t9102, label %then1928, label %else1929
then1928:
  %t9103 = load i64, ptr @"emit.internal:%make-port"
  %t9104 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9103, i64 6, i64 %t9101, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t9104
else1929:
  %t9105 = call i64 @rt_intern(ptr @.str.sym.94)
  %t9106 = call i64 @rt_make_string(ptr @.str.lit.95, i64 33)
  %t9107 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9107)
  %t9108 = and i64 %t9107, -8
  %t9109 = inttoptr i64 %t9108 to ptr
  %t9110 = load i64, ptr %t9109
  %t9111 = inttoptr i64 %t9110 to ptr
  %t9112 = musttail call fastcc i64 %t9111(i64 %t9107, i64 2, i64 %t9105, i64 %t9106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9112
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9117 = icmp eq i64 %argc, 1
  br i1 %t9117, label %argok1931, label %arityerr1930
arityerr1930:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1931:
  %t9118 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9118)
  %t9119 = and i64 %t9118, -8
  %t9120 = inttoptr i64 %t9119 to ptr
  %t9121 = load i64, ptr %t9120
  %t9122 = inttoptr i64 %t9121 to ptr
  %t9123 = call fastcc i64%t9122(i64 %t9118, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9124 = call i64 @rt_not(i64 %t9123)
  %t9125 = icmp ne i64 %t9124, 1
  br i1 %t9125, label %then1932, label %else1933
then1932:
  %t9126 = call i64 @rt_intern(ptr @.str.sym.96)
  %t9127 = call i64 @rt_make_string(ptr @.str.lit.97, i64 18)
  %t9128 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9128)
  %t9129 = and i64 %t9128, -8
  %t9130 = inttoptr i64 %t9129 to ptr
  %t9131 = load i64, ptr %t9130
  %t9132 = inttoptr i64 %t9131 to ptr
  %t9133 = musttail call fastcc i64 %t9132(i64 %t9128, i64 3, i64 %t9126, i64 %t9127, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9133
else1933:
  %t9134 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9135 = call i64 @rt_not(i64 %t9134)
  %t9136 = icmp ne i64 %t9135, 1
  br i1 %t9136, label %then1934, label %else1935
then1934:
  %t9137 = call i64 @rt_intern(ptr @.str.sym.96)
  %t9138 = call i64 @rt_make_string(ptr @.str.lit.98, i64 17)
  %t9139 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9139)
  %t9140 = and i64 %t9139, -8
  %t9141 = inttoptr i64 %t9140 to ptr
  %t9142 = load i64, ptr %t9141
  %t9143 = inttoptr i64 %t9142 to ptr
  %t9144 = musttail call fastcc i64 %t9143(i64 %t9139, i64 3, i64 %t9137, i64 %t9138, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9144
else1935:
  %t9145 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9146 = call i64 @rt_port_get_output_string(i64 %t9145)
  ret i64 %t9146
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9151 = icmp eq i64 %argc, 1
  br i1 %t9151, label %argok1937, label %arityerr1936
arityerr1936:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1937:
  %t9152 = call i64 @rt_intern(ptr @.str.sym.99)
  %t9153 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9153)
  %t9154 = and i64 %t9153, -8
  %t9155 = inttoptr i64 %t9154 to ptr
  %t9156 = load i64, ptr %t9155
  %t9157 = inttoptr i64 %t9156 to ptr
  %t9158 = call fastcc i64%t9157(i64 %t9153, i64 2, i64 %a0, i64 %t9152, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9159 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9160 = call i64 @rt_port_flush(i64 %t9159)
  ret i64 %t9160
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9165 = icmp eq i64 %argc, 1
  br i1 %t9165, label %argok1939, label %arityerr1938
arityerr1938:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1939:
  %t9166 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t9166)
  %t9167 = and i64 %t9166, -8
  %t9168 = inttoptr i64 %t9167 to ptr
  %t9169 = load i64, ptr %t9168
  %t9170 = inttoptr i64 %t9169 to ptr
  %t9171 = call fastcc i64%t9170(i64 %t9166, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9172 = call i64 @rt_not(i64 %t9171)
  %t9173 = icmp ne i64 %t9172, 1
  br i1 %t9173, label %then1940, label %else1941
then1940:
  %t9174 = call i64 @rt_intern(ptr @.str.sym.100)
  %t9175 = call i64 @rt_make_string(ptr @.str.lit.101, i64 10)
  %t9176 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9176)
  %t9177 = and i64 %t9176, -8
  %t9178 = inttoptr i64 %t9177 to ptr
  %t9179 = load i64, ptr %t9178
  %t9180 = inttoptr i64 %t9179 to ptr
  %t9181 = musttail call fastcc i64 %t9180(i64 %t9176, i64 3, i64 %t9174, i64 %t9175, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9181
else1941:
  %t9182 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9183 = icmp ne i64 %t9182, 1
  br i1 %t9183, label %then1942, label %else1943
then1942:
  %t9184 = icmp ne i64 1, 1
  br i1 %t9184, label %then1944, label %else1945
then1944:
  ret i64 1
else1945:
  ret i64 17
else1943:
  %t9185 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t9186 = call i64 @rt_not(i64 %t9185)
  %t9187 = icmp ne i64 %t9186, 1
  br i1 %t9187, label %then1946, label %else1947
then1946:
  %t9188 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9189 = call i64 @rt_port_close(i64 %t9188)
  br label %merge1948
else1947:
  br label %merge1948
merge1948:
  %t9190 = phi i64 [ %t9189, %then1946 ], [ 17, %else1947 ]
  %t9191 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t9192 = icmp ne i64 1, 1
  br i1 %t9192, label %then1949, label %else1950
then1949:
  ret i64 1
else1950:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9197 = icmp eq i64 %argc, 1
  br i1 %t9197, label %argok1952, label %arityerr1951
arityerr1951:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1952:
  %t9198 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9198)
  %t9199 = and i64 %t9198, -8
  %t9200 = inttoptr i64 %t9199 to ptr
  %t9201 = load i64, ptr %t9200
  %t9202 = inttoptr i64 %t9201 to ptr
  %t9203 = call fastcc i64%t9202(i64 %t9198, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9204 = icmp ne i64 %t9203, 1
  br i1 %t9204, label %then1953, label %else1954
then1953:
  %t9205 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9205)
  %t9206 = and i64 %t9205, -8
  %t9207 = inttoptr i64 %t9206 to ptr
  %t9208 = load i64, ptr %t9207
  %t9209 = inttoptr i64 %t9208 to ptr
  %t9210 = musttail call fastcc i64 %t9209(i64 %t9205, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9210
else1954:
  %t9211 = call i64 @rt_intern(ptr @.str.sym.102)
  %t9212 = call i64 @rt_make_string(ptr @.str.lit.103, i64 17)
  %t9213 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9213)
  %t9214 = and i64 %t9213, -8
  %t9215 = inttoptr i64 %t9214 to ptr
  %t9216 = load i64, ptr %t9215
  %t9217 = inttoptr i64 %t9216 to ptr
  %t9218 = musttail call fastcc i64 %t9217(i64 %t9213, i64 3, i64 %t9211, i64 %t9212, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9218
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9223 = icmp eq i64 %argc, 1
  br i1 %t9223, label %argok1956, label %arityerr1955
arityerr1955:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1956:
  %t9224 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9224)
  %t9225 = and i64 %t9224, -8
  %t9226 = inttoptr i64 %t9225 to ptr
  %t9227 = load i64, ptr %t9226
  %t9228 = inttoptr i64 %t9227 to ptr
  %t9229 = call fastcc i64%t9228(i64 %t9224, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9230 = icmp ne i64 %t9229, 1
  br i1 %t9230, label %then1957, label %else1958
then1957:
  %t9231 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9231)
  %t9232 = and i64 %t9231, -8
  %t9233 = inttoptr i64 %t9232 to ptr
  %t9234 = load i64, ptr %t9233
  %t9235 = inttoptr i64 %t9234 to ptr
  %t9236 = musttail call fastcc i64 %t9235(i64 %t9231, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9236
else1958:
  %t9237 = call i64 @rt_intern(ptr @.str.sym.104)
  %t9238 = call i64 @rt_make_string(ptr @.str.lit.105, i64 18)
  %t9239 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9239)
  %t9240 = and i64 %t9239, -8
  %t9241 = inttoptr i64 %t9240 to ptr
  %t9242 = load i64, ptr %t9241
  %t9243 = inttoptr i64 %t9242 to ptr
  %t9244 = musttail call fastcc i64 %t9243(i64 %t9239, i64 3, i64 %t9237, i64 %t9238, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9244
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9252 = icmp sge i64 %argc, 0
  br i1 %t9252, label %argok1960, label %arityerr1959
arityerr1959:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1960:
  %t9253 = call ptr @rt_alloc_words(i64 8)
  %t9254 = getelementptr i64, ptr %t9253, i64 0
  store i64 %a0, ptr %t9254
  %t9255 = getelementptr i64, ptr %t9253, i64 1
  store i64 %a1, ptr %t9255
  %t9256 = getelementptr i64, ptr %t9253, i64 2
  store i64 %a2, ptr %t9256
  %t9257 = getelementptr i64, ptr %t9253, i64 3
  store i64 %a3, ptr %t9257
  %t9258 = getelementptr i64, ptr %t9253, i64 4
  store i64 %a4, ptr %t9258
  %t9259 = getelementptr i64, ptr %t9253, i64 5
  store i64 %a5, ptr %t9259
  %t9260 = getelementptr i64, ptr %t9253, i64 6
  store i64 %a6, ptr %t9260
  %t9261 = getelementptr i64, ptr %t9253, i64 7
  store i64 %a7, ptr %t9261
  %t9262 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9253, ptr %overflow)
  %t9263 = call i64 @rt_null_p(i64 %t9262)
  %t9264 = icmp ne i64 %t9263, 1
  br i1 %t9264, label %then1961, label %else1962
then1961:
  %t9265 = load i64, ptr @"scheme.base:%stdout-port"
  %t9266 = call i64 @rt_not(i64 %t9265)
  %t9267 = icmp ne i64 %t9266, 1
  br i1 %t9267, label %then1963, label %else1964
then1963:
  %t9268 = load i64, ptr @"emit.internal:%make-port"
  %t9269 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9268, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9270 = call i64 @rt_root(i64 %t9269)
  store i64 %t9270, ptr @"scheme.base:%stdout-port"
  %t9271 = call i64 @rt_set_current_output(i64 0)
  br label %merge1965
else1964:
  br label %merge1965
merge1965:
  %t9272 = phi i64 [ %t9271, %then1963 ], [ 17, %else1964 ]
  %t9273 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9273
else1962:
  %t9274 = call i64 @rt_car(i64 %t9262)
  %t9275 = call i64 @rt_root(i64 %t9274)
  store i64 %t9275, ptr @"scheme.base:%stdout-port"
  %t9276 = call i64 @rt_record_ref(i64 %t9274, i64 0)
  %t9277 = call i64 @rt_set_current_output(i64 %t9276)
  %t9278 = icmp ne i64 1, 1
  br i1 %t9278, label %then1966, label %else1967
then1966:
  ret i64 1
else1967:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9279 = call i64 @rt_null_p(i64 2)
  %t9280 = icmp ne i64 %t9279, 1
  br i1 %t9280, label %then1968, label %else1969
then1968:
  %t9281 = load i64, ptr @"scheme.base:%stdout-port"
  %t9282 = call i64 @rt_not(i64 %t9281)
  %t9283 = icmp ne i64 %t9282, 1
  br i1 %t9283, label %then1970, label %else1971
then1970:
  %t9284 = load i64, ptr @"emit.internal:%make-port"
  %t9285 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9284, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9286 = call i64 @rt_root(i64 %t9285)
  store i64 %t9286, ptr @"scheme.base:%stdout-port"
  %t9287 = call i64 @rt_set_current_output(i64 0)
  br label %merge1972
else1971:
  br label %merge1972
merge1972:
  %t9288 = phi i64 [ %t9287, %then1970 ], [ 17, %else1971 ]
  %t9289 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9289
else1969:
  %t9290 = call i64 @rt_car(i64 2)
  %t9291 = call i64 @rt_root(i64 %t9290)
  store i64 %t9291, ptr @"scheme.base:%stdout-port"
  %t9292 = call i64 @rt_record_ref(i64 %t9290, i64 0)
  %t9293 = call i64 @rt_set_current_output(i64 %t9292)
  %t9294 = icmp ne i64 1, 1
  br i1 %t9294, label %then1973, label %else1974
then1973:
  ret i64 1
else1974:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9299 = icmp sge i64 %argc, 0
  br i1 %t9299, label %argok1976, label %arityerr1975
arityerr1975:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1976:
  %t9300 = call ptr @rt_alloc_words(i64 8)
  %t9301 = getelementptr i64, ptr %t9300, i64 0
  store i64 %a0, ptr %t9301
  %t9302 = getelementptr i64, ptr %t9300, i64 1
  store i64 %a1, ptr %t9302
  %t9303 = getelementptr i64, ptr %t9300, i64 2
  store i64 %a2, ptr %t9303
  %t9304 = getelementptr i64, ptr %t9300, i64 3
  store i64 %a3, ptr %t9304
  %t9305 = getelementptr i64, ptr %t9300, i64 4
  store i64 %a4, ptr %t9305
  %t9306 = getelementptr i64, ptr %t9300, i64 5
  store i64 %a5, ptr %t9306
  %t9307 = getelementptr i64, ptr %t9300, i64 6
  store i64 %a6, ptr %t9307
  %t9308 = getelementptr i64, ptr %t9300, i64 7
  store i64 %a7, ptr %t9308
  %t9309 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9300, ptr %overflow)
  %t9310 = call i64 @rt_null_p(i64 %t9309)
  %t9311 = icmp ne i64 %t9310, 1
  br i1 %t9311, label %then1977, label %else1978
then1977:
  %t9312 = load i64, ptr @"scheme.base:%stderr-port"
  %t9313 = call i64 @rt_not(i64 %t9312)
  %t9314 = icmp ne i64 %t9313, 1
  br i1 %t9314, label %then1979, label %else1980
then1979:
  %t9315 = load i64, ptr @"emit.internal:%make-port"
  %t9316 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9315, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9317 = call i64 @rt_root(i64 %t9316)
  store i64 %t9317, ptr @"scheme.base:%stderr-port"
  br label %merge1981
else1980:
  br label %merge1981
merge1981:
  %t9318 = phi i64 [ 17, %then1979 ], [ 17, %else1980 ]
  %t9319 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9319
else1978:
  %t9320 = call i64 @rt_car(i64 %t9309)
  %t9321 = call i64 @rt_root(i64 %t9320)
  store i64 %t9321, ptr @"scheme.base:%stderr-port"
  %t9322 = icmp ne i64 1, 1
  br i1 %t9322, label %then1982, label %else1983
then1982:
  ret i64 1
else1983:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9323 = call i64 @rt_null_p(i64 2)
  %t9324 = icmp ne i64 %t9323, 1
  br i1 %t9324, label %then1984, label %else1985
then1984:
  %t9325 = load i64, ptr @"scheme.base:%stderr-port"
  %t9326 = call i64 @rt_not(i64 %t9325)
  %t9327 = icmp ne i64 %t9326, 1
  br i1 %t9327, label %then1986, label %else1987
then1986:
  %t9328 = load i64, ptr @"emit.internal:%make-port"
  %t9329 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9328, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9330 = call i64 @rt_root(i64 %t9329)
  store i64 %t9330, ptr @"scheme.base:%stderr-port"
  br label %merge1988
else1987:
  br label %merge1988
merge1988:
  %t9331 = phi i64 [ 17, %then1986 ], [ 17, %else1987 ]
  %t9332 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9332
else1985:
  %t9333 = call i64 @rt_car(i64 2)
  %t9334 = call i64 @rt_root(i64 %t9333)
  store i64 %t9334, ptr @"scheme.base:%stderr-port"
  %t9335 = icmp ne i64 1, 1
  br i1 %t9335, label %then1989, label %else1990
then1989:
  ret i64 1
else1990:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9340 = icmp sge i64 %argc, 0
  br i1 %t9340, label %argok1992, label %arityerr1991
arityerr1991:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1992:
  %t9341 = call ptr @rt_alloc_words(i64 8)
  %t9342 = getelementptr i64, ptr %t9341, i64 0
  store i64 %a0, ptr %t9342
  %t9343 = getelementptr i64, ptr %t9341, i64 1
  store i64 %a1, ptr %t9343
  %t9344 = getelementptr i64, ptr %t9341, i64 2
  store i64 %a2, ptr %t9344
  %t9345 = getelementptr i64, ptr %t9341, i64 3
  store i64 %a3, ptr %t9345
  %t9346 = getelementptr i64, ptr %t9341, i64 4
  store i64 %a4, ptr %t9346
  %t9347 = getelementptr i64, ptr %t9341, i64 5
  store i64 %a5, ptr %t9347
  %t9348 = getelementptr i64, ptr %t9341, i64 6
  store i64 %a6, ptr %t9348
  %t9349 = getelementptr i64, ptr %t9341, i64 7
  store i64 %a7, ptr %t9349
  %t9350 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9341, ptr %overflow)
  %t9351 = call i64 @rt_null_p(i64 %t9350)
  %t9352 = icmp ne i64 %t9351, 1
  br i1 %t9352, label %then1993, label %else1994
then1993:
  %t9353 = load i64, ptr @"scheme.base:%stdin-port"
  %t9354 = call i64 @rt_not(i64 %t9353)
  %t9355 = icmp ne i64 %t9354, 1
  br i1 %t9355, label %then1995, label %else1996
then1995:
  %t9356 = load i64, ptr @"emit.internal:%make-port"
  %t9357 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9356, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9358 = call i64 @rt_root(i64 %t9357)
  store i64 %t9358, ptr @"scheme.base:%stdin-port"
  br label %merge1997
else1996:
  br label %merge1997
merge1997:
  %t9359 = phi i64 [ 17, %then1995 ], [ 17, %else1996 ]
  %t9360 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9360
else1994:
  %t9361 = call i64 @rt_car(i64 %t9350)
  %t9362 = call i64 @rt_root(i64 %t9361)
  store i64 %t9362, ptr @"scheme.base:%stdin-port"
  %t9363 = icmp ne i64 1, 1
  br i1 %t9363, label %then1998, label %else1999
then1998:
  ret i64 1
else1999:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9364 = call i64 @rt_null_p(i64 2)
  %t9365 = icmp ne i64 %t9364, 1
  br i1 %t9365, label %then2000, label %else2001
then2000:
  %t9366 = load i64, ptr @"scheme.base:%stdin-port"
  %t9367 = call i64 @rt_not(i64 %t9366)
  %t9368 = icmp ne i64 %t9367, 1
  br i1 %t9368, label %then2002, label %else2003
then2002:
  %t9369 = load i64, ptr @"emit.internal:%make-port"
  %t9370 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9369, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9371 = call i64 @rt_root(i64 %t9370)
  store i64 %t9371, ptr @"scheme.base:%stdin-port"
  br label %merge2004
else2003:
  br label %merge2004
merge2004:
  %t9372 = phi i64 [ 17, %then2002 ], [ 17, %else2003 ]
  %t9373 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9373
else2001:
  %t9374 = call i64 @rt_car(i64 2)
  %t9375 = call i64 @rt_root(i64 %t9374)
  store i64 %t9375, ptr @"scheme.base:%stdin-port"
  %t9376 = icmp ne i64 1, 1
  br i1 %t9376, label %then2005, label %else2006
then2005:
  ret i64 1
else2006:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1493"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9381 = icmp eq i64 %argc, 0
  br i1 %t9381, label %argok2008, label %arityerr2007
arityerr2007:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2008:
  %t9382 = icmp ne i64 1, 1
  br i1 %t9382, label %then2009, label %else2010
then2009:
  ret i64 1
else2010:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1495"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9383 = icmp eq i64 %argc, 0
  br i1 %t9383, label %argok2012, label %arityerr2011
arityerr2011:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2012:
  %t9384 = and i64 %self, -8
  %t9385 = inttoptr i64 %t9384 to ptr
  %t9386 = getelementptr i64, ptr %t9385, i64 2
  %t9387 = load i64, ptr %t9386
  %t9388 = and i64 %self, -8
  %t9389 = inttoptr i64 %t9388 to ptr
  %t9390 = getelementptr i64, ptr %t9389, i64 1
  %t9391 = load i64, ptr %t9390
  call void @rt_check_callable(i64 %t9391)
  %t9392 = and i64 %t9391, -8
  %t9393 = inttoptr i64 %t9392 to ptr
  %t9394 = load i64, ptr %t9393
  %t9395 = inttoptr i64 %t9394 to ptr
  %t9396 = musttail call fastcc i64 %t9395(i64 %t9391, i64 1, i64 %t9387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9396
}

define fastcc i64 @"scheme.base:code_1497"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9397 = icmp eq i64 %argc, 0
  br i1 %t9397, label %argok2014, label %arityerr2013
arityerr2013:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2014:
  %t9398 = and i64 %self, -8
  %t9399 = inttoptr i64 %t9398 to ptr
  %t9400 = getelementptr i64, ptr %t9399, i64 1
  %t9401 = load i64, ptr %t9400
  %t9402 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9402)
  %t9403 = and i64 %t9402, -8
  %t9404 = inttoptr i64 %t9403 to ptr
  %t9405 = load i64, ptr %t9404
  %t9406 = inttoptr i64 %t9405 to ptr
  %t9407 = musttail call fastcc i64 %t9406(i64 %t9402, i64 1, i64 %t9401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9407
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9408 = icmp eq i64 %argc, 2
  br i1 %t9408, label %argok2016, label %arityerr2015
arityerr2015:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok2016:
  %t9409 = call ptr @rt_alloc_words(i64 1)
  %t9410 = ptrtoint ptr %t9409 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1493" to i64), ptr %t9409
  %t9411 = or i64 %t9410, 4
  %t9412 = call ptr @rt_alloc_words(i64 3)
  %t9413 = ptrtoint ptr %t9412 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1495" to i64), ptr %t9412
  %t9414 = getelementptr i64, ptr %t9412, i64 1
  store i64 %a1, ptr %t9414
  %t9415 = getelementptr i64, ptr %t9412, i64 2
  store i64 %a0, ptr %t9415
  %t9416 = or i64 %t9413, 4
  %t9417 = call ptr @rt_alloc_words(i64 2)
  %t9418 = ptrtoint ptr %t9417 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1497" to i64), ptr %t9417
  %t9419 = getelementptr i64, ptr %t9417, i64 1
  store i64 %a0, ptr %t9419
  %t9420 = or i64 %t9418, 4
  %t9421 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t9421)
  %t9422 = and i64 %t9421, -8
  %t9423 = inttoptr i64 %t9422 to ptr
  %t9424 = load i64, ptr %t9423
  %t9425 = inttoptr i64 %t9424 to ptr
  %t9426 = musttail call fastcc i64 %t9425(i64 %t9421, i64 3, i64 %t9411, i64 %t9416, i64 %t9420, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9426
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
  %t2819 = call ptr @rt_alloc_words(i64 1)
  %t2820 = ptrtoint ptr %t2819 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise" to i64), ptr %t2819
  %t2821 = or i64 %t2820, 4
  %t2822 = call i64 @rt_root(i64 %t2821)
  store i64 %t2822, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2877 = call ptr @rt_alloc_words(i64 1)
  %t2878 = ptrtoint ptr %t2877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64), ptr %t2877
  %t2879 = or i64 %t2878, 4
  %t2880 = call i64 @rt_root(i64 %t2879)
  store i64 %t2880, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2936 = call ptr @rt_alloc_words(i64 1)
  %t2937 = ptrtoint ptr %t2936 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:features" to i64), ptr %t2936
  %t2938 = or i64 %t2937, 4
  %t2939 = call i64 @rt_root(i64 %t2938)
  store i64 %t2939, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2942 = call ptr @rt_alloc_words(i64 1)
  %t2943 = ptrtoint ptr %t2942 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64), ptr %t2942
  %t2944 = or i64 %t2943, 4
  %t2945 = call i64 @rt_root(i64 %t2944)
  store i64 %t2945, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2948 = call ptr @rt_alloc_words(i64 1)
  %t2949 = ptrtoint ptr %t2948 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64), ptr %t2948
  %t2950 = or i64 %t2949, 4
  %t2951 = call i64 @rt_root(i64 %t2950)
  store i64 %t2951, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2954 = call ptr @rt_alloc_words(i64 1)
  %t2955 = ptrtoint ptr %t2954 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64), ptr %t2954
  %t2956 = or i64 %t2955, 4
  %t2957 = call i64 @rt_root(i64 %t2956)
  store i64 %t2957, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t2964 = call ptr @rt_alloc_words(i64 1)
  %t2965 = ptrtoint ptr %t2964 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64), ptr %t2964
  %t2966 = or i64 %t2965, 4
  %t2967 = call i64 @rt_root(i64 %t2966)
  store i64 %t2967, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t2974 = call ptr @rt_alloc_words(i64 1)
  %t2975 = ptrtoint ptr %t2974 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64), ptr %t2974
  %t2976 = or i64 %t2975, 4
  %t2977 = call i64 @rt_root(i64 %t2976)
  store i64 %t2977, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3116 = call ptr @rt_alloc_words(i64 1)
  %t3117 = ptrtoint ptr %t3116 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64), ptr %t3116
  %t3118 = or i64 %t3117, 4
  %t3119 = call i64 @rt_root(i64 %t3118)
  store i64 %t3119, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3200 = call ptr @rt_alloc_words(i64 1)
  %t3201 = ptrtoint ptr %t3200 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64), ptr %t3200
  %t3202 = or i64 %t3201, 4
  %t3203 = call i64 @rt_root(i64 %t3202)
  store i64 %t3203, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3241 = call ptr @rt_alloc_words(i64 1)
  %t3242 = ptrtoint ptr %t3241 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64), ptr %t3241
  %t3243 = or i64 %t3242, 4
  %t3244 = call i64 @rt_root(i64 %t3243)
  store i64 %t3244, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3268 = call ptr @rt_alloc_words(i64 1)
  %t3269 = ptrtoint ptr %t3268 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector" to i64), ptr %t3268
  %t3270 = or i64 %t3269, 4
  %t3271 = call i64 @rt_root(i64 %t3270)
  store i64 %t3271, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3309 = call ptr @rt_alloc_words(i64 1)
  %t3310 = ptrtoint ptr %t3309 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->bytevector" to i64), ptr %t3309
  %t3311 = or i64 %t3310, 4
  %t3312 = call i64 @rt_root(i64 %t3311)
  store i64 %t3312, ptr @"scheme.base:list->bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3336 = call ptr @rt_alloc_words(i64 1)
  %t3337 = ptrtoint ptr %t3336 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64), ptr %t3336
  %t3338 = or i64 %t3337, 4
  %t3339 = call i64 @rt_root(i64 %t3338)
  store i64 %t3339, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3344 = call ptr @rt_alloc_words(i64 1)
  %t3345 = ptrtoint ptr %t3344 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64), ptr %t3344
  %t3346 = or i64 %t3345, 4
  %t3347 = call i64 @rt_root(i64 %t3346)
  store i64 %t3347, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3357 = call ptr @rt_alloc_words(i64 1)
  %t3358 = ptrtoint ptr %t3357 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64), ptr %t3357
  %t3359 = or i64 %t3358, 4
  %t3360 = call i64 @rt_root(i64 %t3359)
  store i64 %t3360, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3422 = call ptr @rt_alloc_words(i64 1)
  %t3423 = ptrtoint ptr %t3422 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64), ptr %t3422
  %t3424 = or i64 %t3423, 4
  %t3425 = call i64 @rt_root(i64 %t3424)
  store i64 %t3425, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3441 = call ptr @rt_alloc_words(i64 1)
  %t3442 = ptrtoint ptr %t3441 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assv" to i64), ptr %t3441
  %t3443 = or i64 %t3442, 4
  %t3444 = call i64 @rt_root(i64 %t3443)
  store i64 %t3444, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3471 = call ptr @rt_alloc_words(i64 1)
  %t3472 = ptrtoint ptr %t3471 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64), ptr %t3471
  %t3473 = or i64 %t3472, 4
  %t3474 = call i64 @rt_root(i64 %t3473)
  store i64 %t3474, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3500 = call ptr @rt_alloc_words(i64 1)
  %t3501 = ptrtoint ptr %t3500 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64), ptr %t3500
  %t3502 = or i64 %t3501, 4
  %t3503 = call i64 @rt_root(i64 %t3502)
  store i64 %t3503, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3529 = call ptr @rt_alloc_words(i64 1)
  %t3530 = ptrtoint ptr %t3529 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64), ptr %t3529
  %t3531 = or i64 %t3530, 4
  %t3532 = call i64 @rt_root(i64 %t3531)
  store i64 %t3532, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3547 = call ptr @rt_alloc_words(i64 1)
  %t3548 = ptrtoint ptr %t3547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64), ptr %t3547
  %t3549 = or i64 %t3548, 4
  %t3550 = call i64 @rt_root(i64 %t3549)
  store i64 %t3550, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3650 = call ptr @rt_alloc_words(i64 1)
  %t3651 = ptrtoint ptr %t3650 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64), ptr %t3650
  %t3652 = or i64 %t3651, 4
  %t3653 = call i64 @rt_root(i64 %t3652)
  store i64 %t3653, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3672 = call ptr @rt_alloc_words(i64 1)
  %t3673 = ptrtoint ptr %t3672 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64), ptr %t3672
  %t3674 = or i64 %t3673, 4
  %t3675 = call i64 @rt_root(i64 %t3674)
  store i64 %t3675, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t3687 = call ptr @rt_alloc_words(i64 1)
  %t3688 = ptrtoint ptr %t3687 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64), ptr %t3687
  %t3689 = or i64 %t3688, 4
  %t3690 = call i64 @rt_root(i64 %t3689)
  store i64 %t3690, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3734 = call ptr @rt_alloc_words(i64 1)
  %t3735 = ptrtoint ptr %t3734 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3734
  %t3736 = or i64 %t3735, 4
  %t3737 = call i64 @rt_root(i64 %t3736)
  store i64 %t3737, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t3781 = call ptr @rt_alloc_words(i64 1)
  %t3782 = ptrtoint ptr %t3781 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3781
  %t3783 = or i64 %t3782, 4
  %t3784 = call i64 @rt_root(i64 %t3783)
  store i64 %t3784, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t3829 = call ptr @rt_alloc_words(i64 1)
  %t3830 = ptrtoint ptr %t3829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3829
  %t3831 = or i64 %t3830, 4
  %t3832 = call i64 @rt_root(i64 %t3831)
  store i64 %t3832, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t3877 = call ptr @rt_alloc_words(i64 1)
  %t3878 = ptrtoint ptr %t3877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3877
  %t3879 = or i64 %t3878, 4
  %t3880 = call i64 @rt_root(i64 %t3879)
  store i64 %t3880, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t3990 = call ptr @rt_alloc_words(i64 1)
  %t3991 = ptrtoint ptr %t3990 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t3990
  %t3992 = or i64 %t3991, 4
  %t3993 = call i64 @rt_root(i64 %t3992)
  store i64 %t3993, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4129 = call ptr @rt_alloc_words(i64 1)
  %t4130 = ptrtoint ptr %t4129 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t4129
  %t4131 = or i64 %t4130, 4
  %t4132 = call i64 @rt_root(i64 %t4131)
  store i64 %t4132, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4268 = call ptr @rt_alloc_words(i64 1)
  %t4269 = ptrtoint ptr %t4268 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t4268
  %t4270 = or i64 %t4269, 4
  %t4271 = call i64 @rt_root(i64 %t4270)
  store i64 %t4271, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4292 = call ptr @rt_alloc_words(i64 1)
  %t4293 = ptrtoint ptr %t4292 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t4292
  %t4294 = or i64 %t4293, 4
  %t4295 = call i64 @rt_root(i64 %t4294)
  store i64 %t4295, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4400 = call ptr @rt_alloc_words(i64 1)
  %t4401 = ptrtoint ptr %t4400 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4400
  %t4402 = or i64 %t4401, 4
  %t4403 = call i64 @rt_root(i64 %t4402)
  store i64 %t4403, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4721 = call ptr @rt_alloc_words(i64 1)
  %t4722 = ptrtoint ptr %t4721 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4721
  %t4723 = or i64 %t4722, 4
  %t4724 = call i64 @rt_root(i64 %t4723)
  store i64 %t4724, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t4913 = call ptr @rt_alloc_words(i64 1)
  %t4914 = ptrtoint ptr %t4913 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4913
  %t4915 = or i64 %t4914, 4
  %t4916 = call i64 @rt_root(i64 %t4915)
  store i64 %t4916, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5091 = call ptr @rt_alloc_words(i64 1)
  %t5092 = ptrtoint ptr %t5091 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t5091
  %t5093 = or i64 %t5092, 4
  %t5094 = call i64 @rt_root(i64 %t5093)
  store i64 %t5094, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5118 = call ptr @rt_alloc_words(i64 1)
  %t5119 = ptrtoint ptr %t5118 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t5118
  %t5120 = or i64 %t5119, 4
  %t5121 = call i64 @rt_root(i64 %t5120)
  store i64 %t5121, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5135 = call ptr @rt_alloc_words(i64 1)
  %t5136 = ptrtoint ptr %t5135 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t5135
  %t5137 = or i64 %t5136, 4
  %t5138 = call i64 @rt_root(i64 %t5137)
  store i64 %t5138, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5274 = call ptr @rt_alloc_words(i64 1)
  %t5275 = ptrtoint ptr %t5274 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t5274
  %t5276 = or i64 %t5275, 4
  %t5277 = call i64 @rt_root(i64 %t5276)
  store i64 %t5277, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5343 = call ptr @rt_alloc_words(i64 1)
  %t5344 = ptrtoint ptr %t5343 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5343
  %t5345 = or i64 %t5344, 4
  %t5346 = call i64 @rt_root(i64 %t5345)
  store i64 %t5346, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5502 = call ptr @rt_alloc_words(i64 1)
  %t5503 = ptrtoint ptr %t5502 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5502
  %t5504 = or i64 %t5503, 4
  %t5505 = call i64 @rt_root(i64 %t5504)
  store i64 %t5505, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5548 = call ptr @rt_alloc_words(i64 1)
  %t5549 = ptrtoint ptr %t5548 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64), ptr %t5548
  %t5550 = or i64 %t5549, 4
  %t5551 = call i64 @rt_root(i64 %t5550)
  store i64 %t5551, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5570 = call ptr @rt_alloc_words(i64 1)
  %t5571 = ptrtoint ptr %t5570 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64), ptr %t5570
  %t5572 = or i64 %t5571, 4
  %t5573 = call i64 @rt_root(i64 %t5572)
  store i64 %t5573, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5616 = call ptr @rt_alloc_words(i64 1)
  %t5617 = ptrtoint ptr %t5616 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64), ptr %t5616
  %t5618 = or i64 %t5617, 4
  %t5619 = call i64 @rt_root(i64 %t5618)
  store i64 %t5619, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t5729 = call ptr @rt_alloc_words(i64 1)
  %t5730 = ptrtoint ptr %t5729 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64), ptr %t5729
  %t5731 = or i64 %t5730, 4
  %t5732 = call i64 @rt_root(i64 %t5731)
  store i64 %t5732, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t5753 = call ptr @rt_alloc_words(i64 1)
  %t5754 = ptrtoint ptr %t5753 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64), ptr %t5753
  %t5755 = or i64 %t5754, 4
  %t5756 = call i64 @rt_root(i64 %t5755)
  store i64 %t5756, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t5931 = call ptr @rt_alloc_words(i64 1)
  %t5932 = ptrtoint ptr %t5931 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5931
  %t5933 = or i64 %t5932, 4
  %t5934 = call i64 @rt_root(i64 %t5933)
  store i64 %t5934, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t5958 = call ptr @rt_alloc_words(i64 1)
  %t5959 = ptrtoint ptr %t5958 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5958
  %t5960 = or i64 %t5959, 4
  %t5961 = call i64 @rt_root(i64 %t5960)
  store i64 %t5961, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t5975 = call ptr @rt_alloc_words(i64 1)
  %t5976 = ptrtoint ptr %t5975 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5975
  %t5977 = or i64 %t5976, 4
  %t5978 = call i64 @rt_root(i64 %t5977)
  store i64 %t5978, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6083 = call ptr @rt_alloc_words(i64 1)
  %t6084 = ptrtoint ptr %t6083 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t6083
  %t6085 = or i64 %t6084, 4
  %t6086 = call i64 @rt_root(i64 %t6085)
  store i64 %t6086, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6404 = call ptr @rt_alloc_words(i64 1)
  %t6405 = ptrtoint ptr %t6404 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6404
  %t6406 = or i64 %t6405, 4
  %t6407 = call i64 @rt_root(i64 %t6406)
  store i64 %t6407, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6543 = call ptr @rt_alloc_words(i64 1)
  %t6544 = ptrtoint ptr %t6543 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6543
  %t6545 = or i64 %t6544, 4
  %t6546 = call i64 @rt_root(i64 %t6545)
  store i64 %t6546, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6864 = call ptr @rt_alloc_words(i64 1)
  %t6865 = ptrtoint ptr %t6864 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6864
  %t6866 = or i64 %t6865, 4
  %t6867 = call i64 @rt_root(i64 %t6866)
  store i64 %t6867, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7003 = call ptr @rt_alloc_words(i64 1)
  %t7004 = ptrtoint ptr %t7003 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t7003
  %t7005 = or i64 %t7004, 4
  %t7006 = call i64 @rt_root(i64 %t7005)
  store i64 %t7006, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7027 = call ptr @rt_alloc_words(i64 1)
  %t7028 = ptrtoint ptr %t7027 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t7027
  %t7029 = or i64 %t7028, 4
  %t7030 = call i64 @rt_root(i64 %t7029)
  store i64 %t7030, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7031 = call i64 @rt_root(i64 8000000)
  store i64 %t7031, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7080 = call ptr @rt_alloc_words(i64 1)
  %t7081 = ptrtoint ptr %t7080 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t7080
  %t7082 = or i64 %t7081, 4
  %t7083 = call i64 @rt_root(i64 %t7082)
  store i64 %t7083, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7200 = call ptr @rt_alloc_words(i64 1)
  %t7201 = ptrtoint ptr %t7200 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t7200
  %t7202 = or i64 %t7201, 4
  %t7203 = call i64 @rt_root(i64 %t7202)
  store i64 %t7203, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7205 = call ptr @rt_alloc_words(i64 1)
  %t7206 = ptrtoint ptr %t7205 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t7205
  %t7207 = or i64 %t7206, 4
  %t7208 = call i64 @rt_root(i64 %t7207)
  store i64 %t7208, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7210 = call ptr @rt_alloc_words(i64 1)
  %t7211 = ptrtoint ptr %t7210 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t7210
  %t7212 = or i64 %t7211, 4
  %t7213 = call i64 @rt_root(i64 %t7212)
  store i64 %t7213, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7330 = call ptr @rt_alloc_words(i64 1)
  %t7331 = ptrtoint ptr %t7330 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t7330
  %t7332 = or i64 %t7331, 4
  %t7333 = call i64 @rt_root(i64 %t7332)
  store i64 %t7333, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7359 = call ptr @rt_alloc_words(i64 1)
  %t7360 = ptrtoint ptr %t7359 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7359
  %t7361 = or i64 %t7360, 4
  %t7362 = call i64 @rt_root(i64 %t7361)
  store i64 %t7362, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7388 = call ptr @rt_alloc_words(i64 1)
  %t7389 = ptrtoint ptr %t7388 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7388
  %t7390 = or i64 %t7389, 4
  %t7391 = call i64 @rt_root(i64 %t7390)
  store i64 %t7391, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7419 = call ptr @rt_alloc_words(i64 1)
  %t7420 = ptrtoint ptr %t7419 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7419
  %t7421 = or i64 %t7420, 4
  %t7422 = call i64 @rt_root(i64 %t7421)
  store i64 %t7422, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7464 = call ptr @rt_alloc_words(i64 1)
  %t7465 = ptrtoint ptr %t7464 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7464
  %t7466 = or i64 %t7465, 4
  %t7467 = call i64 @rt_root(i64 %t7466)
  store i64 %t7467, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7468 = call i64 @rt_root(i64 64)
  store i64 %t7468, ptr @"scheme.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7469 = call i64 @rt_root(i64 24)
  store i64 %t7469, ptr @"scheme.base:%ht-load-factor"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7480 = call ptr @rt_alloc_words(i64 1)
  %t7481 = ptrtoint ptr %t7480 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-hash-table" to i64), ptr %t7480
  %t7482 = or i64 %t7481, 4
  %t7483 = call i64 @rt_root(i64 %t7482)
  store i64 %t7483, ptr @"scheme.base:make-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7494 = call ptr @rt_alloc_words(i64 1)
  %t7495 = ptrtoint ptr %t7494 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-eq-hash-table" to i64), ptr %t7494
  %t7496 = or i64 %t7495, 4
  %t7497 = call i64 @rt_root(i64 %t7496)
  store i64 %t7497, ptr @"scheme.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7500 = call ptr @rt_alloc_words(i64 1)
  %t7501 = ptrtoint ptr %t7500 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table?" to i64), ptr %t7500
  %t7502 = or i64 %t7501, 4
  %t7503 = call i64 @rt_root(i64 %t7502)
  store i64 %t7503, ptr @"scheme.base:hash-table?"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7507 = call ptr @rt_alloc_words(i64 1)
  %t7508 = ptrtoint ptr %t7507 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-count" to i64), ptr %t7507
  %t7509 = or i64 %t7508, 4
  %t7510 = call i64 @rt_root(i64 %t7509)
  store i64 %t7510, ptr @"scheme.base:%ht-count"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7514 = call ptr @rt_alloc_words(i64 1)
  %t7515 = ptrtoint ptr %t7514 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-buckets" to i64), ptr %t7514
  %t7516 = or i64 %t7515, 4
  %t7517 = call i64 @rt_root(i64 %t7516)
  store i64 %t7517, ptr @"scheme.base:%ht-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7521 = call ptr @rt_alloc_words(i64 1)
  %t7522 = ptrtoint ptr %t7521 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-identity?" to i64), ptr %t7521
  %t7523 = or i64 %t7522, 4
  %t7524 = call i64 @rt_root(i64 %t7523)
  store i64 %t7524, ptr @"scheme.base:%ht-identity?"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7528 = call ptr @rt_alloc_words(i64 1)
  %t7529 = ptrtoint ptr %t7528 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-count!" to i64), ptr %t7528
  %t7530 = or i64 %t7529, 4
  %t7531 = call i64 @rt_root(i64 %t7530)
  store i64 %t7531, ptr @"scheme.base:%ht-set-count!"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7535 = call ptr @rt_alloc_words(i64 1)
  %t7536 = ptrtoint ptr %t7535 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-buckets!" to i64), ptr %t7535
  %t7537 = or i64 %t7536, 4
  %t7538 = call i64 @rt_root(i64 %t7537)
  store i64 %t7538, ptr @"scheme.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7549 = call ptr @rt_alloc_words(i64 1)
  %t7550 = ptrtoint ptr %t7549 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-hash" to i64), ptr %t7549
  %t7551 = or i64 %t7550, 4
  %t7552 = call i64 @rt_root(i64 %t7551)
  store i64 %t7552, ptr @"scheme.base:%ht-hash"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7563 = call ptr @rt_alloc_words(i64 1)
  %t7564 = ptrtoint ptr %t7563 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-key=?" to i64), ptr %t7563
  %t7565 = or i64 %t7564, 4
  %t7566 = call i64 @rt_root(i64 %t7565)
  store i64 %t7566, ptr @"scheme.base:%ht-key=?"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7575 = call ptr @rt_alloc_words(i64 1)
  %t7576 = ptrtoint ptr %t7575 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-index" to i64), ptr %t7575
  %t7577 = or i64 %t7576, 4
  %t7578 = call i64 @rt_root(i64 %t7577)
  store i64 %t7578, ptr @"scheme.base:%ht-index"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t7599 = call ptr @rt_alloc_words(i64 1)
  %t7600 = ptrtoint ptr %t7599 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-assoc" to i64), ptr %t7599
  %t7601 = or i64 %t7600, 4
  %t7602 = call i64 @rt_root(i64 %t7601)
  store i64 %t7602, ptr @"scheme.base:%ht-assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t7625 = call ptr @rt_alloc_words(i64 1)
  %t7626 = ptrtoint ptr %t7625 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-remove" to i64), ptr %t7625
  %t7627 = or i64 %t7626, 4
  %t7628 = call i64 @rt_root(i64 %t7627)
  store i64 %t7628, ptr @"scheme.base:%ht-remove"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t7652 = call ptr @rt_alloc_words(i64 1)
  %t7653 = ptrtoint ptr %t7652 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref/default" to i64), ptr %t7652
  %t7654 = or i64 %t7653, 4
  %t7655 = call i64 @rt_root(i64 %t7654)
  store i64 %t7655, ptr @"scheme.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t7678 = call ptr @rt_alloc_words(i64 1)
  %t7679 = ptrtoint ptr %t7678 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-contains?" to i64), ptr %t7678
  %t7680 = or i64 %t7679, 4
  %t7681 = call i64 @rt_root(i64 %t7680)
  store i64 %t7681, ptr @"scheme.base:hash-table-contains?"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t7712 = call ptr @rt_alloc_words(i64 1)
  %t7713 = ptrtoint ptr %t7712 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref" to i64), ptr %t7712
  %t7714 = or i64 %t7713, 4
  %t7715 = call i64 @rt_root(i64 %t7714)
  store i64 %t7715, ptr @"scheme.base:hash-table-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t7799 = call ptr @rt_alloc_words(i64 1)
  %t7800 = ptrtoint ptr %t7799 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-set!" to i64), ptr %t7799
  %t7801 = or i64 %t7800, 4
  %t7802 = call i64 @rt_root(i64 %t7801)
  store i64 %t7802, ptr @"scheme.base:hash-table-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t7852 = call ptr @rt_alloc_words(i64 1)
  %t7853 = ptrtoint ptr %t7852 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-delete!" to i64), ptr %t7852
  %t7854 = or i64 %t7853, 4
  %t7855 = call i64 @rt_root(i64 %t7854)
  store i64 %t7855, ptr @"scheme.base:hash-table-delete!"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t7969 = call ptr @rt_alloc_words(i64 1)
  %t7970 = ptrtoint ptr %t7969 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-grow!" to i64), ptr %t7969
  %t7971 = or i64 %t7970, 4
  %t7972 = call i64 @rt_root(i64 %t7971)
  store i64 %t7972, ptr @"scheme.base:%ht-grow!"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t7980 = call ptr @rt_alloc_words(i64 1)
  %t7981 = ptrtoint ptr %t7980 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-size" to i64), ptr %t7980
  %t7982 = or i64 %t7981, 4
  %t7983 = call i64 @rt_root(i64 %t7982)
  store i64 %t7983, ptr @"scheme.base:hash-table-size"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8000 = call ptr @rt_alloc_words(i64 1)
  %t8001 = ptrtoint ptr %t8000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-fold-buckets" to i64), ptr %t8000
  %t8002 = or i64 %t8001, 4
  %t8003 = call i64 @rt_root(i64 %t8002)
  store i64 %t8003, ptr @"scheme.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8051 = call ptr @rt_alloc_words(i64 1)
  %t8052 = ptrtoint ptr %t8051 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table->alist" to i64), ptr %t8051
  %t8053 = or i64 %t8052, 4
  %t8054 = call i64 @rt_root(i64 %t8053)
  store i64 %t8054, ptr @"scheme.base:hash-table->alist"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8073 = call ptr @rt_alloc_words(i64 1)
  %t8074 = ptrtoint ptr %t8073 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-keys" to i64), ptr %t8073
  %t8075 = or i64 %t8074, 4
  %t8076 = call i64 @rt_root(i64 %t8075)
  store i64 %t8076, ptr @"scheme.base:hash-table-keys"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8095 = call ptr @rt_alloc_words(i64 1)
  %t8096 = ptrtoint ptr %t8095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-values" to i64), ptr %t8095
  %t8097 = or i64 %t8096, 4
  %t8098 = call i64 @rt_root(i64 %t8097)
  store i64 %t8098, ptr @"scheme.base:hash-table-values"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8345 = call ptr @rt_alloc_words(i64 1)
  %t8346 = ptrtoint ptr %t8345 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t8345
  %t8347 = or i64 %t8346, 4
  %t8348 = call i64 @rt_root(i64 %t8347)
  store i64 %t8348, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8370 = call ptr @rt_alloc_words(i64 1)
  %t8371 = ptrtoint ptr %t8370 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-from-string" to i64), ptr %t8370
  %t8372 = or i64 %t8371, 4
  %t8373 = call i64 @rt_root(i64 %t8372)
  store i64 %t8373, ptr @"scheme.base:read-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8381 = call ptr @rt_alloc_words(i64 1)
  %t8382 = ptrtoint ptr %t8381 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string" to i64), ptr %t8381
  %t8383 = or i64 %t8382, 4
  %t8384 = call i64 @rt_root(i64 %t8383)
  store i64 %t8384, ptr @"scheme.base:read-all-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8392 = call ptr @rt_alloc_words(i64 1)
  %t8393 = ptrtoint ptr %t8392 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string-ci" to i64), ptr %t8392
  %t8394 = or i64 %t8393, 4
  %t8395 = call i64 @rt_root(i64 %t8394)
  store i64 %t8395, ptr @"scheme.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8502 = call ptr @rt_alloc_words(i64 1)
  %t8503 = ptrtoint ptr %t8502 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-all" to i64), ptr %t8502
  %t8504 = or i64 %t8503, 4
  %t8505 = call i64 @rt_root(i64 %t8504)
  store i64 %t8505, ptr @"scheme.base:rd-all"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t8510 = call ptr @rt_alloc_words(i64 1)
  %t8511 = ptrtoint ptr %t8510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t8510
  %t8512 = or i64 %t8511, 4
  %t8513 = call i64 @rt_root(i64 %t8512)
  store i64 %t8513, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t8523 = call ptr @rt_alloc_words(i64 1)
  %t8524 = ptrtoint ptr %t8523 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t8523
  %t8525 = or i64 %t8524, 4
  %t8526 = call i64 @rt_root(i64 %t8525)
  store i64 %t8526, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t8537 = call ptr @rt_alloc_words(i64 1)
  %t8538 = ptrtoint ptr %t8537 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t8537
  %t8539 = or i64 %t8538, 4
  %t8540 = call i64 @rt_root(i64 %t8539)
  store i64 %t8540, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t8548 = call ptr @rt_alloc_words(i64 1)
  %t8549 = ptrtoint ptr %t8548 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t8548
  %t8550 = or i64 %t8549, 4
  %t8551 = call i64 @rt_root(i64 %t8550)
  store i64 %t8551, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t8554 = call ptr @rt_alloc_words(i64 1)
  %t8555 = ptrtoint ptr %t8554 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port-closed?" to i64), ptr %t8554
  %t8556 = or i64 %t8555, 4
  %t8557 = call i64 @rt_root(i64 %t8556)
  store i64 %t8557, ptr @"scheme.base:port-closed?"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t8568 = call ptr @rt_alloc_words(i64 1)
  %t8569 = ptrtoint ptr %t8568 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t8568
  %t8570 = or i64 %t8569, 4
  %t8571 = call i64 @rt_root(i64 %t8570)
  store i64 %t8571, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t8582 = call ptr @rt_alloc_words(i64 1)
  %t8583 = ptrtoint ptr %t8582 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t8582
  %t8584 = or i64 %t8583, 4
  %t8585 = call i64 @rt_root(i64 %t8584)
  store i64 %t8585, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t8611 = call ptr @rt_alloc_words(i64 1)
  %t8612 = ptrtoint ptr %t8611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t8611
  %t8613 = or i64 %t8612, 4
  %t8614 = call i64 @rt_root(i64 %t8613)
  store i64 %t8614, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t8647 = call ptr @rt_alloc_words(i64 1)
  %t8648 = ptrtoint ptr %t8647 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t8647
  %t8649 = or i64 %t8648, 4
  %t8650 = call i64 @rt_root(i64 %t8649)
  store i64 %t8650, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t8676 = call ptr @rt_alloc_words(i64 1)
  %t8677 = ptrtoint ptr %t8676 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t8676
  %t8678 = or i64 %t8677, 4
  %t8679 = call i64 @rt_root(i64 %t8678)
  store i64 %t8679, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t8683 = call ptr @rt_alloc_words(i64 1)
  %t8684 = ptrtoint ptr %t8683 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t8683
  %t8685 = or i64 %t8684, 4
  %t8686 = call i64 @rt_root(i64 %t8685)
  store i64 %t8686, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t8707 = call ptr @rt_alloc_words(i64 1)
  %t8708 = ptrtoint ptr %t8707 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t8707
  %t8709 = or i64 %t8708, 4
  %t8710 = call i64 @rt_root(i64 %t8709)
  store i64 %t8710, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t8778 = call ptr @rt_alloc_words(i64 1)
  %t8779 = ptrtoint ptr %t8778 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t8778
  %t8780 = or i64 %t8779, 4
  %t8781 = call i64 @rt_root(i64 %t8780)
  store i64 %t8781, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t8831 = call ptr @rt_alloc_words(i64 1)
  %t8832 = ptrtoint ptr %t8831 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t8831
  %t8833 = or i64 %t8832, 4
  %t8834 = call i64 @rt_root(i64 %t8833)
  store i64 %t8834, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_209"() {
entry:
  %t8989 = call ptr @rt_alloc_words(i64 1)
  %t8990 = ptrtoint ptr %t8989 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t8989
  %t8991 = or i64 %t8990, 4
  %t8992 = call i64 @rt_root(i64 %t8991)
  store i64 %t8992, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_210"() {
entry:
  %t9096 = call ptr @rt_alloc_words(i64 1)
  %t9097 = ptrtoint ptr %t9096 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t9096
  %t9098 = or i64 %t9097, 4
  %t9099 = call i64 @rt_root(i64 %t9098)
  store i64 %t9099, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_211"() {
entry:
  %t9113 = call ptr @rt_alloc_words(i64 1)
  %t9114 = ptrtoint ptr %t9113 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t9113
  %t9115 = or i64 %t9114, 4
  %t9116 = call i64 @rt_root(i64 %t9115)
  store i64 %t9116, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_212"() {
entry:
  %t9147 = call ptr @rt_alloc_words(i64 1)
  %t9148 = ptrtoint ptr %t9147 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t9147
  %t9149 = or i64 %t9148, 4
  %t9150 = call i64 @rt_root(i64 %t9149)
  store i64 %t9150, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_213"() {
entry:
  %t9161 = call ptr @rt_alloc_words(i64 1)
  %t9162 = ptrtoint ptr %t9161 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t9161
  %t9163 = or i64 %t9162, 4
  %t9164 = call i64 @rt_root(i64 %t9163)
  store i64 %t9164, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_214"() {
entry:
  %t9193 = call ptr @rt_alloc_words(i64 1)
  %t9194 = ptrtoint ptr %t9193 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t9193
  %t9195 = or i64 %t9194, 4
  %t9196 = call i64 @rt_root(i64 %t9195)
  store i64 %t9196, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_215"() {
entry:
  %t9219 = call ptr @rt_alloc_words(i64 1)
  %t9220 = ptrtoint ptr %t9219 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t9219
  %t9221 = or i64 %t9220, 4
  %t9222 = call i64 @rt_root(i64 %t9221)
  store i64 %t9222, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_216"() {
entry:
  %t9245 = call ptr @rt_alloc_words(i64 1)
  %t9246 = ptrtoint ptr %t9245 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t9245
  %t9247 = or i64 %t9246, 4
  %t9248 = call i64 @rt_root(i64 %t9247)
  store i64 %t9248, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_217"() {
entry:
  %t9249 = call i64 @rt_root(i64 1)
  store i64 %t9249, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_218"() {
entry:
  %t9250 = call i64 @rt_root(i64 1)
  store i64 %t9250, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_219"() {
entry:
  %t9251 = call i64 @rt_root(i64 1)
  store i64 %t9251, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_220"() {
entry:
  %t9295 = call ptr @rt_alloc_words(i64 1)
  %t9296 = ptrtoint ptr %t9295 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9295
  %t9297 = or i64 %t9296, 4
  %t9298 = call i64 @rt_root(i64 %t9297)
  store i64 %t9298, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_221"() {
entry:
  %t9336 = call ptr @rt_alloc_words(i64 1)
  %t9337 = ptrtoint ptr %t9336 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9336
  %t9338 = or i64 %t9337, 4
  %t9339 = call i64 @rt_root(i64 %t9338)
  store i64 %t9339, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_222"() {
entry:
  %t9377 = call ptr @rt_alloc_words(i64 1)
  %t9378 = ptrtoint ptr %t9377 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9377
  %t9379 = or i64 %t9378, 4
  %t9380 = call i64 @rt_root(i64 %t9379)
  store i64 %t9380, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_223"() {
entry:
  %t9427 = call ptr @rt_alloc_words(i64 1)
  %t9428 = ptrtoint ptr %t9427 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9427
  %t9429 = or i64 %t9428, 4
  %t9430 = call i64 @rt_root(i64 %t9429)
  store i64 %t9430, ptr @"scheme.base:call-with-port"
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

