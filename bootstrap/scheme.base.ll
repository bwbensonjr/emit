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

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  ret i64 2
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
  %t871 = load i64, ptr @"scheme.base:make-list"
  call void @rt_check_callable(i64 %t871)
  %t872 = and i64 %t871, -8
  %t873 = inttoptr i64 %t872 to ptr
  %t874 = load i64, ptr %t873
  %t875 = inttoptr i64 %t874 to ptr
  %t876 = call fastcc i64%t875(i64 %t871, i64 2, i64 %t870, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t877 = call i64 @rt_cons(i64 %a1, i64 %t876)
  ret i64 %t877
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t882 = icmp eq i64 %argc, 4
  br i1 %t882, label %argok209, label %arityerr208
arityerr208:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok209:
  %t883 = call i64 @rt_null_p(i64 %a1)
  %t884 = icmp ne i64 %t883, 1
  br i1 %t884, label %then210, label %else211
then210:
  %t885 = icmp ne i64 %a3, 1
  br i1 %t885, label %then212, label %else213
then212:
  %t886 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t886
else213:
  ret i64 %a2
else211:
  %t887 = call i64 @rt_cdr(i64 %a1)
  %t888 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t889 = and i64 %a0, -8
  %t890 = inttoptr i64 %t889 to ptr
  %t891 = load i64, ptr %t890
  %t892 = inttoptr i64 %t891 to ptr
  %t893 = call fastcc i64%t892(i64 %a0, i64 2, i64 %a2, i64 %t888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t894 = icmp ne i64 %a3, 1
  br i1 %t894, label %then214, label %else215
then214:
  br label %merge216
else215:
  %t895 = call i64 @rt_car(i64 %a1)
  %t896 = call i64 @rt_inexact_p(i64 %t895)
  br label %merge216
merge216:
  %t897 = phi i64 [ 257, %then214 ], [ %t896, %else215 ]
  %t898 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t898)
  %t899 = and i64 %t898, -8
  %t900 = inttoptr i64 %t899 to ptr
  %t901 = load i64, ptr %t900
  %t902 = inttoptr i64 %t901 to ptr
  %t903 = musttail call fastcc i64 %t902(i64 %t898, i64 4, i64 %a0, i64 %t887, i64 %t893, i64 %t897, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t903
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t908 = icmp eq i64 %argc, 3
  br i1 %t908, label %argok218, label %arityerr217
arityerr217:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok218:
  %t909 = call i64 @rt_inexact_p(i64 %a1)
  %t910 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t910)
  %t911 = and i64 %t910, -8
  %t912 = inttoptr i64 %t911 to ptr
  %t913 = load i64, ptr %t912
  %t914 = inttoptr i64 %t913 to ptr
  %t915 = musttail call fastcc i64 %t914(i64 %t910, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t909, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t915
}

define fastcc i64 @"scheme.base:code_397"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t920 = icmp eq i64 %argc, 2
  br i1 %t920, label %argok220, label %arityerr219
arityerr219:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok220:
  %t921 = or i64 %a0, %a1
  %t922 = and i64 %t921, 7
  %t923 = icmp eq i64 %t922, 0
  br i1 %t923, label %fixfast221, label %fixslow222
fixfast221:
  %t924 = icmp slt i64 %a0, %a1
  %t925 = select i1 %t924, i64 257, i64 1
  br label %fixmerge223
fixslow222:
  %t926 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge223
fixmerge223:
  %t927 = phi i64 [ %t925, %fixfast221 ], [ %t926, %fixslow222 ]
  %t928 = icmp ne i64 %t927, 1
  br i1 %t928, label %then224, label %else225
then224:
  ret i64 %a1
else225:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t929 = icmp sge i64 %argc, 1
  br i1 %t929, label %argok227, label %arityerr226
arityerr226:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok227:
  %t930 = call ptr @rt_alloc_words(i64 8)
  %t931 = getelementptr i64, ptr %t930, i64 0
  store i64 %a0, ptr %t931
  %t932 = getelementptr i64, ptr %t930, i64 1
  store i64 %a1, ptr %t932
  %t933 = getelementptr i64, ptr %t930, i64 2
  store i64 %a2, ptr %t933
  %t934 = getelementptr i64, ptr %t930, i64 3
  store i64 %a3, ptr %t934
  %t935 = getelementptr i64, ptr %t930, i64 4
  store i64 %a4, ptr %t935
  %t936 = getelementptr i64, ptr %t930, i64 5
  store i64 %a5, ptr %t936
  %t937 = getelementptr i64, ptr %t930, i64 6
  store i64 %a6, ptr %t937
  %t938 = getelementptr i64, ptr %t930, i64 7
  store i64 %a7, ptr %t938
  %t939 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t930, ptr %overflow)
  %t940 = call ptr @rt_alloc_words(i64 1)
  %t941 = ptrtoint ptr %t940 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_397" to i64), ptr %t940
  %t942 = or i64 %t941, 4
  %t943 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t943)
  %t944 = and i64 %t943, -8
  %t945 = inttoptr i64 %t944 to ptr
  %t946 = load i64, ptr %t945
  %t947 = inttoptr i64 %t946 to ptr
  %t948 = musttail call fastcc i64 %t947(i64 %t943, i64 3, i64 %t942, i64 %a0, i64 %t939, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t948
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t949 = call ptr @rt_alloc_words(i64 1)
  %t950 = ptrtoint ptr %t949 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_397" to i64), ptr %t949
  %t951 = or i64 %t950, 4
  %t952 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t952)
  %t953 = and i64 %t952, -8
  %t954 = inttoptr i64 %t953 to ptr
  %t955 = load i64, ptr %t954
  %t956 = inttoptr i64 %t955 to ptr
  %t957 = musttail call fastcc i64 %t956(i64 %t952, i64 3, i64 %t951, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t957
}

define fastcc i64 @"scheme.base:code_406"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t962 = icmp eq i64 %argc, 2
  br i1 %t962, label %argok229, label %arityerr228
arityerr228:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok229:
  %t963 = or i64 %a1, %a0
  %t964 = and i64 %t963, 7
  %t965 = icmp eq i64 %t964, 0
  br i1 %t965, label %fixfast230, label %fixslow231
fixfast230:
  %t966 = icmp slt i64 %a1, %a0
  %t967 = select i1 %t966, i64 257, i64 1
  br label %fixmerge232
fixslow231:
  %t968 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge232
fixmerge232:
  %t969 = phi i64 [ %t967, %fixfast230 ], [ %t968, %fixslow231 ]
  %t970 = icmp ne i64 %t969, 1
  br i1 %t970, label %then233, label %else234
then233:
  ret i64 %a1
else234:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t971 = icmp sge i64 %argc, 1
  br i1 %t971, label %argok236, label %arityerr235
arityerr235:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok236:
  %t972 = call ptr @rt_alloc_words(i64 8)
  %t973 = getelementptr i64, ptr %t972, i64 0
  store i64 %a0, ptr %t973
  %t974 = getelementptr i64, ptr %t972, i64 1
  store i64 %a1, ptr %t974
  %t975 = getelementptr i64, ptr %t972, i64 2
  store i64 %a2, ptr %t975
  %t976 = getelementptr i64, ptr %t972, i64 3
  store i64 %a3, ptr %t976
  %t977 = getelementptr i64, ptr %t972, i64 4
  store i64 %a4, ptr %t977
  %t978 = getelementptr i64, ptr %t972, i64 5
  store i64 %a5, ptr %t978
  %t979 = getelementptr i64, ptr %t972, i64 6
  store i64 %a6, ptr %t979
  %t980 = getelementptr i64, ptr %t972, i64 7
  store i64 %a7, ptr %t980
  %t981 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t972, ptr %overflow)
  %t982 = call ptr @rt_alloc_words(i64 1)
  %t983 = ptrtoint ptr %t982 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_406" to i64), ptr %t982
  %t984 = or i64 %t983, 4
  %t985 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t985)
  %t986 = and i64 %t985, -8
  %t987 = inttoptr i64 %t986 to ptr
  %t988 = load i64, ptr %t987
  %t989 = inttoptr i64 %t988 to ptr
  %t990 = musttail call fastcc i64 %t989(i64 %t985, i64 3, i64 %t984, i64 %a0, i64 %t981, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t990
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t991 = call ptr @rt_alloc_words(i64 1)
  %t992 = ptrtoint ptr %t991 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_406" to i64), ptr %t991
  %t993 = or i64 %t992, 4
  %t994 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t994)
  %t995 = and i64 %t994, -8
  %t996 = inttoptr i64 %t995 to ptr
  %t997 = load i64, ptr %t996
  %t998 = inttoptr i64 %t997 to ptr
  %t999 = musttail call fastcc i64 %t998(i64 %t994, i64 3, i64 %t993, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t999
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1004 = icmp eq i64 %argc, 1
  br i1 %t1004, label %argok238, label %arityerr237
arityerr237:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok238:
  %t1005 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t1005
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1010 = icmp eq i64 %argc, 1
  br i1 %t1010, label %argok240, label %arityerr239
arityerr239:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok240:
  %t1011 = call i64 @rt_exact_p(i64 %a0)
  %t1012 = icmp ne i64 %t1011, 1
  br i1 %t1012, label %then241, label %else242
then241:
  %t1013 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t1013
else242:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1018 = icmp eq i64 %argc, 1
  br i1 %t1018, label %argok244, label %arityerr243
arityerr243:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok244:
  %t1019 = call i64 @rt_number_p(i64 %a0)
  %t1020 = icmp ne i64 %t1019, 1
  br i1 %t1020, label %then245, label %else246
then245:
  %t1021 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t1021
else246:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1026 = icmp eq i64 %argc, 1
  br i1 %t1026, label %argok248, label %arityerr247
arityerr247:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok248:
  %t1027 = or i64 0, %a0
  %t1028 = and i64 %t1027, 7
  %t1029 = icmp eq i64 %t1028, 0
  br i1 %t1029, label %fixfast249, label %fixslow250
fixfast249:
  %t1030 = icmp slt i64 0, %a0
  %t1031 = select i1 %t1030, i64 257, i64 1
  br label %fixmerge251
fixslow250:
  %t1032 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge251
fixmerge251:
  %t1033 = phi i64 [ %t1031, %fixfast249 ], [ %t1032, %fixslow250 ]
  ret i64 %t1033
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1038 = icmp eq i64 %argc, 1
  br i1 %t1038, label %argok253, label %arityerr252
arityerr252:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok253:
  %t1039 = or i64 %a0, 0
  %t1040 = and i64 %t1039, 7
  %t1041 = icmp eq i64 %t1040, 0
  br i1 %t1041, label %fixfast254, label %fixslow255
fixfast254:
  %t1042 = icmp slt i64 %a0, 0
  %t1043 = select i1 %t1042, i64 257, i64 1
  br label %fixmerge256
fixslow255:
  %t1044 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge256
fixmerge256:
  %t1045 = phi i64 [ %t1043, %fixfast254 ], [ %t1044, %fixslow255 ]
  ret i64 %t1045
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1050 = icmp eq i64 %argc, 1
  br i1 %t1050, label %argok258, label %arityerr257
arityerr257:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok258:
  %t1051 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1052 = or i64 0, %t1051
  %t1053 = and i64 %t1052, 7
  %t1054 = icmp eq i64 %t1053, 0
  br i1 %t1054, label %fixfast259, label %fixslow260
fixfast259:
  %t1055 = icmp eq i64 0, %t1051
  %t1056 = select i1 %t1055, i64 257, i64 1
  br label %fixmerge261
fixslow260:
  %t1057 = call i64 @rt_num_eq(i64 0, i64 %t1051)
  br label %fixmerge261
fixmerge261:
  %t1058 = phi i64 [ %t1056, %fixfast259 ], [ %t1057, %fixslow260 ]
  ret i64 %t1058
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1063 = icmp eq i64 %argc, 1
  br i1 %t1063, label %argok263, label %arityerr262
arityerr262:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok263:
  %t1064 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1065 = or i64 0, %t1064
  %t1066 = and i64 %t1065, 7
  %t1067 = icmp eq i64 %t1066, 0
  br i1 %t1067, label %fixfast264, label %fixslow265
fixfast264:
  %t1068 = icmp eq i64 0, %t1064
  %t1069 = select i1 %t1068, i64 257, i64 1
  br label %fixmerge266
fixslow265:
  %t1070 = call i64 @rt_num_eq(i64 0, i64 %t1064)
  br label %fixmerge266
fixmerge266:
  %t1071 = phi i64 [ %t1069, %fixfast264 ], [ %t1070, %fixslow265 ]
  %t1072 = icmp ne i64 %t1071, 1
  br i1 %t1072, label %then267, label %else268
then267:
  ret i64 1
else268:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1077 = icmp eq i64 %argc, 1
  br i1 %t1077, label %argok270, label %arityerr269
arityerr269:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok270:
  %t1078 = or i64 %a0, 0
  %t1079 = and i64 %t1078, 7
  %t1080 = icmp eq i64 %t1079, 0
  br i1 %t1080, label %fixfast271, label %fixslow272
fixfast271:
  %t1081 = icmp slt i64 %a0, 0
  %t1082 = select i1 %t1081, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t1083 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge273
fixmerge273:
  %t1084 = phi i64 [ %t1082, %fixfast271 ], [ %t1083, %fixslow272 ]
  %t1085 = icmp ne i64 %t1084, 1
  br i1 %t1085, label %then274, label %else275
then274:
  %t1086 = or i64 0, %a0
  %t1087 = and i64 %t1086, 7
  %t1088 = icmp eq i64 %t1087, 0
  br i1 %t1088, label %fixfast276, label %fixslow277
fixfast276:
  %t1089 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1090 = extractvalue {i64, i1} %t1089, 0
  %t1091 = extractvalue {i64, i1} %t1089, 1
  br i1 %t1091, label %fixslow277, label %fixmerge278
fixslow277:
  %t1092 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge278
fixmerge278:
  %t1093 = phi i64 [ %t1090, %fixfast276 ], [ %t1092, %fixslow277 ]
  ret i64 %t1093
else275:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1098 = icmp eq i64 %argc, 1
  br i1 %t1098, label %argok280, label %arityerr279
arityerr279:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok280:
  %t1099 = or i64 %a0, %a0
  %t1100 = and i64 %t1099, 7
  %t1101 = icmp eq i64 %t1100, 0
  br i1 %t1101, label %fixfast281, label %fixslow282
fixfast281:
  %t1102 = ashr i64 %a0, 3
  %t1103 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1102, i64 %a0)
  %t1104 = extractvalue {i64, i1} %t1103, 0
  %t1105 = extractvalue {i64, i1} %t1103, 1
  br i1 %t1105, label %fixslow282, label %fixmerge283
fixslow282:
  %t1106 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge283
fixmerge283:
  %t1107 = phi i64 [ %t1104, %fixfast281 ], [ %t1106, %fixslow282 ]
  ret i64 %t1107
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1112 = icmp eq i64 %argc, 2
  br i1 %t1112, label %argok285, label %arityerr284
arityerr284:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok285:
  %t1113 = or i64 %a1, 0
  %t1114 = and i64 %t1113, 7
  %t1115 = icmp eq i64 %t1114, 0
  br i1 %t1115, label %fixfast286, label %fixslow287
fixfast286:
  %t1116 = icmp eq i64 %a1, 0
  %t1117 = select i1 %t1116, i64 257, i64 1
  br label %fixmerge288
fixslow287:
  %t1118 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge288
fixmerge288:
  %t1119 = phi i64 [ %t1117, %fixfast286 ], [ %t1118, %fixslow287 ]
  %t1120 = icmp ne i64 %t1119, 1
  br i1 %t1120, label %then289, label %else290
then289:
  ret i64 %a0
else290:
  %t1121 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1122 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1122)
  %t1123 = and i64 %t1122, -8
  %t1124 = inttoptr i64 %t1123 to ptr
  %t1125 = load i64, ptr %t1124
  %t1126 = inttoptr i64 %t1125 to ptr
  %t1127 = musttail call fastcc i64 %t1126(i64 %t1122, i64 2, i64 %a1, i64 %t1121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1127
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1132 = icmp eq i64 %argc, 2
  br i1 %t1132, label %argok292, label %arityerr291
arityerr291:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok292:
  %t1133 = call i64 @rt_null_p(i64 %a0)
  %t1134 = icmp ne i64 %t1133, 1
  br i1 %t1134, label %then293, label %else294
then293:
  ret i64 %a1
else294:
  %t1135 = call i64 @rt_cdr(i64 %a0)
  %t1136 = call i64 @rt_car(i64 %a0)
  %t1137 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1137)
  %t1138 = and i64 %t1137, -8
  %t1139 = inttoptr i64 %t1138 to ptr
  %t1140 = load i64, ptr %t1139
  %t1141 = inttoptr i64 %t1140 to ptr
  %t1142 = call fastcc i64%t1141(i64 %t1137, i64 1, i64 %t1136, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1143 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1143)
  %t1144 = and i64 %t1143, -8
  %t1145 = inttoptr i64 %t1144 to ptr
  %t1146 = load i64, ptr %t1145
  %t1147 = inttoptr i64 %t1146 to ptr
  %t1148 = call fastcc i64%t1147(i64 %t1143, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1149 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1149)
  %t1150 = and i64 %t1149, -8
  %t1151 = inttoptr i64 %t1150 to ptr
  %t1152 = load i64, ptr %t1151
  %t1153 = inttoptr i64 %t1152 to ptr
  %t1154 = call fastcc i64%t1153(i64 %t1149, i64 2, i64 %t1142, i64 %t1148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1155 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1155)
  %t1156 = and i64 %t1155, -8
  %t1157 = inttoptr i64 %t1156 to ptr
  %t1158 = load i64, ptr %t1157
  %t1159 = inttoptr i64 %t1158 to ptr
  %t1160 = musttail call fastcc i64 %t1159(i64 %t1155, i64 2, i64 %t1135, i64 %t1154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1160
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1165 = icmp eq i64 %argc, 2
  br i1 %t1165, label %argok296, label %arityerr295
arityerr295:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok296:
  %t1166 = call i64 @rt_null_p(i64 %a0)
  %t1167 = icmp ne i64 %t1166, 1
  br i1 %t1167, label %then297, label %else298
then297:
  ret i64 %a1
else298:
  %t1168 = call i64 @rt_car(i64 %a0)
  %t1169 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1169)
  %t1170 = and i64 %t1169, -8
  %t1171 = inttoptr i64 %t1170 to ptr
  %t1172 = load i64, ptr %t1171
  %t1173 = inttoptr i64 %t1172 to ptr
  %t1174 = call fastcc i64%t1173(i64 %t1169, i64 1, i64 %t1168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1175 = or i64 %t1174, 0
  %t1176 = and i64 %t1175, 7
  %t1177 = icmp eq i64 %t1176, 0
  br i1 %t1177, label %fixfast299, label %fixslow300
fixfast299:
  %t1178 = icmp eq i64 %t1174, 0
  %t1179 = select i1 %t1178, i64 257, i64 1
  br label %fixmerge301
fixslow300:
  %t1180 = call i64 @rt_num_eq(i64 %t1174, i64 0)
  br label %fixmerge301
fixmerge301:
  %t1181 = phi i64 [ %t1179, %fixfast299 ], [ %t1180, %fixslow300 ]
  %t1182 = icmp ne i64 %t1181, 1
  br i1 %t1182, label %then302, label %else303
then302:
  ret i64 0
else303:
  %t1183 = call i64 @rt_cdr(i64 %a0)
  %t1184 = or i64 %a1, %t1174
  %t1185 = and i64 %t1184, 7
  %t1186 = icmp eq i64 %t1185, 0
  br i1 %t1186, label %fixfast304, label %fixslow305
fixfast304:
  %t1187 = ashr i64 %a1, 3
  %t1188 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1187, i64 %t1174)
  %t1189 = extractvalue {i64, i1} %t1188, 0
  %t1190 = extractvalue {i64, i1} %t1188, 1
  br i1 %t1190, label %fixslow305, label %fixmerge306
fixslow305:
  %t1191 = call i64 @rt_mul(i64 %a1, i64 %t1174)
  br label %fixmerge306
fixmerge306:
  %t1192 = phi i64 [ %t1189, %fixfast304 ], [ %t1191, %fixslow305 ]
  %t1193 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1193)
  %t1194 = and i64 %t1193, -8
  %t1195 = inttoptr i64 %t1194 to ptr
  %t1196 = load i64, ptr %t1195
  %t1197 = inttoptr i64 %t1196 to ptr
  %t1198 = call fastcc i64%t1197(i64 %t1193, i64 2, i64 %a1, i64 %t1174, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1199 = call i64 @rt_quotient(i64 %t1192, i64 %t1198)
  %t1200 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1200)
  %t1201 = and i64 %t1200, -8
  %t1202 = inttoptr i64 %t1201 to ptr
  %t1203 = load i64, ptr %t1202
  %t1204 = inttoptr i64 %t1203 to ptr
  %t1205 = musttail call fastcc i64 %t1204(i64 %t1200, i64 2, i64 %t1183, i64 %t1199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1205
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1210 = icmp sge i64 %argc, 0
  br i1 %t1210, label %argok308, label %arityerr307
arityerr307:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok308:
  %t1211 = call ptr @rt_alloc_words(i64 8)
  %t1212 = getelementptr i64, ptr %t1211, i64 0
  store i64 %a0, ptr %t1212
  %t1213 = getelementptr i64, ptr %t1211, i64 1
  store i64 %a1, ptr %t1213
  %t1214 = getelementptr i64, ptr %t1211, i64 2
  store i64 %a2, ptr %t1214
  %t1215 = getelementptr i64, ptr %t1211, i64 3
  store i64 %a3, ptr %t1215
  %t1216 = getelementptr i64, ptr %t1211, i64 4
  store i64 %a4, ptr %t1216
  %t1217 = getelementptr i64, ptr %t1211, i64 5
  store i64 %a5, ptr %t1217
  %t1218 = getelementptr i64, ptr %t1211, i64 6
  store i64 %a6, ptr %t1218
  %t1219 = getelementptr i64, ptr %t1211, i64 7
  store i64 %a7, ptr %t1219
  %t1220 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1211, ptr %overflow)
  %t1221 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1221)
  %t1222 = and i64 %t1221, -8
  %t1223 = inttoptr i64 %t1222 to ptr
  %t1224 = load i64, ptr %t1223
  %t1225 = inttoptr i64 %t1224 to ptr
  %t1226 = musttail call fastcc i64 %t1225(i64 %t1221, i64 2, i64 %t1220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1226
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1227 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1227)
  %t1228 = and i64 %t1227, -8
  %t1229 = inttoptr i64 %t1228 to ptr
  %t1230 = load i64, ptr %t1229
  %t1231 = inttoptr i64 %t1230 to ptr
  %t1232 = musttail call fastcc i64 %t1231(i64 %t1227, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1232
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1237 = icmp sge i64 %argc, 0
  br i1 %t1237, label %argok310, label %arityerr309
arityerr309:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok310:
  %t1238 = call ptr @rt_alloc_words(i64 8)
  %t1239 = getelementptr i64, ptr %t1238, i64 0
  store i64 %a0, ptr %t1239
  %t1240 = getelementptr i64, ptr %t1238, i64 1
  store i64 %a1, ptr %t1240
  %t1241 = getelementptr i64, ptr %t1238, i64 2
  store i64 %a2, ptr %t1241
  %t1242 = getelementptr i64, ptr %t1238, i64 3
  store i64 %a3, ptr %t1242
  %t1243 = getelementptr i64, ptr %t1238, i64 4
  store i64 %a4, ptr %t1243
  %t1244 = getelementptr i64, ptr %t1238, i64 5
  store i64 %a5, ptr %t1244
  %t1245 = getelementptr i64, ptr %t1238, i64 6
  store i64 %a6, ptr %t1245
  %t1246 = getelementptr i64, ptr %t1238, i64 7
  store i64 %a7, ptr %t1246
  %t1247 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1238, ptr %overflow)
  %t1248 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1248)
  %t1249 = and i64 %t1248, -8
  %t1250 = inttoptr i64 %t1249 to ptr
  %t1251 = load i64, ptr %t1250
  %t1252 = inttoptr i64 %t1251 to ptr
  %t1253 = musttail call fastcc i64 %t1252(i64 %t1248, i64 2, i64 %t1247, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1253
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1254 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1254)
  %t1255 = and i64 %t1254, -8
  %t1256 = inttoptr i64 %t1255 to ptr
  %t1257 = load i64, ptr %t1256
  %t1258 = inttoptr i64 %t1257 to ptr
  %t1259 = musttail call fastcc i64 %t1258(i64 %t1254, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1259
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1264 = icmp eq i64 %argc, 3
  br i1 %t1264, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok312:
  %t1265 = or i64 %a1, 0
  %t1266 = and i64 %t1265, 7
  %t1267 = icmp eq i64 %t1266, 0
  br i1 %t1267, label %fixfast313, label %fixslow314
fixfast313:
  %t1268 = icmp eq i64 %a1, 0
  %t1269 = select i1 %t1268, i64 257, i64 1
  br label %fixmerge315
fixslow314:
  %t1270 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge315
fixmerge315:
  %t1271 = phi i64 [ %t1269, %fixfast313 ], [ %t1270, %fixslow314 ]
  %t1272 = icmp ne i64 %t1271, 1
  br i1 %t1272, label %then316, label %else317
then316:
  ret i64 %a2
else317:
  %t1273 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1273)
  %t1274 = and i64 %t1273, -8
  %t1275 = inttoptr i64 %t1274 to ptr
  %t1276 = load i64, ptr %t1275
  %t1277 = inttoptr i64 %t1276 to ptr
  %t1278 = call fastcc i64%t1277(i64 %t1273, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1279 = icmp ne i64 %t1278, 1
  br i1 %t1279, label %then318, label %else319
then318:
  %t1280 = or i64 %a2, %a0
  %t1281 = and i64 %t1280, 7
  %t1282 = icmp eq i64 %t1281, 0
  br i1 %t1282, label %fixfast321, label %fixslow322
fixfast321:
  %t1283 = ashr i64 %a2, 3
  %t1284 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1283, i64 %a0)
  %t1285 = extractvalue {i64, i1} %t1284, 0
  %t1286 = extractvalue {i64, i1} %t1284, 1
  br i1 %t1286, label %fixslow322, label %fixmerge323
fixslow322:
  %t1287 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge323
fixmerge323:
  %t1288 = phi i64 [ %t1285, %fixfast321 ], [ %t1287, %fixslow322 ]
  br label %merge320
else319:
  br label %merge320
merge320:
  %t1289 = phi i64 [ %t1288, %fixmerge323 ], [ %a2, %else319 ]
  %t1290 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1291 = or i64 %t1290, 0
  %t1292 = and i64 %t1291, 7
  %t1293 = icmp eq i64 %t1292, 0
  br i1 %t1293, label %fixfast324, label %fixslow325
fixfast324:
  %t1294 = icmp eq i64 %t1290, 0
  %t1295 = select i1 %t1294, i64 257, i64 1
  br label %fixmerge326
fixslow325:
  %t1296 = call i64 @rt_num_eq(i64 %t1290, i64 0)
  br label %fixmerge326
fixmerge326:
  %t1297 = phi i64 [ %t1295, %fixfast324 ], [ %t1296, %fixslow325 ]
  %t1298 = icmp ne i64 %t1297, 1
  br i1 %t1298, label %then327, label %else328
then327:
  ret i64 %t1289
else328:
  %t1299 = or i64 %a0, %a0
  %t1300 = and i64 %t1299, 7
  %t1301 = icmp eq i64 %t1300, 0
  br i1 %t1301, label %fixfast329, label %fixslow330
fixfast329:
  %t1302 = ashr i64 %a0, 3
  %t1303 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1302, i64 %a0)
  %t1304 = extractvalue {i64, i1} %t1303, 0
  %t1305 = extractvalue {i64, i1} %t1303, 1
  br i1 %t1305, label %fixslow330, label %fixmerge331
fixslow330:
  %t1306 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge331
fixmerge331:
  %t1307 = phi i64 [ %t1304, %fixfast329 ], [ %t1306, %fixslow330 ]
  %t1308 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1308)
  %t1309 = and i64 %t1308, -8
  %t1310 = inttoptr i64 %t1309 to ptr
  %t1311 = load i64, ptr %t1310
  %t1312 = inttoptr i64 %t1311 to ptr
  %t1313 = musttail call fastcc i64 %t1312(i64 %t1308, i64 3, i64 %t1307, i64 %t1290, i64 %t1289, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1313
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1318 = icmp eq i64 %argc, 2
  br i1 %t1318, label %argok333, label %arityerr332
arityerr332:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok333:
  %t1319 = call i64 @rt_exact_p(i64 %a1)
  %t1320 = icmp ne i64 %t1319, 1
  br i1 %t1320, label %then334, label %else335
then334:
  %t1321 = or i64 %a1, 0
  %t1322 = and i64 %t1321, 7
  %t1323 = icmp eq i64 %t1322, 0
  br i1 %t1323, label %fixfast336, label %fixslow337
fixfast336:
  %t1324 = icmp slt i64 %a1, 0
  %t1325 = select i1 %t1324, i64 257, i64 1
  br label %fixmerge338
fixslow337:
  %t1326 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge338
fixmerge338:
  %t1327 = phi i64 [ %t1325, %fixfast336 ], [ %t1326, %fixslow337 ]
  %t1328 = icmp ne i64 %t1327, 1
  br i1 %t1328, label %then339, label %else340
then339:
  %t1329 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1329
else340:
  %t1330 = call i64 @rt_exact_p(i64 %a0)
  %t1331 = icmp ne i64 %t1330, 1
  br i1 %t1331, label %then341, label %else342
then341:
  %t1332 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1332)
  %t1333 = and i64 %t1332, -8
  %t1334 = inttoptr i64 %t1333 to ptr
  %t1335 = load i64, ptr %t1334
  %t1336 = inttoptr i64 %t1335 to ptr
  %t1337 = musttail call fastcc i64 %t1336(i64 %t1332, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1337
else342:
  %t1338 = call i64 @rt_flonum_lit(ptr @.flo.lit.0)
  %t1339 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1339)
  %t1340 = and i64 %t1339, -8
  %t1341 = inttoptr i64 %t1340 to ptr
  %t1342 = load i64, ptr %t1341
  %t1343 = inttoptr i64 %t1342 to ptr
  %t1344 = musttail call fastcc i64 %t1343(i64 %t1339, i64 3, i64 %a0, i64 %a1, i64 %t1338, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1344
else335:
  %t1345 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1345
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1350 = icmp eq i64 %argc, 2
  br i1 %t1350, label %argok344, label %arityerr343
arityerr343:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok344:
  %t1351 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1352 = or i64 %a1, %t1351
  %t1353 = and i64 %t1352, 7
  %t1354 = icmp eq i64 %t1353, 0
  br i1 %t1354, label %fixfast345, label %fixslow346
fixfast345:
  %t1355 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1351)
  %t1356 = extractvalue {i64, i1} %t1355, 0
  %t1357 = extractvalue {i64, i1} %t1355, 1
  br i1 %t1357, label %fixslow346, label %fixmerge347
fixslow346:
  %t1358 = call i64 @rt_add(i64 %a1, i64 %t1351)
  br label %fixmerge347
fixmerge347:
  %t1359 = phi i64 [ %t1356, %fixfast345 ], [ %t1358, %fixslow346 ]
  %t1360 = call i64 @rt_quotient(i64 %t1359, i64 16)
  %t1361 = or i64 %t1360, %a1
  %t1362 = and i64 %t1361, 7
  %t1363 = icmp eq i64 %t1362, 0
  br i1 %t1363, label %fixfast348, label %fixslow349
fixfast348:
  %t1364 = icmp slt i64 %t1360, %a1
  %t1365 = select i1 %t1364, i64 257, i64 1
  br label %fixmerge350
fixslow349:
  %t1366 = call i64 @rt_lt(i64 %t1360, i64 %a1)
  br label %fixmerge350
fixmerge350:
  %t1367 = phi i64 [ %t1365, %fixfast348 ], [ %t1366, %fixslow349 ]
  %t1368 = icmp ne i64 %t1367, 1
  br i1 %t1368, label %then351, label %else352
then351:
  %t1369 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1369)
  %t1370 = and i64 %t1369, -8
  %t1371 = inttoptr i64 %t1370 to ptr
  %t1372 = load i64, ptr %t1371
  %t1373 = inttoptr i64 %t1372 to ptr
  %t1374 = musttail call fastcc i64 %t1373(i64 %t1369, i64 2, i64 %a0, i64 %t1360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1374
else352:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1379 = icmp eq i64 %argc, 1
  br i1 %t1379, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok354:
  %t1380 = or i64 %a0, 0
  %t1381 = and i64 %t1380, 7
  %t1382 = icmp eq i64 %t1381, 0
  br i1 %t1382, label %fixfast355, label %fixslow356
fixfast355:
  %t1383 = icmp eq i64 %a0, 0
  %t1384 = select i1 %t1383, i64 257, i64 1
  br label %fixmerge357
fixslow356:
  %t1385 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge357
fixmerge357:
  %t1386 = phi i64 [ %t1384, %fixfast355 ], [ %t1385, %fixslow356 ]
  %t1387 = icmp ne i64 %t1386, 1
  br i1 %t1387, label %then358, label %else359
then358:
  ret i64 0
else359:
  %t1388 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1388)
  %t1389 = and i64 %t1388, -8
  %t1390 = inttoptr i64 %t1389 to ptr
  %t1391 = load i64, ptr %t1390
  %t1392 = inttoptr i64 %t1391 to ptr
  %t1393 = musttail call fastcc i64 %t1392(i64 %t1388, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1393
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1398 = icmp eq i64 %argc, 1
  br i1 %t1398, label %argok361, label %arityerr360
arityerr360:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok361:
  %t1399 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1399)
  %t1400 = and i64 %t1399, -8
  %t1401 = inttoptr i64 %t1400 to ptr
  %t1402 = load i64, ptr %t1401
  %t1403 = inttoptr i64 %t1402 to ptr
  %t1404 = call fastcc i64%t1403(i64 %t1399, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1405 = or i64 %t1404, %t1404
  %t1406 = and i64 %t1405, 7
  %t1407 = icmp eq i64 %t1406, 0
  br i1 %t1407, label %fixfast362, label %fixslow363
fixfast362:
  %t1408 = ashr i64 %t1404, 3
  %t1409 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1408, i64 %t1404)
  %t1410 = extractvalue {i64, i1} %t1409, 0
  %t1411 = extractvalue {i64, i1} %t1409, 1
  br i1 %t1411, label %fixslow363, label %fixmerge364
fixslow363:
  %t1412 = call i64 @rt_mul(i64 %t1404, i64 %t1404)
  br label %fixmerge364
fixmerge364:
  %t1413 = phi i64 [ %t1410, %fixfast362 ], [ %t1412, %fixslow363 ]
  %t1414 = or i64 %a0, %t1413
  %t1415 = and i64 %t1414, 7
  %t1416 = icmp eq i64 %t1415, 0
  br i1 %t1416, label %fixfast365, label %fixslow366
fixfast365:
  %t1417 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1413)
  %t1418 = extractvalue {i64, i1} %t1417, 0
  %t1419 = extractvalue {i64, i1} %t1417, 1
  br i1 %t1419, label %fixslow366, label %fixmerge367
fixslow366:
  %t1420 = call i64 @rt_sub(i64 %a0, i64 %t1413)
  br label %fixmerge367
fixmerge367:
  %t1421 = phi i64 [ %t1418, %fixfast365 ], [ %t1420, %fixslow366 ]
  %t1422 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1422)
  %t1423 = and i64 %t1422, -8
  %t1424 = inttoptr i64 %t1423 to ptr
  %t1425 = load i64, ptr %t1424
  %t1426 = inttoptr i64 %t1425 to ptr
  %t1427 = musttail call fastcc i64 %t1426(i64 %t1422, i64 2, i64 %t1404, i64 %t1421, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1427
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1432 = icmp eq i64 %argc, 1
  br i1 %t1432, label %argok369, label %arityerr368
arityerr368:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok369:
  %t1433 = call i64 @rt_exact_p(i64 %a0)
  %t1434 = icmp ne i64 %t1433, 1
  br i1 %t1434, label %then370, label %else371
then370:
  ret i64 %a0
else371:
  %t1435 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1435
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1440 = icmp eq i64 %argc, 1
  br i1 %t1440, label %argok373, label %arityerr372
arityerr372:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok373:
  %t1441 = call i64 @rt_exact_p(i64 %a0)
  %t1442 = icmp ne i64 %t1441, 1
  br i1 %t1442, label %then374, label %else375
then374:
  ret i64 %a0
else375:
  %t1443 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1443
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1448 = icmp eq i64 %argc, 1
  br i1 %t1448, label %argok377, label %arityerr376
arityerr376:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok377:
  %t1449 = call i64 @rt_exact_p(i64 %a0)
  %t1450 = icmp ne i64 %t1449, 1
  br i1 %t1450, label %then378, label %else379
then378:
  ret i64 %a0
else379:
  %t1451 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1451
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1456 = icmp eq i64 %argc, 1
  br i1 %t1456, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok381:
  %t1457 = call i64 @rt_exact_p(i64 %a0)
  %t1458 = icmp ne i64 %t1457, 1
  br i1 %t1458, label %then382, label %else383
then382:
  ret i64 %a0
else383:
  %t1459 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1459
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1464 = icmp eq i64 %argc, 2
  br i1 %t1464, label %argok385, label %arityerr384
arityerr384:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok385:
  %t1465 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1465
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1470 = icmp eq i64 %argc, 2
  br i1 %t1470, label %argok387, label %arityerr386
arityerr386:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok387:
  %t1471 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1471
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1476 = icmp eq i64 %argc, 2
  br i1 %t1476, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok389:
  %t1477 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1477
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1482 = icmp eq i64 %argc, 2
  br i1 %t1482, label %argok391, label %arityerr390
arityerr390:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok391:
  %t1483 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1484 = or i64 %a0, %t1483
  %t1485 = and i64 %t1484, 7
  %t1486 = icmp eq i64 %t1485, 0
  br i1 %t1486, label %fixfast392, label %fixslow393
fixfast392:
  %t1487 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1483)
  %t1488 = extractvalue {i64, i1} %t1487, 0
  %t1489 = extractvalue {i64, i1} %t1487, 1
  br i1 %t1489, label %fixslow393, label %fixmerge394
fixslow393:
  %t1490 = call i64 @rt_sub(i64 %a0, i64 %t1483)
  br label %fixmerge394
fixmerge394:
  %t1491 = phi i64 [ %t1488, %fixfast392 ], [ %t1490, %fixslow393 ]
  %t1492 = call i64 @rt_quotient(i64 %t1491, i64 %a1)
  ret i64 %t1492
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1497 = icmp eq i64 %argc, 2
  br i1 %t1497, label %argok396, label %arityerr395
arityerr395:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok396:
  %t1498 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1499 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1500 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1500)
  %t1501 = and i64 %t1500, -8
  %t1502 = inttoptr i64 %t1501 to ptr
  %t1503 = load i64, ptr %t1502
  %t1504 = inttoptr i64 %t1503 to ptr
  %t1505 = musttail call fastcc i64 %t1504(i64 %t1500, i64 2, i64 %t1498, i64 %t1499, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1505
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1510 = icmp eq i64 %argc, 2
  br i1 %t1510, label %argok398, label %arityerr397
arityerr397:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok398:
  %t1511 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1511)
  %t1512 = and i64 %t1511, -8
  %t1513 = inttoptr i64 %t1512 to ptr
  %t1514 = load i64, ptr %t1513
  %t1515 = inttoptr i64 %t1514 to ptr
  %t1516 = call fastcc i64%t1515(i64 %t1511, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1517 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1518 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1518)
  %t1519 = and i64 %t1518, -8
  %t1520 = inttoptr i64 %t1519 to ptr
  %t1521 = load i64, ptr %t1520
  %t1522 = inttoptr i64 %t1521 to ptr
  %t1523 = musttail call fastcc i64 %t1522(i64 %t1518, i64 2, i64 %t1516, i64 %t1517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1523
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1528 = icmp eq i64 %argc, 1
  br i1 %t1528, label %argok400, label %arityerr399
arityerr399:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok400:
  %t1529 = call i64 @rt_integer_p(i64 %a0)
  %t1530 = icmp ne i64 %t1529, 1
  br i1 %t1530, label %then401, label %else402
then401:
  ret i64 %a0
else402:
  %t1531 = call i64 @rt_make_string(ptr @.str.lit.1, i64 25)
  %t1532 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1532)
  %t1533 = and i64 %t1532, -8
  %t1534 = inttoptr i64 %t1533 to ptr
  %t1535 = load i64, ptr %t1534
  %t1536 = inttoptr i64 %t1535 to ptr
  %t1537 = musttail call fastcc i64 %t1536(i64 %t1532, i64 2, i64 %t1531, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1537
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1542 = icmp eq i64 %argc, 1
  br i1 %t1542, label %argok404, label %arityerr403
arityerr403:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok404:
  %t1543 = call i64 @rt_integer_p(i64 %a0)
  %t1544 = icmp ne i64 %t1543, 1
  br i1 %t1544, label %then405, label %else406
then405:
  %t1545 = call i64 @rt_exact_p(i64 %a0)
  %t1546 = icmp ne i64 %t1545, 1
  br i1 %t1546, label %then407, label %else408
then407:
  ret i64 8
else408:
  %t1547 = call i64 @rt_flonum_lit(ptr @.flo.lit.2)
  ret i64 %t1547
else406:
  %t1548 = call i64 @rt_make_string(ptr @.str.lit.3, i64 27)
  %t1549 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1549)
  %t1550 = and i64 %t1549, -8
  %t1551 = inttoptr i64 %t1550 to ptr
  %t1552 = load i64, ptr %t1551
  %t1553 = inttoptr i64 %t1552 to ptr
  %t1554 = musttail call fastcc i64 %t1553(i64 %t1549, i64 2, i64 %t1548, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1554
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1559 = icmp eq i64 %argc, 1
  br i1 %t1559, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok410:
  %t1560 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1560
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1565 = icmp eq i64 %argc, 1
  br i1 %t1565, label %argok412, label %arityerr411
arityerr411:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok412:
  %t1566 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1566
}

define fastcc i64 @"scheme.base:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1571 = icmp eq i64 %argc, 0
  br i1 %t1571, label %argok414, label %arityerr413
arityerr413:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok414:
  %t1572 = icmp ne i64 1, 1
  br i1 %t1572, label %then415, label %else416
then415:
  ret i64 1
else416:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1577 = icmp sge i64 %argc, 0
  br i1 %t1577, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok418:
  %t1578 = call ptr @rt_alloc_words(i64 8)
  %t1579 = getelementptr i64, ptr %t1578, i64 0
  store i64 %a0, ptr %t1579
  %t1580 = getelementptr i64, ptr %t1578, i64 1
  store i64 %a1, ptr %t1580
  %t1581 = getelementptr i64, ptr %t1578, i64 2
  store i64 %a2, ptr %t1581
  %t1582 = getelementptr i64, ptr %t1578, i64 3
  store i64 %a3, ptr %t1582
  %t1583 = getelementptr i64, ptr %t1578, i64 4
  store i64 %a4, ptr %t1583
  %t1584 = getelementptr i64, ptr %t1578, i64 5
  store i64 %a5, ptr %t1584
  %t1585 = getelementptr i64, ptr %t1578, i64 6
  store i64 %a6, ptr %t1585
  %t1586 = getelementptr i64, ptr %t1578, i64 7
  store i64 %a7, ptr %t1586
  %t1587 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1578, ptr %overflow)
  %t1588 = call i64 @rt_list_to_string(i64 %t1587)
  ret i64 %t1588
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1589 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1589
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1594 = icmp eq i64 %argc, 1
  br i1 %t1594, label %argok420, label %arityerr419
arityerr419:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok420:
  %t1595 = call i64 @rt_null_p(i64 %a0)
  %t1596 = icmp ne i64 %t1595, 1
  br i1 %t1596, label %then421, label %else422
then421:
  %t1597 = call i64 @rt_make_string(ptr @.str.lit.4, i64 0)
  ret i64 %t1597
else422:
  %t1598 = call i64 @rt_car(i64 %a0)
  %t1599 = call i64 @rt_cdr(i64 %a0)
  %t1600 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1600)
  %t1601 = and i64 %t1600, -8
  %t1602 = inttoptr i64 %t1601 to ptr
  %t1603 = load i64, ptr %t1602
  %t1604 = inttoptr i64 %t1603 to ptr
  %t1605 = call fastcc i64%t1604(i64 %t1600, i64 1, i64 %t1599, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1606 = call i64 @rt_string_append(i64 %t1598, i64 %t1605)
  ret i64 %t1606
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1611 = icmp eq i64 %argc, 4
  br i1 %t1611, label %argok424, label %arityerr423
arityerr423:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok424:
  %t1612 = call i64 @rt_char_to_integer(i64 %a1)
  %t1613 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1614 = and i64 %a0, -8
  %t1615 = inttoptr i64 %t1614 to ptr
  %t1616 = load i64, ptr %t1615
  %t1617 = inttoptr i64 %t1616 to ptr
  %t1618 = call fastcc i64%t1617(i64 %a0, i64 2, i64 %t1612, i64 %t1613, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1619 = icmp ne i64 %t1618, 1
  br i1 %t1619, label %then425, label %else426
then425:
  %t1620 = call i64 @rt_null_p(i64 %a3)
  %t1621 = icmp ne i64 %t1620, 1
  br i1 %t1621, label %then427, label %else428
then427:
  ret i64 257
else428:
  %t1622 = call i64 @rt_car(i64 %a3)
  %t1623 = call i64 @rt_cdr(i64 %a3)
  %t1624 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1624)
  %t1625 = and i64 %t1624, -8
  %t1626 = inttoptr i64 %t1625 to ptr
  %t1627 = load i64, ptr %t1626
  %t1628 = inttoptr i64 %t1627 to ptr
  %t1629 = musttail call fastcc i64 %t1628(i64 %t1624, i64 4, i64 %a0, i64 %a2, i64 %t1622, i64 %t1623, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1629
else426:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_534"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1634 = icmp eq i64 %argc, 2
  br i1 %t1634, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok430:
  %t1635 = or i64 %a0, %a1
  %t1636 = and i64 %t1635, 7
  %t1637 = icmp eq i64 %t1636, 0
  br i1 %t1637, label %fixfast431, label %fixslow432
fixfast431:
  %t1638 = icmp eq i64 %a0, %a1
  %t1639 = select i1 %t1638, i64 257, i64 1
  br label %fixmerge433
fixslow432:
  %t1640 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge433
fixmerge433:
  %t1641 = phi i64 [ %t1639, %fixfast431 ], [ %t1640, %fixslow432 ]
  ret i64 %t1641
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1642 = icmp sge i64 %argc, 2
  br i1 %t1642, label %argok435, label %arityerr434
arityerr434:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok435:
  %t1643 = call ptr @rt_alloc_words(i64 8)
  %t1644 = getelementptr i64, ptr %t1643, i64 0
  store i64 %a0, ptr %t1644
  %t1645 = getelementptr i64, ptr %t1643, i64 1
  store i64 %a1, ptr %t1645
  %t1646 = getelementptr i64, ptr %t1643, i64 2
  store i64 %a2, ptr %t1646
  %t1647 = getelementptr i64, ptr %t1643, i64 3
  store i64 %a3, ptr %t1647
  %t1648 = getelementptr i64, ptr %t1643, i64 4
  store i64 %a4, ptr %t1648
  %t1649 = getelementptr i64, ptr %t1643, i64 5
  store i64 %a5, ptr %t1649
  %t1650 = getelementptr i64, ptr %t1643, i64 6
  store i64 %a6, ptr %t1650
  %t1651 = getelementptr i64, ptr %t1643, i64 7
  store i64 %a7, ptr %t1651
  %t1652 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1643, ptr %overflow)
  %t1653 = call ptr @rt_alloc_words(i64 1)
  %t1654 = ptrtoint ptr %t1653 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_534" to i64), ptr %t1653
  %t1655 = or i64 %t1654, 4
  %t1656 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1656)
  %t1657 = and i64 %t1656, -8
  %t1658 = inttoptr i64 %t1657 to ptr
  %t1659 = load i64, ptr %t1658
  %t1660 = inttoptr i64 %t1659 to ptr
  %t1661 = musttail call fastcc i64 %t1660(i64 %t1656, i64 4, i64 %t1655, i64 %a0, i64 %a1, i64 %t1652, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1661
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1662 = call ptr @rt_alloc_words(i64 1)
  %t1663 = ptrtoint ptr %t1662 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_534" to i64), ptr %t1662
  %t1664 = or i64 %t1663, 4
  %t1665 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1665)
  %t1666 = and i64 %t1665, -8
  %t1667 = inttoptr i64 %t1666 to ptr
  %t1668 = load i64, ptr %t1667
  %t1669 = inttoptr i64 %t1668 to ptr
  %t1670 = musttail call fastcc i64 %t1669(i64 %t1665, i64 4, i64 %t1664, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1670
}

define fastcc i64 @"scheme.base:code_544"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1675 = icmp eq i64 %argc, 2
  br i1 %t1675, label %argok437, label %arityerr436
arityerr436:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok437:
  %t1676 = or i64 %a0, %a1
  %t1677 = and i64 %t1676, 7
  %t1678 = icmp eq i64 %t1677, 0
  br i1 %t1678, label %fixfast438, label %fixslow439
fixfast438:
  %t1679 = icmp slt i64 %a0, %a1
  %t1680 = select i1 %t1679, i64 257, i64 1
  br label %fixmerge440
fixslow439:
  %t1681 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge440
fixmerge440:
  %t1682 = phi i64 [ %t1680, %fixfast438 ], [ %t1681, %fixslow439 ]
  ret i64 %t1682
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1683 = icmp sge i64 %argc, 2
  br i1 %t1683, label %argok442, label %arityerr441
arityerr441:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok442:
  %t1684 = call ptr @rt_alloc_words(i64 8)
  %t1685 = getelementptr i64, ptr %t1684, i64 0
  store i64 %a0, ptr %t1685
  %t1686 = getelementptr i64, ptr %t1684, i64 1
  store i64 %a1, ptr %t1686
  %t1687 = getelementptr i64, ptr %t1684, i64 2
  store i64 %a2, ptr %t1687
  %t1688 = getelementptr i64, ptr %t1684, i64 3
  store i64 %a3, ptr %t1688
  %t1689 = getelementptr i64, ptr %t1684, i64 4
  store i64 %a4, ptr %t1689
  %t1690 = getelementptr i64, ptr %t1684, i64 5
  store i64 %a5, ptr %t1690
  %t1691 = getelementptr i64, ptr %t1684, i64 6
  store i64 %a6, ptr %t1691
  %t1692 = getelementptr i64, ptr %t1684, i64 7
  store i64 %a7, ptr %t1692
  %t1693 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1684, ptr %overflow)
  %t1694 = call ptr @rt_alloc_words(i64 1)
  %t1695 = ptrtoint ptr %t1694 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_544" to i64), ptr %t1694
  %t1696 = or i64 %t1695, 4
  %t1697 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1697)
  %t1698 = and i64 %t1697, -8
  %t1699 = inttoptr i64 %t1698 to ptr
  %t1700 = load i64, ptr %t1699
  %t1701 = inttoptr i64 %t1700 to ptr
  %t1702 = musttail call fastcc i64 %t1701(i64 %t1697, i64 4, i64 %t1696, i64 %a0, i64 %a1, i64 %t1693, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1702
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1703 = call ptr @rt_alloc_words(i64 1)
  %t1704 = ptrtoint ptr %t1703 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_544" to i64), ptr %t1703
  %t1705 = or i64 %t1704, 4
  %t1706 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1706)
  %t1707 = and i64 %t1706, -8
  %t1708 = inttoptr i64 %t1707 to ptr
  %t1709 = load i64, ptr %t1708
  %t1710 = inttoptr i64 %t1709 to ptr
  %t1711 = musttail call fastcc i64 %t1710(i64 %t1706, i64 4, i64 %t1705, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1711
}

define fastcc i64 @"scheme.base:code_554"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1716 = icmp eq i64 %argc, 2
  br i1 %t1716, label %argok444, label %arityerr443
arityerr443:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok444:
  %t1717 = or i64 %a1, %a0
  %t1718 = and i64 %t1717, 7
  %t1719 = icmp eq i64 %t1718, 0
  br i1 %t1719, label %fixfast445, label %fixslow446
fixfast445:
  %t1720 = icmp slt i64 %a1, %a0
  %t1721 = select i1 %t1720, i64 257, i64 1
  br label %fixmerge447
fixslow446:
  %t1722 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge447
fixmerge447:
  %t1723 = phi i64 [ %t1721, %fixfast445 ], [ %t1722, %fixslow446 ]
  ret i64 %t1723
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1724 = icmp sge i64 %argc, 2
  br i1 %t1724, label %argok449, label %arityerr448
arityerr448:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok449:
  %t1725 = call ptr @rt_alloc_words(i64 8)
  %t1726 = getelementptr i64, ptr %t1725, i64 0
  store i64 %a0, ptr %t1726
  %t1727 = getelementptr i64, ptr %t1725, i64 1
  store i64 %a1, ptr %t1727
  %t1728 = getelementptr i64, ptr %t1725, i64 2
  store i64 %a2, ptr %t1728
  %t1729 = getelementptr i64, ptr %t1725, i64 3
  store i64 %a3, ptr %t1729
  %t1730 = getelementptr i64, ptr %t1725, i64 4
  store i64 %a4, ptr %t1730
  %t1731 = getelementptr i64, ptr %t1725, i64 5
  store i64 %a5, ptr %t1731
  %t1732 = getelementptr i64, ptr %t1725, i64 6
  store i64 %a6, ptr %t1732
  %t1733 = getelementptr i64, ptr %t1725, i64 7
  store i64 %a7, ptr %t1733
  %t1734 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1725, ptr %overflow)
  %t1735 = call ptr @rt_alloc_words(i64 1)
  %t1736 = ptrtoint ptr %t1735 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_554" to i64), ptr %t1735
  %t1737 = or i64 %t1736, 4
  %t1738 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1738)
  %t1739 = and i64 %t1738, -8
  %t1740 = inttoptr i64 %t1739 to ptr
  %t1741 = load i64, ptr %t1740
  %t1742 = inttoptr i64 %t1741 to ptr
  %t1743 = musttail call fastcc i64 %t1742(i64 %t1738, i64 4, i64 %t1737, i64 %a0, i64 %a1, i64 %t1734, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1743
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1744 = call ptr @rt_alloc_words(i64 1)
  %t1745 = ptrtoint ptr %t1744 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_554" to i64), ptr %t1744
  %t1746 = or i64 %t1745, 4
  %t1747 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1747)
  %t1748 = and i64 %t1747, -8
  %t1749 = inttoptr i64 %t1748 to ptr
  %t1750 = load i64, ptr %t1749
  %t1751 = inttoptr i64 %t1750 to ptr
  %t1752 = musttail call fastcc i64 %t1751(i64 %t1747, i64 4, i64 %t1746, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1752
}

define fastcc i64 @"scheme.base:code_564"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1757 = icmp eq i64 %argc, 2
  br i1 %t1757, label %argok451, label %arityerr450
arityerr450:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok451:
  %t1758 = or i64 %a0, %a1
  %t1759 = and i64 %t1758, 7
  %t1760 = icmp eq i64 %t1759, 0
  br i1 %t1760, label %fixfast452, label %fixslow453
fixfast452:
  %t1761 = icmp slt i64 %a0, %a1
  %t1762 = select i1 %t1761, i64 257, i64 1
  br label %fixmerge454
fixslow453:
  %t1763 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge454
fixmerge454:
  %t1764 = phi i64 [ %t1762, %fixfast452 ], [ %t1763, %fixslow453 ]
  %t1765 = icmp ne i64 %t1764, 1
  br i1 %t1765, label %then455, label %else456
then455:
  ret i64 257
else456:
  %t1766 = or i64 %a0, %a1
  %t1767 = and i64 %t1766, 7
  %t1768 = icmp eq i64 %t1767, 0
  br i1 %t1768, label %fixfast457, label %fixslow458
fixfast457:
  %t1769 = icmp eq i64 %a0, %a1
  %t1770 = select i1 %t1769, i64 257, i64 1
  br label %fixmerge459
fixslow458:
  %t1771 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge459
fixmerge459:
  %t1772 = phi i64 [ %t1770, %fixfast457 ], [ %t1771, %fixslow458 ]
  ret i64 %t1772
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1773 = icmp sge i64 %argc, 2
  br i1 %t1773, label %argok461, label %arityerr460
arityerr460:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok461:
  %t1774 = call ptr @rt_alloc_words(i64 8)
  %t1775 = getelementptr i64, ptr %t1774, i64 0
  store i64 %a0, ptr %t1775
  %t1776 = getelementptr i64, ptr %t1774, i64 1
  store i64 %a1, ptr %t1776
  %t1777 = getelementptr i64, ptr %t1774, i64 2
  store i64 %a2, ptr %t1777
  %t1778 = getelementptr i64, ptr %t1774, i64 3
  store i64 %a3, ptr %t1778
  %t1779 = getelementptr i64, ptr %t1774, i64 4
  store i64 %a4, ptr %t1779
  %t1780 = getelementptr i64, ptr %t1774, i64 5
  store i64 %a5, ptr %t1780
  %t1781 = getelementptr i64, ptr %t1774, i64 6
  store i64 %a6, ptr %t1781
  %t1782 = getelementptr i64, ptr %t1774, i64 7
  store i64 %a7, ptr %t1782
  %t1783 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1774, ptr %overflow)
  %t1784 = call ptr @rt_alloc_words(i64 1)
  %t1785 = ptrtoint ptr %t1784 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_564" to i64), ptr %t1784
  %t1786 = or i64 %t1785, 4
  %t1787 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1787)
  %t1788 = and i64 %t1787, -8
  %t1789 = inttoptr i64 %t1788 to ptr
  %t1790 = load i64, ptr %t1789
  %t1791 = inttoptr i64 %t1790 to ptr
  %t1792 = musttail call fastcc i64 %t1791(i64 %t1787, i64 4, i64 %t1786, i64 %a0, i64 %a1, i64 %t1783, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1792
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1793 = call ptr @rt_alloc_words(i64 1)
  %t1794 = ptrtoint ptr %t1793 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_564" to i64), ptr %t1793
  %t1795 = or i64 %t1794, 4
  %t1796 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1796)
  %t1797 = and i64 %t1796, -8
  %t1798 = inttoptr i64 %t1797 to ptr
  %t1799 = load i64, ptr %t1798
  %t1800 = inttoptr i64 %t1799 to ptr
  %t1801 = musttail call fastcc i64 %t1800(i64 %t1796, i64 4, i64 %t1795, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1801
}

define fastcc i64 @"scheme.base:code_574"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1806 = icmp eq i64 %argc, 2
  br i1 %t1806, label %argok463, label %arityerr462
arityerr462:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok463:
  %t1807 = or i64 %a1, %a0
  %t1808 = and i64 %t1807, 7
  %t1809 = icmp eq i64 %t1808, 0
  br i1 %t1809, label %fixfast464, label %fixslow465
fixfast464:
  %t1810 = icmp slt i64 %a1, %a0
  %t1811 = select i1 %t1810, i64 257, i64 1
  br label %fixmerge466
fixslow465:
  %t1812 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge466
fixmerge466:
  %t1813 = phi i64 [ %t1811, %fixfast464 ], [ %t1812, %fixslow465 ]
  %t1814 = icmp ne i64 %t1813, 1
  br i1 %t1814, label %then467, label %else468
then467:
  ret i64 257
else468:
  %t1815 = or i64 %a0, %a1
  %t1816 = and i64 %t1815, 7
  %t1817 = icmp eq i64 %t1816, 0
  br i1 %t1817, label %fixfast469, label %fixslow470
fixfast469:
  %t1818 = icmp eq i64 %a0, %a1
  %t1819 = select i1 %t1818, i64 257, i64 1
  br label %fixmerge471
fixslow470:
  %t1820 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge471
fixmerge471:
  %t1821 = phi i64 [ %t1819, %fixfast469 ], [ %t1820, %fixslow470 ]
  ret i64 %t1821
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1822 = icmp sge i64 %argc, 2
  br i1 %t1822, label %argok473, label %arityerr472
arityerr472:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok473:
  %t1823 = call ptr @rt_alloc_words(i64 8)
  %t1824 = getelementptr i64, ptr %t1823, i64 0
  store i64 %a0, ptr %t1824
  %t1825 = getelementptr i64, ptr %t1823, i64 1
  store i64 %a1, ptr %t1825
  %t1826 = getelementptr i64, ptr %t1823, i64 2
  store i64 %a2, ptr %t1826
  %t1827 = getelementptr i64, ptr %t1823, i64 3
  store i64 %a3, ptr %t1827
  %t1828 = getelementptr i64, ptr %t1823, i64 4
  store i64 %a4, ptr %t1828
  %t1829 = getelementptr i64, ptr %t1823, i64 5
  store i64 %a5, ptr %t1829
  %t1830 = getelementptr i64, ptr %t1823, i64 6
  store i64 %a6, ptr %t1830
  %t1831 = getelementptr i64, ptr %t1823, i64 7
  store i64 %a7, ptr %t1831
  %t1832 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1823, ptr %overflow)
  %t1833 = call ptr @rt_alloc_words(i64 1)
  %t1834 = ptrtoint ptr %t1833 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_574" to i64), ptr %t1833
  %t1835 = or i64 %t1834, 4
  %t1836 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1836)
  %t1837 = and i64 %t1836, -8
  %t1838 = inttoptr i64 %t1837 to ptr
  %t1839 = load i64, ptr %t1838
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = musttail call fastcc i64 %t1840(i64 %t1836, i64 4, i64 %t1835, i64 %a0, i64 %a1, i64 %t1832, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1841
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1842 = call ptr @rt_alloc_words(i64 1)
  %t1843 = ptrtoint ptr %t1842 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_574" to i64), ptr %t1842
  %t1844 = or i64 %t1843, 4
  %t1845 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1845)
  %t1846 = and i64 %t1845, -8
  %t1847 = inttoptr i64 %t1846 to ptr
  %t1848 = load i64, ptr %t1847
  %t1849 = inttoptr i64 %t1848 to ptr
  %t1850 = musttail call fastcc i64 %t1849(i64 %t1845, i64 4, i64 %t1844, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1850
}

define fastcc i64 @"scheme.base:code_587"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1855 = icmp eq i64 %argc, 2
  br i1 %t1855, label %argok475, label %arityerr474
arityerr474:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok475:
  %t1856 = and i64 %self, -8
  %t1857 = inttoptr i64 %t1856 to ptr
  %t1858 = getelementptr i64, ptr %t1857, i64 1
  %t1859 = load i64, ptr %t1858
  %t1860 = or i64 %a0, %t1859
  %t1861 = and i64 %t1860, 7
  %t1862 = icmp eq i64 %t1861, 0
  br i1 %t1862, label %fixfast476, label %fixslow477
fixfast476:
  %t1863 = icmp slt i64 %a0, %t1859
  %t1864 = select i1 %t1863, i64 257, i64 1
  br label %fixmerge478
fixslow477:
  %t1865 = call i64 @rt_lt(i64 %a0, i64 %t1859)
  br label %fixmerge478
fixmerge478:
  %t1866 = phi i64 [ %t1864, %fixfast476 ], [ %t1865, %fixslow477 ]
  %t1867 = icmp ne i64 %t1866, 1
  br i1 %t1867, label %then479, label %else480
then479:
  ret i64 %a1
else480:
  %t1868 = or i64 %a0, 8
  %t1869 = and i64 %t1868, 7
  %t1870 = icmp eq i64 %t1869, 0
  br i1 %t1870, label %fixfast481, label %fixslow482
fixfast481:
  %t1871 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1872 = extractvalue {i64, i1} %t1871, 0
  %t1873 = extractvalue {i64, i1} %t1871, 1
  br i1 %t1873, label %fixslow482, label %fixmerge483
fixslow482:
  %t1874 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge483
fixmerge483:
  %t1875 = phi i64 [ %t1872, %fixfast481 ], [ %t1874, %fixslow482 ]
  %t1876 = and i64 %self, -8
  %t1877 = inttoptr i64 %t1876 to ptr
  %t1878 = getelementptr i64, ptr %t1877, i64 3
  %t1879 = load i64, ptr %t1878
  %t1880 = call i64 @rt_string_ref(i64 %t1879, i64 %a0)
  %t1881 = call i64 @rt_cons(i64 %t1880, i64 %a1)
  %t1882 = musttail call fastcc i64 @"scheme.base:code_587"(i64 %self, i64 2, i64 %t1875, i64 %t1881, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1882
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1883 = icmp sge i64 %argc, 1
  br i1 %t1883, label %argok485, label %arityerr484
arityerr484:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok485:
  %t1884 = call ptr @rt_alloc_words(i64 8)
  %t1885 = getelementptr i64, ptr %t1884, i64 0
  store i64 %a0, ptr %t1885
  %t1886 = getelementptr i64, ptr %t1884, i64 1
  store i64 %a1, ptr %t1886
  %t1887 = getelementptr i64, ptr %t1884, i64 2
  store i64 %a2, ptr %t1887
  %t1888 = getelementptr i64, ptr %t1884, i64 3
  store i64 %a3, ptr %t1888
  %t1889 = getelementptr i64, ptr %t1884, i64 4
  store i64 %a4, ptr %t1889
  %t1890 = getelementptr i64, ptr %t1884, i64 5
  store i64 %a5, ptr %t1890
  %t1891 = getelementptr i64, ptr %t1884, i64 6
  store i64 %a6, ptr %t1891
  %t1892 = getelementptr i64, ptr %t1884, i64 7
  store i64 %a7, ptr %t1892
  %t1893 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t1884, ptr %overflow)
  %t1894 = call i64 @rt_string_length(i64 %a0)
  %t1895 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1895)
  %t1896 = and i64 %t1895, -8
  %t1897 = inttoptr i64 %t1896 to ptr
  %t1898 = load i64, ptr %t1897
  %t1899 = inttoptr i64 %t1898 to ptr
  %t1900 = call fastcc i64%t1899(i64 %t1895, i64 1, i64 %t1893, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1901 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1901)
  %t1902 = and i64 %t1901, -8
  %t1903 = inttoptr i64 %t1902 to ptr
  %t1904 = load i64, ptr %t1903
  %t1905 = inttoptr i64 %t1904 to ptr
  %t1906 = call fastcc i64%t1905(i64 %t1901, i64 2, i64 %t1893, i64 %t1894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1907 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1908 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1908)
  %t1909 = and i64 %t1908, -8
  %t1910 = inttoptr i64 %t1909 to ptr
  %t1911 = load i64, ptr %t1910
  %t1912 = inttoptr i64 %t1911 to ptr
  %t1913 = call fastcc i64%t1912(i64 %t1908, i64 4, i64 %t1907, i64 %t1900, i64 %t1906, i64 %t1894, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1914 = call ptr @rt_alloc_words(i64 4)
  %t1915 = ptrtoint ptr %t1914 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_587" to i64), ptr %t1914
  %t1916 = or i64 %t1915, 4
  %t1917 = getelementptr i64, ptr %t1914, i64 1
  store i64 %t1900, ptr %t1917
  %t1918 = getelementptr i64, ptr %t1914, i64 2
  store i64 %t1916, ptr %t1918
  %t1919 = getelementptr i64, ptr %t1914, i64 3
  store i64 %a0, ptr %t1919
  %t1920 = or i64 %t1906, 8
  %t1921 = and i64 %t1920, 7
  %t1922 = icmp eq i64 %t1921, 0
  br i1 %t1922, label %fixfast486, label %fixslow487
fixfast486:
  %t1923 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1906, i64 8)
  %t1924 = extractvalue {i64, i1} %t1923, 0
  %t1925 = extractvalue {i64, i1} %t1923, 1
  br i1 %t1925, label %fixslow487, label %fixmerge488
fixslow487:
  %t1926 = call i64 @rt_sub(i64 %t1906, i64 8)
  br label %fixmerge488
fixmerge488:
  %t1927 = phi i64 [ %t1924, %fixfast486 ], [ %t1926, %fixslow487 ]
  %t1928 = musttail call fastcc i64 @"scheme.base:code_587"(i64 %t1916, i64 2, i64 %t1927, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1928
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1929 = call i64 @rt_string_length(i64 %a0)
  %t1930 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1930)
  %t1931 = and i64 %t1930, -8
  %t1932 = inttoptr i64 %t1931 to ptr
  %t1933 = load i64, ptr %t1932
  %t1934 = inttoptr i64 %t1933 to ptr
  %t1935 = call fastcc i64%t1934(i64 %t1930, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1936 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1936)
  %t1937 = and i64 %t1936, -8
  %t1938 = inttoptr i64 %t1937 to ptr
  %t1939 = load i64, ptr %t1938
  %t1940 = inttoptr i64 %t1939 to ptr
  %t1941 = call fastcc i64%t1940(i64 %t1936, i64 2, i64 2, i64 %t1929, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1942 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1943 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1943)
  %t1944 = and i64 %t1943, -8
  %t1945 = inttoptr i64 %t1944 to ptr
  %t1946 = load i64, ptr %t1945
  %t1947 = inttoptr i64 %t1946 to ptr
  %t1948 = call fastcc i64%t1947(i64 %t1943, i64 4, i64 %t1942, i64 %t1935, i64 %t1941, i64 %t1929, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1949 = call ptr @rt_alloc_words(i64 4)
  %t1950 = ptrtoint ptr %t1949 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_587" to i64), ptr %t1949
  %t1951 = or i64 %t1950, 4
  %t1952 = getelementptr i64, ptr %t1949, i64 1
  store i64 %t1935, ptr %t1952
  %t1953 = getelementptr i64, ptr %t1949, i64 2
  store i64 %t1951, ptr %t1953
  %t1954 = getelementptr i64, ptr %t1949, i64 3
  store i64 %a0, ptr %t1954
  %t1955 = or i64 %t1941, 8
  %t1956 = and i64 %t1955, 7
  %t1957 = icmp eq i64 %t1956, 0
  br i1 %t1957, label %fixfast489, label %fixslow490
fixfast489:
  %t1958 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1941, i64 8)
  %t1959 = extractvalue {i64, i1} %t1958, 0
  %t1960 = extractvalue {i64, i1} %t1958, 1
  br i1 %t1960, label %fixslow490, label %fixmerge491
fixslow490:
  %t1961 = call i64 @rt_sub(i64 %t1941, i64 8)
  br label %fixmerge491
fixmerge491:
  %t1962 = phi i64 [ %t1959, %fixfast489 ], [ %t1961, %fixslow490 ]
  %t1963 = musttail call fastcc i64 @"scheme.base:code_587"(i64 %t1951, i64 2, i64 %t1962, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1963
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1968 = icmp eq i64 %argc, 2
  br i1 %t1968, label %argok493, label %arityerr492
arityerr492:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok493:
  %t1969 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1969)
  %t1970 = and i64 %t1969, -8
  %t1971 = inttoptr i64 %t1970 to ptr
  %t1972 = load i64, ptr %t1971
  %t1973 = inttoptr i64 %t1972 to ptr
  %t1974 = musttail call fastcc i64 %t1973(i64 %t1969, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1974
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1979 = icmp eq i64 %argc, 1
  br i1 %t1979, label %argok495, label %arityerr494
arityerr494:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok495:
  %t1980 = or i64 %a0, 80
  %t1981 = and i64 %t1980, 7
  %t1982 = icmp eq i64 %t1981, 0
  br i1 %t1982, label %fixfast496, label %fixslow497
fixfast496:
  %t1983 = icmp slt i64 %a0, 80
  %t1984 = select i1 %t1983, i64 257, i64 1
  br label %fixmerge498
fixslow497:
  %t1985 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge498
fixmerge498:
  %t1986 = phi i64 [ %t1984, %fixfast496 ], [ %t1985, %fixslow497 ]
  %t1987 = icmp ne i64 %t1986, 1
  br i1 %t1987, label %then499, label %else500
then499:
  %t1988 = or i64 384, %a0
  %t1989 = and i64 %t1988, 7
  %t1990 = icmp eq i64 %t1989, 0
  br i1 %t1990, label %fixfast501, label %fixslow502
fixfast501:
  %t1991 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1992 = extractvalue {i64, i1} %t1991, 0
  %t1993 = extractvalue {i64, i1} %t1991, 1
  br i1 %t1993, label %fixslow502, label %fixmerge503
fixslow502:
  %t1994 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge503
fixmerge503:
  %t1995 = phi i64 [ %t1992, %fixfast501 ], [ %t1994, %fixslow502 ]
  %t1996 = call i64 @rt_integer_to_char(i64 %t1995)
  ret i64 %t1996
else500:
  %t1997 = or i64 696, %a0
  %t1998 = and i64 %t1997, 7
  %t1999 = icmp eq i64 %t1998, 0
  br i1 %t1999, label %fixfast504, label %fixslow505
fixfast504:
  %t2000 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t2001 = extractvalue {i64, i1} %t2000, 0
  %t2002 = extractvalue {i64, i1} %t2000, 1
  br i1 %t2002, label %fixslow505, label %fixmerge506
fixslow505:
  %t2003 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge506
fixmerge506:
  %t2004 = phi i64 [ %t2001, %fixfast504 ], [ %t2003, %fixslow505 ]
  %t2005 = call i64 @rt_integer_to_char(i64 %t2004)
  ret i64 %t2005
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2010 = icmp eq i64 %argc, 3
  br i1 %t2010, label %argok508, label %arityerr507
arityerr507:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok508:
  %t2011 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t2012 = or i64 0, %t2011
  %t2013 = and i64 %t2012, 7
  %t2014 = icmp eq i64 %t2013, 0
  br i1 %t2014, label %fixfast509, label %fixslow510
fixfast509:
  %t2015 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t2011)
  %t2016 = extractvalue {i64, i1} %t2015, 0
  %t2017 = extractvalue {i64, i1} %t2015, 1
  br i1 %t2017, label %fixslow510, label %fixmerge511
fixslow510:
  %t2018 = call i64 @rt_sub(i64 0, i64 %t2011)
  br label %fixmerge511
fixmerge511:
  %t2019 = phi i64 [ %t2016, %fixfast509 ], [ %t2018, %fixslow510 ]
  %t2020 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t2020)
  %t2021 = and i64 %t2020, -8
  %t2022 = inttoptr i64 %t2021 to ptr
  %t2023 = load i64, ptr %t2022
  %t2024 = inttoptr i64 %t2023 to ptr
  %t2025 = call fastcc i64%t2024(i64 %t2020, i64 1, i64 %t2019, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2026 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t2027 = or i64 %t2026, 0
  %t2028 = and i64 %t2027, 7
  %t2029 = icmp eq i64 %t2028, 0
  br i1 %t2029, label %fixfast512, label %fixslow513
fixfast512:
  %t2030 = icmp eq i64 %t2026, 0
  %t2031 = select i1 %t2030, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t2032 = call i64 @rt_num_eq(i64 %t2026, i64 0)
  br label %fixmerge514
fixmerge514:
  %t2033 = phi i64 [ %t2031, %fixfast512 ], [ %t2032, %fixslow513 ]
  %t2034 = icmp ne i64 %t2033, 1
  br i1 %t2034, label %then515, label %else516
then515:
  %t2035 = call i64 @rt_cons(i64 %t2025, i64 %a2)
  ret i64 %t2035
else516:
  %t2036 = call i64 @rt_cons(i64 %t2025, i64 %a2)
  %t2037 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2037)
  %t2038 = and i64 %t2037, -8
  %t2039 = inttoptr i64 %t2038 to ptr
  %t2040 = load i64, ptr %t2039
  %t2041 = inttoptr i64 %t2040 to ptr
  %t2042 = musttail call fastcc i64 %t2041(i64 %t2037, i64 3, i64 %t2026, i64 %a1, i64 %t2036, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2042
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2047 = icmp eq i64 %argc, 1
  br i1 %t2047, label %argok518, label %arityerr517
arityerr517:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok518:
  %t2048 = or i64 %a0, 80
  %t2049 = and i64 %t2048, 7
  %t2050 = icmp eq i64 %t2049, 0
  br i1 %t2050, label %fixfast519, label %fixslow520
fixfast519:
  %t2051 = icmp eq i64 %a0, 80
  %t2052 = select i1 %t2051, i64 257, i64 1
  br label %fixmerge521
fixslow520:
  %t2053 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge521
fixmerge521:
  %t2054 = phi i64 [ %t2052, %fixfast519 ], [ %t2053, %fixslow520 ]
  %t2055 = icmp ne i64 %t2054, 1
  br i1 %t2055, label %then522, label %else523
then522:
  ret i64 257
else523:
  %t2056 = or i64 %a0, 128
  %t2057 = and i64 %t2056, 7
  %t2058 = icmp eq i64 %t2057, 0
  br i1 %t2058, label %fixfast524, label %fixslow525
fixfast524:
  %t2059 = icmp eq i64 %a0, 128
  %t2060 = select i1 %t2059, i64 257, i64 1
  br label %fixmerge526
fixslow525:
  %t2061 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge526
fixmerge526:
  %t2062 = phi i64 [ %t2060, %fixfast524 ], [ %t2061, %fixslow525 ]
  %t2063 = icmp ne i64 %t2062, 1
  br i1 %t2063, label %then527, label %else528
then527:
  ret i64 257
else528:
  %t2064 = or i64 %a0, 64
  %t2065 = and i64 %t2064, 7
  %t2066 = icmp eq i64 %t2065, 0
  br i1 %t2066, label %fixfast529, label %fixslow530
fixfast529:
  %t2067 = icmp eq i64 %a0, 64
  %t2068 = select i1 %t2067, i64 257, i64 1
  br label %fixmerge531
fixslow530:
  %t2069 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge531
fixmerge531:
  %t2070 = phi i64 [ %t2068, %fixfast529 ], [ %t2069, %fixslow530 ]
  %t2071 = icmp ne i64 %t2070, 1
  br i1 %t2071, label %then532, label %else533
then532:
  ret i64 257
else533:
  %t2072 = or i64 %a0, 16
  %t2073 = and i64 %t2072, 7
  %t2074 = icmp eq i64 %t2073, 0
  br i1 %t2074, label %fixfast534, label %fixslow535
fixfast534:
  %t2075 = icmp eq i64 %a0, 16
  %t2076 = select i1 %t2075, i64 257, i64 1
  br label %fixmerge536
fixslow535:
  %t2077 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge536
fixmerge536:
  %t2078 = phi i64 [ %t2076, %fixfast534 ], [ %t2077, %fixslow535 ]
  ret i64 %t2078
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2083 = icmp sge i64 %argc, 1
  br i1 %t2083, label %argok538, label %arityerr537
arityerr537:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok538:
  %t2084 = call ptr @rt_alloc_words(i64 8)
  %t2085 = getelementptr i64, ptr %t2084, i64 0
  store i64 %a0, ptr %t2085
  %t2086 = getelementptr i64, ptr %t2084, i64 1
  store i64 %a1, ptr %t2086
  %t2087 = getelementptr i64, ptr %t2084, i64 2
  store i64 %a2, ptr %t2087
  %t2088 = getelementptr i64, ptr %t2084, i64 3
  store i64 %a3, ptr %t2088
  %t2089 = getelementptr i64, ptr %t2084, i64 4
  store i64 %a4, ptr %t2089
  %t2090 = getelementptr i64, ptr %t2084, i64 5
  store i64 %a5, ptr %t2090
  %t2091 = getelementptr i64, ptr %t2084, i64 6
  store i64 %a6, ptr %t2091
  %t2092 = getelementptr i64, ptr %t2084, i64 7
  store i64 %a7, ptr %t2092
  %t2093 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2084, ptr %overflow)
  %t2094 = call i64 @rt_null_p(i64 %t2093)
  %t2095 = icmp ne i64 %t2094, 1
  br i1 %t2095, label %then539, label %else540
then539:
  br label %merge541
else540:
  %t2096 = call i64 @rt_car(i64 %t2093)
  br label %merge541
merge541:
  %t2097 = phi i64 [ 80, %then539 ], [ %t2096, %else540 ]
  %t2098 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2098)
  %t2099 = and i64 %t2098, -8
  %t2100 = inttoptr i64 %t2099 to ptr
  %t2101 = load i64, ptr %t2100
  %t2102 = inttoptr i64 %t2101 to ptr
  %t2103 = call fastcc i64%t2102(i64 %t2098, i64 1, i64 %t2097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2104 = icmp ne i64 %t2103, 1
  br i1 %t2104, label %then542, label %else543
then542:
  %t2105 = call i64 @rt_exact_p(i64 %a0)
  %t2106 = icmp ne i64 %t2105, 1
  br i1 %t2106, label %then544, label %else545
then544:
  %t2107 = or i64 %a0, 0
  %t2108 = and i64 %t2107, 7
  %t2109 = icmp eq i64 %t2108, 0
  br i1 %t2109, label %fixfast546, label %fixslow547
fixfast546:
  %t2110 = icmp eq i64 %a0, 0
  %t2111 = select i1 %t2110, i64 257, i64 1
  br label %fixmerge548
fixslow547:
  %t2112 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge548
fixmerge548:
  %t2113 = phi i64 [ %t2111, %fixfast546 ], [ %t2112, %fixslow547 ]
  %t2114 = icmp ne i64 %t2113, 1
  br i1 %t2114, label %then549, label %else550
then549:
  %t2115 = call i64 @rt_make_string(ptr @.str.lit.6, i64 1)
  ret i64 %t2115
else550:
  %t2116 = or i64 %a0, 0
  %t2117 = and i64 %t2116, 7
  %t2118 = icmp eq i64 %t2117, 0
  br i1 %t2118, label %fixfast551, label %fixslow552
fixfast551:
  %t2119 = icmp slt i64 %a0, 0
  %t2120 = select i1 %t2119, i64 257, i64 1
  br label %fixmerge553
fixslow552:
  %t2121 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge553
fixmerge553:
  %t2122 = phi i64 [ %t2120, %fixfast551 ], [ %t2121, %fixslow552 ]
  %t2123 = icmp ne i64 %t2122, 1
  br i1 %t2123, label %then554, label %else555
then554:
  %t2124 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2124)
  %t2125 = and i64 %t2124, -8
  %t2126 = inttoptr i64 %t2125 to ptr
  %t2127 = load i64, ptr %t2126
  %t2128 = inttoptr i64 %t2127 to ptr
  %t2129 = call fastcc i64%t2128(i64 %t2124, i64 3, i64 %a0, i64 %t2097, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2130 = call i64 @rt_cons(i64 11529, i64 %t2129)
  %t2131 = call i64 @rt_list_to_string(i64 %t2130)
  ret i64 %t2131
else555:
  %t2132 = or i64 0, %a0
  %t2133 = and i64 %t2132, 7
  %t2134 = icmp eq i64 %t2133, 0
  br i1 %t2134, label %fixfast556, label %fixslow557
fixfast556:
  %t2135 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2136 = extractvalue {i64, i1} %t2135, 0
  %t2137 = extractvalue {i64, i1} %t2135, 1
  br i1 %t2137, label %fixslow557, label %fixmerge558
fixslow557:
  %t2138 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge558
fixmerge558:
  %t2139 = phi i64 [ %t2136, %fixfast556 ], [ %t2138, %fixslow557 ]
  %t2140 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2140)
  %t2141 = and i64 %t2140, -8
  %t2142 = inttoptr i64 %t2141 to ptr
  %t2143 = load i64, ptr %t2142
  %t2144 = inttoptr i64 %t2143 to ptr
  %t2145 = call fastcc i64%t2144(i64 %t2140, i64 3, i64 %t2139, i64 %t2097, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2146 = call i64 @rt_list_to_string(i64 %t2145)
  ret i64 %t2146
else545:
  %t2147 = or i64 %t2097, 80
  %t2148 = and i64 %t2147, 7
  %t2149 = icmp eq i64 %t2148, 0
  br i1 %t2149, label %fixfast559, label %fixslow560
fixfast559:
  %t2150 = icmp eq i64 %t2097, 80
  %t2151 = select i1 %t2150, i64 257, i64 1
  br label %fixmerge561
fixslow560:
  %t2152 = call i64 @rt_num_eq(i64 %t2097, i64 80)
  br label %fixmerge561
fixmerge561:
  %t2153 = phi i64 [ %t2151, %fixfast559 ], [ %t2152, %fixslow560 ]
  %t2154 = icmp ne i64 %t2153, 1
  br i1 %t2154, label %then562, label %else563
then562:
  %t2155 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2155
else563:
  %t2156 = call i64 @rt_make_string(ptr @.str.lit.7, i64 54)
  %t2157 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2157)
  %t2158 = and i64 %t2157, -8
  %t2159 = inttoptr i64 %t2158 to ptr
  %t2160 = load i64, ptr %t2159
  %t2161 = inttoptr i64 %t2160 to ptr
  %t2162 = musttail call fastcc i64 %t2161(i64 %t2157, i64 2, i64 %t2156, i64 %t2097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2162
else543:
  %t2163 = call i64 @rt_make_string(ptr @.str.lit.8, i64 33)
  %t2164 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2164)
  %t2165 = and i64 %t2164, -8
  %t2166 = inttoptr i64 %t2165 to ptr
  %t2167 = load i64, ptr %t2166
  %t2168 = inttoptr i64 %t2167 to ptr
  %t2169 = musttail call fastcc i64 %t2168(i64 %t2164, i64 2, i64 %t2163, i64 %t2097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2169
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2170 = call i64 @rt_null_p(i64 2)
  %t2171 = icmp ne i64 %t2170, 1
  br i1 %t2171, label %then564, label %else565
then564:
  br label %merge566
else565:
  %t2172 = call i64 @rt_car(i64 2)
  br label %merge566
merge566:
  %t2173 = phi i64 [ 80, %then564 ], [ %t2172, %else565 ]
  %t2174 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2174)
  %t2175 = and i64 %t2174, -8
  %t2176 = inttoptr i64 %t2175 to ptr
  %t2177 = load i64, ptr %t2176
  %t2178 = inttoptr i64 %t2177 to ptr
  %t2179 = call fastcc i64%t2178(i64 %t2174, i64 1, i64 %t2173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2180 = icmp ne i64 %t2179, 1
  br i1 %t2180, label %then567, label %else568
then567:
  %t2181 = call i64 @rt_exact_p(i64 %a0)
  %t2182 = icmp ne i64 %t2181, 1
  br i1 %t2182, label %then569, label %else570
then569:
  %t2183 = or i64 %a0, 0
  %t2184 = and i64 %t2183, 7
  %t2185 = icmp eq i64 %t2184, 0
  br i1 %t2185, label %fixfast571, label %fixslow572
fixfast571:
  %t2186 = icmp eq i64 %a0, 0
  %t2187 = select i1 %t2186, i64 257, i64 1
  br label %fixmerge573
fixslow572:
  %t2188 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge573
fixmerge573:
  %t2189 = phi i64 [ %t2187, %fixfast571 ], [ %t2188, %fixslow572 ]
  %t2190 = icmp ne i64 %t2189, 1
  br i1 %t2190, label %then574, label %else575
then574:
  %t2191 = call i64 @rt_make_string(ptr @.str.lit.9, i64 1)
  ret i64 %t2191
else575:
  %t2192 = or i64 %a0, 0
  %t2193 = and i64 %t2192, 7
  %t2194 = icmp eq i64 %t2193, 0
  br i1 %t2194, label %fixfast576, label %fixslow577
fixfast576:
  %t2195 = icmp slt i64 %a0, 0
  %t2196 = select i1 %t2195, i64 257, i64 1
  br label %fixmerge578
fixslow577:
  %t2197 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge578
fixmerge578:
  %t2198 = phi i64 [ %t2196, %fixfast576 ], [ %t2197, %fixslow577 ]
  %t2199 = icmp ne i64 %t2198, 1
  br i1 %t2199, label %then579, label %else580
then579:
  %t2200 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2200)
  %t2201 = and i64 %t2200, -8
  %t2202 = inttoptr i64 %t2201 to ptr
  %t2203 = load i64, ptr %t2202
  %t2204 = inttoptr i64 %t2203 to ptr
  %t2205 = call fastcc i64%t2204(i64 %t2200, i64 3, i64 %a0, i64 %t2173, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2206 = call i64 @rt_cons(i64 11529, i64 %t2205)
  %t2207 = call i64 @rt_list_to_string(i64 %t2206)
  ret i64 %t2207
else580:
  %t2208 = or i64 0, %a0
  %t2209 = and i64 %t2208, 7
  %t2210 = icmp eq i64 %t2209, 0
  br i1 %t2210, label %fixfast581, label %fixslow582
fixfast581:
  %t2211 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2212 = extractvalue {i64, i1} %t2211, 0
  %t2213 = extractvalue {i64, i1} %t2211, 1
  br i1 %t2213, label %fixslow582, label %fixmerge583
fixslow582:
  %t2214 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge583
fixmerge583:
  %t2215 = phi i64 [ %t2212, %fixfast581 ], [ %t2214, %fixslow582 ]
  %t2216 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2216)
  %t2217 = and i64 %t2216, -8
  %t2218 = inttoptr i64 %t2217 to ptr
  %t2219 = load i64, ptr %t2218
  %t2220 = inttoptr i64 %t2219 to ptr
  %t2221 = call fastcc i64%t2220(i64 %t2216, i64 3, i64 %t2215, i64 %t2173, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2222 = call i64 @rt_list_to_string(i64 %t2221)
  ret i64 %t2222
else570:
  %t2223 = or i64 %t2173, 80
  %t2224 = and i64 %t2223, 7
  %t2225 = icmp eq i64 %t2224, 0
  br i1 %t2225, label %fixfast584, label %fixslow585
fixfast584:
  %t2226 = icmp eq i64 %t2173, 80
  %t2227 = select i1 %t2226, i64 257, i64 1
  br label %fixmerge586
fixslow585:
  %t2228 = call i64 @rt_num_eq(i64 %t2173, i64 80)
  br label %fixmerge586
fixmerge586:
  %t2229 = phi i64 [ %t2227, %fixfast584 ], [ %t2228, %fixslow585 ]
  %t2230 = icmp ne i64 %t2229, 1
  br i1 %t2230, label %then587, label %else588
then587:
  %t2231 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2231
else588:
  %t2232 = call i64 @rt_make_string(ptr @.str.lit.10, i64 54)
  %t2233 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2233)
  %t2234 = and i64 %t2233, -8
  %t2235 = inttoptr i64 %t2234 to ptr
  %t2236 = load i64, ptr %t2235
  %t2237 = inttoptr i64 %t2236 to ptr
  %t2238 = musttail call fastcc i64 %t2237(i64 %t2233, i64 2, i64 %t2232, i64 %t2173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2238
else568:
  %t2239 = call i64 @rt_make_string(ptr @.str.lit.11, i64 33)
  %t2240 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2240)
  %t2241 = and i64 %t2240, -8
  %t2242 = inttoptr i64 %t2241 to ptr
  %t2243 = load i64, ptr %t2242
  %t2244 = inttoptr i64 %t2243 to ptr
  %t2245 = musttail call fastcc i64 %t2244(i64 %t2240, i64 2, i64 %t2239, i64 %t2173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2245
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2250 = icmp sge i64 %argc, 1
  br i1 %t2250, label %argok590, label %arityerr589
arityerr589:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok590:
  %t2251 = call ptr @rt_alloc_words(i64 8)
  %t2252 = getelementptr i64, ptr %t2251, i64 0
  store i64 %a0, ptr %t2252
  %t2253 = getelementptr i64, ptr %t2251, i64 1
  store i64 %a1, ptr %t2253
  %t2254 = getelementptr i64, ptr %t2251, i64 2
  store i64 %a2, ptr %t2254
  %t2255 = getelementptr i64, ptr %t2251, i64 3
  store i64 %a3, ptr %t2255
  %t2256 = getelementptr i64, ptr %t2251, i64 4
  store i64 %a4, ptr %t2256
  %t2257 = getelementptr i64, ptr %t2251, i64 5
  store i64 %a5, ptr %t2257
  %t2258 = getelementptr i64, ptr %t2251, i64 6
  store i64 %a6, ptr %t2258
  %t2259 = getelementptr i64, ptr %t2251, i64 7
  store i64 %a7, ptr %t2259
  %t2260 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2251, ptr %overflow)
  %t2261 = call i64 @rt_null_p(i64 %t2260)
  %t2262 = icmp ne i64 %t2261, 1
  br i1 %t2262, label %then591, label %else592
then591:
  br label %merge593
else592:
  %t2263 = call i64 @rt_car(i64 %t2260)
  br label %merge593
merge593:
  %t2264 = phi i64 [ 80, %then591 ], [ %t2263, %else592 ]
  %t2265 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2265)
  %t2266 = and i64 %t2265, -8
  %t2267 = inttoptr i64 %t2266 to ptr
  %t2268 = load i64, ptr %t2267
  %t2269 = inttoptr i64 %t2268 to ptr
  %t2270 = call fastcc i64%t2269(i64 %t2265, i64 1, i64 %t2264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2271 = icmp ne i64 %t2270, 1
  br i1 %t2271, label %then594, label %else595
then594:
  %t2272 = load i64, ptr @"emit.internal:rd-number"
  %t2273 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2272, i64 2, i64 %a0, i64 %t2264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2274 = call i64 @rt_symbol_p(i64 %t2273)
  %t2275 = icmp ne i64 %t2274, 1
  br i1 %t2275, label %then596, label %else597
then596:
  ret i64 1
else597:
  ret i64 %t2273
else595:
  %t2276 = call i64 @rt_make_string(ptr @.str.lit.12, i64 33)
  %t2277 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2277)
  %t2278 = and i64 %t2277, -8
  %t2279 = inttoptr i64 %t2278 to ptr
  %t2280 = load i64, ptr %t2279
  %t2281 = inttoptr i64 %t2280 to ptr
  %t2282 = musttail call fastcc i64 %t2281(i64 %t2277, i64 2, i64 %t2276, i64 %t2264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2282
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2283 = call i64 @rt_null_p(i64 2)
  %t2284 = icmp ne i64 %t2283, 1
  br i1 %t2284, label %then598, label %else599
then598:
  br label %merge600
else599:
  %t2285 = call i64 @rt_car(i64 2)
  br label %merge600
merge600:
  %t2286 = phi i64 [ 80, %then598 ], [ %t2285, %else599 ]
  %t2287 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2287)
  %t2288 = and i64 %t2287, -8
  %t2289 = inttoptr i64 %t2288 to ptr
  %t2290 = load i64, ptr %t2289
  %t2291 = inttoptr i64 %t2290 to ptr
  %t2292 = call fastcc i64%t2291(i64 %t2287, i64 1, i64 %t2286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2293 = icmp ne i64 %t2292, 1
  br i1 %t2293, label %then601, label %else602
then601:
  %t2294 = load i64, ptr @"emit.internal:rd-number"
  %t2295 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2294, i64 2, i64 %a0, i64 %t2286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2296 = call i64 @rt_symbol_p(i64 %t2295)
  %t2297 = icmp ne i64 %t2296, 1
  br i1 %t2297, label %then603, label %else604
then603:
  ret i64 1
else604:
  ret i64 %t2295
else602:
  %t2298 = call i64 @rt_make_string(ptr @.str.lit.13, i64 33)
  %t2299 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2299)
  %t2300 = and i64 %t2299, -8
  %t2301 = inttoptr i64 %t2300 to ptr
  %t2302 = load i64, ptr %t2301
  %t2303 = inttoptr i64 %t2302 to ptr
  %t2304 = musttail call fastcc i64 %t2303(i64 %t2299, i64 2, i64 %t2298, i64 %t2286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2304
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2309 = icmp eq i64 %argc, 3
  br i1 %t2309, label %argok606, label %arityerr605
arityerr605:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok606:
  %t2310 = call i64 @rt_string_p(i64 %a1)
  %t2311 = icmp ne i64 %t2310, 1
  br i1 %t2311, label %then607, label %else608
then607:
  %t2312 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2313 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2313)
  %t2314 = and i64 %t2313, -8
  %t2315 = inttoptr i64 %t2314 to ptr
  %t2316 = load i64, ptr %t2315
  %t2317 = inttoptr i64 %t2316 to ptr
  %t2318 = musttail call fastcc i64 %t2317(i64 %t2313, i64 1, i64 %t2312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2318
else608:
  %t2319 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2320 = call i64 @rt_make_string(ptr @.str.lit.14, i64 2)
  %t2321 = call i64 @rt_car(i64 %a2)
  %t2322 = call i64 @rt_string_append(i64 %t2320, i64 %t2321)
  %t2323 = call i64 @rt_string_append(i64 %t2319, i64 %t2322)
  %t2324 = call i64 @rt_cdr(i64 %a2)
  %t2325 = call i64 @rt_make_error_object_kind(i64 %t2323, i64 %t2324, i64 %a0)
  %t2326 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2326)
  %t2327 = and i64 %t2326, -8
  %t2328 = inttoptr i64 %t2327 to ptr
  %t2329 = load i64, ptr %t2328
  %t2330 = inttoptr i64 %t2329 to ptr
  %t2331 = musttail call fastcc i64 %t2330(i64 %t2326, i64 1, i64 %t2325, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2331
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2336 = icmp sge i64 %argc, 1
  br i1 %t2336, label %argok610, label %arityerr609
arityerr609:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok610:
  %t2337 = call ptr @rt_alloc_words(i64 8)
  %t2338 = getelementptr i64, ptr %t2337, i64 0
  store i64 %a0, ptr %t2338
  %t2339 = getelementptr i64, ptr %t2337, i64 1
  store i64 %a1, ptr %t2339
  %t2340 = getelementptr i64, ptr %t2337, i64 2
  store i64 %a2, ptr %t2340
  %t2341 = getelementptr i64, ptr %t2337, i64 3
  store i64 %a3, ptr %t2341
  %t2342 = getelementptr i64, ptr %t2337, i64 4
  store i64 %a4, ptr %t2342
  %t2343 = getelementptr i64, ptr %t2337, i64 5
  store i64 %a5, ptr %t2343
  %t2344 = getelementptr i64, ptr %t2337, i64 6
  store i64 %a6, ptr %t2344
  %t2345 = getelementptr i64, ptr %t2337, i64 7
  store i64 %a7, ptr %t2345
  %t2346 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2337, ptr %overflow)
  %t2347 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2348 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2348)
  %t2349 = and i64 %t2348, -8
  %t2350 = inttoptr i64 %t2349 to ptr
  %t2351 = load i64, ptr %t2350
  %t2352 = inttoptr i64 %t2351 to ptr
  %t2353 = musttail call fastcc i64 %t2352(i64 %t2348, i64 3, i64 %t2347, i64 %a0, i64 %t2346, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2353
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2354 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2355 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2355)
  %t2356 = and i64 %t2355, -8
  %t2357 = inttoptr i64 %t2356 to ptr
  %t2358 = load i64, ptr %t2357
  %t2359 = inttoptr i64 %t2358 to ptr
  %t2360 = musttail call fastcc i64 %t2359(i64 %t2355, i64 3, i64 %t2354, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2360
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2365 = icmp sge i64 %argc, 1
  br i1 %t2365, label %argok612, label %arityerr611
arityerr611:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok612:
  %t2366 = call ptr @rt_alloc_words(i64 8)
  %t2367 = getelementptr i64, ptr %t2366, i64 0
  store i64 %a0, ptr %t2367
  %t2368 = getelementptr i64, ptr %t2366, i64 1
  store i64 %a1, ptr %t2368
  %t2369 = getelementptr i64, ptr %t2366, i64 2
  store i64 %a2, ptr %t2369
  %t2370 = getelementptr i64, ptr %t2366, i64 3
  store i64 %a3, ptr %t2370
  %t2371 = getelementptr i64, ptr %t2366, i64 4
  store i64 %a4, ptr %t2371
  %t2372 = getelementptr i64, ptr %t2366, i64 5
  store i64 %a5, ptr %t2372
  %t2373 = getelementptr i64, ptr %t2366, i64 6
  store i64 %a6, ptr %t2373
  %t2374 = getelementptr i64, ptr %t2366, i64 7
  store i64 %a7, ptr %t2374
  %t2375 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2366, ptr %overflow)
  %t2376 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2377 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2377)
  %t2378 = and i64 %t2377, -8
  %t2379 = inttoptr i64 %t2378 to ptr
  %t2380 = load i64, ptr %t2379
  %t2381 = inttoptr i64 %t2380 to ptr
  %t2382 = musttail call fastcc i64 %t2381(i64 %t2377, i64 3, i64 %t2376, i64 %a0, i64 %t2375, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2382
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2383 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2384 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2384)
  %t2385 = and i64 %t2384, -8
  %t2386 = inttoptr i64 %t2385 to ptr
  %t2387 = load i64, ptr %t2386
  %t2388 = inttoptr i64 %t2387 to ptr
  %t2389 = musttail call fastcc i64 %t2388(i64 %t2384, i64 3, i64 %t2383, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2389
}

define fastcc i64 @"scheme.base:code_639"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2395 = icmp eq i64 %argc, 0
  br i1 %t2395, label %argok614, label %arityerr613
arityerr613:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok614:
  %t2396 = call i64 @rt_trap_object()
  %t2397 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2397)
  %t2398 = and i64 %t2397, -8
  %t2399 = inttoptr i64 %t2398 to ptr
  %t2400 = load i64, ptr %t2399
  %t2401 = inttoptr i64 %t2400 to ptr
  %t2402 = musttail call fastcc i64 %t2401(i64 %t2397, i64 1, i64 %t2396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2402
}

define fastcc i64 @"scheme.base:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2408 = icmp eq i64 %argc, 1
  br i1 %t2408, label %argok616, label %arityerr615
arityerr615:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok616:
  %t2409 = load i64, ptr @"scheme.base:*winds*"
  %t2410 = call i64 @rt_eq_p(i64 %t2409, i64 %a0)
  %t2411 = icmp ne i64 %t2410, 1
  br i1 %t2411, label %then617, label %else618
then617:
  ret i64 257
else618:
  %t2412 = load i64, ptr @"scheme.base:*winds*"
  %t2413 = call i64 @rt_null_p(i64 %t2412)
  %t2414 = icmp ne i64 %t2413, 1
  br i1 %t2414, label %then619, label %else620
then619:
  ret i64 257
else620:
  %t2415 = load i64, ptr @"scheme.base:*winds*"
  %t2416 = call i64 @rt_car(i64 %t2415)
  %t2417 = load i64, ptr @"scheme.base:*winds*"
  %t2418 = call i64 @rt_cdr(i64 %t2417)
  %t2419 = call i64 @rt_root(i64 %t2418)
  store i64 %t2419, ptr @"scheme.base:*winds*"
  %t2420 = call i64 @rt_cdr(i64 %t2416)
  call void @rt_check_callable(i64 %t2420)
  %t2421 = and i64 %t2420, -8
  %t2422 = inttoptr i64 %t2421 to ptr
  %t2423 = load i64, ptr %t2422
  %t2424 = inttoptr i64 %t2423 to ptr
  %t2425 = call fastcc i64%t2424(i64 %t2420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2426 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2426)
  %t2427 = and i64 %t2426, -8
  %t2428 = inttoptr i64 %t2427 to ptr
  %t2429 = load i64, ptr %t2428
  %t2430 = inttoptr i64 %t2429 to ptr
  %t2431 = musttail call fastcc i64 %t2430(i64 %t2426, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2431
}

define fastcc i64 @"scheme.base:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2436 = icmp eq i64 %argc, 0
  br i1 %t2436, label %argok622, label %arityerr621
arityerr621:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok622:
  %t2437 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2437)
  %t2438 = and i64 %t2437, -8
  %t2439 = inttoptr i64 %t2438 to ptr
  %t2440 = load i64, ptr %t2439
  %t2441 = inttoptr i64 %t2440 to ptr
  %t2442 = musttail call fastcc i64 %t2441(i64 %t2437, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2442
}

define fastcc i64 @"scheme.base:code_652"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2447 = icmp sge i64 %argc, 0
  br i1 %t2447, label %argok624, label %arityerr623
arityerr623:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok624:
  %t2448 = call ptr @rt_alloc_words(i64 8)
  %t2449 = getelementptr i64, ptr %t2448, i64 0
  store i64 %a0, ptr %t2449
  %t2450 = getelementptr i64, ptr %t2448, i64 1
  store i64 %a1, ptr %t2450
  %t2451 = getelementptr i64, ptr %t2448, i64 2
  store i64 %a2, ptr %t2451
  %t2452 = getelementptr i64, ptr %t2448, i64 3
  store i64 %a3, ptr %t2452
  %t2453 = getelementptr i64, ptr %t2448, i64 4
  store i64 %a4, ptr %t2453
  %t2454 = getelementptr i64, ptr %t2448, i64 5
  store i64 %a5, ptr %t2454
  %t2455 = getelementptr i64, ptr %t2448, i64 6
  store i64 %a6, ptr %t2455
  %t2456 = getelementptr i64, ptr %t2448, i64 7
  store i64 %a7, ptr %t2456
  %t2457 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2448, ptr %overflow)
  %t2458 = load i64, ptr @"scheme.base:*winds*"
  %t2459 = call i64 @rt_cdr(i64 %t2458)
  %t2460 = call i64 @rt_root(i64 %t2459)
  store i64 %t2460, ptr @"scheme.base:*winds*"
  %t2461 = and i64 %self, -8
  %t2462 = inttoptr i64 %t2461 to ptr
  %t2463 = getelementptr i64, ptr %t2462, i64 1
  %t2464 = load i64, ptr %t2463
  call void @rt_check_callable(i64 %t2464)
  %t2465 = and i64 %t2464, -8
  %t2466 = inttoptr i64 %t2465 to ptr
  %t2467 = load i64, ptr %t2466
  %t2468 = inttoptr i64 %t2467 to ptr
  %t2469 = call fastcc i64%t2468(i64 %t2464, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2470 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2470)
  %t2471 = and i64 %t2470, -8
  %t2472 = inttoptr i64 %t2471 to ptr
  %t2473 = load i64, ptr %t2472
  %t2474 = inttoptr i64 %t2473 to ptr
  %t2475 = call i64 @rt_list_length(i64 %t2457)
  %t2476 = add i64 0, %t2475
  %t2477 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2457, i64 8)
  %t2489 = getelementptr i64, ptr %t2477, i64 0
  %t2481 = load i64, ptr %t2489
  %t2490 = getelementptr i64, ptr %t2477, i64 1
  %t2482 = load i64, ptr %t2490
  %t2491 = getelementptr i64, ptr %t2477, i64 2
  %t2483 = load i64, ptr %t2491
  %t2492 = getelementptr i64, ptr %t2477, i64 3
  %t2484 = load i64, ptr %t2492
  %t2493 = getelementptr i64, ptr %t2477, i64 4
  %t2485 = load i64, ptr %t2493
  %t2494 = getelementptr i64, ptr %t2477, i64 5
  %t2486 = load i64, ptr %t2494
  %t2495 = getelementptr i64, ptr %t2477, i64 6
  %t2487 = load i64, ptr %t2495
  %t2496 = getelementptr i64, ptr %t2477, i64 7
  %t2488 = load i64, ptr %t2496
  %t2478 = icmp sgt i64 %t2476, 8
  %t2479 = getelementptr i64, ptr %t2477, i64 8
  %t2480 = select i1 %t2478, ptr %t2479, ptr null
  %t2497 = musttail call fastcc i64 %t2474(i64 %t2470, i64 %t2476, i64 %t2481, i64 %t2482, i64 %t2483, i64 %t2484, i64 %t2485, i64 %t2486, i64 %t2487, i64 %t2488, ptr %t2480)
  ret i64 %t2497
}

define fastcc i64 @"min-entry:$scheme.base$ccode_652"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2498 = load i64, ptr @"scheme.base:*winds*"
  %t2499 = call i64 @rt_cdr(i64 %t2498)
  %t2500 = call i64 @rt_root(i64 %t2499)
  store i64 %t2500, ptr @"scheme.base:*winds*"
  %t2501 = and i64 %self, -8
  %t2502 = inttoptr i64 %t2501 to ptr
  %t2503 = getelementptr i64, ptr %t2502, i64 1
  %t2504 = load i64, ptr %t2503
  call void @rt_check_callable(i64 %t2504)
  %t2505 = and i64 %t2504, -8
  %t2506 = inttoptr i64 %t2505 to ptr
  %t2507 = load i64, ptr %t2506
  %t2508 = inttoptr i64 %t2507 to ptr
  %t2509 = call fastcc i64%t2508(i64 %t2504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2510 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2510)
  %t2511 = and i64 %t2510, -8
  %t2512 = inttoptr i64 %t2511 to ptr
  %t2513 = load i64, ptr %t2512
  %t2514 = inttoptr i64 %t2513 to ptr
  %t2515 = call i64 @rt_list_length(i64 2)
  %t2516 = add i64 0, %t2515
  %t2517 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2529 = getelementptr i64, ptr %t2517, i64 0
  %t2521 = load i64, ptr %t2529
  %t2530 = getelementptr i64, ptr %t2517, i64 1
  %t2522 = load i64, ptr %t2530
  %t2531 = getelementptr i64, ptr %t2517, i64 2
  %t2523 = load i64, ptr %t2531
  %t2532 = getelementptr i64, ptr %t2517, i64 3
  %t2524 = load i64, ptr %t2532
  %t2533 = getelementptr i64, ptr %t2517, i64 4
  %t2525 = load i64, ptr %t2533
  %t2534 = getelementptr i64, ptr %t2517, i64 5
  %t2526 = load i64, ptr %t2534
  %t2535 = getelementptr i64, ptr %t2517, i64 6
  %t2527 = load i64, ptr %t2535
  %t2536 = getelementptr i64, ptr %t2517, i64 7
  %t2528 = load i64, ptr %t2536
  %t2518 = icmp sgt i64 %t2516, 8
  %t2519 = getelementptr i64, ptr %t2517, i64 8
  %t2520 = select i1 %t2518, ptr %t2519, ptr null
  %t2537 = musttail call fastcc i64 %t2514(i64 %t2510, i64 %t2516, i64 %t2521, i64 %t2522, i64 %t2523, i64 %t2524, i64 %t2525, i64 %t2526, i64 %t2527, i64 %t2528, ptr %t2520)
  ret i64 %t2537
}

define fastcc i64 @"scheme.base:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2538 = icmp eq i64 %argc, 3
  br i1 %t2538, label %argok626, label %arityerr625
arityerr625:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok626:
  call void @rt_check_callable(i64 %a0)
  %t2539 = and i64 %a0, -8
  %t2540 = inttoptr i64 %t2539 to ptr
  %t2541 = load i64, ptr %t2540
  %t2542 = inttoptr i64 %t2541 to ptr
  %t2543 = call fastcc i64%t2542(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2544 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t2545 = load i64, ptr @"scheme.base:*winds*"
  %t2546 = call i64 @rt_cons(i64 %t2544, i64 %t2545)
  %t2547 = call i64 @rt_root(i64 %t2546)
  store i64 %t2547, ptr @"scheme.base:*winds*"
  %t2548 = call ptr @rt_alloc_words(i64 2)
  %t2549 = ptrtoint ptr %t2548 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_652" to i64), ptr %t2548
  %t2550 = getelementptr i64, ptr %t2548, i64 1
  store i64 %a2, ptr %t2550
  %t2551 = or i64 %t2549, 4
  %t2552 = load i64, ptr @"scheme.base:call-with-values"
  call void @rt_check_callable(i64 %t2552)
  %t2553 = and i64 %t2552, -8
  %t2554 = inttoptr i64 %t2553 to ptr
  %t2555 = load i64, ptr %t2554
  %t2556 = inttoptr i64 %t2555 to ptr
  %t2557 = musttail call fastcc i64 %t2556(i64 %t2552, i64 2, i64 %a1, i64 %t2551, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2557
}

define fastcc i64 @"scheme.base:code_661"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2562 = icmp sge i64 %argc, 0
  br i1 %t2562, label %argok628, label %arityerr627
arityerr627:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok628:
  %t2563 = call ptr @rt_alloc_words(i64 8)
  %t2564 = getelementptr i64, ptr %t2563, i64 0
  store i64 %a0, ptr %t2564
  %t2565 = getelementptr i64, ptr %t2563, i64 1
  store i64 %a1, ptr %t2565
  %t2566 = getelementptr i64, ptr %t2563, i64 2
  store i64 %a2, ptr %t2566
  %t2567 = getelementptr i64, ptr %t2563, i64 3
  store i64 %a3, ptr %t2567
  %t2568 = getelementptr i64, ptr %t2563, i64 4
  store i64 %a4, ptr %t2568
  %t2569 = getelementptr i64, ptr %t2563, i64 5
  store i64 %a5, ptr %t2569
  %t2570 = getelementptr i64, ptr %t2563, i64 6
  store i64 %a6, ptr %t2570
  %t2571 = getelementptr i64, ptr %t2563, i64 7
  store i64 %a7, ptr %t2571
  %t2572 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2563, ptr %overflow)
  %t2573 = and i64 %self, -8
  %t2574 = inttoptr i64 %t2573 to ptr
  %t2575 = getelementptr i64, ptr %t2574, i64 1
  %t2576 = load i64, ptr %t2575
  %t2577 = call i64 @rt_escape_live_p(i64 %t2576)
  %t2578 = icmp ne i64 %t2577, 1
  br i1 %t2578, label %then629, label %else630
then629:
  %t2579 = and i64 %self, -8
  %t2580 = inttoptr i64 %t2579 to ptr
  %t2581 = getelementptr i64, ptr %t2580, i64 2
  %t2582 = load i64, ptr %t2581
  %t2583 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2583)
  %t2584 = and i64 %t2583, -8
  %t2585 = inttoptr i64 %t2584 to ptr
  %t2586 = load i64, ptr %t2585
  %t2587 = inttoptr i64 %t2586 to ptr
  %t2588 = call fastcc i64%t2587(i64 %t2583, i64 1, i64 %t2582, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2589 = and i64 %self, -8
  %t2590 = inttoptr i64 %t2589 to ptr
  %t2591 = getelementptr i64, ptr %t2590, i64 1
  %t2592 = load i64, ptr %t2591
  %t2593 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2593)
  %t2594 = and i64 %t2593, -8
  %t2595 = inttoptr i64 %t2594 to ptr
  %t2596 = load i64, ptr %t2595
  %t2597 = inttoptr i64 %t2596 to ptr
  %t2598 = call i64 @rt_list_length(i64 %t2572)
  %t2599 = add i64 0, %t2598
  %t2600 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2572, i64 8)
  %t2612 = getelementptr i64, ptr %t2600, i64 0
  %t2604 = load i64, ptr %t2612
  %t2613 = getelementptr i64, ptr %t2600, i64 1
  %t2605 = load i64, ptr %t2613
  %t2614 = getelementptr i64, ptr %t2600, i64 2
  %t2606 = load i64, ptr %t2614
  %t2615 = getelementptr i64, ptr %t2600, i64 3
  %t2607 = load i64, ptr %t2615
  %t2616 = getelementptr i64, ptr %t2600, i64 4
  %t2608 = load i64, ptr %t2616
  %t2617 = getelementptr i64, ptr %t2600, i64 5
  %t2609 = load i64, ptr %t2617
  %t2618 = getelementptr i64, ptr %t2600, i64 6
  %t2610 = load i64, ptr %t2618
  %t2619 = getelementptr i64, ptr %t2600, i64 7
  %t2611 = load i64, ptr %t2619
  %t2601 = icmp sgt i64 %t2599, 8
  %t2602 = getelementptr i64, ptr %t2600, i64 8
  %t2603 = select i1 %t2601, ptr %t2602, ptr null
  %t2620 = call fastcc i64%t2597(i64 %t2593, i64 %t2599, i64 %t2604, i64 %t2605, i64 %t2606, i64 %t2607, i64 %t2608, i64 %t2609, i64 %t2610, i64 %t2611, ptr %t2603)
  %t2621 = call i64 @rt_escape_to(i64 %t2592, i64 %t2620)
  br label %merge631
else630:
  br label %merge631
merge631:
  %t2622 = phi i64 [ %t2621, %then629 ], [ 1, %else630 ]
  %t2623 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2624 = call i64 @rt_make_string(ptr @.str.lit.18, i64 39)
  %t2625 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2625)
  %t2626 = and i64 %t2625, -8
  %t2627 = inttoptr i64 %t2626 to ptr
  %t2628 = load i64, ptr %t2627
  %t2629 = inttoptr i64 %t2628 to ptr
  %t2630 = musttail call fastcc i64 %t2629(i64 %t2625, i64 2, i64 %t2623, i64 %t2624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2630
}

define fastcc i64 @"min-entry:$scheme.base$ccode_661"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2631 = and i64 %self, -8
  %t2632 = inttoptr i64 %t2631 to ptr
  %t2633 = getelementptr i64, ptr %t2632, i64 1
  %t2634 = load i64, ptr %t2633
  %t2635 = call i64 @rt_escape_live_p(i64 %t2634)
  %t2636 = icmp ne i64 %t2635, 1
  br i1 %t2636, label %then632, label %else633
then632:
  %t2637 = and i64 %self, -8
  %t2638 = inttoptr i64 %t2637 to ptr
  %t2639 = getelementptr i64, ptr %t2638, i64 2
  %t2640 = load i64, ptr %t2639
  %t2641 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2641)
  %t2642 = and i64 %t2641, -8
  %t2643 = inttoptr i64 %t2642 to ptr
  %t2644 = load i64, ptr %t2643
  %t2645 = inttoptr i64 %t2644 to ptr
  %t2646 = call fastcc i64%t2645(i64 %t2641, i64 1, i64 %t2640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2647 = and i64 %self, -8
  %t2648 = inttoptr i64 %t2647 to ptr
  %t2649 = getelementptr i64, ptr %t2648, i64 1
  %t2650 = load i64, ptr %t2649
  %t2651 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2651)
  %t2652 = and i64 %t2651, -8
  %t2653 = inttoptr i64 %t2652 to ptr
  %t2654 = load i64, ptr %t2653
  %t2655 = inttoptr i64 %t2654 to ptr
  %t2656 = call i64 @rt_list_length(i64 2)
  %t2657 = add i64 0, %t2656
  %t2658 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2670 = getelementptr i64, ptr %t2658, i64 0
  %t2662 = load i64, ptr %t2670
  %t2671 = getelementptr i64, ptr %t2658, i64 1
  %t2663 = load i64, ptr %t2671
  %t2672 = getelementptr i64, ptr %t2658, i64 2
  %t2664 = load i64, ptr %t2672
  %t2673 = getelementptr i64, ptr %t2658, i64 3
  %t2665 = load i64, ptr %t2673
  %t2674 = getelementptr i64, ptr %t2658, i64 4
  %t2666 = load i64, ptr %t2674
  %t2675 = getelementptr i64, ptr %t2658, i64 5
  %t2667 = load i64, ptr %t2675
  %t2676 = getelementptr i64, ptr %t2658, i64 6
  %t2668 = load i64, ptr %t2676
  %t2677 = getelementptr i64, ptr %t2658, i64 7
  %t2669 = load i64, ptr %t2677
  %t2659 = icmp sgt i64 %t2657, 8
  %t2660 = getelementptr i64, ptr %t2658, i64 8
  %t2661 = select i1 %t2659, ptr %t2660, ptr null
  %t2678 = call fastcc i64%t2655(i64 %t2651, i64 %t2657, i64 %t2662, i64 %t2663, i64 %t2664, i64 %t2665, i64 %t2666, i64 %t2667, i64 %t2668, i64 %t2669, ptr %t2661)
  %t2679 = call i64 @rt_escape_to(i64 %t2650, i64 %t2678)
  br label %merge634
else633:
  br label %merge634
merge634:
  %t2680 = phi i64 [ %t2679, %then632 ], [ 1, %else633 ]
  %t2681 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2682 = call i64 @rt_make_string(ptr @.str.lit.19, i64 39)
  %t2683 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2683)
  %t2684 = and i64 %t2683, -8
  %t2685 = inttoptr i64 %t2684 to ptr
  %t2686 = load i64, ptr %t2685
  %t2687 = inttoptr i64 %t2686 to ptr
  %t2688 = musttail call fastcc i64 %t2687(i64 %t2683, i64 2, i64 %t2681, i64 %t2682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2688
}

define fastcc i64 @"scheme.base:code_659"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2689 = icmp eq i64 %argc, 0
  br i1 %t2689, label %argok636, label %arityerr635
arityerr635:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok636:
  %t2690 = call i64 @rt_escape_frame()
  %t2691 = and i64 %self, -8
  %t2692 = inttoptr i64 %t2691 to ptr
  %t2693 = getelementptr i64, ptr %t2692, i64 2
  %t2694 = load i64, ptr %t2693
  %t2695 = call ptr @rt_alloc_words(i64 3)
  %t2696 = ptrtoint ptr %t2695 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_661" to i64), ptr %t2695
  %t2697 = getelementptr i64, ptr %t2695, i64 1
  store i64 %t2690, ptr %t2697
  %t2698 = getelementptr i64, ptr %t2695, i64 2
  store i64 %t2694, ptr %t2698
  %t2699 = or i64 %t2696, 4
  %t2700 = and i64 %self, -8
  %t2701 = inttoptr i64 %t2700 to ptr
  %t2702 = getelementptr i64, ptr %t2701, i64 1
  %t2703 = load i64, ptr %t2702
  call void @rt_check_callable(i64 %t2703)
  %t2704 = and i64 %t2703, -8
  %t2705 = inttoptr i64 %t2704 to ptr
  %t2706 = load i64, ptr %t2705
  %t2707 = inttoptr i64 %t2706 to ptr
  %t2708 = musttail call fastcc i64 %t2707(i64 %t2703, i64 1, i64 %t2699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2708
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2709 = icmp eq i64 %argc, 1
  br i1 %t2709, label %argok638, label %arityerr637
arityerr637:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok638:
  %t2710 = load i64, ptr @"scheme.base:*winds*"
  %t2711 = call ptr @rt_alloc_words(i64 3)
  %t2712 = ptrtoint ptr %t2711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_659" to i64), ptr %t2711
  %t2713 = getelementptr i64, ptr %t2711, i64 1
  store i64 %a0, ptr %t2713
  %t2714 = getelementptr i64, ptr %t2711, i64 2
  store i64 %t2710, ptr %t2714
  %t2715 = or i64 %t2712, 4
  %t2716 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2715)
  %t2717 = call i64 @rt_cdr(i64 %t2716)
  ret i64 %t2717
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2722 = icmp eq i64 %argc, 1
  br i1 %t2722, label %argok640, label %arityerr639
arityerr639:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok640:
  %t2723 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2723)
  %t2724 = and i64 %t2723, -8
  %t2725 = inttoptr i64 %t2724 to ptr
  %t2726 = load i64, ptr %t2725
  %t2727 = inttoptr i64 %t2726 to ptr
  %t2728 = musttail call fastcc i64 %t2727(i64 %t2723, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2728
}

define fastcc i64 @"scheme.base:code_669"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2733 = icmp eq i64 %argc, 0
  br i1 %t2733, label %argok642, label %arityerr641
arityerr641:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok642:
  %t2734 = and i64 %self, -8
  %t2735 = inttoptr i64 %t2734 to ptr
  %t2736 = getelementptr i64, ptr %t2735, i64 1
  %t2737 = load i64, ptr %t2736
  %t2738 = and i64 %self, -8
  %t2739 = inttoptr i64 %t2738 to ptr
  %t2740 = getelementptr i64, ptr %t2739, i64 2
  %t2741 = load i64, ptr %t2740
  %t2742 = call i64 @rt_cons(i64 %t2737, i64 %t2741)
  %t2743 = call i64 @rt_root(i64 %t2742)
  store i64 %t2743, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_671"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2744 = icmp eq i64 %argc, 0
  br i1 %t2744, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok644:
  %t2745 = and i64 %self, -8
  %t2746 = inttoptr i64 %t2745 to ptr
  %t2747 = getelementptr i64, ptr %t2746, i64 1
  %t2748 = load i64, ptr %t2747
  %t2749 = call i64 @rt_root(i64 %t2748)
  store i64 %t2749, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2750 = icmp eq i64 %argc, 2
  br i1 %t2750, label %argok646, label %arityerr645
arityerr645:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok646:
  %t2751 = load i64, ptr @"scheme.base:*handlers*"
  %t2752 = call ptr @rt_alloc_words(i64 3)
  %t2753 = ptrtoint ptr %t2752 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_669" to i64), ptr %t2752
  %t2754 = getelementptr i64, ptr %t2752, i64 1
  store i64 %a0, ptr %t2754
  %t2755 = getelementptr i64, ptr %t2752, i64 2
  store i64 %t2751, ptr %t2755
  %t2756 = or i64 %t2753, 4
  %t2757 = call ptr @rt_alloc_words(i64 2)
  %t2758 = ptrtoint ptr %t2757 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_671" to i64), ptr %t2757
  %t2759 = getelementptr i64, ptr %t2757, i64 1
  store i64 %t2751, ptr %t2759
  %t2760 = or i64 %t2758, 4
  %t2761 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2761)
  %t2762 = and i64 %t2761, -8
  %t2763 = inttoptr i64 %t2762 to ptr
  %t2764 = load i64, ptr %t2763
  %t2765 = inttoptr i64 %t2764 to ptr
  %t2766 = musttail call fastcc i64 %t2765(i64 %t2761, i64 3, i64 %t2756, i64 %a1, i64 %t2760, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2766
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2771 = icmp eq i64 %argc, 1
  br i1 %t2771, label %argok648, label %arityerr647
arityerr647:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok648:
  %t2772 = load i64, ptr @"scheme.base:*handlers*"
  %t2773 = call i64 @rt_null_p(i64 %t2772)
  %t2774 = icmp ne i64 %t2773, 1
  br i1 %t2774, label %then649, label %else650
then649:
  %t2775 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2775
else650:
  %t2776 = load i64, ptr @"scheme.base:*handlers*"
  %t2777 = call i64 @rt_car(i64 %t2776)
  %t2778 = load i64, ptr @"scheme.base:*handlers*"
  %t2779 = load i64, ptr @"scheme.base:*handlers*"
  %t2780 = call i64 @rt_cdr(i64 %t2779)
  %t2781 = call i64 @rt_root(i64 %t2780)
  store i64 %t2781, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2777)
  %t2782 = and i64 %t2777, -8
  %t2783 = inttoptr i64 %t2782 to ptr
  %t2784 = load i64, ptr %t2783
  %t2785 = inttoptr i64 %t2784 to ptr
  %t2786 = call fastcc i64%t2785(i64 %t2777, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2787 = call i64 @rt_root(i64 %t2778)
  store i64 %t2787, ptr @"scheme.base:*handlers*"
  %t2788 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2788
}

define fastcc i64 @"scheme.base:code_681"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2793 = icmp eq i64 %argc, 0
  br i1 %t2793, label %argok652, label %arityerr651
arityerr651:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok652:
  %t2794 = and i64 %self, -8
  %t2795 = inttoptr i64 %t2794 to ptr
  %t2796 = getelementptr i64, ptr %t2795, i64 1
  %t2797 = load i64, ptr %t2796
  %t2798 = call i64 @rt_cdr(i64 %t2797)
  %t2799 = call i64 @rt_root(i64 %t2798)
  store i64 %t2799, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_683"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2800 = icmp eq i64 %argc, 0
  br i1 %t2800, label %argok654, label %arityerr653
arityerr653:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok654:
  %t2801 = and i64 %self, -8
  %t2802 = inttoptr i64 %t2801 to ptr
  %t2803 = getelementptr i64, ptr %t2802, i64 2
  %t2804 = load i64, ptr %t2803
  %t2805 = and i64 %self, -8
  %t2806 = inttoptr i64 %t2805 to ptr
  %t2807 = getelementptr i64, ptr %t2806, i64 1
  %t2808 = load i64, ptr %t2807
  call void @rt_check_callable(i64 %t2808)
  %t2809 = and i64 %t2808, -8
  %t2810 = inttoptr i64 %t2809 to ptr
  %t2811 = load i64, ptr %t2810
  %t2812 = inttoptr i64 %t2811 to ptr
  %t2813 = musttail call fastcc i64 %t2812(i64 %t2808, i64 1, i64 %t2804, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2813
}

define fastcc i64 @"scheme.base:code_685"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2814 = icmp eq i64 %argc, 0
  br i1 %t2814, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok656:
  %t2815 = and i64 %self, -8
  %t2816 = inttoptr i64 %t2815 to ptr
  %t2817 = getelementptr i64, ptr %t2816, i64 1
  %t2818 = load i64, ptr %t2817
  %t2819 = call i64 @rt_root(i64 %t2818)
  store i64 %t2819, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2820 = icmp eq i64 %argc, 1
  br i1 %t2820, label %argok658, label %arityerr657
arityerr657:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok658:
  %t2821 = load i64, ptr @"scheme.base:*handlers*"
  %t2822 = call i64 @rt_null_p(i64 %t2821)
  %t2823 = icmp ne i64 %t2822, 1
  br i1 %t2823, label %then659, label %else660
then659:
  %t2824 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2824
else660:
  %t2825 = load i64, ptr @"scheme.base:*handlers*"
  %t2826 = call i64 @rt_car(i64 %t2825)
  %t2827 = load i64, ptr @"scheme.base:*handlers*"
  %t2828 = call ptr @rt_alloc_words(i64 2)
  %t2829 = ptrtoint ptr %t2828 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_681" to i64), ptr %t2828
  %t2830 = getelementptr i64, ptr %t2828, i64 1
  store i64 %t2827, ptr %t2830
  %t2831 = or i64 %t2829, 4
  %t2832 = call ptr @rt_alloc_words(i64 3)
  %t2833 = ptrtoint ptr %t2832 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_683" to i64), ptr %t2832
  %t2834 = getelementptr i64, ptr %t2832, i64 1
  store i64 %t2826, ptr %t2834
  %t2835 = getelementptr i64, ptr %t2832, i64 2
  store i64 %a0, ptr %t2835
  %t2836 = or i64 %t2833, 4
  %t2837 = call ptr @rt_alloc_words(i64 2)
  %t2838 = ptrtoint ptr %t2837 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_685" to i64), ptr %t2837
  %t2839 = getelementptr i64, ptr %t2837, i64 1
  store i64 %t2827, ptr %t2839
  %t2840 = or i64 %t2838, 4
  %t2841 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2841)
  %t2842 = and i64 %t2841, -8
  %t2843 = inttoptr i64 %t2842 to ptr
  %t2844 = load i64, ptr %t2843
  %t2845 = inttoptr i64 %t2844 to ptr
  %t2846 = musttail call fastcc i64 %t2845(i64 %t2841, i64 3, i64 %t2831, i64 %t2836, i64 %t2840, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2846
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2851 = icmp eq i64 %argc, 0
  br i1 %t2851, label %argok662, label %arityerr661
arityerr661:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok662:
  %t2852 = call i64 @rt_cons(i64 17, i64 17)
  %t2853 = call i64 @rt_intern(ptr @.str.sym.20)
  %t2854 = call i64 @rt_set_car(i64 %t2852, i64 %t2853)
  %t2855 = call i64 @rt_cons(i64 17, i64 17)
  %t2856 = call i64 @rt_intern(ptr @.str.sym.21)
  %t2857 = call i64 @rt_set_car(i64 %t2855, i64 %t2856)
  %t2858 = call i64 @rt_cons(i64 17, i64 17)
  %t2859 = call i64 @rt_intern(ptr @.str.sym.22)
  %t2860 = call i64 @rt_set_car(i64 %t2858, i64 %t2859)
  %t2861 = call i64 @rt_cons(i64 17, i64 17)
  %t2862 = call i64 @rt_intern(ptr @.str.sym.23)
  %t2863 = call i64 @rt_set_car(i64 %t2861, i64 %t2862)
  %t2864 = call i64 @rt_cons(i64 17, i64 17)
  %t2865 = call i64 @rt_intern(ptr @.str.sym.24)
  %t2866 = call i64 @rt_set_car(i64 %t2864, i64 %t2865)
  %t2867 = call i64 @rt_cons(i64 17, i64 17)
  %t2868 = call i64 @rt_intern(ptr @.str.sym.25)
  %t2869 = call i64 @rt_set_car(i64 %t2867, i64 %t2868)
  %t2870 = call i64 @rt_cons(i64 17, i64 17)
  %t2871 = call i64 @rt_intern(ptr @.str.sym.26)
  %t2872 = call i64 @rt_set_car(i64 %t2870, i64 %t2871)
  %t2873 = call i64 @rt_cons(i64 17, i64 17)
  %t2874 = call i64 @rt_intern(ptr @.str.sym.27)
  %t2875 = call i64 @rt_set_car(i64 %t2873, i64 %t2874)
  %t2876 = call i64 @rt_cons(i64 17, i64 17)
  %t2877 = call i64 @rt_intern(ptr @.str.sym.28)
  %t2878 = call i64 @rt_set_car(i64 %t2876, i64 %t2877)
  %t2879 = call i64 @rt_cons(i64 17, i64 17)
  %t2880 = call i64 @rt_intern(ptr @.str.sym.29)
  %t2881 = call i64 @rt_set_car(i64 %t2879, i64 %t2880)
  %t2882 = call i64 @rt_cons(i64 17, i64 17)
  %t2883 = call i64 @rt_intern(ptr @.str.sym.30)
  %t2884 = call i64 @rt_set_car(i64 %t2882, i64 %t2883)
  %t2885 = call i64 @rt_cons(i64 17, i64 17)
  %t2886 = call i64 @rt_intern(ptr @.str.sym.31)
  %t2887 = call i64 @rt_set_car(i64 %t2885, i64 %t2886)
  %t2888 = call i64 @rt_set_cdr(i64 %t2885, i64 2)
  %t2889 = call i64 @rt_set_cdr(i64 %t2882, i64 %t2885)
  %t2890 = call i64 @rt_set_cdr(i64 %t2879, i64 %t2882)
  %t2891 = call i64 @rt_set_cdr(i64 %t2876, i64 %t2879)
  %t2892 = call i64 @rt_set_cdr(i64 %t2873, i64 %t2876)
  %t2893 = call i64 @rt_set_cdr(i64 %t2870, i64 %t2873)
  %t2894 = call i64 @rt_set_cdr(i64 %t2867, i64 %t2870)
  %t2895 = call i64 @rt_set_cdr(i64 %t2864, i64 %t2867)
  %t2896 = call i64 @rt_set_cdr(i64 %t2861, i64 %t2864)
  %t2897 = call i64 @rt_set_cdr(i64 %t2858, i64 %t2861)
  %t2898 = call i64 @rt_set_cdr(i64 %t2855, i64 %t2858)
  %t2899 = call i64 @rt_set_cdr(i64 %t2852, i64 %t2855)
  %t2900 = load i64, ptr @"scheme.base:list-copy"
  call void @rt_check_callable(i64 %t2900)
  %t2901 = and i64 %t2900, -8
  %t2902 = inttoptr i64 %t2901 to ptr
  %t2903 = load i64, ptr %t2902
  %t2904 = inttoptr i64 %t2903 to ptr
  %t2905 = musttail call fastcc i64 %t2904(i64 %t2900, i64 1, i64 %t2852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2905
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2910 = icmp eq i64 %argc, 1
  br i1 %t2910, label %argok664, label %arityerr663
arityerr663:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok664:
  %t2911 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2911
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2916 = icmp eq i64 %argc, 1
  br i1 %t2916, label %argok666, label %arityerr665
arityerr665:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok666:
  %t2917 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2917
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2922 = icmp eq i64 %argc, 1
  br i1 %t2922, label %argok668, label %arityerr667
arityerr667:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok668:
  %t2923 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2923
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2928 = icmp eq i64 %argc, 1
  br i1 %t2928, label %argok670, label %arityerr669
arityerr669:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok670:
  %t2929 = call i64 @rt_error_object_p(i64 %a0)
  %t2930 = icmp ne i64 %t2929, 1
  br i1 %t2930, label %then671, label %else672
then671:
  %t2931 = call i64 @rt_error_object_kind(i64 %a0)
  %t2932 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2933 = call i64 @rt_eq_p(i64 %t2931, i64 %t2932)
  ret i64 %t2933
else672:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2938 = icmp eq i64 %argc, 1
  br i1 %t2938, label %argok674, label %arityerr673
arityerr673:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok674:
  %t2939 = call i64 @rt_error_object_p(i64 %a0)
  %t2940 = icmp ne i64 %t2939, 1
  br i1 %t2940, label %then675, label %else676
then675:
  %t2941 = call i64 @rt_error_object_kind(i64 %a0)
  %t2942 = call i64 @rt_intern(ptr @.str.sym.32)
  %t2943 = call i64 @rt_eq_p(i64 %t2941, i64 %t2942)
  ret i64 %t2943
else676:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_710"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2948 = icmp eq i64 %argc, 1
  br i1 %t2948, label %argok678, label %arityerr677
arityerr677:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok678:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_712"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2949 = icmp eq i64 %argc, 1
  br i1 %t2949, label %argok680, label %arityerr679
arityerr679:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok680:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2950 = icmp sge i64 %argc, 0
  br i1 %t2950, label %argok682, label %arityerr681
arityerr681:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok682:
  %t2951 = call ptr @rt_alloc_words(i64 8)
  %t2952 = getelementptr i64, ptr %t2951, i64 0
  store i64 %a0, ptr %t2952
  %t2953 = getelementptr i64, ptr %t2951, i64 1
  store i64 %a1, ptr %t2953
  %t2954 = getelementptr i64, ptr %t2951, i64 2
  store i64 %a2, ptr %t2954
  %t2955 = getelementptr i64, ptr %t2951, i64 3
  store i64 %a3, ptr %t2955
  %t2956 = getelementptr i64, ptr %t2951, i64 4
  store i64 %a4, ptr %t2956
  %t2957 = getelementptr i64, ptr %t2951, i64 5
  store i64 %a5, ptr %t2957
  %t2958 = getelementptr i64, ptr %t2951, i64 6
  store i64 %a6, ptr %t2958
  %t2959 = getelementptr i64, ptr %t2951, i64 7
  store i64 %a7, ptr %t2959
  %t2960 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2951, ptr %overflow)
  %t2961 = call i64 @rt_null_p(i64 %t2960)
  %t2962 = icmp ne i64 %t2961, 1
  br i1 %t2962, label %then683, label %else684
then683:
  %t2963 = and i64 %self, -8
  %t2964 = inttoptr i64 %t2963 to ptr
  %t2965 = getelementptr i64, ptr %t2964, i64 1
  %t2966 = load i64, ptr %t2965
  %t2967 = call i64 @rt_vector_ref(i64 %t2966, i64 0)
  ret i64 %t2967
else684:
  %t2968 = call i64 @rt_cdr(i64 %t2960)
  %t2969 = call i64 @rt_null_p(i64 %t2968)
  %t2970 = icmp ne i64 %t2969, 1
  br i1 %t2970, label %then685, label %else686
then685:
  %t2971 = and i64 %self, -8
  %t2972 = inttoptr i64 %t2971 to ptr
  %t2973 = getelementptr i64, ptr %t2972, i64 1
  %t2974 = load i64, ptr %t2973
  %t2975 = call i64 @rt_car(i64 %t2960)
  %t2976 = and i64 %self, -8
  %t2977 = inttoptr i64 %t2976 to ptr
  %t2978 = getelementptr i64, ptr %t2977, i64 2
  %t2979 = load i64, ptr %t2978
  call void @rt_check_callable(i64 %t2979)
  %t2980 = and i64 %t2979, -8
  %t2981 = inttoptr i64 %t2980 to ptr
  %t2982 = load i64, ptr %t2981
  %t2983 = inttoptr i64 %t2982 to ptr
  %t2984 = call fastcc i64%t2983(i64 %t2979, i64 1, i64 %t2975, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2985 = call i64 @rt_vector_set(i64 %t2974, i64 0, i64 %t2984)
  ret i64 %t2985
else686:
  %t2986 = and i64 %self, -8
  %t2987 = inttoptr i64 %t2986 to ptr
  %t2988 = getelementptr i64, ptr %t2987, i64 1
  %t2989 = load i64, ptr %t2988
  %t2990 = call i64 @rt_car(i64 %t2960)
  %t2991 = call i64 @rt_vector_set(i64 %t2989, i64 0, i64 %t2990)
  ret i64 %t2991
}

define fastcc i64 @"min-entry:$scheme.base$ccode_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2992 = call i64 @rt_null_p(i64 2)
  %t2993 = icmp ne i64 %t2992, 1
  br i1 %t2993, label %then687, label %else688
then687:
  %t2994 = and i64 %self, -8
  %t2995 = inttoptr i64 %t2994 to ptr
  %t2996 = getelementptr i64, ptr %t2995, i64 1
  %t2997 = load i64, ptr %t2996
  %t2998 = call i64 @rt_vector_ref(i64 %t2997, i64 0)
  ret i64 %t2998
else688:
  %t2999 = call i64 @rt_cdr(i64 2)
  %t3000 = call i64 @rt_null_p(i64 %t2999)
  %t3001 = icmp ne i64 %t3000, 1
  br i1 %t3001, label %then689, label %else690
then689:
  %t3002 = and i64 %self, -8
  %t3003 = inttoptr i64 %t3002 to ptr
  %t3004 = getelementptr i64, ptr %t3003, i64 1
  %t3005 = load i64, ptr %t3004
  %t3006 = call i64 @rt_car(i64 2)
  %t3007 = and i64 %self, -8
  %t3008 = inttoptr i64 %t3007 to ptr
  %t3009 = getelementptr i64, ptr %t3008, i64 2
  %t3010 = load i64, ptr %t3009
  call void @rt_check_callable(i64 %t3010)
  %t3011 = and i64 %t3010, -8
  %t3012 = inttoptr i64 %t3011 to ptr
  %t3013 = load i64, ptr %t3012
  %t3014 = inttoptr i64 %t3013 to ptr
  %t3015 = call fastcc i64%t3014(i64 %t3010, i64 1, i64 %t3006, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3016 = call i64 @rt_vector_set(i64 %t3005, i64 0, i64 %t3015)
  ret i64 %t3016
else690:
  %t3017 = and i64 %self, -8
  %t3018 = inttoptr i64 %t3017 to ptr
  %t3019 = getelementptr i64, ptr %t3018, i64 1
  %t3020 = load i64, ptr %t3019
  %t3021 = call i64 @rt_car(i64 2)
  %t3022 = call i64 @rt_vector_set(i64 %t3020, i64 0, i64 %t3021)
  ret i64 %t3022
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3023 = icmp sge i64 %argc, 1
  br i1 %t3023, label %argok692, label %arityerr691
arityerr691:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok692:
  %t3024 = call ptr @rt_alloc_words(i64 8)
  %t3025 = getelementptr i64, ptr %t3024, i64 0
  store i64 %a0, ptr %t3025
  %t3026 = getelementptr i64, ptr %t3024, i64 1
  store i64 %a1, ptr %t3026
  %t3027 = getelementptr i64, ptr %t3024, i64 2
  store i64 %a2, ptr %t3027
  %t3028 = getelementptr i64, ptr %t3024, i64 3
  store i64 %a3, ptr %t3028
  %t3029 = getelementptr i64, ptr %t3024, i64 4
  store i64 %a4, ptr %t3029
  %t3030 = getelementptr i64, ptr %t3024, i64 5
  store i64 %a5, ptr %t3030
  %t3031 = getelementptr i64, ptr %t3024, i64 6
  store i64 %a6, ptr %t3031
  %t3032 = getelementptr i64, ptr %t3024, i64 7
  store i64 %a7, ptr %t3032
  %t3033 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3024, ptr %overflow)
  %t3034 = call i64 @rt_null_p(i64 %t3033)
  %t3035 = icmp ne i64 %t3034, 1
  br i1 %t3035, label %then693, label %else694
then693:
  %t3036 = call ptr @rt_alloc_words(i64 1)
  %t3037 = ptrtoint ptr %t3036 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_710" to i64), ptr %t3036
  %t3038 = or i64 %t3037, 4
  br label %merge695
else694:
  %t3039 = call i64 @rt_car(i64 %t3033)
  br label %merge695
merge695:
  %t3040 = phi i64 [ %t3038, %then693 ], [ %t3039, %else694 ]
  %t3041 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3042 = call i64 @rt_null_p(i64 %t3033)
  %t3043 = icmp ne i64 %t3042, 1
  br i1 %t3043, label %then696, label %else697
then696:
  %t3044 = call ptr @rt_alloc_words(i64 1)
  %t3045 = ptrtoint ptr %t3044 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_712" to i64), ptr %t3044
  %t3046 = or i64 %t3045, 4
  br label %merge698
else697:
  %t3047 = call i64 @rt_car(i64 %t3033)
  br label %merge698
merge698:
  %t3048 = phi i64 [ %t3046, %then696 ], [ %t3047, %else697 ]
  call void @rt_check_callable(i64 %t3048)
  %t3049 = and i64 %t3048, -8
  %t3050 = inttoptr i64 %t3049 to ptr
  %t3051 = load i64, ptr %t3050
  %t3052 = inttoptr i64 %t3051 to ptr
  %t3053 = call fastcc i64%t3052(i64 %t3048, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3054 = call i64 @rt_vector_set(i64 %t3041, i64 0, i64 %t3053)
  %t3055 = call ptr @rt_alloc_words(i64 3)
  %t3056 = ptrtoint ptr %t3055 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_714" to i64), ptr %t3055
  %t3057 = getelementptr i64, ptr %t3055, i64 1
  store i64 %t3041, ptr %t3057
  %t3058 = getelementptr i64, ptr %t3055, i64 2
  store i64 %t3040, ptr %t3058
  %t3059 = or i64 %t3056, 4
  ret i64 %t3059
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3060 = call i64 @rt_null_p(i64 2)
  %t3061 = icmp ne i64 %t3060, 1
  br i1 %t3061, label %then699, label %else700
then699:
  %t3062 = call ptr @rt_alloc_words(i64 1)
  %t3063 = ptrtoint ptr %t3062 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_710" to i64), ptr %t3062
  %t3064 = or i64 %t3063, 4
  br label %merge701
else700:
  %t3065 = call i64 @rt_car(i64 2)
  br label %merge701
merge701:
  %t3066 = phi i64 [ %t3064, %then699 ], [ %t3065, %else700 ]
  %t3067 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3068 = call i64 @rt_null_p(i64 2)
  %t3069 = icmp ne i64 %t3068, 1
  br i1 %t3069, label %then702, label %else703
then702:
  %t3070 = call ptr @rt_alloc_words(i64 1)
  %t3071 = ptrtoint ptr %t3070 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_712" to i64), ptr %t3070
  %t3072 = or i64 %t3071, 4
  br label %merge704
else703:
  %t3073 = call i64 @rt_car(i64 2)
  br label %merge704
merge704:
  %t3074 = phi i64 [ %t3072, %then702 ], [ %t3073, %else703 ]
  call void @rt_check_callable(i64 %t3074)
  %t3075 = and i64 %t3074, -8
  %t3076 = inttoptr i64 %t3075 to ptr
  %t3077 = load i64, ptr %t3076
  %t3078 = inttoptr i64 %t3077 to ptr
  %t3079 = call fastcc i64%t3078(i64 %t3074, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3080 = call i64 @rt_vector_set(i64 %t3067, i64 0, i64 %t3079)
  %t3081 = call ptr @rt_alloc_words(i64 3)
  %t3082 = ptrtoint ptr %t3081 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_714" to i64), ptr %t3081
  %t3083 = getelementptr i64, ptr %t3081, i64 1
  store i64 %t3067, ptr %t3083
  %t3084 = getelementptr i64, ptr %t3081, i64 2
  store i64 %t3066, ptr %t3084
  %t3085 = or i64 %t3082, 4
  ret i64 %t3085
}

define fastcc i64 @"scheme.base:code_726"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3090 = icmp eq i64 %argc, 1
  br i1 %t3090, label %argok706, label %arityerr705
arityerr705:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok706:
  call void @rt_check_callable(i64 %a0)
  %t3091 = and i64 %a0, -8
  %t3092 = inttoptr i64 %t3091 to ptr
  %t3093 = load i64, ptr %t3092
  %t3094 = inttoptr i64 %t3093 to ptr
  %t3095 = musttail call fastcc i64 %t3094(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3095
}

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3096 = icmp eq i64 %argc, 2
  br i1 %t3096, label %argok708, label %arityerr707
arityerr707:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok708:
  call void @rt_check_callable(i64 %a0)
  %t3097 = and i64 %a0, -8
  %t3098 = inttoptr i64 %t3097 to ptr
  %t3099 = load i64, ptr %t3098
  %t3100 = inttoptr i64 %t3099 to ptr
  %t3101 = musttail call fastcc i64 %t3100(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3101
}

define fastcc i64 @"scheme.base:code_728"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3102 = icmp eq i64 %argc, 0
  br i1 %t3102, label %argok710, label %arityerr709
arityerr709:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok710:
  %t3103 = call ptr @rt_alloc_words(i64 1)
  %t3104 = ptrtoint ptr %t3103 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_730" to i64), ptr %t3103
  %t3105 = or i64 %t3104, 4
  %t3106 = and i64 %self, -8
  %t3107 = inttoptr i64 %t3106 to ptr
  %t3108 = getelementptr i64, ptr %t3107, i64 1
  %t3109 = load i64, ptr %t3108
  %t3110 = and i64 %self, -8
  %t3111 = inttoptr i64 %t3110 to ptr
  %t3112 = getelementptr i64, ptr %t3111, i64 2
  %t3113 = load i64, ptr %t3112
  %t3114 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3114)
  %t3115 = and i64 %t3114, -8
  %t3116 = inttoptr i64 %t3115 to ptr
  %t3117 = load i64, ptr %t3116
  %t3118 = inttoptr i64 %t3117 to ptr
  %t3119 = musttail call fastcc i64 %t3118(i64 %t3114, i64 3, i64 %t3105, i64 %t3109, i64 %t3113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3119
}

define fastcc i64 @"scheme.base:code_734"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3120 = icmp eq i64 %argc, 2
  br i1 %t3120, label %argok712, label %arityerr711
arityerr711:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok712:
  call void @rt_check_callable(i64 %a0)
  %t3121 = and i64 %a0, -8
  %t3122 = inttoptr i64 %t3121 to ptr
  %t3123 = load i64, ptr %t3122
  %t3124 = inttoptr i64 %t3123 to ptr
  %t3125 = musttail call fastcc i64 %t3124(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3125
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3126 = icmp eq i64 %argc, 0
  br i1 %t3126, label %argok714, label %arityerr713
arityerr713:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok714:
  %t3127 = call ptr @rt_alloc_words(i64 1)
  %t3128 = ptrtoint ptr %t3127 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_734" to i64), ptr %t3127
  %t3129 = or i64 %t3128, 4
  %t3130 = and i64 %self, -8
  %t3131 = inttoptr i64 %t3130 to ptr
  %t3132 = getelementptr i64, ptr %t3131, i64 1
  %t3133 = load i64, ptr %t3132
  %t3134 = and i64 %self, -8
  %t3135 = inttoptr i64 %t3134 to ptr
  %t3136 = getelementptr i64, ptr %t3135, i64 2
  %t3137 = load i64, ptr %t3136
  %t3138 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3138)
  %t3139 = and i64 %t3138, -8
  %t3140 = inttoptr i64 %t3139 to ptr
  %t3141 = load i64, ptr %t3140
  %t3142 = inttoptr i64 %t3141 to ptr
  %t3143 = musttail call fastcc i64 %t3142(i64 %t3138, i64 3, i64 %t3129, i64 %t3133, i64 %t3137, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3143
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3144 = icmp eq i64 %argc, 3
  br i1 %t3144, label %argok716, label %arityerr715
arityerr715:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok716:
  %t3145 = call ptr @rt_alloc_words(i64 1)
  %t3146 = ptrtoint ptr %t3145 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_726" to i64), ptr %t3145
  %t3147 = or i64 %t3146, 4
  %t3148 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3148)
  %t3149 = and i64 %t3148, -8
  %t3150 = inttoptr i64 %t3149 to ptr
  %t3151 = load i64, ptr %t3150
  %t3152 = inttoptr i64 %t3151 to ptr
  %t3153 = call fastcc i64%t3152(i64 %t3148, i64 2, i64 %t3147, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3154 = call ptr @rt_alloc_words(i64 3)
  %t3155 = ptrtoint ptr %t3154 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_728" to i64), ptr %t3154
  %t3156 = getelementptr i64, ptr %t3154, i64 1
  store i64 %a0, ptr %t3156
  %t3157 = getelementptr i64, ptr %t3154, i64 2
  store i64 %a1, ptr %t3157
  %t3158 = or i64 %t3155, 4
  %t3159 = call ptr @rt_alloc_words(i64 3)
  %t3160 = ptrtoint ptr %t3159 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3159
  %t3161 = getelementptr i64, ptr %t3159, i64 1
  store i64 %a0, ptr %t3161
  %t3162 = getelementptr i64, ptr %t3159, i64 2
  store i64 %t3153, ptr %t3162
  %t3163 = or i64 %t3160, 4
  %t3164 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t3164)
  %t3165 = and i64 %t3164, -8
  %t3166 = inttoptr i64 %t3165 to ptr
  %t3167 = load i64, ptr %t3166
  %t3168 = inttoptr i64 %t3167 to ptr
  %t3169 = musttail call fastcc i64 %t3168(i64 %t3164, i64 3, i64 %t3158, i64 %a2, i64 %t3163, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3169
}

define fastcc i64 @"scheme.base:code_742"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3174 = icmp eq i64 %argc, 2
  br i1 %t3174, label %argok718, label %arityerr717
arityerr717:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok718:
  %t3175 = call i64 @rt_null_p(i64 %a0)
  %t3176 = icmp ne i64 %t3175, 1
  br i1 %t3176, label %then719, label %else720
then719:
  %t3177 = and i64 %self, -8
  %t3178 = inttoptr i64 %t3177 to ptr
  %t3179 = getelementptr i64, ptr %t3178, i64 1
  %t3180 = load i64, ptr %t3179
  ret i64 %t3180
else720:
  %t3181 = and i64 %self, -8
  %t3182 = inttoptr i64 %t3181 to ptr
  %t3183 = getelementptr i64, ptr %t3182, i64 1
  %t3184 = load i64, ptr %t3183
  %t3185 = call i64 @rt_car(i64 %a0)
  %t3186 = call i64 @rt_vector_set(i64 %t3184, i64 %a1, i64 %t3185)
  %t3187 = call i64 @rt_cdr(i64 %a0)
  %t3188 = or i64 %a1, 8
  %t3189 = and i64 %t3188, 7
  %t3190 = icmp eq i64 %t3189, 0
  br i1 %t3190, label %fixfast721, label %fixslow722
fixfast721:
  %t3191 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3192 = extractvalue {i64, i1} %t3191, 0
  %t3193 = extractvalue {i64, i1} %t3191, 1
  br i1 %t3193, label %fixslow722, label %fixmerge723
fixslow722:
  %t3194 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge723
fixmerge723:
  %t3195 = phi i64 [ %t3192, %fixfast721 ], [ %t3194, %fixslow722 ]
  %t3196 = musttail call fastcc i64 @"scheme.base:code_742"(i64 %self, i64 2, i64 %t3187, i64 %t3195, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3196
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3197 = icmp eq i64 %argc, 1
  br i1 %t3197, label %argok725, label %arityerr724
arityerr724:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok725:
  %t3198 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3198)
  %t3199 = and i64 %t3198, -8
  %t3200 = inttoptr i64 %t3199 to ptr
  %t3201 = load i64, ptr %t3200
  %t3202 = inttoptr i64 %t3201 to ptr
  %t3203 = call fastcc i64%t3202(i64 %t3198, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3204 = call i64 @rt_make_vector(i64 %t3203, i64 0)
  %t3205 = call ptr @rt_alloc_words(i64 3)
  %t3206 = ptrtoint ptr %t3205 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_742" to i64), ptr %t3205
  %t3207 = or i64 %t3206, 4
  %t3208 = getelementptr i64, ptr %t3205, i64 1
  store i64 %t3204, ptr %t3208
  %t3209 = getelementptr i64, ptr %t3205, i64 2
  store i64 %t3207, ptr %t3209
  %t3210 = musttail call fastcc i64 @"scheme.base:code_742"(i64 %t3207, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3210
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3215 = icmp sge i64 %argc, 0
  br i1 %t3215, label %argok727, label %arityerr726
arityerr726:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok727:
  %t3216 = call ptr @rt_alloc_words(i64 8)
  %t3217 = getelementptr i64, ptr %t3216, i64 0
  store i64 %a0, ptr %t3217
  %t3218 = getelementptr i64, ptr %t3216, i64 1
  store i64 %a1, ptr %t3218
  %t3219 = getelementptr i64, ptr %t3216, i64 2
  store i64 %a2, ptr %t3219
  %t3220 = getelementptr i64, ptr %t3216, i64 3
  store i64 %a3, ptr %t3220
  %t3221 = getelementptr i64, ptr %t3216, i64 4
  store i64 %a4, ptr %t3221
  %t3222 = getelementptr i64, ptr %t3216, i64 5
  store i64 %a5, ptr %t3222
  %t3223 = getelementptr i64, ptr %t3216, i64 6
  store i64 %a6, ptr %t3223
  %t3224 = getelementptr i64, ptr %t3216, i64 7
  store i64 %a7, ptr %t3224
  %t3225 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3216, ptr %overflow)
  %t3226 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3226)
  %t3227 = and i64 %t3226, -8
  %t3228 = inttoptr i64 %t3227 to ptr
  %t3229 = load i64, ptr %t3228
  %t3230 = inttoptr i64 %t3229 to ptr
  %t3231 = musttail call fastcc i64 %t3230(i64 %t3226, i64 1, i64 %t3225, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3231
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3232 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3232)
  %t3233 = and i64 %t3232, -8
  %t3234 = inttoptr i64 %t3233 to ptr
  %t3235 = load i64, ptr %t3234
  %t3236 = inttoptr i64 %t3235 to ptr
  %t3237 = musttail call fastcc i64 %t3236(i64 %t3232, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3237
}

define fastcc i64 @"scheme.base:code_752"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3242 = icmp eq i64 %argc, 2
  br i1 %t3242, label %argok729, label %arityerr728
arityerr728:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok729:
  %t3243 = call i64 @rt_null_p(i64 %a0)
  %t3244 = icmp ne i64 %t3243, 1
  br i1 %t3244, label %then730, label %else731
then730:
  %t3245 = and i64 %self, -8
  %t3246 = inttoptr i64 %t3245 to ptr
  %t3247 = getelementptr i64, ptr %t3246, i64 1
  %t3248 = load i64, ptr %t3247
  ret i64 %t3248
else731:
  %t3249 = and i64 %self, -8
  %t3250 = inttoptr i64 %t3249 to ptr
  %t3251 = getelementptr i64, ptr %t3250, i64 1
  %t3252 = load i64, ptr %t3251
  %t3253 = call i64 @rt_car(i64 %a0)
  %t3254 = call i64 @rt_bytevector_u8_set(i64 %t3252, i64 %a1, i64 %t3253)
  %t3255 = call i64 @rt_cdr(i64 %a0)
  %t3256 = or i64 %a1, 8
  %t3257 = and i64 %t3256, 7
  %t3258 = icmp eq i64 %t3257, 0
  br i1 %t3258, label %fixfast732, label %fixslow733
fixfast732:
  %t3259 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3260 = extractvalue {i64, i1} %t3259, 0
  %t3261 = extractvalue {i64, i1} %t3259, 1
  br i1 %t3261, label %fixslow733, label %fixmerge734
fixslow733:
  %t3262 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge734
fixmerge734:
  %t3263 = phi i64 [ %t3260, %fixfast732 ], [ %t3262, %fixslow733 ]
  %t3264 = musttail call fastcc i64 @"scheme.base:code_752"(i64 %self, i64 2, i64 %t3255, i64 %t3263, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3264
}

define fastcc i64 @"scheme.base:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3265 = icmp eq i64 %argc, 1
  br i1 %t3265, label %argok736, label %arityerr735
arityerr735:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok736:
  %t3266 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3266)
  %t3267 = and i64 %t3266, -8
  %t3268 = inttoptr i64 %t3267 to ptr
  %t3269 = load i64, ptr %t3268
  %t3270 = inttoptr i64 %t3269 to ptr
  %t3271 = call fastcc i64%t3270(i64 %t3266, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3272 = call i64 @rt_make_bytevector(i64 %t3271, i64 0)
  %t3273 = call ptr @rt_alloc_words(i64 3)
  %t3274 = ptrtoint ptr %t3273 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_752" to i64), ptr %t3273
  %t3275 = or i64 %t3274, 4
  %t3276 = getelementptr i64, ptr %t3273, i64 1
  store i64 %t3272, ptr %t3276
  %t3277 = getelementptr i64, ptr %t3273, i64 2
  store i64 %t3275, ptr %t3277
  %t3278 = musttail call fastcc i64 @"scheme.base:code_752"(i64 %t3275, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3278
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3283 = icmp sge i64 %argc, 0
  br i1 %t3283, label %argok738, label %arityerr737
arityerr737:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok738:
  %t3284 = call ptr @rt_alloc_words(i64 8)
  %t3285 = getelementptr i64, ptr %t3284, i64 0
  store i64 %a0, ptr %t3285
  %t3286 = getelementptr i64, ptr %t3284, i64 1
  store i64 %a1, ptr %t3286
  %t3287 = getelementptr i64, ptr %t3284, i64 2
  store i64 %a2, ptr %t3287
  %t3288 = getelementptr i64, ptr %t3284, i64 3
  store i64 %a3, ptr %t3288
  %t3289 = getelementptr i64, ptr %t3284, i64 4
  store i64 %a4, ptr %t3289
  %t3290 = getelementptr i64, ptr %t3284, i64 5
  store i64 %a5, ptr %t3290
  %t3291 = getelementptr i64, ptr %t3284, i64 6
  store i64 %a6, ptr %t3291
  %t3292 = getelementptr i64, ptr %t3284, i64 7
  store i64 %a7, ptr %t3292
  %t3293 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3284, ptr %overflow)
  %t3294 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3294)
  %t3295 = and i64 %t3294, -8
  %t3296 = inttoptr i64 %t3295 to ptr
  %t3297 = load i64, ptr %t3296
  %t3298 = inttoptr i64 %t3297 to ptr
  %t3299 = musttail call fastcc i64 %t3298(i64 %t3294, i64 1, i64 %t3293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3299
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3300 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3300)
  %t3301 = and i64 %t3300, -8
  %t3302 = inttoptr i64 %t3301 to ptr
  %t3303 = load i64, ptr %t3302
  %t3304 = inttoptr i64 %t3303 to ptr
  %t3305 = musttail call fastcc i64 %t3304(i64 %t3300, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3305
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3310 = icmp eq i64 %argc, 1
  br i1 %t3310, label %argok740, label %arityerr739
arityerr739:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok740:
  %t3311 = call i64 @rt_pair_p(i64 %a0)
  %t3312 = icmp ne i64 %t3311, 1
  br i1 %t3312, label %then741, label %else742
then741:
  %t3313 = call i64 @rt_car(i64 %a0)
  ret i64 %t3313
else742:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3318 = icmp eq i64 %argc, 2
  br i1 %t3318, label %argok744, label %arityerr743
arityerr743:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok744:
  %t3319 = call i64 @rt_pair_p(i64 %a0)
  %t3320 = icmp ne i64 %t3319, 1
  br i1 %t3320, label %then745, label %else746
then745:
  %t3321 = call i64 @rt_cdr(i64 %a0)
  %t3322 = call i64 @rt_pair_p(i64 %t3321)
  br label %merge747
else746:
  br label %merge747
merge747:
  %t3323 = phi i64 [ %t3322, %then745 ], [ 1, %else746 ]
  %t3324 = icmp ne i64 %t3323, 1
  br i1 %t3324, label %then748, label %else749
then748:
  %t3325 = call i64 @rt_cdr(i64 %a0)
  %t3326 = call i64 @rt_car(i64 %t3325)
  ret i64 %t3326
else749:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3331 = icmp eq i64 %argc, 4
  br i1 %t3331, label %argok751, label %arityerr750
arityerr750:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok751:
  %t3332 = or i64 0, %a1
  %t3333 = and i64 %t3332, 7
  %t3334 = icmp eq i64 %t3333, 0
  br i1 %t3334, label %fixfast752, label %fixslow753
fixfast752:
  %t3335 = icmp slt i64 0, %a1
  %t3336 = select i1 %t3335, i64 257, i64 1
  br label %fixmerge754
fixslow753:
  %t3337 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge754
fixmerge754:
  %t3338 = phi i64 [ %t3336, %fixfast752 ], [ %t3337, %fixslow753 ]
  %t3339 = icmp ne i64 %t3338, 1
  br i1 %t3339, label %then755, label %else756
then755:
  br label %merge757
else756:
  %t3340 = or i64 0, %a1
  %t3341 = and i64 %t3340, 7
  %t3342 = icmp eq i64 %t3341, 0
  br i1 %t3342, label %fixfast758, label %fixslow759
fixfast758:
  %t3343 = icmp eq i64 0, %a1
  %t3344 = select i1 %t3343, i64 257, i64 1
  br label %fixmerge760
fixslow759:
  %t3345 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge760
fixmerge760:
  %t3346 = phi i64 [ %t3344, %fixfast758 ], [ %t3345, %fixslow759 ]
  br label %merge757
merge757:
  %t3347 = phi i64 [ 257, %then755 ], [ %t3346, %fixmerge760 ]
  %t3348 = icmp ne i64 %t3347, 1
  br i1 %t3348, label %then761, label %else762
then761:
  %t3349 = or i64 %a1, %a2
  %t3350 = and i64 %t3349, 7
  %t3351 = icmp eq i64 %t3350, 0
  br i1 %t3351, label %fixfast764, label %fixslow765
fixfast764:
  %t3352 = icmp slt i64 %a1, %a2
  %t3353 = select i1 %t3352, i64 257, i64 1
  br label %fixmerge766
fixslow765:
  %t3354 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge766
fixmerge766:
  %t3355 = phi i64 [ %t3353, %fixfast764 ], [ %t3354, %fixslow765 ]
  %t3356 = icmp ne i64 %t3355, 1
  br i1 %t3356, label %then767, label %else768
then767:
  br label %merge769
else768:
  %t3357 = or i64 %a1, %a2
  %t3358 = and i64 %t3357, 7
  %t3359 = icmp eq i64 %t3358, 0
  br i1 %t3359, label %fixfast770, label %fixslow771
fixfast770:
  %t3360 = icmp eq i64 %a1, %a2
  %t3361 = select i1 %t3360, i64 257, i64 1
  br label %fixmerge772
fixslow771:
  %t3362 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge772
fixmerge772:
  %t3363 = phi i64 [ %t3361, %fixfast770 ], [ %t3362, %fixslow771 ]
  br label %merge769
merge769:
  %t3364 = phi i64 [ 257, %then767 ], [ %t3363, %fixmerge772 ]
  %t3365 = icmp ne i64 %t3364, 1
  br i1 %t3365, label %then773, label %else774
then773:
  %t3366 = or i64 %a2, %a3
  %t3367 = and i64 %t3366, 7
  %t3368 = icmp eq i64 %t3367, 0
  br i1 %t3368, label %fixfast776, label %fixslow777
fixfast776:
  %t3369 = icmp slt i64 %a2, %a3
  %t3370 = select i1 %t3369, i64 257, i64 1
  br label %fixmerge778
fixslow777:
  %t3371 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge778
fixmerge778:
  %t3372 = phi i64 [ %t3370, %fixfast776 ], [ %t3371, %fixslow777 ]
  %t3373 = icmp ne i64 %t3372, 1
  br i1 %t3373, label %then779, label %else780
then779:
  br label %merge781
else780:
  %t3374 = or i64 %a2, %a3
  %t3375 = and i64 %t3374, 7
  %t3376 = icmp eq i64 %t3375, 0
  br i1 %t3376, label %fixfast782, label %fixslow783
fixfast782:
  %t3377 = icmp eq i64 %a2, %a3
  %t3378 = select i1 %t3377, i64 257, i64 1
  br label %fixmerge784
fixslow783:
  %t3379 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge784
fixmerge784:
  %t3380 = phi i64 [ %t3378, %fixfast782 ], [ %t3379, %fixslow783 ]
  br label %merge781
merge781:
  %t3381 = phi i64 [ 257, %then779 ], [ %t3380, %fixmerge784 ]
  br label %merge775
else774:
  br label %merge775
merge775:
  %t3382 = phi i64 [ %t3381, %merge781 ], [ 1, %else774 ]
  br label %merge763
else762:
  br label %merge763
merge763:
  %t3383 = phi i64 [ %t3382, %merge775 ], [ 1, %else762 ]
  %t3384 = icmp ne i64 %t3383, 1
  br i1 %t3384, label %then785, label %else786
then785:
  ret i64 257
else786:
  %t3385 = call i64 @rt_make_string(ptr @.str.lit.33, i64 19)
  %t3386 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3386)
  %t3387 = and i64 %t3386, -8
  %t3388 = inttoptr i64 %t3387 to ptr
  %t3389 = load i64, ptr %t3388
  %t3390 = inttoptr i64 %t3389 to ptr
  %t3391 = musttail call fastcc i64 %t3390(i64 %t3386, i64 5, i64 %t3385, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3391
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3396 = icmp eq i64 %argc, 2
  br i1 %t3396, label %argok788, label %arityerr787
arityerr787:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok788:
  %t3397 = call i64 @rt_null_p(i64 %a1)
  %t3398 = icmp ne i64 %t3397, 1
  br i1 %t3398, label %then789, label %else790
then789:
  ret i64 1
else790:
  %t3399 = call i64 @rt_car(i64 %a1)
  %t3400 = call i64 @rt_car(i64 %t3399)
  %t3401 = call i64 @rt_eqv_p(i64 %a0, i64 %t3400)
  %t3402 = icmp ne i64 %t3401, 1
  br i1 %t3402, label %then791, label %else792
then791:
  %t3403 = call i64 @rt_car(i64 %a1)
  ret i64 %t3403
else792:
  %t3404 = call i64 @rt_cdr(i64 %a1)
  %t3405 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3405)
  %t3406 = and i64 %t3405, -8
  %t3407 = inttoptr i64 %t3406 to ptr
  %t3408 = load i64, ptr %t3407
  %t3409 = inttoptr i64 %t3408 to ptr
  %t3410 = musttail call fastcc i64 %t3409(i64 %t3405, i64 2, i64 %a0, i64 %t3404, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3410
}

define fastcc i64 @"scheme.base:code_784"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3415 = icmp eq i64 %argc, 2
  br i1 %t3415, label %argok794, label %arityerr793
arityerr793:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok794:
  %t3416 = call i64 @rt_pair_p(i64 %a1)
  %t3417 = icmp ne i64 %t3416, 1
  br i1 %t3417, label %then795, label %else796
then795:
  %t3418 = call i64 @rt_car(i64 %a1)
  %t3419 = call i64 @rt_cdr(i64 %a1)
  %t3420 = call i64 @rt_cons(i64 %t3418, i64 %t3419)
  %t3421 = call i64 @rt_set_cdr(i64 %a0, i64 %t3420)
  %t3422 = call i64 @rt_cdr(i64 %a1)
  %t3423 = musttail call fastcc i64 @"scheme.base:code_784"(i64 %self, i64 2, i64 %t3420, i64 %t3422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3423
else796:
  %t3424 = and i64 %self, -8
  %t3425 = inttoptr i64 %t3424 to ptr
  %t3426 = getelementptr i64, ptr %t3425, i64 2
  %t3427 = load i64, ptr %t3426
  ret i64 %t3427
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3428 = icmp eq i64 %argc, 1
  br i1 %t3428, label %argok798, label %arityerr797
arityerr797:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok798:
  %t3429 = call i64 @rt_pair_p(i64 %a0)
  %t3430 = icmp ne i64 %t3429, 1
  br i1 %t3430, label %then799, label %else800
then799:
  %t3431 = call i64 @rt_car(i64 %a0)
  %t3432 = call i64 @rt_cdr(i64 %a0)
  %t3433 = call i64 @rt_cons(i64 %t3431, i64 %t3432)
  %t3434 = call ptr @rt_alloc_words(i64 3)
  %t3435 = ptrtoint ptr %t3434 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_784" to i64), ptr %t3434
  %t3436 = or i64 %t3435, 4
  %t3437 = getelementptr i64, ptr %t3434, i64 1
  store i64 %t3436, ptr %t3437
  %t3438 = getelementptr i64, ptr %t3434, i64 2
  store i64 %t3433, ptr %t3438
  %t3439 = call i64 @rt_cdr(i64 %a0)
  %t3440 = musttail call fastcc i64 @"scheme.base:code_784"(i64 %t3436, i64 2, i64 %t3433, i64 %t3439, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3440
else800:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3445 = icmp sge i64 %argc, 2
  br i1 %t3445, label %argok802, label %arityerr801
arityerr801:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok802:
  %t3446 = call ptr @rt_alloc_words(i64 8)
  %t3447 = getelementptr i64, ptr %t3446, i64 0
  store i64 %a0, ptr %t3447
  %t3448 = getelementptr i64, ptr %t3446, i64 1
  store i64 %a1, ptr %t3448
  %t3449 = getelementptr i64, ptr %t3446, i64 2
  store i64 %a2, ptr %t3449
  %t3450 = getelementptr i64, ptr %t3446, i64 3
  store i64 %a3, ptr %t3450
  %t3451 = getelementptr i64, ptr %t3446, i64 4
  store i64 %a4, ptr %t3451
  %t3452 = getelementptr i64, ptr %t3446, i64 5
  store i64 %a5, ptr %t3452
  %t3453 = getelementptr i64, ptr %t3446, i64 6
  store i64 %a6, ptr %t3453
  %t3454 = getelementptr i64, ptr %t3446, i64 7
  store i64 %a7, ptr %t3454
  %t3455 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3446, ptr %overflow)
  %t3456 = call i64 @rt_cons(i64 %a1, i64 %t3455)
  %t3457 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3457)
  %t3458 = and i64 %t3457, -8
  %t3459 = inttoptr i64 %t3458 to ptr
  %t3460 = load i64, ptr %t3459
  %t3461 = inttoptr i64 %t3460 to ptr
  %t3462 = musttail call fastcc i64 %t3461(i64 %t3457, i64 2, i64 %a0, i64 %t3456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3462
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3463 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3464 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3464)
  %t3465 = and i64 %t3464, -8
  %t3466 = inttoptr i64 %t3465 to ptr
  %t3467 = load i64, ptr %t3466
  %t3468 = inttoptr i64 %t3467 to ptr
  %t3469 = musttail call fastcc i64 %t3468(i64 %t3464, i64 2, i64 %a0, i64 %t3463, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3469
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3474 = icmp sge i64 %argc, 2
  br i1 %t3474, label %argok804, label %arityerr803
arityerr803:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok804:
  %t3475 = call ptr @rt_alloc_words(i64 8)
  %t3476 = getelementptr i64, ptr %t3475, i64 0
  store i64 %a0, ptr %t3476
  %t3477 = getelementptr i64, ptr %t3475, i64 1
  store i64 %a1, ptr %t3477
  %t3478 = getelementptr i64, ptr %t3475, i64 2
  store i64 %a2, ptr %t3478
  %t3479 = getelementptr i64, ptr %t3475, i64 3
  store i64 %a3, ptr %t3479
  %t3480 = getelementptr i64, ptr %t3475, i64 4
  store i64 %a4, ptr %t3480
  %t3481 = getelementptr i64, ptr %t3475, i64 5
  store i64 %a5, ptr %t3481
  %t3482 = getelementptr i64, ptr %t3475, i64 6
  store i64 %a6, ptr %t3482
  %t3483 = getelementptr i64, ptr %t3475, i64 7
  store i64 %a7, ptr %t3483
  %t3484 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3475, ptr %overflow)
  %t3485 = call i64 @rt_cons(i64 %a1, i64 %t3484)
  %t3486 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3486)
  %t3487 = and i64 %t3486, -8
  %t3488 = inttoptr i64 %t3487 to ptr
  %t3489 = load i64, ptr %t3488
  %t3490 = inttoptr i64 %t3489 to ptr
  %t3491 = musttail call fastcc i64 %t3490(i64 %t3486, i64 2, i64 %a0, i64 %t3485, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3491
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3492 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3493 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3493)
  %t3494 = and i64 %t3493, -8
  %t3495 = inttoptr i64 %t3494 to ptr
  %t3496 = load i64, ptr %t3495
  %t3497 = inttoptr i64 %t3496 to ptr
  %t3498 = musttail call fastcc i64 %t3497(i64 %t3493, i64 2, i64 %a0, i64 %t3492, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3498
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3503 = icmp eq i64 %argc, 2
  br i1 %t3503, label %argok806, label %arityerr805
arityerr805:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok806:
  %t3504 = call i64 @rt_null_p(i64 %a1)
  %t3505 = icmp ne i64 %t3504, 1
  br i1 %t3505, label %then807, label %else808
then807:
  ret i64 257
else808:
  %t3506 = call i64 @rt_car(i64 %a1)
  %t3507 = call i64 @rt_eqv_p(i64 %a0, i64 %t3506)
  %t3508 = icmp ne i64 %t3507, 1
  br i1 %t3508, label %then809, label %else810
then809:
  %t3509 = call i64 @rt_car(i64 %a1)
  %t3510 = call i64 @rt_cdr(i64 %a1)
  %t3511 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3511)
  %t3512 = and i64 %t3511, -8
  %t3513 = inttoptr i64 %t3512 to ptr
  %t3514 = load i64, ptr %t3513
  %t3515 = inttoptr i64 %t3514 to ptr
  %t3516 = musttail call fastcc i64 %t3515(i64 %t3511, i64 2, i64 %t3509, i64 %t3510, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3516
else810:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_820"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3521 = icmp eq i64 %argc, 1
  br i1 %t3521, label %argok812, label %arityerr811
arityerr811:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok812:
  %t3522 = and i64 %self, -8
  %t3523 = inttoptr i64 %t3522 to ptr
  %t3524 = getelementptr i64, ptr %t3523, i64 1
  %t3525 = load i64, ptr %t3524
  %t3526 = or i64 %a0, %t3525
  %t3527 = and i64 %t3526, 7
  %t3528 = icmp eq i64 %t3527, 0
  br i1 %t3528, label %fixfast813, label %fixslow814
fixfast813:
  %t3529 = icmp eq i64 %a0, %t3525
  %t3530 = select i1 %t3529, i64 257, i64 1
  br label %fixmerge815
fixslow814:
  %t3531 = call i64 @rt_num_eq(i64 %a0, i64 %t3525)
  br label %fixmerge815
fixmerge815:
  %t3532 = phi i64 [ %t3530, %fixfast813 ], [ %t3531, %fixslow814 ]
  %t3533 = icmp ne i64 %t3532, 1
  br i1 %t3533, label %then816, label %else817
then816:
  %t3534 = and i64 %self, -8
  %t3535 = inttoptr i64 %t3534 to ptr
  %t3536 = getelementptr i64, ptr %t3535, i64 2
  %t3537 = load i64, ptr %t3536
  %t3538 = or i64 %a0, %t3537
  %t3539 = and i64 %t3538, 7
  %t3540 = icmp eq i64 %t3539, 0
  br i1 %t3540, label %fixfast819, label %fixslow820
fixfast819:
  %t3541 = icmp eq i64 %a0, %t3537
  %t3542 = select i1 %t3541, i64 257, i64 1
  br label %fixmerge821
fixslow820:
  %t3543 = call i64 @rt_num_eq(i64 %a0, i64 %t3537)
  br label %fixmerge821
fixmerge821:
  %t3544 = phi i64 [ %t3542, %fixfast819 ], [ %t3543, %fixslow820 ]
  br label %merge818
else817:
  br label %merge818
merge818:
  %t3545 = phi i64 [ %t3544, %fixmerge821 ], [ 1, %else817 ]
  %t3546 = icmp ne i64 %t3545, 1
  br i1 %t3546, label %then822, label %else823
then822:
  ret i64 0
else823:
  %t3547 = and i64 %self, -8
  %t3548 = inttoptr i64 %t3547 to ptr
  %t3549 = getelementptr i64, ptr %t3548, i64 1
  %t3550 = load i64, ptr %t3549
  %t3551 = or i64 %a0, %t3550
  %t3552 = and i64 %t3551, 7
  %t3553 = icmp eq i64 %t3552, 0
  br i1 %t3553, label %fixfast824, label %fixslow825
fixfast824:
  %t3554 = icmp eq i64 %a0, %t3550
  %t3555 = select i1 %t3554, i64 257, i64 1
  br label %fixmerge826
fixslow825:
  %t3556 = call i64 @rt_num_eq(i64 %a0, i64 %t3550)
  br label %fixmerge826
fixmerge826:
  %t3557 = phi i64 [ %t3555, %fixfast824 ], [ %t3556, %fixslow825 ]
  %t3558 = icmp ne i64 %t3557, 1
  br i1 %t3558, label %then827, label %else828
then827:
  ret i64 -8
else828:
  %t3559 = and i64 %self, -8
  %t3560 = inttoptr i64 %t3559 to ptr
  %t3561 = getelementptr i64, ptr %t3560, i64 2
  %t3562 = load i64, ptr %t3561
  %t3563 = or i64 %a0, %t3562
  %t3564 = and i64 %t3563, 7
  %t3565 = icmp eq i64 %t3564, 0
  br i1 %t3565, label %fixfast829, label %fixslow830
fixfast829:
  %t3566 = icmp eq i64 %a0, %t3562
  %t3567 = select i1 %t3566, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t3568 = call i64 @rt_num_eq(i64 %a0, i64 %t3562)
  br label %fixmerge831
fixmerge831:
  %t3569 = phi i64 [ %t3567, %fixfast829 ], [ %t3568, %fixslow830 ]
  %t3570 = icmp ne i64 %t3569, 1
  br i1 %t3570, label %then832, label %else833
then832:
  ret i64 8
else833:
  %t3571 = and i64 %self, -8
  %t3572 = inttoptr i64 %t3571 to ptr
  %t3573 = getelementptr i64, ptr %t3572, i64 3
  %t3574 = load i64, ptr %t3573
  %t3575 = call i64 @rt_string_ref(i64 %t3574, i64 %a0)
  %t3576 = call i64 @rt_char_to_integer(i64 %t3575)
  %t3577 = and i64 %self, -8
  %t3578 = inttoptr i64 %t3577 to ptr
  %t3579 = getelementptr i64, ptr %t3578, i64 4
  %t3580 = load i64, ptr %t3579
  %t3581 = call i64 @rt_string_ref(i64 %t3580, i64 %a0)
  %t3582 = call i64 @rt_char_to_integer(i64 %t3581)
  %t3583 = or i64 %t3576, %t3582
  %t3584 = and i64 %t3583, 7
  %t3585 = icmp eq i64 %t3584, 0
  br i1 %t3585, label %fixfast834, label %fixslow835
fixfast834:
  %t3586 = icmp slt i64 %t3576, %t3582
  %t3587 = select i1 %t3586, i64 257, i64 1
  br label %fixmerge836
fixslow835:
  %t3588 = call i64 @rt_lt(i64 %t3576, i64 %t3582)
  br label %fixmerge836
fixmerge836:
  %t3589 = phi i64 [ %t3587, %fixfast834 ], [ %t3588, %fixslow835 ]
  %t3590 = icmp ne i64 %t3589, 1
  br i1 %t3590, label %then837, label %else838
then837:
  ret i64 -8
else838:
  %t3591 = or i64 %t3582, %t3576
  %t3592 = and i64 %t3591, 7
  %t3593 = icmp eq i64 %t3592, 0
  br i1 %t3593, label %fixfast839, label %fixslow840
fixfast839:
  %t3594 = icmp slt i64 %t3582, %t3576
  %t3595 = select i1 %t3594, i64 257, i64 1
  br label %fixmerge841
fixslow840:
  %t3596 = call i64 @rt_lt(i64 %t3582, i64 %t3576)
  br label %fixmerge841
fixmerge841:
  %t3597 = phi i64 [ %t3595, %fixfast839 ], [ %t3596, %fixslow840 ]
  %t3598 = icmp ne i64 %t3597, 1
  br i1 %t3598, label %then842, label %else843
then842:
  ret i64 8
else843:
  %t3599 = or i64 %a0, 8
  %t3600 = and i64 %t3599, 7
  %t3601 = icmp eq i64 %t3600, 0
  br i1 %t3601, label %fixfast844, label %fixslow845
fixfast844:
  %t3602 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3603 = extractvalue {i64, i1} %t3602, 0
  %t3604 = extractvalue {i64, i1} %t3602, 1
  br i1 %t3604, label %fixslow845, label %fixmerge846
fixslow845:
  %t3605 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge846
fixmerge846:
  %t3606 = phi i64 [ %t3603, %fixfast844 ], [ %t3605, %fixslow845 ]
  %t3607 = musttail call fastcc i64 @"scheme.base:code_820"(i64 %self, i64 1, i64 %t3606, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3607
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3608 = icmp eq i64 %argc, 2
  br i1 %t3608, label %argok848, label %arityerr847
arityerr847:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok848:
  %t3609 = call i64 @rt_string_length(i64 %a0)
  %t3610 = call i64 @rt_string_length(i64 %a1)
  %t3611 = call ptr @rt_alloc_words(i64 6)
  %t3612 = ptrtoint ptr %t3611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_820" to i64), ptr %t3611
  %t3613 = or i64 %t3612, 4
  %t3614 = getelementptr i64, ptr %t3611, i64 1
  store i64 %t3609, ptr %t3614
  %t3615 = getelementptr i64, ptr %t3611, i64 2
  store i64 %t3610, ptr %t3615
  %t3616 = getelementptr i64, ptr %t3611, i64 3
  store i64 %a0, ptr %t3616
  %t3617 = getelementptr i64, ptr %t3611, i64 4
  store i64 %a1, ptr %t3617
  %t3618 = getelementptr i64, ptr %t3611, i64 5
  store i64 %t3613, ptr %t3618
  %t3619 = musttail call fastcc i64 @"scheme.base:code_820"(i64 %t3613, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3619
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3624 = icmp eq i64 %argc, 3
  br i1 %t3624, label %argok850, label %arityerr849
arityerr849:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok850:
  %t3625 = call i64 @rt_null_p(i64 %a2)
  %t3626 = icmp ne i64 %t3625, 1
  br i1 %t3626, label %then851, label %else852
then851:
  ret i64 257
else852:
  %t3627 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3628 = and i64 %a0, -8
  %t3629 = inttoptr i64 %t3628 to ptr
  %t3630 = load i64, ptr %t3629
  %t3631 = inttoptr i64 %t3630 to ptr
  %t3632 = call fastcc i64%t3631(i64 %a0, i64 2, i64 %a1, i64 %t3627, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3633 = icmp ne i64 %t3632, 1
  br i1 %t3633, label %then853, label %else854
then853:
  %t3634 = call i64 @rt_car(i64 %a2)
  %t3635 = call i64 @rt_cdr(i64 %a2)
  %t3636 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3636)
  %t3637 = and i64 %t3636, -8
  %t3638 = inttoptr i64 %t3637 to ptr
  %t3639 = load i64, ptr %t3638
  %t3640 = inttoptr i64 %t3639 to ptr
  %t3641 = musttail call fastcc i64 %t3640(i64 %t3636, i64 3, i64 %a0, i64 %t3634, i64 %t3635, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3641
else854:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3646 = icmp eq i64 %argc, 2
  br i1 %t3646, label %argok856, label %arityerr855
arityerr855:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok856:
  %t3647 = call i64 @rt_null_p(i64 %a1)
  %t3648 = icmp ne i64 %t3647, 1
  br i1 %t3648, label %then857, label %else858
then857:
  ret i64 257
else858:
  %t3649 = call i64 @rt_car(i64 %a1)
  %t3650 = call i64 @rt_cdr(i64 %a1)
  %t3651 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3651)
  %t3652 = and i64 %t3651, -8
  %t3653 = inttoptr i64 %t3652 to ptr
  %t3654 = load i64, ptr %t3653
  %t3655 = inttoptr i64 %t3654 to ptr
  %t3656 = musttail call fastcc i64 %t3655(i64 %t3651, i64 3, i64 %a0, i64 %t3649, i64 %t3650, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3656
}

define fastcc i64 @"scheme.base:code_835"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3661 = icmp eq i64 %argc, 2
  br i1 %t3661, label %argok860, label %arityerr859
arityerr859:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok860:
  %t3662 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3662)
  %t3663 = and i64 %t3662, -8
  %t3664 = inttoptr i64 %t3663 to ptr
  %t3665 = load i64, ptr %t3664
  %t3666 = inttoptr i64 %t3665 to ptr
  %t3667 = call fastcc i64%t3666(i64 %t3662, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3668 = or i64 %t3667, 0
  %t3669 = and i64 %t3668, 7
  %t3670 = icmp eq i64 %t3669, 0
  br i1 %t3670, label %fixfast861, label %fixslow862
fixfast861:
  %t3671 = icmp slt i64 %t3667, 0
  %t3672 = select i1 %t3671, i64 257, i64 1
  br label %fixmerge863
fixslow862:
  %t3673 = call i64 @rt_lt(i64 %t3667, i64 0)
  br label %fixmerge863
fixmerge863:
  %t3674 = phi i64 [ %t3672, %fixfast861 ], [ %t3673, %fixslow862 ]
  ret i64 %t3674
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3675 = icmp sge i64 %argc, 0
  br i1 %t3675, label %argok865, label %arityerr864
arityerr864:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok865:
  %t3676 = call ptr @rt_alloc_words(i64 8)
  %t3677 = getelementptr i64, ptr %t3676, i64 0
  store i64 %a0, ptr %t3677
  %t3678 = getelementptr i64, ptr %t3676, i64 1
  store i64 %a1, ptr %t3678
  %t3679 = getelementptr i64, ptr %t3676, i64 2
  store i64 %a2, ptr %t3679
  %t3680 = getelementptr i64, ptr %t3676, i64 3
  store i64 %a3, ptr %t3680
  %t3681 = getelementptr i64, ptr %t3676, i64 4
  store i64 %a4, ptr %t3681
  %t3682 = getelementptr i64, ptr %t3676, i64 5
  store i64 %a5, ptr %t3682
  %t3683 = getelementptr i64, ptr %t3676, i64 6
  store i64 %a6, ptr %t3683
  %t3684 = getelementptr i64, ptr %t3676, i64 7
  store i64 %a7, ptr %t3684
  %t3685 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3676, ptr %overflow)
  %t3686 = call ptr @rt_alloc_words(i64 1)
  %t3687 = ptrtoint ptr %t3686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_835" to i64), ptr %t3686
  %t3688 = or i64 %t3687, 4
  %t3689 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3689)
  %t3690 = and i64 %t3689, -8
  %t3691 = inttoptr i64 %t3690 to ptr
  %t3692 = load i64, ptr %t3691
  %t3693 = inttoptr i64 %t3692 to ptr
  %t3694 = musttail call fastcc i64 %t3693(i64 %t3689, i64 2, i64 %t3688, i64 %t3685, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3694
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3695 = call ptr @rt_alloc_words(i64 1)
  %t3696 = ptrtoint ptr %t3695 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_835" to i64), ptr %t3695
  %t3697 = or i64 %t3696, 4
  %t3698 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3698)
  %t3699 = and i64 %t3698, -8
  %t3700 = inttoptr i64 %t3699 to ptr
  %t3701 = load i64, ptr %t3700
  %t3702 = inttoptr i64 %t3701 to ptr
  %t3703 = musttail call fastcc i64 %t3702(i64 %t3698, i64 2, i64 %t3697, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3703
}

define fastcc i64 @"scheme.base:code_843"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3708 = icmp eq i64 %argc, 2
  br i1 %t3708, label %argok867, label %arityerr866
arityerr866:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok867:
  %t3709 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3709)
  %t3710 = and i64 %t3709, -8
  %t3711 = inttoptr i64 %t3710 to ptr
  %t3712 = load i64, ptr %t3711
  %t3713 = inttoptr i64 %t3712 to ptr
  %t3714 = call fastcc i64%t3713(i64 %t3709, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3715 = or i64 0, %t3714
  %t3716 = and i64 %t3715, 7
  %t3717 = icmp eq i64 %t3716, 0
  br i1 %t3717, label %fixfast868, label %fixslow869
fixfast868:
  %t3718 = icmp slt i64 0, %t3714
  %t3719 = select i1 %t3718, i64 257, i64 1
  br label %fixmerge870
fixslow869:
  %t3720 = call i64 @rt_lt(i64 0, i64 %t3714)
  br label %fixmerge870
fixmerge870:
  %t3721 = phi i64 [ %t3719, %fixfast868 ], [ %t3720, %fixslow869 ]
  ret i64 %t3721
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3722 = icmp sge i64 %argc, 0
  br i1 %t3722, label %argok872, label %arityerr871
arityerr871:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok872:
  %t3723 = call ptr @rt_alloc_words(i64 8)
  %t3724 = getelementptr i64, ptr %t3723, i64 0
  store i64 %a0, ptr %t3724
  %t3725 = getelementptr i64, ptr %t3723, i64 1
  store i64 %a1, ptr %t3725
  %t3726 = getelementptr i64, ptr %t3723, i64 2
  store i64 %a2, ptr %t3726
  %t3727 = getelementptr i64, ptr %t3723, i64 3
  store i64 %a3, ptr %t3727
  %t3728 = getelementptr i64, ptr %t3723, i64 4
  store i64 %a4, ptr %t3728
  %t3729 = getelementptr i64, ptr %t3723, i64 5
  store i64 %a5, ptr %t3729
  %t3730 = getelementptr i64, ptr %t3723, i64 6
  store i64 %a6, ptr %t3730
  %t3731 = getelementptr i64, ptr %t3723, i64 7
  store i64 %a7, ptr %t3731
  %t3732 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3723, ptr %overflow)
  %t3733 = call ptr @rt_alloc_words(i64 1)
  %t3734 = ptrtoint ptr %t3733 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_843" to i64), ptr %t3733
  %t3735 = or i64 %t3734, 4
  %t3736 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3736)
  %t3737 = and i64 %t3736, -8
  %t3738 = inttoptr i64 %t3737 to ptr
  %t3739 = load i64, ptr %t3738
  %t3740 = inttoptr i64 %t3739 to ptr
  %t3741 = musttail call fastcc i64 %t3740(i64 %t3736, i64 2, i64 %t3735, i64 %t3732, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3741
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3742 = call ptr @rt_alloc_words(i64 1)
  %t3743 = ptrtoint ptr %t3742 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_843" to i64), ptr %t3742
  %t3744 = or i64 %t3743, 4
  %t3745 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3745)
  %t3746 = and i64 %t3745, -8
  %t3747 = inttoptr i64 %t3746 to ptr
  %t3748 = load i64, ptr %t3747
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = musttail call fastcc i64 %t3749(i64 %t3745, i64 2, i64 %t3744, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3750
}

define fastcc i64 @"scheme.base:code_851"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3755 = icmp eq i64 %argc, 2
  br i1 %t3755, label %argok874, label %arityerr873
arityerr873:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok874:
  %t3756 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3756)
  %t3757 = and i64 %t3756, -8
  %t3758 = inttoptr i64 %t3757 to ptr
  %t3759 = load i64, ptr %t3758
  %t3760 = inttoptr i64 %t3759 to ptr
  %t3761 = call fastcc i64%t3760(i64 %t3756, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3762 = or i64 0, %t3761
  %t3763 = and i64 %t3762, 7
  %t3764 = icmp eq i64 %t3763, 0
  br i1 %t3764, label %fixfast875, label %fixslow876
fixfast875:
  %t3765 = icmp slt i64 0, %t3761
  %t3766 = select i1 %t3765, i64 257, i64 1
  br label %fixmerge877
fixslow876:
  %t3767 = call i64 @rt_lt(i64 0, i64 %t3761)
  br label %fixmerge877
fixmerge877:
  %t3768 = phi i64 [ %t3766, %fixfast875 ], [ %t3767, %fixslow876 ]
  %t3769 = call i64 @rt_not(i64 %t3768)
  ret i64 %t3769
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3770 = icmp sge i64 %argc, 0
  br i1 %t3770, label %argok879, label %arityerr878
arityerr878:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok879:
  %t3771 = call ptr @rt_alloc_words(i64 8)
  %t3772 = getelementptr i64, ptr %t3771, i64 0
  store i64 %a0, ptr %t3772
  %t3773 = getelementptr i64, ptr %t3771, i64 1
  store i64 %a1, ptr %t3773
  %t3774 = getelementptr i64, ptr %t3771, i64 2
  store i64 %a2, ptr %t3774
  %t3775 = getelementptr i64, ptr %t3771, i64 3
  store i64 %a3, ptr %t3775
  %t3776 = getelementptr i64, ptr %t3771, i64 4
  store i64 %a4, ptr %t3776
  %t3777 = getelementptr i64, ptr %t3771, i64 5
  store i64 %a5, ptr %t3777
  %t3778 = getelementptr i64, ptr %t3771, i64 6
  store i64 %a6, ptr %t3778
  %t3779 = getelementptr i64, ptr %t3771, i64 7
  store i64 %a7, ptr %t3779
  %t3780 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3771, ptr %overflow)
  %t3781 = call ptr @rt_alloc_words(i64 1)
  %t3782 = ptrtoint ptr %t3781 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_851" to i64), ptr %t3781
  %t3783 = or i64 %t3782, 4
  %t3784 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3784)
  %t3785 = and i64 %t3784, -8
  %t3786 = inttoptr i64 %t3785 to ptr
  %t3787 = load i64, ptr %t3786
  %t3788 = inttoptr i64 %t3787 to ptr
  %t3789 = musttail call fastcc i64 %t3788(i64 %t3784, i64 2, i64 %t3783, i64 %t3780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3789
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3790 = call ptr @rt_alloc_words(i64 1)
  %t3791 = ptrtoint ptr %t3790 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_851" to i64), ptr %t3790
  %t3792 = or i64 %t3791, 4
  %t3793 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3793)
  %t3794 = and i64 %t3793, -8
  %t3795 = inttoptr i64 %t3794 to ptr
  %t3796 = load i64, ptr %t3795
  %t3797 = inttoptr i64 %t3796 to ptr
  %t3798 = musttail call fastcc i64 %t3797(i64 %t3793, i64 2, i64 %t3792, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3798
}

define fastcc i64 @"scheme.base:code_859"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3803 = icmp eq i64 %argc, 2
  br i1 %t3803, label %argok881, label %arityerr880
arityerr880:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok881:
  %t3804 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3804)
  %t3805 = and i64 %t3804, -8
  %t3806 = inttoptr i64 %t3805 to ptr
  %t3807 = load i64, ptr %t3806
  %t3808 = inttoptr i64 %t3807 to ptr
  %t3809 = call fastcc i64%t3808(i64 %t3804, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3810 = or i64 %t3809, 0
  %t3811 = and i64 %t3810, 7
  %t3812 = icmp eq i64 %t3811, 0
  br i1 %t3812, label %fixfast882, label %fixslow883
fixfast882:
  %t3813 = icmp slt i64 %t3809, 0
  %t3814 = select i1 %t3813, i64 257, i64 1
  br label %fixmerge884
fixslow883:
  %t3815 = call i64 @rt_lt(i64 %t3809, i64 0)
  br label %fixmerge884
fixmerge884:
  %t3816 = phi i64 [ %t3814, %fixfast882 ], [ %t3815, %fixslow883 ]
  %t3817 = call i64 @rt_not(i64 %t3816)
  ret i64 %t3817
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3818 = icmp sge i64 %argc, 0
  br i1 %t3818, label %argok886, label %arityerr885
arityerr885:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok886:
  %t3819 = call ptr @rt_alloc_words(i64 8)
  %t3820 = getelementptr i64, ptr %t3819, i64 0
  store i64 %a0, ptr %t3820
  %t3821 = getelementptr i64, ptr %t3819, i64 1
  store i64 %a1, ptr %t3821
  %t3822 = getelementptr i64, ptr %t3819, i64 2
  store i64 %a2, ptr %t3822
  %t3823 = getelementptr i64, ptr %t3819, i64 3
  store i64 %a3, ptr %t3823
  %t3824 = getelementptr i64, ptr %t3819, i64 4
  store i64 %a4, ptr %t3824
  %t3825 = getelementptr i64, ptr %t3819, i64 5
  store i64 %a5, ptr %t3825
  %t3826 = getelementptr i64, ptr %t3819, i64 6
  store i64 %a6, ptr %t3826
  %t3827 = getelementptr i64, ptr %t3819, i64 7
  store i64 %a7, ptr %t3827
  %t3828 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3819, ptr %overflow)
  %t3829 = call ptr @rt_alloc_words(i64 1)
  %t3830 = ptrtoint ptr %t3829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_859" to i64), ptr %t3829
  %t3831 = or i64 %t3830, 4
  %t3832 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3832)
  %t3833 = and i64 %t3832, -8
  %t3834 = inttoptr i64 %t3833 to ptr
  %t3835 = load i64, ptr %t3834
  %t3836 = inttoptr i64 %t3835 to ptr
  %t3837 = musttail call fastcc i64 %t3836(i64 %t3832, i64 2, i64 %t3831, i64 %t3828, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3837
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3838 = call ptr @rt_alloc_words(i64 1)
  %t3839 = ptrtoint ptr %t3838 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_859" to i64), ptr %t3838
  %t3840 = or i64 %t3839, 4
  %t3841 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3841)
  %t3842 = and i64 %t3841, -8
  %t3843 = inttoptr i64 %t3842 to ptr
  %t3844 = load i64, ptr %t3843
  %t3845 = inttoptr i64 %t3844 to ptr
  %t3846 = musttail call fastcc i64 %t3845(i64 %t3841, i64 2, i64 %t3840, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3846
}

define fastcc i64 @"scheme.base:code_872"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3851 = icmp eq i64 %argc, 2
  br i1 %t3851, label %argok888, label %arityerr887
arityerr887:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok888:
  %t3852 = and i64 %self, -8
  %t3853 = inttoptr i64 %t3852 to ptr
  %t3854 = getelementptr i64, ptr %t3853, i64 1
  %t3855 = load i64, ptr %t3854
  %t3856 = or i64 %a0, %t3855
  %t3857 = and i64 %t3856, 7
  %t3858 = icmp eq i64 %t3857, 0
  br i1 %t3858, label %fixfast889, label %fixslow890
fixfast889:
  %t3859 = icmp slt i64 %a0, %t3855
  %t3860 = select i1 %t3859, i64 257, i64 1
  br label %fixmerge891
fixslow890:
  %t3861 = call i64 @rt_lt(i64 %a0, i64 %t3855)
  br label %fixmerge891
fixmerge891:
  %t3862 = phi i64 [ %t3860, %fixfast889 ], [ %t3861, %fixslow890 ]
  %t3863 = icmp ne i64 %t3862, 1
  br i1 %t3863, label %then892, label %else893
then892:
  ret i64 %a1
else893:
  %t3864 = or i64 %a0, 8
  %t3865 = and i64 %t3864, 7
  %t3866 = icmp eq i64 %t3865, 0
  br i1 %t3866, label %fixfast894, label %fixslow895
fixfast894:
  %t3867 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3868 = extractvalue {i64, i1} %t3867, 0
  %t3869 = extractvalue {i64, i1} %t3867, 1
  br i1 %t3869, label %fixslow895, label %fixmerge896
fixslow895:
  %t3870 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge896
fixmerge896:
  %t3871 = phi i64 [ %t3868, %fixfast894 ], [ %t3870, %fixslow895 ]
  %t3872 = and i64 %self, -8
  %t3873 = inttoptr i64 %t3872 to ptr
  %t3874 = getelementptr i64, ptr %t3873, i64 3
  %t3875 = load i64, ptr %t3874
  %t3876 = call i64 @rt_vector_ref(i64 %t3875, i64 %a0)
  %t3877 = call i64 @rt_cons(i64 %t3876, i64 %a1)
  %t3878 = musttail call fastcc i64 @"scheme.base:code_872"(i64 %self, i64 2, i64 %t3871, i64 %t3877, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3878
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3879 = icmp sge i64 %argc, 1
  br i1 %t3879, label %argok898, label %arityerr897
arityerr897:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok898:
  %t3880 = call ptr @rt_alloc_words(i64 8)
  %t3881 = getelementptr i64, ptr %t3880, i64 0
  store i64 %a0, ptr %t3881
  %t3882 = getelementptr i64, ptr %t3880, i64 1
  store i64 %a1, ptr %t3882
  %t3883 = getelementptr i64, ptr %t3880, i64 2
  store i64 %a2, ptr %t3883
  %t3884 = getelementptr i64, ptr %t3880, i64 3
  store i64 %a3, ptr %t3884
  %t3885 = getelementptr i64, ptr %t3880, i64 4
  store i64 %a4, ptr %t3885
  %t3886 = getelementptr i64, ptr %t3880, i64 5
  store i64 %a5, ptr %t3886
  %t3887 = getelementptr i64, ptr %t3880, i64 6
  store i64 %a6, ptr %t3887
  %t3888 = getelementptr i64, ptr %t3880, i64 7
  store i64 %a7, ptr %t3888
  %t3889 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3880, ptr %overflow)
  %t3890 = call i64 @rt_vector_length(i64 %a0)
  %t3891 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3891)
  %t3892 = and i64 %t3891, -8
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = load i64, ptr %t3893
  %t3895 = inttoptr i64 %t3894 to ptr
  %t3896 = call fastcc i64%t3895(i64 %t3891, i64 1, i64 %t3889, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3897 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3897)
  %t3898 = and i64 %t3897, -8
  %t3899 = inttoptr i64 %t3898 to ptr
  %t3900 = load i64, ptr %t3899
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = call fastcc i64%t3901(i64 %t3897, i64 2, i64 %t3889, i64 %t3890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3903 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3904 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3904)
  %t3905 = and i64 %t3904, -8
  %t3906 = inttoptr i64 %t3905 to ptr
  %t3907 = load i64, ptr %t3906
  %t3908 = inttoptr i64 %t3907 to ptr
  %t3909 = call fastcc i64%t3908(i64 %t3904, i64 4, i64 %t3903, i64 %t3896, i64 %t3902, i64 %t3890, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3910 = call ptr @rt_alloc_words(i64 4)
  %t3911 = ptrtoint ptr %t3910 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_872" to i64), ptr %t3910
  %t3912 = or i64 %t3911, 4
  %t3913 = getelementptr i64, ptr %t3910, i64 1
  store i64 %t3896, ptr %t3913
  %t3914 = getelementptr i64, ptr %t3910, i64 2
  store i64 %t3912, ptr %t3914
  %t3915 = getelementptr i64, ptr %t3910, i64 3
  store i64 %a0, ptr %t3915
  %t3916 = or i64 %t3902, 8
  %t3917 = and i64 %t3916, 7
  %t3918 = icmp eq i64 %t3917, 0
  br i1 %t3918, label %fixfast899, label %fixslow900
fixfast899:
  %t3919 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3902, i64 8)
  %t3920 = extractvalue {i64, i1} %t3919, 0
  %t3921 = extractvalue {i64, i1} %t3919, 1
  br i1 %t3921, label %fixslow900, label %fixmerge901
fixslow900:
  %t3922 = call i64 @rt_sub(i64 %t3902, i64 8)
  br label %fixmerge901
fixmerge901:
  %t3923 = phi i64 [ %t3920, %fixfast899 ], [ %t3922, %fixslow900 ]
  %t3924 = musttail call fastcc i64 @"scheme.base:code_872"(i64 %t3912, i64 2, i64 %t3923, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3924
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3925 = call i64 @rt_vector_length(i64 %a0)
  %t3926 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3926)
  %t3927 = and i64 %t3926, -8
  %t3928 = inttoptr i64 %t3927 to ptr
  %t3929 = load i64, ptr %t3928
  %t3930 = inttoptr i64 %t3929 to ptr
  %t3931 = call fastcc i64%t3930(i64 %t3926, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3932 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3932)
  %t3933 = and i64 %t3932, -8
  %t3934 = inttoptr i64 %t3933 to ptr
  %t3935 = load i64, ptr %t3934
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = call fastcc i64%t3936(i64 %t3932, i64 2, i64 2, i64 %t3925, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3938 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3939 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3939)
  %t3940 = and i64 %t3939, -8
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = load i64, ptr %t3941
  %t3943 = inttoptr i64 %t3942 to ptr
  %t3944 = call fastcc i64%t3943(i64 %t3939, i64 4, i64 %t3938, i64 %t3931, i64 %t3937, i64 %t3925, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3945 = call ptr @rt_alloc_words(i64 4)
  %t3946 = ptrtoint ptr %t3945 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_872" to i64), ptr %t3945
  %t3947 = or i64 %t3946, 4
  %t3948 = getelementptr i64, ptr %t3945, i64 1
  store i64 %t3931, ptr %t3948
  %t3949 = getelementptr i64, ptr %t3945, i64 2
  store i64 %t3947, ptr %t3949
  %t3950 = getelementptr i64, ptr %t3945, i64 3
  store i64 %a0, ptr %t3950
  %t3951 = or i64 %t3937, 8
  %t3952 = and i64 %t3951, 7
  %t3953 = icmp eq i64 %t3952, 0
  br i1 %t3953, label %fixfast902, label %fixslow903
fixfast902:
  %t3954 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3937, i64 8)
  %t3955 = extractvalue {i64, i1} %t3954, 0
  %t3956 = extractvalue {i64, i1} %t3954, 1
  br i1 %t3956, label %fixslow903, label %fixmerge904
fixslow903:
  %t3957 = call i64 @rt_sub(i64 %t3937, i64 8)
  br label %fixmerge904
fixmerge904:
  %t3958 = phi i64 [ %t3955, %fixfast902 ], [ %t3957, %fixslow903 ]
  %t3959 = musttail call fastcc i64 @"scheme.base:code_872"(i64 %t3947, i64 2, i64 %t3958, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3959
}

define fastcc i64 @"scheme.base:code_885"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3964 = icmp eq i64 %argc, 1
  br i1 %t3964, label %argok906, label %arityerr905
arityerr905:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok906:
  %t3965 = and i64 %self, -8
  %t3966 = inttoptr i64 %t3965 to ptr
  %t3967 = getelementptr i64, ptr %t3966, i64 1
  %t3968 = load i64, ptr %t3967
  %t3969 = or i64 %a0, %t3968
  %t3970 = and i64 %t3969, 7
  %t3971 = icmp eq i64 %t3970, 0
  br i1 %t3971, label %fixfast907, label %fixslow908
fixfast907:
  %t3972 = icmp eq i64 %a0, %t3968
  %t3973 = select i1 %t3972, i64 257, i64 1
  br label %fixmerge909
fixslow908:
  %t3974 = call i64 @rt_num_eq(i64 %a0, i64 %t3968)
  br label %fixmerge909
fixmerge909:
  %t3975 = phi i64 [ %t3973, %fixfast907 ], [ %t3974, %fixslow908 ]
  %t3976 = icmp ne i64 %t3975, 1
  br i1 %t3976, label %then910, label %else911
then910:
  %t3977 = and i64 %self, -8
  %t3978 = inttoptr i64 %t3977 to ptr
  %t3979 = getelementptr i64, ptr %t3978, i64 2
  %t3980 = load i64, ptr %t3979
  ret i64 %t3980
else911:
  %t3981 = and i64 %self, -8
  %t3982 = inttoptr i64 %t3981 to ptr
  %t3983 = getelementptr i64, ptr %t3982, i64 2
  %t3984 = load i64, ptr %t3983
  %t3985 = and i64 %self, -8
  %t3986 = inttoptr i64 %t3985 to ptr
  %t3987 = getelementptr i64, ptr %t3986, i64 3
  %t3988 = load i64, ptr %t3987
  %t3989 = or i64 %a0, %t3988
  %t3990 = and i64 %t3989, 7
  %t3991 = icmp eq i64 %t3990, 0
  br i1 %t3991, label %fixfast912, label %fixslow913
fixfast912:
  %t3992 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3988)
  %t3993 = extractvalue {i64, i1} %t3992, 0
  %t3994 = extractvalue {i64, i1} %t3992, 1
  br i1 %t3994, label %fixslow913, label %fixmerge914
fixslow913:
  %t3995 = call i64 @rt_sub(i64 %a0, i64 %t3988)
  br label %fixmerge914
fixmerge914:
  %t3996 = phi i64 [ %t3993, %fixfast912 ], [ %t3995, %fixslow913 ]
  %t3997 = and i64 %self, -8
  %t3998 = inttoptr i64 %t3997 to ptr
  %t3999 = getelementptr i64, ptr %t3998, i64 4
  %t4000 = load i64, ptr %t3999
  %t4001 = call i64 @rt_vector_ref(i64 %t4000, i64 %a0)
  %t4002 = call i64 @rt_vector_set(i64 %t3984, i64 %t3996, i64 %t4001)
  %t4003 = or i64 %a0, 8
  %t4004 = and i64 %t4003, 7
  %t4005 = icmp eq i64 %t4004, 0
  br i1 %t4005, label %fixfast915, label %fixslow916
fixfast915:
  %t4006 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4007 = extractvalue {i64, i1} %t4006, 0
  %t4008 = extractvalue {i64, i1} %t4006, 1
  br i1 %t4008, label %fixslow916, label %fixmerge917
fixslow916:
  %t4009 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge917
fixmerge917:
  %t4010 = phi i64 [ %t4007, %fixfast915 ], [ %t4009, %fixslow916 ]
  %t4011 = musttail call fastcc i64 @"scheme.base:code_885"(i64 %self, i64 1, i64 %t4010, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4011
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4012 = icmp sge i64 %argc, 1
  br i1 %t4012, label %argok919, label %arityerr918
arityerr918:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok919:
  %t4013 = call ptr @rt_alloc_words(i64 8)
  %t4014 = getelementptr i64, ptr %t4013, i64 0
  store i64 %a0, ptr %t4014
  %t4015 = getelementptr i64, ptr %t4013, i64 1
  store i64 %a1, ptr %t4015
  %t4016 = getelementptr i64, ptr %t4013, i64 2
  store i64 %a2, ptr %t4016
  %t4017 = getelementptr i64, ptr %t4013, i64 3
  store i64 %a3, ptr %t4017
  %t4018 = getelementptr i64, ptr %t4013, i64 4
  store i64 %a4, ptr %t4018
  %t4019 = getelementptr i64, ptr %t4013, i64 5
  store i64 %a5, ptr %t4019
  %t4020 = getelementptr i64, ptr %t4013, i64 6
  store i64 %a6, ptr %t4020
  %t4021 = getelementptr i64, ptr %t4013, i64 7
  store i64 %a7, ptr %t4021
  %t4022 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4013, ptr %overflow)
  %t4023 = call i64 @rt_vector_length(i64 %a0)
  %t4024 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4024)
  %t4025 = and i64 %t4024, -8
  %t4026 = inttoptr i64 %t4025 to ptr
  %t4027 = load i64, ptr %t4026
  %t4028 = inttoptr i64 %t4027 to ptr
  %t4029 = call fastcc i64%t4028(i64 %t4024, i64 1, i64 %t4022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4030 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4030)
  %t4031 = and i64 %t4030, -8
  %t4032 = inttoptr i64 %t4031 to ptr
  %t4033 = load i64, ptr %t4032
  %t4034 = inttoptr i64 %t4033 to ptr
  %t4035 = call fastcc i64%t4034(i64 %t4030, i64 2, i64 %t4022, i64 %t4023, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4036 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4037 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4037)
  %t4038 = and i64 %t4037, -8
  %t4039 = inttoptr i64 %t4038 to ptr
  %t4040 = load i64, ptr %t4039
  %t4041 = inttoptr i64 %t4040 to ptr
  %t4042 = call fastcc i64%t4041(i64 %t4037, i64 4, i64 %t4036, i64 %t4029, i64 %t4035, i64 %t4023, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4043 = or i64 %t4035, %t4029
  %t4044 = and i64 %t4043, 7
  %t4045 = icmp eq i64 %t4044, 0
  br i1 %t4045, label %fixfast920, label %fixslow921
fixfast920:
  %t4046 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4035, i64 %t4029)
  %t4047 = extractvalue {i64, i1} %t4046, 0
  %t4048 = extractvalue {i64, i1} %t4046, 1
  br i1 %t4048, label %fixslow921, label %fixmerge922
fixslow921:
  %t4049 = call i64 @rt_sub(i64 %t4035, i64 %t4029)
  br label %fixmerge922
fixmerge922:
  %t4050 = phi i64 [ %t4047, %fixfast920 ], [ %t4049, %fixslow921 ]
  %t4051 = call i64 @rt_make_vector(i64 %t4050, i64 0)
  %t4052 = call ptr @rt_alloc_words(i64 6)
  %t4053 = ptrtoint ptr %t4052 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_885" to i64), ptr %t4052
  %t4054 = or i64 %t4053, 4
  %t4055 = getelementptr i64, ptr %t4052, i64 1
  store i64 %t4035, ptr %t4055
  %t4056 = getelementptr i64, ptr %t4052, i64 2
  store i64 %t4051, ptr %t4056
  %t4057 = getelementptr i64, ptr %t4052, i64 3
  store i64 %t4029, ptr %t4057
  %t4058 = getelementptr i64, ptr %t4052, i64 4
  store i64 %a0, ptr %t4058
  %t4059 = getelementptr i64, ptr %t4052, i64 5
  store i64 %t4054, ptr %t4059
  %t4060 = musttail call fastcc i64 @"scheme.base:code_885"(i64 %t4054, i64 1, i64 %t4029, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4060
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4061 = call i64 @rt_vector_length(i64 %a0)
  %t4062 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4062)
  %t4063 = and i64 %t4062, -8
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = load i64, ptr %t4064
  %t4066 = inttoptr i64 %t4065 to ptr
  %t4067 = call fastcc i64%t4066(i64 %t4062, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4068 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4068)
  %t4069 = and i64 %t4068, -8
  %t4070 = inttoptr i64 %t4069 to ptr
  %t4071 = load i64, ptr %t4070
  %t4072 = inttoptr i64 %t4071 to ptr
  %t4073 = call fastcc i64%t4072(i64 %t4068, i64 2, i64 2, i64 %t4061, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4074 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4075 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4075)
  %t4076 = and i64 %t4075, -8
  %t4077 = inttoptr i64 %t4076 to ptr
  %t4078 = load i64, ptr %t4077
  %t4079 = inttoptr i64 %t4078 to ptr
  %t4080 = call fastcc i64%t4079(i64 %t4075, i64 4, i64 %t4074, i64 %t4067, i64 %t4073, i64 %t4061, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4081 = or i64 %t4073, %t4067
  %t4082 = and i64 %t4081, 7
  %t4083 = icmp eq i64 %t4082, 0
  br i1 %t4083, label %fixfast923, label %fixslow924
fixfast923:
  %t4084 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4073, i64 %t4067)
  %t4085 = extractvalue {i64, i1} %t4084, 0
  %t4086 = extractvalue {i64, i1} %t4084, 1
  br i1 %t4086, label %fixslow924, label %fixmerge925
fixslow924:
  %t4087 = call i64 @rt_sub(i64 %t4073, i64 %t4067)
  br label %fixmerge925
fixmerge925:
  %t4088 = phi i64 [ %t4085, %fixfast923 ], [ %t4087, %fixslow924 ]
  %t4089 = call i64 @rt_make_vector(i64 %t4088, i64 0)
  %t4090 = call ptr @rt_alloc_words(i64 6)
  %t4091 = ptrtoint ptr %t4090 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_885" to i64), ptr %t4090
  %t4092 = or i64 %t4091, 4
  %t4093 = getelementptr i64, ptr %t4090, i64 1
  store i64 %t4073, ptr %t4093
  %t4094 = getelementptr i64, ptr %t4090, i64 2
  store i64 %t4089, ptr %t4094
  %t4095 = getelementptr i64, ptr %t4090, i64 3
  store i64 %t4067, ptr %t4095
  %t4096 = getelementptr i64, ptr %t4090, i64 4
  store i64 %a0, ptr %t4096
  %t4097 = getelementptr i64, ptr %t4090, i64 5
  store i64 %t4092, ptr %t4097
  %t4098 = musttail call fastcc i64 @"scheme.base:code_885"(i64 %t4092, i64 1, i64 %t4067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4098
}

define fastcc i64 @"scheme.base:code_901"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4103 = icmp eq i64 %argc, 1
  br i1 %t4103, label %argok927, label %arityerr926
arityerr926:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok927:
  %t4104 = and i64 %self, -8
  %t4105 = inttoptr i64 %t4104 to ptr
  %t4106 = getelementptr i64, ptr %t4105, i64 1
  %t4107 = load i64, ptr %t4106
  %t4108 = or i64 %a0, %t4107
  %t4109 = and i64 %t4108, 7
  %t4110 = icmp eq i64 %t4109, 0
  br i1 %t4110, label %fixfast928, label %fixslow929
fixfast928:
  %t4111 = icmp eq i64 %a0, %t4107
  %t4112 = select i1 %t4111, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t4113 = call i64 @rt_num_eq(i64 %a0, i64 %t4107)
  br label %fixmerge930
fixmerge930:
  %t4114 = phi i64 [ %t4112, %fixfast928 ], [ %t4113, %fixslow929 ]
  %t4115 = icmp ne i64 %t4114, 1
  br i1 %t4115, label %then931, label %else932
then931:
  %t4116 = and i64 %self, -8
  %t4117 = inttoptr i64 %t4116 to ptr
  %t4118 = getelementptr i64, ptr %t4117, i64 3
  %t4119 = load i64, ptr %t4118
  %t4120 = call i64 @rt_cdr(i64 %t4119)
  %t4121 = and i64 %self, -8
  %t4122 = inttoptr i64 %t4121 to ptr
  %t4123 = getelementptr i64, ptr %t4122, i64 4
  %t4124 = load i64, ptr %t4123
  %t4125 = and i64 %self, -8
  %t4126 = inttoptr i64 %t4125 to ptr
  %t4127 = getelementptr i64, ptr %t4126, i64 1
  %t4128 = load i64, ptr %t4127
  %t4129 = or i64 %t4124, %t4128
  %t4130 = and i64 %t4129, 7
  %t4131 = icmp eq i64 %t4130, 0
  br i1 %t4131, label %fixfast933, label %fixslow934
fixfast933:
  %t4132 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4124, i64 %t4128)
  %t4133 = extractvalue {i64, i1} %t4132, 0
  %t4134 = extractvalue {i64, i1} %t4132, 1
  br i1 %t4134, label %fixslow934, label %fixmerge935
fixslow934:
  %t4135 = call i64 @rt_add(i64 %t4124, i64 %t4128)
  br label %fixmerge935
fixmerge935:
  %t4136 = phi i64 [ %t4133, %fixfast933 ], [ %t4135, %fixslow934 ]
  %t4137 = and i64 %self, -8
  %t4138 = inttoptr i64 %t4137 to ptr
  %t4139 = getelementptr i64, ptr %t4138, i64 2
  %t4140 = load i64, ptr %t4139
  %t4141 = musttail call fastcc i64 @"scheme.base:code_899"(i64 %t4140, i64 2, i64 %t4120, i64 %t4136, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4141
else932:
  %t4142 = and i64 %self, -8
  %t4143 = inttoptr i64 %t4142 to ptr
  %t4144 = getelementptr i64, ptr %t4143, i64 5
  %t4145 = load i64, ptr %t4144
  %t4146 = and i64 %self, -8
  %t4147 = inttoptr i64 %t4146 to ptr
  %t4148 = getelementptr i64, ptr %t4147, i64 4
  %t4149 = load i64, ptr %t4148
  %t4150 = or i64 %t4149, %a0
  %t4151 = and i64 %t4150, 7
  %t4152 = icmp eq i64 %t4151, 0
  br i1 %t4152, label %fixfast936, label %fixslow937
fixfast936:
  %t4153 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4149, i64 %a0)
  %t4154 = extractvalue {i64, i1} %t4153, 0
  %t4155 = extractvalue {i64, i1} %t4153, 1
  br i1 %t4155, label %fixslow937, label %fixmerge938
fixslow937:
  %t4156 = call i64 @rt_add(i64 %t4149, i64 %a0)
  br label %fixmerge938
fixmerge938:
  %t4157 = phi i64 [ %t4154, %fixfast936 ], [ %t4156, %fixslow937 ]
  %t4158 = and i64 %self, -8
  %t4159 = inttoptr i64 %t4158 to ptr
  %t4160 = getelementptr i64, ptr %t4159, i64 6
  %t4161 = load i64, ptr %t4160
  %t4162 = call i64 @rt_vector_ref(i64 %t4161, i64 %a0)
  %t4163 = call i64 @rt_vector_set(i64 %t4145, i64 %t4157, i64 %t4162)
  %t4164 = or i64 %a0, 8
  %t4165 = and i64 %t4164, 7
  %t4166 = icmp eq i64 %t4165, 0
  br i1 %t4166, label %fixfast939, label %fixslow940
fixfast939:
  %t4167 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4168 = extractvalue {i64, i1} %t4167, 0
  %t4169 = extractvalue {i64, i1} %t4167, 1
  br i1 %t4169, label %fixslow940, label %fixmerge941
fixslow940:
  %t4170 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge941
fixmerge941:
  %t4171 = phi i64 [ %t4168, %fixfast939 ], [ %t4170, %fixslow940 ]
  %t4172 = musttail call fastcc i64 @"scheme.base:code_901"(i64 %self, i64 1, i64 %t4171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4172
}

define fastcc i64 @"scheme.base:code_899"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4173 = icmp eq i64 %argc, 2
  br i1 %t4173, label %argok943, label %arityerr942
arityerr942:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok943:
  %t4174 = call i64 @rt_null_p(i64 %a0)
  %t4175 = icmp ne i64 %t4174, 1
  br i1 %t4175, label %then944, label %else945
then944:
  %t4176 = and i64 %self, -8
  %t4177 = inttoptr i64 %t4176 to ptr
  %t4178 = getelementptr i64, ptr %t4177, i64 1
  %t4179 = load i64, ptr %t4178
  ret i64 %t4179
else945:
  %t4180 = call i64 @rt_car(i64 %a0)
  %t4181 = call i64 @rt_vector_length(i64 %t4180)
  %t4182 = call ptr @rt_alloc_words(i64 8)
  %t4183 = ptrtoint ptr %t4182 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_901" to i64), ptr %t4182
  %t4184 = or i64 %t4183, 4
  %t4185 = getelementptr i64, ptr %t4182, i64 1
  store i64 %t4181, ptr %t4185
  %t4186 = and i64 %self, -8
  %t4187 = inttoptr i64 %t4186 to ptr
  %t4188 = getelementptr i64, ptr %t4187, i64 2
  %t4189 = load i64, ptr %t4188
  %t4190 = getelementptr i64, ptr %t4182, i64 2
  store i64 %t4189, ptr %t4190
  %t4191 = getelementptr i64, ptr %t4182, i64 3
  store i64 %a0, ptr %t4191
  %t4192 = getelementptr i64, ptr %t4182, i64 4
  store i64 %a1, ptr %t4192
  %t4193 = and i64 %self, -8
  %t4194 = inttoptr i64 %t4193 to ptr
  %t4195 = getelementptr i64, ptr %t4194, i64 1
  %t4196 = load i64, ptr %t4195
  %t4197 = getelementptr i64, ptr %t4182, i64 5
  store i64 %t4196, ptr %t4197
  %t4198 = getelementptr i64, ptr %t4182, i64 6
  store i64 %t4180, ptr %t4198
  %t4199 = getelementptr i64, ptr %t4182, i64 7
  store i64 %t4184, ptr %t4199
  %t4200 = musttail call fastcc i64 @"scheme.base:code_901"(i64 %t4184, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4200
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4201 = icmp sge i64 %argc, 0
  br i1 %t4201, label %argok947, label %arityerr946
arityerr946:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok947:
  %t4202 = call ptr @rt_alloc_words(i64 8)
  %t4203 = getelementptr i64, ptr %t4202, i64 0
  store i64 %a0, ptr %t4203
  %t4204 = getelementptr i64, ptr %t4202, i64 1
  store i64 %a1, ptr %t4204
  %t4205 = getelementptr i64, ptr %t4202, i64 2
  store i64 %a2, ptr %t4205
  %t4206 = getelementptr i64, ptr %t4202, i64 3
  store i64 %a3, ptr %t4206
  %t4207 = getelementptr i64, ptr %t4202, i64 4
  store i64 %a4, ptr %t4207
  %t4208 = getelementptr i64, ptr %t4202, i64 5
  store i64 %a5, ptr %t4208
  %t4209 = getelementptr i64, ptr %t4202, i64 6
  store i64 %a6, ptr %t4209
  %t4210 = getelementptr i64, ptr %t4202, i64 7
  store i64 %a7, ptr %t4210
  %t4211 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t4202, ptr %overflow)
  %t4212 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4212)
  %t4213 = and i64 %t4212, -8
  %t4214 = inttoptr i64 %t4213 to ptr
  %t4215 = load i64, ptr %t4214
  %t4216 = inttoptr i64 %t4215 to ptr
  %t4217 = call fastcc i64%t4216(i64 %t4212, i64 1, i64 %t4211, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4218 = call i64 @rt_make_vector(i64 %t4217, i64 0)
  %t4219 = call ptr @rt_alloc_words(i64 3)
  %t4220 = ptrtoint ptr %t4219 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_899" to i64), ptr %t4219
  %t4221 = or i64 %t4220, 4
  %t4222 = getelementptr i64, ptr %t4219, i64 1
  store i64 %t4218, ptr %t4222
  %t4223 = getelementptr i64, ptr %t4219, i64 2
  store i64 %t4221, ptr %t4223
  %t4224 = musttail call fastcc i64 @"scheme.base:code_899"(i64 %t4221, i64 2, i64 %t4211, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4224
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4225 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4225)
  %t4226 = and i64 %t4225, -8
  %t4227 = inttoptr i64 %t4226 to ptr
  %t4228 = load i64, ptr %t4227
  %t4229 = inttoptr i64 %t4228 to ptr
  %t4230 = call fastcc i64%t4229(i64 %t4225, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4231 = call i64 @rt_make_vector(i64 %t4230, i64 0)
  %t4232 = call ptr @rt_alloc_words(i64 3)
  %t4233 = ptrtoint ptr %t4232 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_899" to i64), ptr %t4232
  %t4234 = or i64 %t4233, 4
  %t4235 = getelementptr i64, ptr %t4232, i64 1
  store i64 %t4231, ptr %t4235
  %t4236 = getelementptr i64, ptr %t4232, i64 2
  store i64 %t4234, ptr %t4236
  %t4237 = musttail call fastcc i64 @"scheme.base:code_899"(i64 %t4234, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4237
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4242 = icmp eq i64 %argc, 1
  br i1 %t4242, label %argok949, label %arityerr948
arityerr948:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok949:
  %t4243 = call i64 @rt_null_p(i64 %a0)
  %t4244 = icmp ne i64 %t4243, 1
  br i1 %t4244, label %then950, label %else951
then950:
  ret i64 0
else951:
  %t4245 = call i64 @rt_car(i64 %a0)
  %t4246 = call i64 @rt_vector_length(i64 %t4245)
  %t4247 = call i64 @rt_cdr(i64 %a0)
  %t4248 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4248)
  %t4249 = and i64 %t4248, -8
  %t4250 = inttoptr i64 %t4249 to ptr
  %t4251 = load i64, ptr %t4250
  %t4252 = inttoptr i64 %t4251 to ptr
  %t4253 = call fastcc i64%t4252(i64 %t4248, i64 1, i64 %t4247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4254 = or i64 %t4246, %t4253
  %t4255 = and i64 %t4254, 7
  %t4256 = icmp eq i64 %t4255, 0
  br i1 %t4256, label %fixfast952, label %fixslow953
fixfast952:
  %t4257 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4246, i64 %t4253)
  %t4258 = extractvalue {i64, i1} %t4257, 0
  %t4259 = extractvalue {i64, i1} %t4257, 1
  br i1 %t4259, label %fixslow953, label %fixmerge954
fixslow953:
  %t4260 = call i64 @rt_add(i64 %t4246, i64 %t4253)
  br label %fixmerge954
fixmerge954:
  %t4261 = phi i64 [ %t4258, %fixfast952 ], [ %t4260, %fixslow953 ]
  ret i64 %t4261
}

define fastcc i64 @"scheme.base:code_916"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4266 = icmp eq i64 %argc, 1
  br i1 %t4266, label %argok956, label %arityerr955
arityerr955:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok956:
  %t4267 = and i64 %self, -8
  %t4268 = inttoptr i64 %t4267 to ptr
  %t4269 = getelementptr i64, ptr %t4268, i64 1
  %t4270 = load i64, ptr %t4269
  %t4271 = or i64 %a0, %t4270
  %t4272 = and i64 %t4271, 7
  %t4273 = icmp eq i64 %t4272, 0
  br i1 %t4273, label %fixfast957, label %fixslow958
fixfast957:
  %t4274 = icmp eq i64 %a0, %t4270
  %t4275 = select i1 %t4274, i64 257, i64 1
  br label %fixmerge959
fixslow958:
  %t4276 = call i64 @rt_num_eq(i64 %a0, i64 %t4270)
  br label %fixmerge959
fixmerge959:
  %t4277 = phi i64 [ %t4275, %fixfast957 ], [ %t4276, %fixslow958 ]
  %t4278 = icmp ne i64 %t4277, 1
  br i1 %t4278, label %then960, label %else961
then960:
  %t4279 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4279)
  %t4280 = and i64 %t4279, -8
  %t4281 = inttoptr i64 %t4280 to ptr
  %t4282 = load i64, ptr %t4281
  %t4283 = inttoptr i64 %t4282 to ptr
  %t4284 = musttail call fastcc i64 %t4283(i64 %t4279, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4284
else961:
  %t4285 = and i64 %self, -8
  %t4286 = inttoptr i64 %t4285 to ptr
  %t4287 = getelementptr i64, ptr %t4286, i64 2
  %t4288 = load i64, ptr %t4287
  %t4289 = and i64 %self, -8
  %t4290 = inttoptr i64 %t4289 to ptr
  %t4291 = getelementptr i64, ptr %t4290, i64 3
  %t4292 = load i64, ptr %t4291
  %t4293 = call i64 @rt_vector_set(i64 %t4288, i64 %a0, i64 %t4292)
  %t4294 = or i64 %a0, 8
  %t4295 = and i64 %t4294, 7
  %t4296 = icmp eq i64 %t4295, 0
  br i1 %t4296, label %fixfast962, label %fixslow963
fixfast962:
  %t4297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4298 = extractvalue {i64, i1} %t4297, 0
  %t4299 = extractvalue {i64, i1} %t4297, 1
  br i1 %t4299, label %fixslow963, label %fixmerge964
fixslow963:
  %t4300 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge964
fixmerge964:
  %t4301 = phi i64 [ %t4298, %fixfast962 ], [ %t4300, %fixslow963 ]
  %t4302 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %self, i64 1, i64 %t4301, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4302
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4303 = icmp sge i64 %argc, 2
  br i1 %t4303, label %argok966, label %arityerr965
arityerr965:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok966:
  %t4304 = call ptr @rt_alloc_words(i64 8)
  %t4305 = getelementptr i64, ptr %t4304, i64 0
  store i64 %a0, ptr %t4305
  %t4306 = getelementptr i64, ptr %t4304, i64 1
  store i64 %a1, ptr %t4306
  %t4307 = getelementptr i64, ptr %t4304, i64 2
  store i64 %a2, ptr %t4307
  %t4308 = getelementptr i64, ptr %t4304, i64 3
  store i64 %a3, ptr %t4308
  %t4309 = getelementptr i64, ptr %t4304, i64 4
  store i64 %a4, ptr %t4309
  %t4310 = getelementptr i64, ptr %t4304, i64 5
  store i64 %a5, ptr %t4310
  %t4311 = getelementptr i64, ptr %t4304, i64 6
  store i64 %a6, ptr %t4311
  %t4312 = getelementptr i64, ptr %t4304, i64 7
  store i64 %a7, ptr %t4312
  %t4313 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4304, ptr %overflow)
  %t4314 = call i64 @rt_vector_length(i64 %a0)
  %t4315 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4315)
  %t4316 = and i64 %t4315, -8
  %t4317 = inttoptr i64 %t4316 to ptr
  %t4318 = load i64, ptr %t4317
  %t4319 = inttoptr i64 %t4318 to ptr
  %t4320 = call fastcc i64%t4319(i64 %t4315, i64 1, i64 %t4313, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4321 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4321)
  %t4322 = and i64 %t4321, -8
  %t4323 = inttoptr i64 %t4322 to ptr
  %t4324 = load i64, ptr %t4323
  %t4325 = inttoptr i64 %t4324 to ptr
  %t4326 = call fastcc i64%t4325(i64 %t4321, i64 2, i64 %t4313, i64 %t4314, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4327 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4328 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4328)
  %t4329 = and i64 %t4328, -8
  %t4330 = inttoptr i64 %t4329 to ptr
  %t4331 = load i64, ptr %t4330
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = call fastcc i64%t4332(i64 %t4328, i64 4, i64 %t4327, i64 %t4320, i64 %t4326, i64 %t4314, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4334 = call ptr @rt_alloc_words(i64 5)
  %t4335 = ptrtoint ptr %t4334 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4334
  %t4336 = or i64 %t4335, 4
  %t4337 = getelementptr i64, ptr %t4334, i64 1
  store i64 %t4326, ptr %t4337
  %t4338 = getelementptr i64, ptr %t4334, i64 2
  store i64 %a0, ptr %t4338
  %t4339 = getelementptr i64, ptr %t4334, i64 3
  store i64 %a1, ptr %t4339
  %t4340 = getelementptr i64, ptr %t4334, i64 4
  store i64 %t4336, ptr %t4340
  %t4341 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4336, i64 1, i64 %t4320, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4341
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4342 = call i64 @rt_vector_length(i64 %a0)
  %t4343 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4343)
  %t4344 = and i64 %t4343, -8
  %t4345 = inttoptr i64 %t4344 to ptr
  %t4346 = load i64, ptr %t4345
  %t4347 = inttoptr i64 %t4346 to ptr
  %t4348 = call fastcc i64%t4347(i64 %t4343, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4349 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4349)
  %t4350 = and i64 %t4349, -8
  %t4351 = inttoptr i64 %t4350 to ptr
  %t4352 = load i64, ptr %t4351
  %t4353 = inttoptr i64 %t4352 to ptr
  %t4354 = call fastcc i64%t4353(i64 %t4349, i64 2, i64 2, i64 %t4342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4355 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4356 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4356)
  %t4357 = and i64 %t4356, -8
  %t4358 = inttoptr i64 %t4357 to ptr
  %t4359 = load i64, ptr %t4358
  %t4360 = inttoptr i64 %t4359 to ptr
  %t4361 = call fastcc i64%t4360(i64 %t4356, i64 4, i64 %t4355, i64 %t4348, i64 %t4354, i64 %t4342, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4362 = call ptr @rt_alloc_words(i64 5)
  %t4363 = ptrtoint ptr %t4362 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4362
  %t4364 = or i64 %t4363, 4
  %t4365 = getelementptr i64, ptr %t4362, i64 1
  store i64 %t4354, ptr %t4365
  %t4366 = getelementptr i64, ptr %t4362, i64 2
  store i64 %a0, ptr %t4366
  %t4367 = getelementptr i64, ptr %t4362, i64 3
  store i64 %a1, ptr %t4367
  %t4368 = getelementptr i64, ptr %t4362, i64 4
  store i64 %t4364, ptr %t4368
  %t4369 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4364, i64 1, i64 %t4348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4369
}

define fastcc i64 @"scheme.base:code_936"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4374 = icmp eq i64 %argc, 1
  br i1 %t4374, label %argok968, label %arityerr967
arityerr967:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok968:
  %t4375 = or i64 %a0, 0
  %t4376 = and i64 %t4375, 7
  %t4377 = icmp eq i64 %t4376, 0
  br i1 %t4377, label %fixfast969, label %fixslow970
fixfast969:
  %t4378 = icmp slt i64 %a0, 0
  %t4379 = select i1 %t4378, i64 257, i64 1
  br label %fixmerge971
fixslow970:
  %t4380 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge971
fixmerge971:
  %t4381 = phi i64 [ %t4379, %fixfast969 ], [ %t4380, %fixslow970 ]
  %t4382 = icmp ne i64 %t4381, 1
  br i1 %t4382, label %then972, label %else973
then972:
  %t4383 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4383)
  %t4384 = and i64 %t4383, -8
  %t4385 = inttoptr i64 %t4384 to ptr
  %t4386 = load i64, ptr %t4385
  %t4387 = inttoptr i64 %t4386 to ptr
  %t4388 = musttail call fastcc i64 %t4387(i64 %t4383, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4388
else973:
  %t4389 = and i64 %self, -8
  %t4390 = inttoptr i64 %t4389 to ptr
  %t4391 = getelementptr i64, ptr %t4390, i64 1
  %t4392 = load i64, ptr %t4391
  %t4393 = and i64 %self, -8
  %t4394 = inttoptr i64 %t4393 to ptr
  %t4395 = getelementptr i64, ptr %t4394, i64 2
  %t4396 = load i64, ptr %t4395
  %t4397 = or i64 %t4396, %a0
  %t4398 = and i64 %t4397, 7
  %t4399 = icmp eq i64 %t4398, 0
  br i1 %t4399, label %fixfast974, label %fixslow975
fixfast974:
  %t4400 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4396, i64 %a0)
  %t4401 = extractvalue {i64, i1} %t4400, 0
  %t4402 = extractvalue {i64, i1} %t4400, 1
  br i1 %t4402, label %fixslow975, label %fixmerge976
fixslow975:
  %t4403 = call i64 @rt_add(i64 %t4396, i64 %a0)
  br label %fixmerge976
fixmerge976:
  %t4404 = phi i64 [ %t4401, %fixfast974 ], [ %t4403, %fixslow975 ]
  %t4405 = and i64 %self, -8
  %t4406 = inttoptr i64 %t4405 to ptr
  %t4407 = getelementptr i64, ptr %t4406, i64 3
  %t4408 = load i64, ptr %t4407
  %t4409 = and i64 %self, -8
  %t4410 = inttoptr i64 %t4409 to ptr
  %t4411 = getelementptr i64, ptr %t4410, i64 4
  %t4412 = load i64, ptr %t4411
  %t4413 = or i64 %t4412, %a0
  %t4414 = and i64 %t4413, 7
  %t4415 = icmp eq i64 %t4414, 0
  br i1 %t4415, label %fixfast977, label %fixslow978
fixfast977:
  %t4416 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4412, i64 %a0)
  %t4417 = extractvalue {i64, i1} %t4416, 0
  %t4418 = extractvalue {i64, i1} %t4416, 1
  br i1 %t4418, label %fixslow978, label %fixmerge979
fixslow978:
  %t4419 = call i64 @rt_add(i64 %t4412, i64 %a0)
  br label %fixmerge979
fixmerge979:
  %t4420 = phi i64 [ %t4417, %fixfast977 ], [ %t4419, %fixslow978 ]
  %t4421 = call i64 @rt_vector_ref(i64 %t4408, i64 %t4420)
  %t4422 = call i64 @rt_vector_set(i64 %t4392, i64 %t4404, i64 %t4421)
  %t4423 = or i64 %a0, 8
  %t4424 = and i64 %t4423, 7
  %t4425 = icmp eq i64 %t4424, 0
  br i1 %t4425, label %fixfast980, label %fixslow981
fixfast980:
  %t4426 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4427 = extractvalue {i64, i1} %t4426, 0
  %t4428 = extractvalue {i64, i1} %t4426, 1
  br i1 %t4428, label %fixslow981, label %fixmerge982
fixslow981:
  %t4429 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge982
fixmerge982:
  %t4430 = phi i64 [ %t4427, %fixfast980 ], [ %t4429, %fixslow981 ]
  %t4431 = musttail call fastcc i64 @"scheme.base:code_936"(i64 %self, i64 1, i64 %t4430, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4431
}

define fastcc i64 @"scheme.base:code_938"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4432 = icmp eq i64 %argc, 1
  br i1 %t4432, label %argok984, label %arityerr983
arityerr983:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok984:
  %t4433 = and i64 %self, -8
  %t4434 = inttoptr i64 %t4433 to ptr
  %t4435 = getelementptr i64, ptr %t4434, i64 1
  %t4436 = load i64, ptr %t4435
  %t4437 = and i64 %self, -8
  %t4438 = inttoptr i64 %t4437 to ptr
  %t4439 = getelementptr i64, ptr %t4438, i64 2
  %t4440 = load i64, ptr %t4439
  %t4441 = or i64 %t4436, %t4440
  %t4442 = and i64 %t4441, 7
  %t4443 = icmp eq i64 %t4442, 0
  br i1 %t4443, label %fixfast985, label %fixslow986
fixfast985:
  %t4444 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4436, i64 %t4440)
  %t4445 = extractvalue {i64, i1} %t4444, 0
  %t4446 = extractvalue {i64, i1} %t4444, 1
  br i1 %t4446, label %fixslow986, label %fixmerge987
fixslow986:
  %t4447 = call i64 @rt_sub(i64 %t4436, i64 %t4440)
  br label %fixmerge987
fixmerge987:
  %t4448 = phi i64 [ %t4445, %fixfast985 ], [ %t4447, %fixslow986 ]
  %t4449 = or i64 %a0, %t4448
  %t4450 = and i64 %t4449, 7
  %t4451 = icmp eq i64 %t4450, 0
  br i1 %t4451, label %fixfast988, label %fixslow989
fixfast988:
  %t4452 = icmp eq i64 %a0, %t4448
  %t4453 = select i1 %t4452, i64 257, i64 1
  br label %fixmerge990
fixslow989:
  %t4454 = call i64 @rt_num_eq(i64 %a0, i64 %t4448)
  br label %fixmerge990
fixmerge990:
  %t4455 = phi i64 [ %t4453, %fixfast988 ], [ %t4454, %fixslow989 ]
  %t4456 = icmp ne i64 %t4455, 1
  br i1 %t4456, label %then991, label %else992
then991:
  %t4457 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4457)
  %t4458 = and i64 %t4457, -8
  %t4459 = inttoptr i64 %t4458 to ptr
  %t4460 = load i64, ptr %t4459
  %t4461 = inttoptr i64 %t4460 to ptr
  %t4462 = musttail call fastcc i64 %t4461(i64 %t4457, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4462
else992:
  %t4463 = and i64 %self, -8
  %t4464 = inttoptr i64 %t4463 to ptr
  %t4465 = getelementptr i64, ptr %t4464, i64 3
  %t4466 = load i64, ptr %t4465
  %t4467 = and i64 %self, -8
  %t4468 = inttoptr i64 %t4467 to ptr
  %t4469 = getelementptr i64, ptr %t4468, i64 4
  %t4470 = load i64, ptr %t4469
  %t4471 = or i64 %t4470, %a0
  %t4472 = and i64 %t4471, 7
  %t4473 = icmp eq i64 %t4472, 0
  br i1 %t4473, label %fixfast993, label %fixslow994
fixfast993:
  %t4474 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4470, i64 %a0)
  %t4475 = extractvalue {i64, i1} %t4474, 0
  %t4476 = extractvalue {i64, i1} %t4474, 1
  br i1 %t4476, label %fixslow994, label %fixmerge995
fixslow994:
  %t4477 = call i64 @rt_add(i64 %t4470, i64 %a0)
  br label %fixmerge995
fixmerge995:
  %t4478 = phi i64 [ %t4475, %fixfast993 ], [ %t4477, %fixslow994 ]
  %t4479 = and i64 %self, -8
  %t4480 = inttoptr i64 %t4479 to ptr
  %t4481 = getelementptr i64, ptr %t4480, i64 5
  %t4482 = load i64, ptr %t4481
  %t4483 = and i64 %self, -8
  %t4484 = inttoptr i64 %t4483 to ptr
  %t4485 = getelementptr i64, ptr %t4484, i64 2
  %t4486 = load i64, ptr %t4485
  %t4487 = or i64 %t4486, %a0
  %t4488 = and i64 %t4487, 7
  %t4489 = icmp eq i64 %t4488, 0
  br i1 %t4489, label %fixfast996, label %fixslow997
fixfast996:
  %t4490 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4486, i64 %a0)
  %t4491 = extractvalue {i64, i1} %t4490, 0
  %t4492 = extractvalue {i64, i1} %t4490, 1
  br i1 %t4492, label %fixslow997, label %fixmerge998
fixslow997:
  %t4493 = call i64 @rt_add(i64 %t4486, i64 %a0)
  br label %fixmerge998
fixmerge998:
  %t4494 = phi i64 [ %t4491, %fixfast996 ], [ %t4493, %fixslow997 ]
  %t4495 = call i64 @rt_vector_ref(i64 %t4482, i64 %t4494)
  %t4496 = call i64 @rt_vector_set(i64 %t4466, i64 %t4478, i64 %t4495)
  %t4497 = or i64 %a0, 8
  %t4498 = and i64 %t4497, 7
  %t4499 = icmp eq i64 %t4498, 0
  br i1 %t4499, label %fixfast999, label %fixslow1000
fixfast999:
  %t4500 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4501 = extractvalue {i64, i1} %t4500, 0
  %t4502 = extractvalue {i64, i1} %t4500, 1
  br i1 %t4502, label %fixslow1000, label %fixmerge1001
fixslow1000:
  %t4503 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1001
fixmerge1001:
  %t4504 = phi i64 [ %t4501, %fixfast999 ], [ %t4503, %fixslow1000 ]
  %t4505 = musttail call fastcc i64 @"scheme.base:code_938"(i64 %self, i64 1, i64 %t4504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4505
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4506 = icmp sge i64 %argc, 3
  br i1 %t4506, label %argok1003, label %arityerr1002
arityerr1002:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1003:
  %t4507 = call ptr @rt_alloc_words(i64 8)
  %t4508 = getelementptr i64, ptr %t4507, i64 0
  store i64 %a0, ptr %t4508
  %t4509 = getelementptr i64, ptr %t4507, i64 1
  store i64 %a1, ptr %t4509
  %t4510 = getelementptr i64, ptr %t4507, i64 2
  store i64 %a2, ptr %t4510
  %t4511 = getelementptr i64, ptr %t4507, i64 3
  store i64 %a3, ptr %t4511
  %t4512 = getelementptr i64, ptr %t4507, i64 4
  store i64 %a4, ptr %t4512
  %t4513 = getelementptr i64, ptr %t4507, i64 5
  store i64 %a5, ptr %t4513
  %t4514 = getelementptr i64, ptr %t4507, i64 6
  store i64 %a6, ptr %t4514
  %t4515 = getelementptr i64, ptr %t4507, i64 7
  store i64 %a7, ptr %t4515
  %t4516 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4507, ptr %overflow)
  %t4517 = call i64 @rt_vector_length(i64 %a2)
  %t4518 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4518)
  %t4519 = and i64 %t4518, -8
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = load i64, ptr %t4520
  %t4522 = inttoptr i64 %t4521 to ptr
  %t4523 = call fastcc i64%t4522(i64 %t4518, i64 1, i64 %t4516, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4524 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4524)
  %t4525 = and i64 %t4524, -8
  %t4526 = inttoptr i64 %t4525 to ptr
  %t4527 = load i64, ptr %t4526
  %t4528 = inttoptr i64 %t4527 to ptr
  %t4529 = call fastcc i64%t4528(i64 %t4524, i64 2, i64 %t4516, i64 %t4517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4530 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4531 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4531)
  %t4532 = and i64 %t4531, -8
  %t4533 = inttoptr i64 %t4532 to ptr
  %t4534 = load i64, ptr %t4533
  %t4535 = inttoptr i64 %t4534 to ptr
  %t4536 = call fastcc i64%t4535(i64 %t4531, i64 4, i64 %t4530, i64 %t4523, i64 %t4529, i64 %t4517, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4537 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4538 = or i64 %t4529, %t4523
  %t4539 = and i64 %t4538, 7
  %t4540 = icmp eq i64 %t4539, 0
  br i1 %t4540, label %fixfast1004, label %fixslow1005
fixfast1004:
  %t4541 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4529, i64 %t4523)
  %t4542 = extractvalue {i64, i1} %t4541, 0
  %t4543 = extractvalue {i64, i1} %t4541, 1
  br i1 %t4543, label %fixslow1005, label %fixmerge1006
fixslow1005:
  %t4544 = call i64 @rt_sub(i64 %t4529, i64 %t4523)
  br label %fixmerge1006
fixmerge1006:
  %t4545 = phi i64 [ %t4542, %fixfast1004 ], [ %t4544, %fixslow1005 ]
  %t4546 = or i64 %a1, %t4545
  %t4547 = and i64 %t4546, 7
  %t4548 = icmp eq i64 %t4547, 0
  br i1 %t4548, label %fixfast1007, label %fixslow1008
fixfast1007:
  %t4549 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4545)
  %t4550 = extractvalue {i64, i1} %t4549, 0
  %t4551 = extractvalue {i64, i1} %t4549, 1
  br i1 %t4551, label %fixslow1008, label %fixmerge1009
fixslow1008:
  %t4552 = call i64 @rt_add(i64 %a1, i64 %t4545)
  br label %fixmerge1009
fixmerge1009:
  %t4553 = phi i64 [ %t4550, %fixfast1007 ], [ %t4552, %fixslow1008 ]
  %t4554 = call i64 @rt_vector_length(i64 %a0)
  %t4555 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4555)
  %t4556 = and i64 %t4555, -8
  %t4557 = inttoptr i64 %t4556 to ptr
  %t4558 = load i64, ptr %t4557
  %t4559 = inttoptr i64 %t4558 to ptr
  %t4560 = call fastcc i64%t4559(i64 %t4555, i64 4, i64 %t4537, i64 %a1, i64 %t4553, i64 %t4554, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4561 = or i64 %t4523, %a1
  %t4562 = and i64 %t4561, 7
  %t4563 = icmp eq i64 %t4562, 0
  br i1 %t4563, label %fixfast1010, label %fixslow1011
fixfast1010:
  %t4564 = icmp slt i64 %t4523, %a1
  %t4565 = select i1 %t4564, i64 257, i64 1
  br label %fixmerge1012
fixslow1011:
  %t4566 = call i64 @rt_lt(i64 %t4523, i64 %a1)
  br label %fixmerge1012
fixmerge1012:
  %t4567 = phi i64 [ %t4565, %fixfast1010 ], [ %t4566, %fixslow1011 ]
  %t4568 = icmp ne i64 %t4567, 1
  br i1 %t4568, label %then1013, label %else1014
then1013:
  %t4569 = call ptr @rt_alloc_words(i64 6)
  %t4570 = ptrtoint ptr %t4569 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_936" to i64), ptr %t4569
  %t4571 = or i64 %t4570, 4
  %t4572 = getelementptr i64, ptr %t4569, i64 1
  store i64 %a0, ptr %t4572
  %t4573 = getelementptr i64, ptr %t4569, i64 2
  store i64 %a1, ptr %t4573
  %t4574 = getelementptr i64, ptr %t4569, i64 3
  store i64 %a2, ptr %t4574
  %t4575 = getelementptr i64, ptr %t4569, i64 4
  store i64 %t4523, ptr %t4575
  %t4576 = getelementptr i64, ptr %t4569, i64 5
  store i64 %t4571, ptr %t4576
  %t4577 = or i64 %t4529, %t4523
  %t4578 = and i64 %t4577, 7
  %t4579 = icmp eq i64 %t4578, 0
  br i1 %t4579, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t4580 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4529, i64 %t4523)
  %t4581 = extractvalue {i64, i1} %t4580, 0
  %t4582 = extractvalue {i64, i1} %t4580, 1
  br i1 %t4582, label %fixslow1016, label %fixmerge1017
fixslow1016:
  %t4583 = call i64 @rt_sub(i64 %t4529, i64 %t4523)
  br label %fixmerge1017
fixmerge1017:
  %t4584 = phi i64 [ %t4581, %fixfast1015 ], [ %t4583, %fixslow1016 ]
  %t4585 = or i64 %t4584, 8
  %t4586 = and i64 %t4585, 7
  %t4587 = icmp eq i64 %t4586, 0
  br i1 %t4587, label %fixfast1018, label %fixslow1019
fixfast1018:
  %t4588 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4584, i64 8)
  %t4589 = extractvalue {i64, i1} %t4588, 0
  %t4590 = extractvalue {i64, i1} %t4588, 1
  br i1 %t4590, label %fixslow1019, label %fixmerge1020
fixslow1019:
  %t4591 = call i64 @rt_sub(i64 %t4584, i64 8)
  br label %fixmerge1020
fixmerge1020:
  %t4592 = phi i64 [ %t4589, %fixfast1018 ], [ %t4591, %fixslow1019 ]
  %t4593 = musttail call fastcc i64 @"scheme.base:code_936"(i64 %t4571, i64 1, i64 %t4592, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4593
else1014:
  %t4594 = call ptr @rt_alloc_words(i64 7)
  %t4595 = ptrtoint ptr %t4594 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_938" to i64), ptr %t4594
  %t4596 = or i64 %t4595, 4
  %t4597 = getelementptr i64, ptr %t4594, i64 1
  store i64 %t4529, ptr %t4597
  %t4598 = getelementptr i64, ptr %t4594, i64 2
  store i64 %t4523, ptr %t4598
  %t4599 = getelementptr i64, ptr %t4594, i64 3
  store i64 %a0, ptr %t4599
  %t4600 = getelementptr i64, ptr %t4594, i64 4
  store i64 %a1, ptr %t4600
  %t4601 = getelementptr i64, ptr %t4594, i64 5
  store i64 %a2, ptr %t4601
  %t4602 = getelementptr i64, ptr %t4594, i64 6
  store i64 %t4596, ptr %t4602
  %t4603 = musttail call fastcc i64 @"scheme.base:code_938"(i64 %t4596, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4603
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4604 = call i64 @rt_vector_length(i64 %a2)
  %t4605 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4605)
  %t4606 = and i64 %t4605, -8
  %t4607 = inttoptr i64 %t4606 to ptr
  %t4608 = load i64, ptr %t4607
  %t4609 = inttoptr i64 %t4608 to ptr
  %t4610 = call fastcc i64%t4609(i64 %t4605, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4611 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4611)
  %t4612 = and i64 %t4611, -8
  %t4613 = inttoptr i64 %t4612 to ptr
  %t4614 = load i64, ptr %t4613
  %t4615 = inttoptr i64 %t4614 to ptr
  %t4616 = call fastcc i64%t4615(i64 %t4611, i64 2, i64 2, i64 %t4604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4617 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4618 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4618)
  %t4619 = and i64 %t4618, -8
  %t4620 = inttoptr i64 %t4619 to ptr
  %t4621 = load i64, ptr %t4620
  %t4622 = inttoptr i64 %t4621 to ptr
  %t4623 = call fastcc i64%t4622(i64 %t4618, i64 4, i64 %t4617, i64 %t4610, i64 %t4616, i64 %t4604, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4624 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4625 = or i64 %t4616, %t4610
  %t4626 = and i64 %t4625, 7
  %t4627 = icmp eq i64 %t4626, 0
  br i1 %t4627, label %fixfast1021, label %fixslow1022
fixfast1021:
  %t4628 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4616, i64 %t4610)
  %t4629 = extractvalue {i64, i1} %t4628, 0
  %t4630 = extractvalue {i64, i1} %t4628, 1
  br i1 %t4630, label %fixslow1022, label %fixmerge1023
fixslow1022:
  %t4631 = call i64 @rt_sub(i64 %t4616, i64 %t4610)
  br label %fixmerge1023
fixmerge1023:
  %t4632 = phi i64 [ %t4629, %fixfast1021 ], [ %t4631, %fixslow1022 ]
  %t4633 = or i64 %a1, %t4632
  %t4634 = and i64 %t4633, 7
  %t4635 = icmp eq i64 %t4634, 0
  br i1 %t4635, label %fixfast1024, label %fixslow1025
fixfast1024:
  %t4636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4632)
  %t4637 = extractvalue {i64, i1} %t4636, 0
  %t4638 = extractvalue {i64, i1} %t4636, 1
  br i1 %t4638, label %fixslow1025, label %fixmerge1026
fixslow1025:
  %t4639 = call i64 @rt_add(i64 %a1, i64 %t4632)
  br label %fixmerge1026
fixmerge1026:
  %t4640 = phi i64 [ %t4637, %fixfast1024 ], [ %t4639, %fixslow1025 ]
  %t4641 = call i64 @rt_vector_length(i64 %a0)
  %t4642 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4642)
  %t4643 = and i64 %t4642, -8
  %t4644 = inttoptr i64 %t4643 to ptr
  %t4645 = load i64, ptr %t4644
  %t4646 = inttoptr i64 %t4645 to ptr
  %t4647 = call fastcc i64%t4646(i64 %t4642, i64 4, i64 %t4624, i64 %a1, i64 %t4640, i64 %t4641, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4648 = or i64 %t4610, %a1
  %t4649 = and i64 %t4648, 7
  %t4650 = icmp eq i64 %t4649, 0
  br i1 %t4650, label %fixfast1027, label %fixslow1028
fixfast1027:
  %t4651 = icmp slt i64 %t4610, %a1
  %t4652 = select i1 %t4651, i64 257, i64 1
  br label %fixmerge1029
fixslow1028:
  %t4653 = call i64 @rt_lt(i64 %t4610, i64 %a1)
  br label %fixmerge1029
fixmerge1029:
  %t4654 = phi i64 [ %t4652, %fixfast1027 ], [ %t4653, %fixslow1028 ]
  %t4655 = icmp ne i64 %t4654, 1
  br i1 %t4655, label %then1030, label %else1031
then1030:
  %t4656 = call ptr @rt_alloc_words(i64 6)
  %t4657 = ptrtoint ptr %t4656 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_936" to i64), ptr %t4656
  %t4658 = or i64 %t4657, 4
  %t4659 = getelementptr i64, ptr %t4656, i64 1
  store i64 %a0, ptr %t4659
  %t4660 = getelementptr i64, ptr %t4656, i64 2
  store i64 %a1, ptr %t4660
  %t4661 = getelementptr i64, ptr %t4656, i64 3
  store i64 %a2, ptr %t4661
  %t4662 = getelementptr i64, ptr %t4656, i64 4
  store i64 %t4610, ptr %t4662
  %t4663 = getelementptr i64, ptr %t4656, i64 5
  store i64 %t4658, ptr %t4663
  %t4664 = or i64 %t4616, %t4610
  %t4665 = and i64 %t4664, 7
  %t4666 = icmp eq i64 %t4665, 0
  br i1 %t4666, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t4667 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4616, i64 %t4610)
  %t4668 = extractvalue {i64, i1} %t4667, 0
  %t4669 = extractvalue {i64, i1} %t4667, 1
  br i1 %t4669, label %fixslow1033, label %fixmerge1034
fixslow1033:
  %t4670 = call i64 @rt_sub(i64 %t4616, i64 %t4610)
  br label %fixmerge1034
fixmerge1034:
  %t4671 = phi i64 [ %t4668, %fixfast1032 ], [ %t4670, %fixslow1033 ]
  %t4672 = or i64 %t4671, 8
  %t4673 = and i64 %t4672, 7
  %t4674 = icmp eq i64 %t4673, 0
  br i1 %t4674, label %fixfast1035, label %fixslow1036
fixfast1035:
  %t4675 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4671, i64 8)
  %t4676 = extractvalue {i64, i1} %t4675, 0
  %t4677 = extractvalue {i64, i1} %t4675, 1
  br i1 %t4677, label %fixslow1036, label %fixmerge1037
fixslow1036:
  %t4678 = call i64 @rt_sub(i64 %t4671, i64 8)
  br label %fixmerge1037
fixmerge1037:
  %t4679 = phi i64 [ %t4676, %fixfast1035 ], [ %t4678, %fixslow1036 ]
  %t4680 = musttail call fastcc i64 @"scheme.base:code_936"(i64 %t4658, i64 1, i64 %t4679, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4680
else1031:
  %t4681 = call ptr @rt_alloc_words(i64 7)
  %t4682 = ptrtoint ptr %t4681 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_938" to i64), ptr %t4681
  %t4683 = or i64 %t4682, 4
  %t4684 = getelementptr i64, ptr %t4681, i64 1
  store i64 %t4616, ptr %t4684
  %t4685 = getelementptr i64, ptr %t4681, i64 2
  store i64 %t4610, ptr %t4685
  %t4686 = getelementptr i64, ptr %t4681, i64 3
  store i64 %a0, ptr %t4686
  %t4687 = getelementptr i64, ptr %t4681, i64 4
  store i64 %a1, ptr %t4687
  %t4688 = getelementptr i64, ptr %t4681, i64 5
  store i64 %a2, ptr %t4688
  %t4689 = getelementptr i64, ptr %t4681, i64 6
  store i64 %t4683, ptr %t4689
  %t4690 = musttail call fastcc i64 @"scheme.base:code_938"(i64 %t4683, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4690
}

define fastcc i64 @"scheme.base:code_957"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4695 = icmp eq i64 %argc, 1
  br i1 %t4695, label %argok1039, label %arityerr1038
arityerr1038:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1039:
  %t4696 = and i64 %self, -8
  %t4697 = inttoptr i64 %t4696 to ptr
  %t4698 = getelementptr i64, ptr %t4697, i64 1
  %t4699 = load i64, ptr %t4698
  %t4700 = or i64 %a0, %t4699
  %t4701 = and i64 %t4700, 7
  %t4702 = icmp eq i64 %t4701, 0
  br i1 %t4702, label %fixfast1040, label %fixslow1041
fixfast1040:
  %t4703 = icmp eq i64 %a0, %t4699
  %t4704 = select i1 %t4703, i64 257, i64 1
  br label %fixmerge1042
fixslow1041:
  %t4705 = call i64 @rt_num_eq(i64 %a0, i64 %t4699)
  br label %fixmerge1042
fixmerge1042:
  %t4706 = phi i64 [ %t4704, %fixfast1040 ], [ %t4705, %fixslow1041 ]
  %t4707 = icmp ne i64 %t4706, 1
  br i1 %t4707, label %then1043, label %else1044
then1043:
  %t4708 = and i64 %self, -8
  %t4709 = inttoptr i64 %t4708 to ptr
  %t4710 = getelementptr i64, ptr %t4709, i64 2
  %t4711 = load i64, ptr %t4710
  ret i64 %t4711
else1044:
  %t4712 = and i64 %self, -8
  %t4713 = inttoptr i64 %t4712 to ptr
  %t4714 = getelementptr i64, ptr %t4713, i64 2
  %t4715 = load i64, ptr %t4714
  %t4716 = and i64 %self, -8
  %t4717 = inttoptr i64 %t4716 to ptr
  %t4718 = getelementptr i64, ptr %t4717, i64 4
  %t4719 = load i64, ptr %t4718
  %t4720 = call i64 @rt_vector_ref(i64 %t4719, i64 %a0)
  %t4721 = and i64 %self, -8
  %t4722 = inttoptr i64 %t4721 to ptr
  %t4723 = getelementptr i64, ptr %t4722, i64 3
  %t4724 = load i64, ptr %t4723
  call void @rt_check_callable(i64 %t4724)
  %t4725 = and i64 %t4724, -8
  %t4726 = inttoptr i64 %t4725 to ptr
  %t4727 = load i64, ptr %t4726
  %t4728 = inttoptr i64 %t4727 to ptr
  %t4729 = call fastcc i64%t4728(i64 %t4724, i64 1, i64 %t4720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4730 = call i64 @rt_vector_set(i64 %t4715, i64 %a0, i64 %t4729)
  %t4731 = or i64 %a0, 8
  %t4732 = and i64 %t4731, 7
  %t4733 = icmp eq i64 %t4732, 0
  br i1 %t4733, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t4734 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4735 = extractvalue {i64, i1} %t4734, 0
  %t4736 = extractvalue {i64, i1} %t4734, 1
  br i1 %t4736, label %fixslow1046, label %fixmerge1047
fixslow1046:
  %t4737 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1047
fixmerge1047:
  %t4738 = phi i64 [ %t4735, %fixfast1045 ], [ %t4737, %fixslow1046 ]
  %t4739 = musttail call fastcc i64 @"scheme.base:code_957"(i64 %self, i64 1, i64 %t4738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4739
}

define fastcc i64 @"scheme.base:code_959"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4740 = icmp eq i64 %argc, 1
  br i1 %t4740, label %argok1049, label %arityerr1048
arityerr1048:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1049:
  %t4741 = and i64 %self, -8
  %t4742 = inttoptr i64 %t4741 to ptr
  %t4743 = getelementptr i64, ptr %t4742, i64 1
  %t4744 = load i64, ptr %t4743
  %t4745 = or i64 %a0, %t4744
  %t4746 = and i64 %t4745, 7
  %t4747 = icmp eq i64 %t4746, 0
  br i1 %t4747, label %fixfast1050, label %fixslow1051
fixfast1050:
  %t4748 = icmp eq i64 %a0, %t4744
  %t4749 = select i1 %t4748, i64 257, i64 1
  br label %fixmerge1052
fixslow1051:
  %t4750 = call i64 @rt_num_eq(i64 %a0, i64 %t4744)
  br label %fixmerge1052
fixmerge1052:
  %t4751 = phi i64 [ %t4749, %fixfast1050 ], [ %t4750, %fixslow1051 ]
  %t4752 = icmp ne i64 %t4751, 1
  br i1 %t4752, label %then1053, label %else1054
then1053:
  %t4753 = and i64 %self, -8
  %t4754 = inttoptr i64 %t4753 to ptr
  %t4755 = getelementptr i64, ptr %t4754, i64 2
  %t4756 = load i64, ptr %t4755
  ret i64 %t4756
else1054:
  %t4757 = and i64 %self, -8
  %t4758 = inttoptr i64 %t4757 to ptr
  %t4759 = getelementptr i64, ptr %t4758, i64 2
  %t4760 = load i64, ptr %t4759
  %t4761 = and i64 %self, -8
  %t4762 = inttoptr i64 %t4761 to ptr
  %t4763 = getelementptr i64, ptr %t4762, i64 4
  %t4764 = load i64, ptr %t4763
  %t4765 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4765)
  %t4766 = and i64 %t4765, -8
  %t4767 = inttoptr i64 %t4766 to ptr
  %t4768 = load i64, ptr %t4767
  %t4769 = inttoptr i64 %t4768 to ptr
  %t4770 = call fastcc i64%t4769(i64 %t4765, i64 2, i64 %t4764, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4771 = and i64 %self, -8
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = getelementptr i64, ptr %t4772, i64 3
  %t4774 = load i64, ptr %t4773
  call void @rt_check_callable(i64 %t4774)
  %t4775 = and i64 %t4774, -8
  %t4776 = inttoptr i64 %t4775 to ptr
  %t4777 = load i64, ptr %t4776
  %t4778 = inttoptr i64 %t4777 to ptr
  %t4779 = call i64 @rt_list_length(i64 %t4770)
  %t4780 = add i64 0, %t4779
  %t4781 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4770, i64 8)
  %t4793 = getelementptr i64, ptr %t4781, i64 0
  %t4785 = load i64, ptr %t4793
  %t4794 = getelementptr i64, ptr %t4781, i64 1
  %t4786 = load i64, ptr %t4794
  %t4795 = getelementptr i64, ptr %t4781, i64 2
  %t4787 = load i64, ptr %t4795
  %t4796 = getelementptr i64, ptr %t4781, i64 3
  %t4788 = load i64, ptr %t4796
  %t4797 = getelementptr i64, ptr %t4781, i64 4
  %t4789 = load i64, ptr %t4797
  %t4798 = getelementptr i64, ptr %t4781, i64 5
  %t4790 = load i64, ptr %t4798
  %t4799 = getelementptr i64, ptr %t4781, i64 6
  %t4791 = load i64, ptr %t4799
  %t4800 = getelementptr i64, ptr %t4781, i64 7
  %t4792 = load i64, ptr %t4800
  %t4782 = icmp sgt i64 %t4780, 8
  %t4783 = getelementptr i64, ptr %t4781, i64 8
  %t4784 = select i1 %t4782, ptr %t4783, ptr null
  %t4801 = call fastcc i64%t4778(i64 %t4774, i64 %t4780, i64 %t4785, i64 %t4786, i64 %t4787, i64 %t4788, i64 %t4789, i64 %t4790, i64 %t4791, i64 %t4792, ptr %t4784)
  %t4802 = call i64 @rt_vector_set(i64 %t4760, i64 %a0, i64 %t4801)
  %t4803 = or i64 %a0, 8
  %t4804 = and i64 %t4803, 7
  %t4805 = icmp eq i64 %t4804, 0
  br i1 %t4805, label %fixfast1055, label %fixslow1056
fixfast1055:
  %t4806 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4807 = extractvalue {i64, i1} %t4806, 0
  %t4808 = extractvalue {i64, i1} %t4806, 1
  br i1 %t4808, label %fixslow1056, label %fixmerge1057
fixslow1056:
  %t4809 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1057
fixmerge1057:
  %t4810 = phi i64 [ %t4807, %fixfast1055 ], [ %t4809, %fixslow1056 ]
  %t4811 = musttail call fastcc i64 @"scheme.base:code_959"(i64 %self, i64 1, i64 %t4810, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4811
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4812 = icmp sge i64 %argc, 2
  br i1 %t4812, label %argok1059, label %arityerr1058
arityerr1058:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1059:
  %t4813 = call ptr @rt_alloc_words(i64 8)
  %t4814 = getelementptr i64, ptr %t4813, i64 0
  store i64 %a0, ptr %t4814
  %t4815 = getelementptr i64, ptr %t4813, i64 1
  store i64 %a1, ptr %t4815
  %t4816 = getelementptr i64, ptr %t4813, i64 2
  store i64 %a2, ptr %t4816
  %t4817 = getelementptr i64, ptr %t4813, i64 3
  store i64 %a3, ptr %t4817
  %t4818 = getelementptr i64, ptr %t4813, i64 4
  store i64 %a4, ptr %t4818
  %t4819 = getelementptr i64, ptr %t4813, i64 5
  store i64 %a5, ptr %t4819
  %t4820 = getelementptr i64, ptr %t4813, i64 6
  store i64 %a6, ptr %t4820
  %t4821 = getelementptr i64, ptr %t4813, i64 7
  store i64 %a7, ptr %t4821
  %t4822 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4813, ptr %overflow)
  %t4823 = call i64 @rt_null_p(i64 %t4822)
  %t4824 = icmp ne i64 %t4823, 1
  br i1 %t4824, label %then1060, label %else1061
then1060:
  %t4825 = call i64 @rt_vector_length(i64 %a1)
  %t4826 = call i64 @rt_make_vector(i64 %t4825, i64 0)
  %t4827 = call ptr @rt_alloc_words(i64 6)
  %t4828 = ptrtoint ptr %t4827 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_957" to i64), ptr %t4827
  %t4829 = or i64 %t4828, 4
  %t4830 = getelementptr i64, ptr %t4827, i64 1
  store i64 %t4825, ptr %t4830
  %t4831 = getelementptr i64, ptr %t4827, i64 2
  store i64 %t4826, ptr %t4831
  %t4832 = getelementptr i64, ptr %t4827, i64 3
  store i64 %a0, ptr %t4832
  %t4833 = getelementptr i64, ptr %t4827, i64 4
  store i64 %a1, ptr %t4833
  %t4834 = getelementptr i64, ptr %t4827, i64 5
  store i64 %t4829, ptr %t4834
  %t4835 = musttail call fastcc i64 @"scheme.base:code_957"(i64 %t4829, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4835
else1061:
  %t4836 = call i64 @rt_cons(i64 %a1, i64 %t4822)
  %t4837 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4837)
  %t4838 = and i64 %t4837, -8
  %t4839 = inttoptr i64 %t4838 to ptr
  %t4840 = load i64, ptr %t4839
  %t4841 = inttoptr i64 %t4840 to ptr
  %t4842 = call fastcc i64%t4841(i64 %t4837, i64 1, i64 %t4836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4843 = call i64 @rt_make_vector(i64 %t4842, i64 0)
  %t4844 = call ptr @rt_alloc_words(i64 6)
  %t4845 = ptrtoint ptr %t4844 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_959" to i64), ptr %t4844
  %t4846 = or i64 %t4845, 4
  %t4847 = getelementptr i64, ptr %t4844, i64 1
  store i64 %t4842, ptr %t4847
  %t4848 = getelementptr i64, ptr %t4844, i64 2
  store i64 %t4843, ptr %t4848
  %t4849 = getelementptr i64, ptr %t4844, i64 3
  store i64 %a0, ptr %t4849
  %t4850 = getelementptr i64, ptr %t4844, i64 4
  store i64 %t4836, ptr %t4850
  %t4851 = getelementptr i64, ptr %t4844, i64 5
  store i64 %t4846, ptr %t4851
  %t4852 = musttail call fastcc i64 @"scheme.base:code_959"(i64 %t4846, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4852
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4853 = call i64 @rt_null_p(i64 2)
  %t4854 = icmp ne i64 %t4853, 1
  br i1 %t4854, label %then1062, label %else1063
then1062:
  %t4855 = call i64 @rt_vector_length(i64 %a1)
  %t4856 = call i64 @rt_make_vector(i64 %t4855, i64 0)
  %t4857 = call ptr @rt_alloc_words(i64 6)
  %t4858 = ptrtoint ptr %t4857 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_957" to i64), ptr %t4857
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
  %t4865 = musttail call fastcc i64 @"scheme.base:code_957"(i64 %t4859, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4865
else1063:
  %t4866 = call i64 @rt_cons(i64 %a1, i64 2)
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
  store i64 ptrtoint (ptr @"scheme.base:code_959" to i64), ptr %t4874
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
  %t4882 = musttail call fastcc i64 @"scheme.base:code_959"(i64 %t4876, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4882
}

define fastcc i64 @"scheme.base:code_976"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4887 = icmp eq i64 %argc, 1
  br i1 %t4887, label %argok1065, label %arityerr1064
arityerr1064:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1065:
  %t4888 = and i64 %self, -8
  %t4889 = inttoptr i64 %t4888 to ptr
  %t4890 = getelementptr i64, ptr %t4889, i64 1
  %t4891 = load i64, ptr %t4890
  %t4892 = or i64 %a0, %t4891
  %t4893 = and i64 %t4892, 7
  %t4894 = icmp eq i64 %t4893, 0
  br i1 %t4894, label %fixfast1066, label %fixslow1067
fixfast1066:
  %t4895 = icmp eq i64 %a0, %t4891
  %t4896 = select i1 %t4895, i64 257, i64 1
  br label %fixmerge1068
fixslow1067:
  %t4897 = call i64 @rt_num_eq(i64 %a0, i64 %t4891)
  br label %fixmerge1068
fixmerge1068:
  %t4898 = phi i64 [ %t4896, %fixfast1066 ], [ %t4897, %fixslow1067 ]
  %t4899 = icmp ne i64 %t4898, 1
  br i1 %t4899, label %then1069, label %else1070
then1069:
  %t4900 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4900)
  %t4901 = and i64 %t4900, -8
  %t4902 = inttoptr i64 %t4901 to ptr
  %t4903 = load i64, ptr %t4902
  %t4904 = inttoptr i64 %t4903 to ptr
  %t4905 = musttail call fastcc i64 %t4904(i64 %t4900, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4905
else1070:
  %t4906 = and i64 %self, -8
  %t4907 = inttoptr i64 %t4906 to ptr
  %t4908 = getelementptr i64, ptr %t4907, i64 3
  %t4909 = load i64, ptr %t4908
  %t4910 = call i64 @rt_vector_ref(i64 %t4909, i64 %a0)
  %t4911 = and i64 %self, -8
  %t4912 = inttoptr i64 %t4911 to ptr
  %t4913 = getelementptr i64, ptr %t4912, i64 2
  %t4914 = load i64, ptr %t4913
  call void @rt_check_callable(i64 %t4914)
  %t4915 = and i64 %t4914, -8
  %t4916 = inttoptr i64 %t4915 to ptr
  %t4917 = load i64, ptr %t4916
  %t4918 = inttoptr i64 %t4917 to ptr
  %t4919 = call fastcc i64%t4918(i64 %t4914, i64 1, i64 %t4910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4920 = or i64 %a0, 8
  %t4921 = and i64 %t4920, 7
  %t4922 = icmp eq i64 %t4921, 0
  br i1 %t4922, label %fixfast1071, label %fixslow1072
fixfast1071:
  %t4923 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4924 = extractvalue {i64, i1} %t4923, 0
  %t4925 = extractvalue {i64, i1} %t4923, 1
  br i1 %t4925, label %fixslow1072, label %fixmerge1073
fixslow1072:
  %t4926 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1073
fixmerge1073:
  %t4927 = phi i64 [ %t4924, %fixfast1071 ], [ %t4926, %fixslow1072 ]
  %t4928 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %self, i64 1, i64 %t4927, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4928
}

define fastcc i64 @"scheme.base:code_978"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4929 = icmp eq i64 %argc, 1
  br i1 %t4929, label %argok1075, label %arityerr1074
arityerr1074:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1075:
  %t4930 = and i64 %self, -8
  %t4931 = inttoptr i64 %t4930 to ptr
  %t4932 = getelementptr i64, ptr %t4931, i64 1
  %t4933 = load i64, ptr %t4932
  %t4934 = or i64 %a0, %t4933
  %t4935 = and i64 %t4934, 7
  %t4936 = icmp eq i64 %t4935, 0
  br i1 %t4936, label %fixfast1076, label %fixslow1077
fixfast1076:
  %t4937 = icmp eq i64 %a0, %t4933
  %t4938 = select i1 %t4937, i64 257, i64 1
  br label %fixmerge1078
fixslow1077:
  %t4939 = call i64 @rt_num_eq(i64 %a0, i64 %t4933)
  br label %fixmerge1078
fixmerge1078:
  %t4940 = phi i64 [ %t4938, %fixfast1076 ], [ %t4939, %fixslow1077 ]
  %t4941 = icmp ne i64 %t4940, 1
  br i1 %t4941, label %then1079, label %else1080
then1079:
  %t4942 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4942)
  %t4943 = and i64 %t4942, -8
  %t4944 = inttoptr i64 %t4943 to ptr
  %t4945 = load i64, ptr %t4944
  %t4946 = inttoptr i64 %t4945 to ptr
  %t4947 = musttail call fastcc i64 %t4946(i64 %t4942, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4947
else1080:
  %t4948 = and i64 %self, -8
  %t4949 = inttoptr i64 %t4948 to ptr
  %t4950 = getelementptr i64, ptr %t4949, i64 3
  %t4951 = load i64, ptr %t4950
  %t4952 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4952)
  %t4953 = and i64 %t4952, -8
  %t4954 = inttoptr i64 %t4953 to ptr
  %t4955 = load i64, ptr %t4954
  %t4956 = inttoptr i64 %t4955 to ptr
  %t4957 = call fastcc i64%t4956(i64 %t4952, i64 2, i64 %t4951, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4958 = and i64 %self, -8
  %t4959 = inttoptr i64 %t4958 to ptr
  %t4960 = getelementptr i64, ptr %t4959, i64 2
  %t4961 = load i64, ptr %t4960
  call void @rt_check_callable(i64 %t4961)
  %t4962 = and i64 %t4961, -8
  %t4963 = inttoptr i64 %t4962 to ptr
  %t4964 = load i64, ptr %t4963
  %t4965 = inttoptr i64 %t4964 to ptr
  %t4966 = call i64 @rt_list_length(i64 %t4957)
  %t4967 = add i64 0, %t4966
  %t4968 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4957, i64 8)
  %t4980 = getelementptr i64, ptr %t4968, i64 0
  %t4972 = load i64, ptr %t4980
  %t4981 = getelementptr i64, ptr %t4968, i64 1
  %t4973 = load i64, ptr %t4981
  %t4982 = getelementptr i64, ptr %t4968, i64 2
  %t4974 = load i64, ptr %t4982
  %t4983 = getelementptr i64, ptr %t4968, i64 3
  %t4975 = load i64, ptr %t4983
  %t4984 = getelementptr i64, ptr %t4968, i64 4
  %t4976 = load i64, ptr %t4984
  %t4985 = getelementptr i64, ptr %t4968, i64 5
  %t4977 = load i64, ptr %t4985
  %t4986 = getelementptr i64, ptr %t4968, i64 6
  %t4978 = load i64, ptr %t4986
  %t4987 = getelementptr i64, ptr %t4968, i64 7
  %t4979 = load i64, ptr %t4987
  %t4969 = icmp sgt i64 %t4967, 8
  %t4970 = getelementptr i64, ptr %t4968, i64 8
  %t4971 = select i1 %t4969, ptr %t4970, ptr null
  %t4988 = call fastcc i64%t4965(i64 %t4961, i64 %t4967, i64 %t4972, i64 %t4973, i64 %t4974, i64 %t4975, i64 %t4976, i64 %t4977, i64 %t4978, i64 %t4979, ptr %t4971)
  %t4989 = or i64 %a0, 8
  %t4990 = and i64 %t4989, 7
  %t4991 = icmp eq i64 %t4990, 0
  br i1 %t4991, label %fixfast1081, label %fixslow1082
fixfast1081:
  %t4992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4993 = extractvalue {i64, i1} %t4992, 0
  %t4994 = extractvalue {i64, i1} %t4992, 1
  br i1 %t4994, label %fixslow1082, label %fixmerge1083
fixslow1082:
  %t4995 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1083
fixmerge1083:
  %t4996 = phi i64 [ %t4993, %fixfast1081 ], [ %t4995, %fixslow1082 ]
  %t4997 = musttail call fastcc i64 @"scheme.base:code_978"(i64 %self, i64 1, i64 %t4996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4997
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4998 = icmp sge i64 %argc, 2
  br i1 %t4998, label %argok1085, label %arityerr1084
arityerr1084:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1085:
  %t4999 = call ptr @rt_alloc_words(i64 8)
  %t5000 = getelementptr i64, ptr %t4999, i64 0
  store i64 %a0, ptr %t5000
  %t5001 = getelementptr i64, ptr %t4999, i64 1
  store i64 %a1, ptr %t5001
  %t5002 = getelementptr i64, ptr %t4999, i64 2
  store i64 %a2, ptr %t5002
  %t5003 = getelementptr i64, ptr %t4999, i64 3
  store i64 %a3, ptr %t5003
  %t5004 = getelementptr i64, ptr %t4999, i64 4
  store i64 %a4, ptr %t5004
  %t5005 = getelementptr i64, ptr %t4999, i64 5
  store i64 %a5, ptr %t5005
  %t5006 = getelementptr i64, ptr %t4999, i64 6
  store i64 %a6, ptr %t5006
  %t5007 = getelementptr i64, ptr %t4999, i64 7
  store i64 %a7, ptr %t5007
  %t5008 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4999, ptr %overflow)
  %t5009 = call i64 @rt_null_p(i64 %t5008)
  %t5010 = icmp ne i64 %t5009, 1
  br i1 %t5010, label %then1086, label %else1087
then1086:
  %t5011 = call i64 @rt_vector_length(i64 %a1)
  %t5012 = call ptr @rt_alloc_words(i64 5)
  %t5013 = ptrtoint ptr %t5012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t5012
  %t5014 = or i64 %t5013, 4
  %t5015 = getelementptr i64, ptr %t5012, i64 1
  store i64 %t5011, ptr %t5015
  %t5016 = getelementptr i64, ptr %t5012, i64 2
  store i64 %a0, ptr %t5016
  %t5017 = getelementptr i64, ptr %t5012, i64 3
  store i64 %a1, ptr %t5017
  %t5018 = getelementptr i64, ptr %t5012, i64 4
  store i64 %t5014, ptr %t5018
  %t5019 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t5014, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5019
else1087:
  %t5020 = call i64 @rt_cons(i64 %a1, i64 %t5008)
  %t5021 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5021)
  %t5022 = and i64 %t5021, -8
  %t5023 = inttoptr i64 %t5022 to ptr
  %t5024 = load i64, ptr %t5023
  %t5025 = inttoptr i64 %t5024 to ptr
  %t5026 = call fastcc i64%t5025(i64 %t5021, i64 1, i64 %t5020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5027 = call ptr @rt_alloc_words(i64 5)
  %t5028 = ptrtoint ptr %t5027 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_978" to i64), ptr %t5027
  %t5029 = or i64 %t5028, 4
  %t5030 = getelementptr i64, ptr %t5027, i64 1
  store i64 %t5026, ptr %t5030
  %t5031 = getelementptr i64, ptr %t5027, i64 2
  store i64 %a0, ptr %t5031
  %t5032 = getelementptr i64, ptr %t5027, i64 3
  store i64 %t5020, ptr %t5032
  %t5033 = getelementptr i64, ptr %t5027, i64 4
  store i64 %t5029, ptr %t5033
  %t5034 = musttail call fastcc i64 @"scheme.base:code_978"(i64 %t5029, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5034
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5035 = call i64 @rt_null_p(i64 2)
  %t5036 = icmp ne i64 %t5035, 1
  br i1 %t5036, label %then1088, label %else1089
then1088:
  %t5037 = call i64 @rt_vector_length(i64 %a1)
  %t5038 = call ptr @rt_alloc_words(i64 5)
  %t5039 = ptrtoint ptr %t5038 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t5038
  %t5040 = or i64 %t5039, 4
  %t5041 = getelementptr i64, ptr %t5038, i64 1
  store i64 %t5037, ptr %t5041
  %t5042 = getelementptr i64, ptr %t5038, i64 2
  store i64 %a0, ptr %t5042
  %t5043 = getelementptr i64, ptr %t5038, i64 3
  store i64 %a1, ptr %t5043
  %t5044 = getelementptr i64, ptr %t5038, i64 4
  store i64 %t5040, ptr %t5044
  %t5045 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t5040, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5045
else1089:
  %t5046 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5047 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5047)
  %t5048 = and i64 %t5047, -8
  %t5049 = inttoptr i64 %t5048 to ptr
  %t5050 = load i64, ptr %t5049
  %t5051 = inttoptr i64 %t5050 to ptr
  %t5052 = call fastcc i64%t5051(i64 %t5047, i64 1, i64 %t5046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5053 = call ptr @rt_alloc_words(i64 5)
  %t5054 = ptrtoint ptr %t5053 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_978" to i64), ptr %t5053
  %t5055 = or i64 %t5054, 4
  %t5056 = getelementptr i64, ptr %t5053, i64 1
  store i64 %t5052, ptr %t5056
  %t5057 = getelementptr i64, ptr %t5053, i64 2
  store i64 %a0, ptr %t5057
  %t5058 = getelementptr i64, ptr %t5053, i64 3
  store i64 %t5046, ptr %t5058
  %t5059 = getelementptr i64, ptr %t5053, i64 4
  store i64 %t5055, ptr %t5059
  %t5060 = musttail call fastcc i64 @"scheme.base:code_978"(i64 %t5055, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5060
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5065 = icmp eq i64 %argc, 1
  br i1 %t5065, label %argok1091, label %arityerr1090
arityerr1090:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1091:
  %t5066 = call i64 @rt_cdr(i64 %a0)
  %t5067 = call i64 @rt_null_p(i64 %t5066)
  %t5068 = icmp ne i64 %t5067, 1
  br i1 %t5068, label %then1092, label %else1093
then1092:
  %t5069 = call i64 @rt_car(i64 %a0)
  %t5070 = call i64 @rt_vector_length(i64 %t5069)
  ret i64 %t5070
else1093:
  %t5071 = call i64 @rt_car(i64 %a0)
  %t5072 = call i64 @rt_vector_length(i64 %t5071)
  %t5073 = call i64 @rt_cdr(i64 %a0)
  %t5074 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5074)
  %t5075 = and i64 %t5074, -8
  %t5076 = inttoptr i64 %t5075 to ptr
  %t5077 = load i64, ptr %t5076
  %t5078 = inttoptr i64 %t5077 to ptr
  %t5079 = call fastcc i64%t5078(i64 %t5074, i64 1, i64 %t5073, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5080 = or i64 %t5072, %t5079
  %t5081 = and i64 %t5080, 7
  %t5082 = icmp eq i64 %t5081, 0
  br i1 %t5082, label %fixfast1094, label %fixslow1095
fixfast1094:
  %t5083 = icmp slt i64 %t5072, %t5079
  %t5084 = select i1 %t5083, i64 257, i64 1
  br label %fixmerge1096
fixslow1095:
  %t5085 = call i64 @rt_lt(i64 %t5072, i64 %t5079)
  br label %fixmerge1096
fixmerge1096:
  %t5086 = phi i64 [ %t5084, %fixfast1094 ], [ %t5085, %fixslow1095 ]
  %t5087 = icmp ne i64 %t5086, 1
  br i1 %t5087, label %then1097, label %else1098
then1097:
  ret i64 %t5072
else1098:
  ret i64 %t5079
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5092 = icmp eq i64 %argc, 2
  br i1 %t5092, label %argok1100, label %arityerr1099
arityerr1099:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1100:
  %t5093 = call i64 @rt_null_p(i64 %a0)
  %t5094 = icmp ne i64 %t5093, 1
  br i1 %t5094, label %then1101, label %else1102
then1101:
  ret i64 2
else1102:
  %t5095 = call i64 @rt_car(i64 %a0)
  %t5096 = call i64 @rt_vector_ref(i64 %t5095, i64 %a1)
  %t5097 = call i64 @rt_cdr(i64 %a0)
  %t5098 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5098)
  %t5099 = and i64 %t5098, -8
  %t5100 = inttoptr i64 %t5099 to ptr
  %t5101 = load i64, ptr %t5100
  %t5102 = inttoptr i64 %t5101 to ptr
  %t5103 = call fastcc i64%t5102(i64 %t5098, i64 2, i64 %t5097, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5104 = call i64 @rt_cons(i64 %t5096, i64 %t5103)
  ret i64 %t5104
}

define fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5109 = icmp eq i64 %argc, 1
  br i1 %t5109, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1104:
  %t5110 = and i64 %self, -8
  %t5111 = inttoptr i64 %t5110 to ptr
  %t5112 = getelementptr i64, ptr %t5111, i64 1
  %t5113 = load i64, ptr %t5112
  %t5114 = or i64 %a0, %t5113
  %t5115 = and i64 %t5114, 7
  %t5116 = icmp eq i64 %t5115, 0
  br i1 %t5116, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t5117 = icmp eq i64 %a0, %t5113
  %t5118 = select i1 %t5117, i64 257, i64 1
  br label %fixmerge1107
fixslow1106:
  %t5119 = call i64 @rt_num_eq(i64 %a0, i64 %t5113)
  br label %fixmerge1107
fixmerge1107:
  %t5120 = phi i64 [ %t5118, %fixfast1105 ], [ %t5119, %fixslow1106 ]
  %t5121 = icmp ne i64 %t5120, 1
  br i1 %t5121, label %then1108, label %else1109
then1108:
  %t5122 = and i64 %self, -8
  %t5123 = inttoptr i64 %t5122 to ptr
  %t5124 = getelementptr i64, ptr %t5123, i64 2
  %t5125 = load i64, ptr %t5124
  ret i64 %t5125
else1109:
  %t5126 = and i64 %self, -8
  %t5127 = inttoptr i64 %t5126 to ptr
  %t5128 = getelementptr i64, ptr %t5127, i64 2
  %t5129 = load i64, ptr %t5128
  %t5130 = and i64 %self, -8
  %t5131 = inttoptr i64 %t5130 to ptr
  %t5132 = getelementptr i64, ptr %t5131, i64 3
  %t5133 = load i64, ptr %t5132
  %t5134 = or i64 %a0, %t5133
  %t5135 = and i64 %t5134, 7
  %t5136 = icmp eq i64 %t5135, 0
  br i1 %t5136, label %fixfast1110, label %fixslow1111
fixfast1110:
  %t5137 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5133)
  %t5138 = extractvalue {i64, i1} %t5137, 0
  %t5139 = extractvalue {i64, i1} %t5137, 1
  br i1 %t5139, label %fixslow1111, label %fixmerge1112
fixslow1111:
  %t5140 = call i64 @rt_sub(i64 %a0, i64 %t5133)
  br label %fixmerge1112
fixmerge1112:
  %t5141 = phi i64 [ %t5138, %fixfast1110 ], [ %t5140, %fixslow1111 ]
  %t5142 = and i64 %self, -8
  %t5143 = inttoptr i64 %t5142 to ptr
  %t5144 = getelementptr i64, ptr %t5143, i64 4
  %t5145 = load i64, ptr %t5144
  %t5146 = call i64 @rt_string_ref(i64 %t5145, i64 %a0)
  %t5147 = call i64 @rt_vector_set(i64 %t5129, i64 %t5141, i64 %t5146)
  %t5148 = or i64 %a0, 8
  %t5149 = and i64 %t5148, 7
  %t5150 = icmp eq i64 %t5149, 0
  br i1 %t5150, label %fixfast1113, label %fixslow1114
fixfast1113:
  %t5151 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5152 = extractvalue {i64, i1} %t5151, 0
  %t5153 = extractvalue {i64, i1} %t5151, 1
  br i1 %t5153, label %fixslow1114, label %fixmerge1115
fixslow1114:
  %t5154 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1115
fixmerge1115:
  %t5155 = phi i64 [ %t5152, %fixfast1113 ], [ %t5154, %fixslow1114 ]
  %t5156 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 1, i64 %t5155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5156
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5157 = icmp sge i64 %argc, 1
  br i1 %t5157, label %argok1117, label %arityerr1116
arityerr1116:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1117:
  %t5158 = call ptr @rt_alloc_words(i64 8)
  %t5159 = getelementptr i64, ptr %t5158, i64 0
  store i64 %a0, ptr %t5159
  %t5160 = getelementptr i64, ptr %t5158, i64 1
  store i64 %a1, ptr %t5160
  %t5161 = getelementptr i64, ptr %t5158, i64 2
  store i64 %a2, ptr %t5161
  %t5162 = getelementptr i64, ptr %t5158, i64 3
  store i64 %a3, ptr %t5162
  %t5163 = getelementptr i64, ptr %t5158, i64 4
  store i64 %a4, ptr %t5163
  %t5164 = getelementptr i64, ptr %t5158, i64 5
  store i64 %a5, ptr %t5164
  %t5165 = getelementptr i64, ptr %t5158, i64 6
  store i64 %a6, ptr %t5165
  %t5166 = getelementptr i64, ptr %t5158, i64 7
  store i64 %a7, ptr %t5166
  %t5167 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5158, ptr %overflow)
  %t5168 = call i64 @rt_string_length(i64 %a0)
  %t5169 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5169)
  %t5170 = and i64 %t5169, -8
  %t5171 = inttoptr i64 %t5170 to ptr
  %t5172 = load i64, ptr %t5171
  %t5173 = inttoptr i64 %t5172 to ptr
  %t5174 = call fastcc i64%t5173(i64 %t5169, i64 1, i64 %t5167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5175 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5175)
  %t5176 = and i64 %t5175, -8
  %t5177 = inttoptr i64 %t5176 to ptr
  %t5178 = load i64, ptr %t5177
  %t5179 = inttoptr i64 %t5178 to ptr
  %t5180 = call fastcc i64%t5179(i64 %t5175, i64 2, i64 %t5167, i64 %t5168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5181 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5182 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5182)
  %t5183 = and i64 %t5182, -8
  %t5184 = inttoptr i64 %t5183 to ptr
  %t5185 = load i64, ptr %t5184
  %t5186 = inttoptr i64 %t5185 to ptr
  %t5187 = call fastcc i64%t5186(i64 %t5182, i64 4, i64 %t5181, i64 %t5174, i64 %t5180, i64 %t5168, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5188 = or i64 %t5180, %t5174
  %t5189 = and i64 %t5188, 7
  %t5190 = icmp eq i64 %t5189, 0
  br i1 %t5190, label %fixfast1118, label %fixslow1119
fixfast1118:
  %t5191 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5180, i64 %t5174)
  %t5192 = extractvalue {i64, i1} %t5191, 0
  %t5193 = extractvalue {i64, i1} %t5191, 1
  br i1 %t5193, label %fixslow1119, label %fixmerge1120
fixslow1119:
  %t5194 = call i64 @rt_sub(i64 %t5180, i64 %t5174)
  br label %fixmerge1120
fixmerge1120:
  %t5195 = phi i64 [ %t5192, %fixfast1118 ], [ %t5194, %fixslow1119 ]
  %t5196 = call i64 @rt_make_vector(i64 %t5195, i64 0)
  %t5197 = call ptr @rt_alloc_words(i64 6)
  %t5198 = ptrtoint ptr %t5197 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5197
  %t5199 = or i64 %t5198, 4
  %t5200 = getelementptr i64, ptr %t5197, i64 1
  store i64 %t5180, ptr %t5200
  %t5201 = getelementptr i64, ptr %t5197, i64 2
  store i64 %t5196, ptr %t5201
  %t5202 = getelementptr i64, ptr %t5197, i64 3
  store i64 %t5174, ptr %t5202
  %t5203 = getelementptr i64, ptr %t5197, i64 4
  store i64 %a0, ptr %t5203
  %t5204 = getelementptr i64, ptr %t5197, i64 5
  store i64 %t5199, ptr %t5204
  %t5205 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5199, i64 1, i64 %t5174, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5205
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5206 = call i64 @rt_string_length(i64 %a0)
  %t5207 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5207)
  %t5208 = and i64 %t5207, -8
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = load i64, ptr %t5209
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = call fastcc i64%t5211(i64 %t5207, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5213 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5213)
  %t5214 = and i64 %t5213, -8
  %t5215 = inttoptr i64 %t5214 to ptr
  %t5216 = load i64, ptr %t5215
  %t5217 = inttoptr i64 %t5216 to ptr
  %t5218 = call fastcc i64%t5217(i64 %t5213, i64 2, i64 2, i64 %t5206, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5219 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5220 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5220)
  %t5221 = and i64 %t5220, -8
  %t5222 = inttoptr i64 %t5221 to ptr
  %t5223 = load i64, ptr %t5222
  %t5224 = inttoptr i64 %t5223 to ptr
  %t5225 = call fastcc i64%t5224(i64 %t5220, i64 4, i64 %t5219, i64 %t5212, i64 %t5218, i64 %t5206, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5226 = or i64 %t5218, %t5212
  %t5227 = and i64 %t5226, 7
  %t5228 = icmp eq i64 %t5227, 0
  br i1 %t5228, label %fixfast1121, label %fixslow1122
fixfast1121:
  %t5229 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5218, i64 %t5212)
  %t5230 = extractvalue {i64, i1} %t5229, 0
  %t5231 = extractvalue {i64, i1} %t5229, 1
  br i1 %t5231, label %fixslow1122, label %fixmerge1123
fixslow1122:
  %t5232 = call i64 @rt_sub(i64 %t5218, i64 %t5212)
  br label %fixmerge1123
fixmerge1123:
  %t5233 = phi i64 [ %t5230, %fixfast1121 ], [ %t5232, %fixslow1122 ]
  %t5234 = call i64 @rt_make_vector(i64 %t5233, i64 0)
  %t5235 = call ptr @rt_alloc_words(i64 6)
  %t5236 = ptrtoint ptr %t5235 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5235
  %t5237 = or i64 %t5236, 4
  %t5238 = getelementptr i64, ptr %t5235, i64 1
  store i64 %t5218, ptr %t5238
  %t5239 = getelementptr i64, ptr %t5235, i64 2
  store i64 %t5234, ptr %t5239
  %t5240 = getelementptr i64, ptr %t5235, i64 3
  store i64 %t5212, ptr %t5240
  %t5241 = getelementptr i64, ptr %t5235, i64 4
  store i64 %a0, ptr %t5241
  %t5242 = getelementptr i64, ptr %t5235, i64 5
  store i64 %t5237, ptr %t5242
  %t5243 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5237, i64 1, i64 %t5212, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5243
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5248 = icmp sge i64 %argc, 1
  br i1 %t5248, label %argok1125, label %arityerr1124
arityerr1124:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1125:
  %t5249 = call ptr @rt_alloc_words(i64 8)
  %t5250 = getelementptr i64, ptr %t5249, i64 0
  store i64 %a0, ptr %t5250
  %t5251 = getelementptr i64, ptr %t5249, i64 1
  store i64 %a1, ptr %t5251
  %t5252 = getelementptr i64, ptr %t5249, i64 2
  store i64 %a2, ptr %t5252
  %t5253 = getelementptr i64, ptr %t5249, i64 3
  store i64 %a3, ptr %t5253
  %t5254 = getelementptr i64, ptr %t5249, i64 4
  store i64 %a4, ptr %t5254
  %t5255 = getelementptr i64, ptr %t5249, i64 5
  store i64 %a5, ptr %t5255
  %t5256 = getelementptr i64, ptr %t5249, i64 6
  store i64 %a6, ptr %t5256
  %t5257 = getelementptr i64, ptr %t5249, i64 7
  store i64 %a7, ptr %t5257
  %t5258 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5249, ptr %overflow)
  %t5259 = call i64 @rt_vector_length(i64 %a0)
  %t5260 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5260)
  %t5261 = and i64 %t5260, -8
  %t5262 = inttoptr i64 %t5261 to ptr
  %t5263 = load i64, ptr %t5262
  %t5264 = inttoptr i64 %t5263 to ptr
  %t5265 = call fastcc i64%t5264(i64 %t5260, i64 1, i64 %t5258, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5266 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5266)
  %t5267 = and i64 %t5266, -8
  %t5268 = inttoptr i64 %t5267 to ptr
  %t5269 = load i64, ptr %t5268
  %t5270 = inttoptr i64 %t5269 to ptr
  %t5271 = call fastcc i64%t5270(i64 %t5266, i64 2, i64 %t5258, i64 %t5259, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5272 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5273 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5273)
  %t5274 = and i64 %t5273, -8
  %t5275 = inttoptr i64 %t5274 to ptr
  %t5276 = load i64, ptr %t5275
  %t5277 = inttoptr i64 %t5276 to ptr
  %t5278 = call fastcc i64%t5277(i64 %t5273, i64 4, i64 %t5272, i64 %t5265, i64 %t5271, i64 %t5259, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5279 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5279)
  %t5280 = and i64 %t5279, -8
  %t5281 = inttoptr i64 %t5280 to ptr
  %t5282 = load i64, ptr %t5281
  %t5283 = inttoptr i64 %t5282 to ptr
  %t5284 = call fastcc i64%t5283(i64 %t5279, i64 3, i64 %a0, i64 %t5265, i64 %t5271, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5285 = call i64 @rt_list_to_string(i64 %t5284)
  ret i64 %t5285
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5286 = call i64 @rt_vector_length(i64 %a0)
  %t5287 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5287)
  %t5288 = and i64 %t5287, -8
  %t5289 = inttoptr i64 %t5288 to ptr
  %t5290 = load i64, ptr %t5289
  %t5291 = inttoptr i64 %t5290 to ptr
  %t5292 = call fastcc i64%t5291(i64 %t5287, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5293 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5293)
  %t5294 = and i64 %t5293, -8
  %t5295 = inttoptr i64 %t5294 to ptr
  %t5296 = load i64, ptr %t5295
  %t5297 = inttoptr i64 %t5296 to ptr
  %t5298 = call fastcc i64%t5297(i64 %t5293, i64 2, i64 2, i64 %t5286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5299 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5300 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5300)
  %t5301 = and i64 %t5300, -8
  %t5302 = inttoptr i64 %t5301 to ptr
  %t5303 = load i64, ptr %t5302
  %t5304 = inttoptr i64 %t5303 to ptr
  %t5305 = call fastcc i64%t5304(i64 %t5300, i64 4, i64 %t5299, i64 %t5292, i64 %t5298, i64 %t5286, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5306 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5306)
  %t5307 = and i64 %t5306, -8
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = load i64, ptr %t5308
  %t5310 = inttoptr i64 %t5309 to ptr
  %t5311 = call fastcc i64%t5310(i64 %t5306, i64 3, i64 %a0, i64 %t5292, i64 %t5298, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5312 = call i64 @rt_list_to_string(i64 %t5311)
  ret i64 %t5312
}

define fastcc i64 @"scheme.base:code_1020"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5317 = icmp eq i64 %argc, 1
  br i1 %t5317, label %argok1127, label %arityerr1126
arityerr1126:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1127:
  %t5318 = and i64 %self, -8
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = getelementptr i64, ptr %t5319, i64 1
  %t5321 = load i64, ptr %t5320
  %t5322 = or i64 %a0, %t5321
  %t5323 = and i64 %t5322, 7
  %t5324 = icmp eq i64 %t5323, 0
  br i1 %t5324, label %fixfast1128, label %fixslow1129
fixfast1128:
  %t5325 = icmp eq i64 %a0, %t5321
  %t5326 = select i1 %t5325, i64 257, i64 1
  br label %fixmerge1130
fixslow1129:
  %t5327 = call i64 @rt_num_eq(i64 %a0, i64 %t5321)
  br label %fixmerge1130
fixmerge1130:
  %t5328 = phi i64 [ %t5326, %fixfast1128 ], [ %t5327, %fixslow1129 ]
  %t5329 = icmp ne i64 %t5328, 1
  br i1 %t5329, label %then1131, label %else1132
then1131:
  %t5330 = and i64 %self, -8
  %t5331 = inttoptr i64 %t5330 to ptr
  %t5332 = getelementptr i64, ptr %t5331, i64 2
  %t5333 = load i64, ptr %t5332
  ret i64 %t5333
else1132:
  %t5334 = and i64 %self, -8
  %t5335 = inttoptr i64 %t5334 to ptr
  %t5336 = getelementptr i64, ptr %t5335, i64 3
  %t5337 = load i64, ptr %t5336
  %t5338 = and i64 %self, -8
  %t5339 = inttoptr i64 %t5338 to ptr
  %t5340 = getelementptr i64, ptr %t5339, i64 4
  %t5341 = load i64, ptr %t5340
  %t5342 = and i64 %self, -8
  %t5343 = inttoptr i64 %t5342 to ptr
  %t5344 = getelementptr i64, ptr %t5343, i64 5
  %t5345 = load i64, ptr %t5344
  %t5346 = and i64 %self, -8
  %t5347 = inttoptr i64 %t5346 to ptr
  %t5348 = getelementptr i64, ptr %t5347, i64 6
  %t5349 = load i64, ptr %t5348
  %t5350 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5350)
  %t5351 = and i64 %t5350, -8
  %t5352 = inttoptr i64 %t5351 to ptr
  %t5353 = load i64, ptr %t5352
  %t5354 = inttoptr i64 %t5353 to ptr
  %t5355 = call fastcc i64%t5354(i64 %t5350, i64 5, i64 %t5337, i64 %t5341, i64 %t5345, i64 %t5349, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5356 = call i64 @rt_char_p(i64 %t5355)
  %t5357 = icmp ne i64 %t5356, 1
  br i1 %t5357, label %then1133, label %else1134
then1133:
  %t5358 = and i64 %self, -8
  %t5359 = inttoptr i64 %t5358 to ptr
  %t5360 = getelementptr i64, ptr %t5359, i64 2
  %t5361 = load i64, ptr %t5360
  %t5362 = call i64 @rt_string_set(i64 %t5361, i64 %a0, i64 %t5355)
  %t5363 = or i64 %a0, 8
  %t5364 = and i64 %t5363, 7
  %t5365 = icmp eq i64 %t5364, 0
  br i1 %t5365, label %fixfast1135, label %fixslow1136
fixfast1135:
  %t5366 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5367 = extractvalue {i64, i1} %t5366, 0
  %t5368 = extractvalue {i64, i1} %t5366, 1
  br i1 %t5368, label %fixslow1136, label %fixmerge1137
fixslow1136:
  %t5369 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1137
fixmerge1137:
  %t5370 = phi i64 [ %t5367, %fixfast1135 ], [ %t5369, %fixslow1136 ]
  %t5371 = musttail call fastcc i64 @"scheme.base:code_1020"(i64 %self, i64 1, i64 %t5370, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5371
else1134:
  %t5372 = and i64 %self, -8
  %t5373 = inttoptr i64 %t5372 to ptr
  %t5374 = getelementptr i64, ptr %t5373, i64 3
  %t5375 = load i64, ptr %t5374
  %t5376 = and i64 %self, -8
  %t5377 = inttoptr i64 %t5376 to ptr
  %t5378 = getelementptr i64, ptr %t5377, i64 4
  %t5379 = load i64, ptr %t5378
  %t5380 = and i64 %self, -8
  %t5381 = inttoptr i64 %t5380 to ptr
  %t5382 = getelementptr i64, ptr %t5381, i64 5
  %t5383 = load i64, ptr %t5382
  %t5384 = and i64 %self, -8
  %t5385 = inttoptr i64 %t5384 to ptr
  %t5386 = getelementptr i64, ptr %t5385, i64 6
  %t5387 = load i64, ptr %t5386
  %t5388 = and i64 %self, -8
  %t5389 = inttoptr i64 %t5388 to ptr
  %t5390 = getelementptr i64, ptr %t5389, i64 1
  %t5391 = load i64, ptr %t5390
  %t5392 = or i64 %a0, 8
  %t5393 = and i64 %t5392, 7
  %t5394 = icmp eq i64 %t5393, 0
  br i1 %t5394, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t5395 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5396 = extractvalue {i64, i1} %t5395, 0
  %t5397 = extractvalue {i64, i1} %t5395, 1
  br i1 %t5397, label %fixslow1139, label %fixmerge1140
fixslow1139:
  %t5398 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1140
fixmerge1140:
  %t5399 = phi i64 [ %t5396, %fixfast1138 ], [ %t5398, %fixslow1139 ]
  %t5400 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5400)
  %t5401 = and i64 %t5400, -8
  %t5402 = inttoptr i64 %t5401 to ptr
  %t5403 = load i64, ptr %t5402
  %t5404 = inttoptr i64 %t5403 to ptr
  %t5405 = call fastcc i64%t5404(i64 %t5400, i64 1, i64 %t5355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5406 = and i64 %self, -8
  %t5407 = inttoptr i64 %t5406 to ptr
  %t5408 = getelementptr i64, ptr %t5407, i64 2
  %t5409 = load i64, ptr %t5408
  %t5410 = call i64 @rt_substring(i64 %t5409, i64 0, i64 %a0)
  %t5411 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5411)
  %t5412 = and i64 %t5411, -8
  %t5413 = inttoptr i64 %t5412 to ptr
  %t5414 = load i64, ptr %t5413
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = call fastcc i64%t5415(i64 %t5411, i64 2, i64 %t5405, i64 %t5410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5417 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5417)
  %t5418 = and i64 %t5417, -8
  %t5419 = inttoptr i64 %t5418 to ptr
  %t5420 = load i64, ptr %t5419
  %t5421 = inttoptr i64 %t5420 to ptr
  %t5422 = musttail call fastcc i64 %t5421(i64 %t5417, i64 7, i64 %t5375, i64 %t5379, i64 %t5383, i64 %t5387, i64 %t5391, i64 %t5399, i64 %t5416, i64 0, ptr null)
  ret i64 %t5422
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5423 = icmp sge i64 %argc, 2
  br i1 %t5423, label %argok1142, label %arityerr1141
arityerr1141:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1142:
  %t5424 = call ptr @rt_alloc_words(i64 8)
  %t5425 = getelementptr i64, ptr %t5424, i64 0
  store i64 %a0, ptr %t5425
  %t5426 = getelementptr i64, ptr %t5424, i64 1
  store i64 %a1, ptr %t5426
  %t5427 = getelementptr i64, ptr %t5424, i64 2
  store i64 %a2, ptr %t5427
  %t5428 = getelementptr i64, ptr %t5424, i64 3
  store i64 %a3, ptr %t5428
  %t5429 = getelementptr i64, ptr %t5424, i64 4
  store i64 %a4, ptr %t5429
  %t5430 = getelementptr i64, ptr %t5424, i64 5
  store i64 %a5, ptr %t5430
  %t5431 = getelementptr i64, ptr %t5424, i64 6
  store i64 %a6, ptr %t5431
  %t5432 = getelementptr i64, ptr %t5424, i64 7
  store i64 %a7, ptr %t5432
  %t5433 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5424, ptr %overflow)
  %t5434 = call i64 @rt_cons(i64 %a1, i64 %t5433)
  %t5435 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5435)
  %t5436 = and i64 %t5435, -8
  %t5437 = inttoptr i64 %t5436 to ptr
  %t5438 = load i64, ptr %t5437
  %t5439 = inttoptr i64 %t5438 to ptr
  %t5440 = call fastcc i64%t5439(i64 %t5435, i64 1, i64 %t5434, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5441 = call i64 @rt_make_string_fill(i64 %t5440, i64 8201)
  %t5442 = call ptr @rt_alloc_words(i64 8)
  %t5443 = ptrtoint ptr %t5442 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1020" to i64), ptr %t5442
  %t5444 = or i64 %t5443, 4
  %t5445 = getelementptr i64, ptr %t5442, i64 1
  store i64 %t5440, ptr %t5445
  %t5446 = getelementptr i64, ptr %t5442, i64 2
  store i64 %t5441, ptr %t5446
  %t5447 = getelementptr i64, ptr %t5442, i64 3
  store i64 %a0, ptr %t5447
  %t5448 = getelementptr i64, ptr %t5442, i64 4
  store i64 %a1, ptr %t5448
  %t5449 = getelementptr i64, ptr %t5442, i64 5
  store i64 %t5433, ptr %t5449
  %t5450 = getelementptr i64, ptr %t5442, i64 6
  store i64 %t5434, ptr %t5450
  %t5451 = getelementptr i64, ptr %t5442, i64 7
  store i64 %t5444, ptr %t5451
  %t5452 = musttail call fastcc i64 @"scheme.base:code_1020"(i64 %t5444, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5452
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5453 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5454 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5454)
  %t5455 = and i64 %t5454, -8
  %t5456 = inttoptr i64 %t5455 to ptr
  %t5457 = load i64, ptr %t5456
  %t5458 = inttoptr i64 %t5457 to ptr
  %t5459 = call fastcc i64%t5458(i64 %t5454, i64 1, i64 %t5453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5460 = call i64 @rt_make_string_fill(i64 %t5459, i64 8201)
  %t5461 = call ptr @rt_alloc_words(i64 8)
  %t5462 = ptrtoint ptr %t5461 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1020" to i64), ptr %t5461
  %t5463 = or i64 %t5462, 4
  %t5464 = getelementptr i64, ptr %t5461, i64 1
  store i64 %t5459, ptr %t5464
  %t5465 = getelementptr i64, ptr %t5461, i64 2
  store i64 %t5460, ptr %t5465
  %t5466 = getelementptr i64, ptr %t5461, i64 3
  store i64 %a0, ptr %t5466
  %t5467 = getelementptr i64, ptr %t5461, i64 4
  store i64 %a1, ptr %t5467
  %t5468 = getelementptr i64, ptr %t5461, i64 5
  store i64 2, ptr %t5468
  %t5469 = getelementptr i64, ptr %t5461, i64 6
  store i64 %t5453, ptr %t5469
  %t5470 = getelementptr i64, ptr %t5461, i64 7
  store i64 %t5463, ptr %t5470
  %t5471 = musttail call fastcc i64 @"scheme.base:code_1020"(i64 %t5463, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5471
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5476 = icmp eq i64 %argc, 5
  br i1 %t5476, label %argok1144, label %arityerr1143
arityerr1143:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok1144:
  %t5477 = call i64 @rt_null_p(i64 %a2)
  %t5478 = icmp ne i64 %t5477, 1
  br i1 %t5478, label %then1145, label %else1146
then1145:
  %t5479 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5480 = and i64 %a0, -8
  %t5481 = inttoptr i64 %t5480 to ptr
  %t5482 = load i64, ptr %t5481
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = musttail call fastcc i64 %t5483(i64 %a0, i64 1, i64 %t5479, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5484
else1146:
  %t5485 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5485)
  %t5486 = and i64 %t5485, -8
  %t5487 = inttoptr i64 %t5486 to ptr
  %t5488 = load i64, ptr %t5487
  %t5489 = inttoptr i64 %t5488 to ptr
  %t5490 = call fastcc i64%t5489(i64 %t5485, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5491 = and i64 %a0, -8
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = load i64, ptr %t5492
  %t5494 = inttoptr i64 %t5493 to ptr
  %t5495 = call i64 @rt_list_length(i64 %t5490)
  %t5496 = add i64 0, %t5495
  %t5497 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5490, i64 8)
  %t5509 = getelementptr i64, ptr %t5497, i64 0
  %t5501 = load i64, ptr %t5509
  %t5510 = getelementptr i64, ptr %t5497, i64 1
  %t5502 = load i64, ptr %t5510
  %t5511 = getelementptr i64, ptr %t5497, i64 2
  %t5503 = load i64, ptr %t5511
  %t5512 = getelementptr i64, ptr %t5497, i64 3
  %t5504 = load i64, ptr %t5512
  %t5513 = getelementptr i64, ptr %t5497, i64 4
  %t5505 = load i64, ptr %t5513
  %t5514 = getelementptr i64, ptr %t5497, i64 5
  %t5506 = load i64, ptr %t5514
  %t5515 = getelementptr i64, ptr %t5497, i64 6
  %t5507 = load i64, ptr %t5515
  %t5516 = getelementptr i64, ptr %t5497, i64 7
  %t5508 = load i64, ptr %t5516
  %t5498 = icmp sgt i64 %t5496, 8
  %t5499 = getelementptr i64, ptr %t5497, i64 8
  %t5500 = select i1 %t5498, ptr %t5499, ptr null
  %t5517 = musttail call fastcc i64 %t5494(i64 %a0, i64 %t5496, i64 %t5501, i64 %t5502, i64 %t5503, i64 %t5504, i64 %t5505, i64 %t5506, i64 %t5507, i64 %t5508, ptr %t5500)
  ret i64 %t5517
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5522 = icmp eq i64 %argc, 1
  br i1 %t5522, label %argok1148, label %arityerr1147
arityerr1147:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1148:
  %t5523 = call i64 @rt_char_p(i64 %a0)
  %t5524 = icmp ne i64 %t5523, 1
  br i1 %t5524, label %then1149, label %else1150
then1149:
  %t5525 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5525)
  %t5526 = and i64 %t5525, -8
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = load i64, ptr %t5527
  %t5529 = inttoptr i64 %t5528 to ptr
  %t5530 = musttail call fastcc i64 %t5529(i64 %t5525, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5530
else1150:
  %t5531 = call i64 @rt_string_p(i64 %a0)
  %t5532 = icmp ne i64 %t5531, 1
  br i1 %t5532, label %then1151, label %else1152
then1151:
  ret i64 %a0
else1152:
  %t5533 = call i64 @rt_make_string(ptr @.str.lit.40, i64 64)
  %t5534 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5534)
  %t5535 = and i64 %t5534, -8
  %t5536 = inttoptr i64 %t5535 to ptr
  %t5537 = load i64, ptr %t5536
  %t5538 = inttoptr i64 %t5537 to ptr
  %t5539 = musttail call fastcc i64 %t5538(i64 %t5534, i64 2, i64 %t5533, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5539
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5544 = icmp eq i64 %argc, 7
  br i1 %t5544, label %argok1154, label %arityerr1153
arityerr1153:
  call void @rt_arity_error(i64 7, i64 %argc)
  unreachable
argok1154:
  %t5545 = or i64 %a5, %a4
  %t5546 = and i64 %t5545, 7
  %t5547 = icmp eq i64 %t5546, 0
  br i1 %t5547, label %fixfast1155, label %fixslow1156
fixfast1155:
  %t5548 = icmp eq i64 %a5, %a4
  %t5549 = select i1 %t5548, i64 257, i64 1
  br label %fixmerge1157
fixslow1156:
  %t5550 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1157
fixmerge1157:
  %t5551 = phi i64 [ %t5549, %fixfast1155 ], [ %t5550, %fixslow1156 ]
  %t5552 = icmp ne i64 %t5551, 1
  br i1 %t5552, label %then1158, label %else1159
then1158:
  %t5553 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5553)
  %t5554 = and i64 %t5553, -8
  %t5555 = inttoptr i64 %t5554 to ptr
  %t5556 = load i64, ptr %t5555
  %t5557 = inttoptr i64 %t5556 to ptr
  %t5558 = musttail call fastcc i64 %t5557(i64 %t5553, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5558
else1159:
  %t5559 = or i64 %a5, 8
  %t5560 = and i64 %t5559, 7
  %t5561 = icmp eq i64 %t5560, 0
  br i1 %t5561, label %fixfast1160, label %fixslow1161
fixfast1160:
  %t5562 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5563 = extractvalue {i64, i1} %t5562, 0
  %t5564 = extractvalue {i64, i1} %t5562, 1
  br i1 %t5564, label %fixslow1161, label %fixmerge1162
fixslow1161:
  %t5565 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1162
fixmerge1162:
  %t5566 = phi i64 [ %t5563, %fixfast1160 ], [ %t5565, %fixslow1161 ]
  %t5567 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5567)
  %t5568 = and i64 %t5567, -8
  %t5569 = inttoptr i64 %t5568 to ptr
  %t5570 = load i64, ptr %t5569
  %t5571 = inttoptr i64 %t5570 to ptr
  %t5572 = call fastcc i64%t5571(i64 %t5567, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5573 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5573)
  %t5574 = and i64 %t5573, -8
  %t5575 = inttoptr i64 %t5574 to ptr
  %t5576 = load i64, ptr %t5575
  %t5577 = inttoptr i64 %t5576 to ptr
  %t5578 = call fastcc i64%t5577(i64 %t5573, i64 1, i64 %t5572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5579 = call i64 @rt_cons(i64 %t5578, i64 %a6)
  %t5580 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5580)
  %t5581 = and i64 %t5580, -8
  %t5582 = inttoptr i64 %t5581 to ptr
  %t5583 = load i64, ptr %t5582
  %t5584 = inttoptr i64 %t5583 to ptr
  %t5585 = musttail call fastcc i64 %t5584(i64 %t5580, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5566, i64 %t5579, i64 0, ptr null)
  ret i64 %t5585
}

define fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5590 = icmp eq i64 %argc, 1
  br i1 %t5590, label %argok1164, label %arityerr1163
arityerr1163:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1164:
  %t5591 = and i64 %self, -8
  %t5592 = inttoptr i64 %t5591 to ptr
  %t5593 = getelementptr i64, ptr %t5592, i64 1
  %t5594 = load i64, ptr %t5593
  %t5595 = or i64 %a0, %t5594
  %t5596 = and i64 %t5595, 7
  %t5597 = icmp eq i64 %t5596, 0
  br i1 %t5597, label %fixfast1165, label %fixslow1166
fixfast1165:
  %t5598 = icmp eq i64 %a0, %t5594
  %t5599 = select i1 %t5598, i64 257, i64 1
  br label %fixmerge1167
fixslow1166:
  %t5600 = call i64 @rt_num_eq(i64 %a0, i64 %t5594)
  br label %fixmerge1167
fixmerge1167:
  %t5601 = phi i64 [ %t5599, %fixfast1165 ], [ %t5600, %fixslow1166 ]
  %t5602 = icmp ne i64 %t5601, 1
  br i1 %t5602, label %then1168, label %else1169
then1168:
  %t5603 = and i64 %self, -8
  %t5604 = inttoptr i64 %t5603 to ptr
  %t5605 = getelementptr i64, ptr %t5604, i64 3
  %t5606 = load i64, ptr %t5605
  %t5607 = call i64 @rt_cdr(i64 %t5606)
  %t5608 = and i64 %self, -8
  %t5609 = inttoptr i64 %t5608 to ptr
  %t5610 = getelementptr i64, ptr %t5609, i64 4
  %t5611 = load i64, ptr %t5610
  %t5612 = and i64 %self, -8
  %t5613 = inttoptr i64 %t5612 to ptr
  %t5614 = getelementptr i64, ptr %t5613, i64 2
  %t5615 = load i64, ptr %t5614
  %t5616 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5615, i64 2, i64 %t5607, i64 %t5611, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5616
else1169:
  %t5617 = and i64 %self, -8
  %t5618 = inttoptr i64 %t5617 to ptr
  %t5619 = getelementptr i64, ptr %t5618, i64 5
  %t5620 = load i64, ptr %t5619
  %t5621 = and i64 %self, -8
  %t5622 = inttoptr i64 %t5621 to ptr
  %t5623 = getelementptr i64, ptr %t5622, i64 4
  %t5624 = load i64, ptr %t5623
  %t5625 = or i64 %t5624, %a0
  %t5626 = and i64 %t5625, 7
  %t5627 = icmp eq i64 %t5626, 0
  br i1 %t5627, label %fixfast1170, label %fixslow1171
fixfast1170:
  %t5628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5624, i64 %a0)
  %t5629 = extractvalue {i64, i1} %t5628, 0
  %t5630 = extractvalue {i64, i1} %t5628, 1
  br i1 %t5630, label %fixslow1171, label %fixmerge1172
fixslow1171:
  %t5631 = call i64 @rt_add(i64 %t5624, i64 %a0)
  br label %fixmerge1172
fixmerge1172:
  %t5632 = phi i64 [ %t5629, %fixfast1170 ], [ %t5631, %fixslow1171 ]
  %t5633 = and i64 %self, -8
  %t5634 = inttoptr i64 %t5633 to ptr
  %t5635 = getelementptr i64, ptr %t5634, i64 6
  %t5636 = load i64, ptr %t5635
  %t5637 = call i64 @rt_string_ref(i64 %t5636, i64 %a0)
  %t5638 = call i64 @rt_string_set(i64 %t5620, i64 %t5632, i64 %t5637)
  %t5639 = or i64 %a0, 8
  %t5640 = and i64 %t5639, 7
  %t5641 = icmp eq i64 %t5640, 0
  br i1 %t5641, label %fixfast1173, label %fixslow1174
fixfast1173:
  %t5642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5643 = extractvalue {i64, i1} %t5642, 0
  %t5644 = extractvalue {i64, i1} %t5642, 1
  br i1 %t5644, label %fixslow1174, label %fixmerge1175
fixslow1174:
  %t5645 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1175
fixmerge1175:
  %t5646 = phi i64 [ %t5643, %fixfast1173 ], [ %t5645, %fixslow1174 ]
  %t5647 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 1, i64 %t5646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5647
}

define fastcc i64 @"scheme.base:code_1053"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5648 = icmp eq i64 %argc, 2
  br i1 %t5648, label %argok1177, label %arityerr1176
arityerr1176:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1177:
  %t5649 = call i64 @rt_null_p(i64 %a0)
  %t5650 = icmp ne i64 %t5649, 1
  br i1 %t5650, label %then1178, label %else1179
then1178:
  %t5651 = and i64 %self, -8
  %t5652 = inttoptr i64 %t5651 to ptr
  %t5653 = getelementptr i64, ptr %t5652, i64 1
  %t5654 = load i64, ptr %t5653
  ret i64 %t5654
else1179:
  %t5655 = call i64 @rt_car(i64 %a0)
  %t5656 = call i64 @rt_string_length(i64 %t5655)
  %t5657 = or i64 %a1, %t5656
  %t5658 = and i64 %t5657, 7
  %t5659 = icmp eq i64 %t5658, 0
  br i1 %t5659, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t5660 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5656)
  %t5661 = extractvalue {i64, i1} %t5660, 0
  %t5662 = extractvalue {i64, i1} %t5660, 1
  br i1 %t5662, label %fixslow1181, label %fixmerge1182
fixslow1181:
  %t5663 = call i64 @rt_sub(i64 %a1, i64 %t5656)
  br label %fixmerge1182
fixmerge1182:
  %t5664 = phi i64 [ %t5661, %fixfast1180 ], [ %t5663, %fixslow1181 ]
  %t5665 = call ptr @rt_alloc_words(i64 8)
  %t5666 = ptrtoint ptr %t5665 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1055" to i64), ptr %t5665
  %t5667 = or i64 %t5666, 4
  %t5668 = getelementptr i64, ptr %t5665, i64 1
  store i64 %t5656, ptr %t5668
  %t5669 = and i64 %self, -8
  %t5670 = inttoptr i64 %t5669 to ptr
  %t5671 = getelementptr i64, ptr %t5670, i64 2
  %t5672 = load i64, ptr %t5671
  %t5673 = getelementptr i64, ptr %t5665, i64 2
  store i64 %t5672, ptr %t5673
  %t5674 = getelementptr i64, ptr %t5665, i64 3
  store i64 %a0, ptr %t5674
  %t5675 = getelementptr i64, ptr %t5665, i64 4
  store i64 %t5664, ptr %t5675
  %t5676 = and i64 %self, -8
  %t5677 = inttoptr i64 %t5676 to ptr
  %t5678 = getelementptr i64, ptr %t5677, i64 1
  %t5679 = load i64, ptr %t5678
  %t5680 = getelementptr i64, ptr %t5665, i64 5
  store i64 %t5679, ptr %t5680
  %t5681 = getelementptr i64, ptr %t5665, i64 6
  store i64 %t5655, ptr %t5681
  %t5682 = getelementptr i64, ptr %t5665, i64 7
  store i64 %t5667, ptr %t5682
  %t5683 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %t5667, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5683
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5684 = icmp eq i64 %argc, 1
  br i1 %t5684, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1184:
  %t5685 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5685)
  %t5686 = and i64 %t5685, -8
  %t5687 = inttoptr i64 %t5686 to ptr
  %t5688 = load i64, ptr %t5687
  %t5689 = inttoptr i64 %t5688 to ptr
  %t5690 = call fastcc i64%t5689(i64 %t5685, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5691 = call i64 @rt_make_string_fill(i64 %t5690, i64 8201)
  %t5692 = call ptr @rt_alloc_words(i64 3)
  %t5693 = ptrtoint ptr %t5692 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1053" to i64), ptr %t5692
  %t5694 = or i64 %t5693, 4
  %t5695 = getelementptr i64, ptr %t5692, i64 1
  store i64 %t5691, ptr %t5695
  %t5696 = getelementptr i64, ptr %t5692, i64 2
  store i64 %t5694, ptr %t5696
  %t5697 = call i64 @rt_string_length(i64 %t5691)
  %t5698 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5694, i64 2, i64 %a0, i64 %t5697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5698
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5703 = icmp eq i64 %argc, 2
  br i1 %t5703, label %argok1186, label %arityerr1185
arityerr1185:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1186:
  %t5704 = call i64 @rt_null_p(i64 %a0)
  %t5705 = icmp ne i64 %t5704, 1
  br i1 %t5705, label %then1187, label %else1188
then1187:
  ret i64 %a1
else1188:
  %t5706 = call i64 @rt_cdr(i64 %a0)
  %t5707 = call i64 @rt_car(i64 %a0)
  %t5708 = call i64 @rt_string_length(i64 %t5707)
  %t5709 = or i64 %a1, %t5708
  %t5710 = and i64 %t5709, 7
  %t5711 = icmp eq i64 %t5710, 0
  br i1 %t5711, label %fixfast1189, label %fixslow1190
fixfast1189:
  %t5712 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5708)
  %t5713 = extractvalue {i64, i1} %t5712, 0
  %t5714 = extractvalue {i64, i1} %t5712, 1
  br i1 %t5714, label %fixslow1190, label %fixmerge1191
fixslow1190:
  %t5715 = call i64 @rt_add(i64 %a1, i64 %t5708)
  br label %fixmerge1191
fixmerge1191:
  %t5716 = phi i64 [ %t5713, %fixfast1189 ], [ %t5715, %fixslow1190 ]
  %t5717 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5717)
  %t5718 = and i64 %t5717, -8
  %t5719 = inttoptr i64 %t5718 to ptr
  %t5720 = load i64, ptr %t5719
  %t5721 = inttoptr i64 %t5720 to ptr
  %t5722 = musttail call fastcc i64 %t5721(i64 %t5717, i64 2, i64 %t5706, i64 %t5716, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5722
}

define fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5727 = icmp eq i64 %argc, 1
  br i1 %t5727, label %argok1193, label %arityerr1192
arityerr1192:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1193:
  %t5728 = and i64 %self, -8
  %t5729 = inttoptr i64 %t5728 to ptr
  %t5730 = getelementptr i64, ptr %t5729, i64 1
  %t5731 = load i64, ptr %t5730
  %t5732 = or i64 %a0, %t5731
  %t5733 = and i64 %t5732, 7
  %t5734 = icmp eq i64 %t5733, 0
  br i1 %t5734, label %fixfast1194, label %fixslow1195
fixfast1194:
  %t5735 = icmp eq i64 %a0, %t5731
  %t5736 = select i1 %t5735, i64 257, i64 1
  br label %fixmerge1196
fixslow1195:
  %t5737 = call i64 @rt_num_eq(i64 %a0, i64 %t5731)
  br label %fixmerge1196
fixmerge1196:
  %t5738 = phi i64 [ %t5736, %fixfast1194 ], [ %t5737, %fixslow1195 ]
  %t5739 = icmp ne i64 %t5738, 1
  br i1 %t5739, label %then1197, label %else1198
then1197:
  %t5740 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5740)
  %t5741 = and i64 %t5740, -8
  %t5742 = inttoptr i64 %t5741 to ptr
  %t5743 = load i64, ptr %t5742
  %t5744 = inttoptr i64 %t5743 to ptr
  %t5745 = musttail call fastcc i64 %t5744(i64 %t5740, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5745
else1198:
  %t5746 = and i64 %self, -8
  %t5747 = inttoptr i64 %t5746 to ptr
  %t5748 = getelementptr i64, ptr %t5747, i64 3
  %t5749 = load i64, ptr %t5748
  %t5750 = call i64 @rt_string_ref(i64 %t5749, i64 %a0)
  %t5751 = and i64 %self, -8
  %t5752 = inttoptr i64 %t5751 to ptr
  %t5753 = getelementptr i64, ptr %t5752, i64 2
  %t5754 = load i64, ptr %t5753
  call void @rt_check_callable(i64 %t5754)
  %t5755 = and i64 %t5754, -8
  %t5756 = inttoptr i64 %t5755 to ptr
  %t5757 = load i64, ptr %t5756
  %t5758 = inttoptr i64 %t5757 to ptr
  %t5759 = call fastcc i64%t5758(i64 %t5754, i64 1, i64 %t5750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5760 = or i64 %a0, 8
  %t5761 = and i64 %t5760, 7
  %t5762 = icmp eq i64 %t5761, 0
  br i1 %t5762, label %fixfast1199, label %fixslow1200
fixfast1199:
  %t5763 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5764 = extractvalue {i64, i1} %t5763, 0
  %t5765 = extractvalue {i64, i1} %t5763, 1
  br i1 %t5765, label %fixslow1200, label %fixmerge1201
fixslow1200:
  %t5766 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1201
fixmerge1201:
  %t5767 = phi i64 [ %t5764, %fixfast1199 ], [ %t5766, %fixslow1200 ]
  %t5768 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 1, i64 %t5767, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5768
}

define fastcc i64 @"scheme.base:code_1077"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5769 = icmp eq i64 %argc, 1
  br i1 %t5769, label %argok1203, label %arityerr1202
arityerr1202:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1203:
  %t5770 = and i64 %self, -8
  %t5771 = inttoptr i64 %t5770 to ptr
  %t5772 = getelementptr i64, ptr %t5771, i64 1
  %t5773 = load i64, ptr %t5772
  %t5774 = or i64 %a0, %t5773
  %t5775 = and i64 %t5774, 7
  %t5776 = icmp eq i64 %t5775, 0
  br i1 %t5776, label %fixfast1204, label %fixslow1205
fixfast1204:
  %t5777 = icmp eq i64 %a0, %t5773
  %t5778 = select i1 %t5777, i64 257, i64 1
  br label %fixmerge1206
fixslow1205:
  %t5779 = call i64 @rt_num_eq(i64 %a0, i64 %t5773)
  br label %fixmerge1206
fixmerge1206:
  %t5780 = phi i64 [ %t5778, %fixfast1204 ], [ %t5779, %fixslow1205 ]
  %t5781 = icmp ne i64 %t5780, 1
  br i1 %t5781, label %then1207, label %else1208
then1207:
  %t5782 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5782)
  %t5783 = and i64 %t5782, -8
  %t5784 = inttoptr i64 %t5783 to ptr
  %t5785 = load i64, ptr %t5784
  %t5786 = inttoptr i64 %t5785 to ptr
  %t5787 = musttail call fastcc i64 %t5786(i64 %t5782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5787
else1208:
  %t5788 = and i64 %self, -8
  %t5789 = inttoptr i64 %t5788 to ptr
  %t5790 = getelementptr i64, ptr %t5789, i64 3
  %t5791 = load i64, ptr %t5790
  %t5792 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5792)
  %t5793 = and i64 %t5792, -8
  %t5794 = inttoptr i64 %t5793 to ptr
  %t5795 = load i64, ptr %t5794
  %t5796 = inttoptr i64 %t5795 to ptr
  %t5797 = call fastcc i64%t5796(i64 %t5792, i64 2, i64 %t5791, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5798 = and i64 %self, -8
  %t5799 = inttoptr i64 %t5798 to ptr
  %t5800 = getelementptr i64, ptr %t5799, i64 2
  %t5801 = load i64, ptr %t5800
  call void @rt_check_callable(i64 %t5801)
  %t5802 = and i64 %t5801, -8
  %t5803 = inttoptr i64 %t5802 to ptr
  %t5804 = load i64, ptr %t5803
  %t5805 = inttoptr i64 %t5804 to ptr
  %t5806 = call i64 @rt_list_length(i64 %t5797)
  %t5807 = add i64 0, %t5806
  %t5808 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5797, i64 8)
  %t5820 = getelementptr i64, ptr %t5808, i64 0
  %t5812 = load i64, ptr %t5820
  %t5821 = getelementptr i64, ptr %t5808, i64 1
  %t5813 = load i64, ptr %t5821
  %t5822 = getelementptr i64, ptr %t5808, i64 2
  %t5814 = load i64, ptr %t5822
  %t5823 = getelementptr i64, ptr %t5808, i64 3
  %t5815 = load i64, ptr %t5823
  %t5824 = getelementptr i64, ptr %t5808, i64 4
  %t5816 = load i64, ptr %t5824
  %t5825 = getelementptr i64, ptr %t5808, i64 5
  %t5817 = load i64, ptr %t5825
  %t5826 = getelementptr i64, ptr %t5808, i64 6
  %t5818 = load i64, ptr %t5826
  %t5827 = getelementptr i64, ptr %t5808, i64 7
  %t5819 = load i64, ptr %t5827
  %t5809 = icmp sgt i64 %t5807, 8
  %t5810 = getelementptr i64, ptr %t5808, i64 8
  %t5811 = select i1 %t5809, ptr %t5810, ptr null
  %t5828 = call fastcc i64%t5805(i64 %t5801, i64 %t5807, i64 %t5812, i64 %t5813, i64 %t5814, i64 %t5815, i64 %t5816, i64 %t5817, i64 %t5818, i64 %t5819, ptr %t5811)
  %t5829 = or i64 %a0, 8
  %t5830 = and i64 %t5829, 7
  %t5831 = icmp eq i64 %t5830, 0
  br i1 %t5831, label %fixfast1209, label %fixslow1210
fixfast1209:
  %t5832 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5833 = extractvalue {i64, i1} %t5832, 0
  %t5834 = extractvalue {i64, i1} %t5832, 1
  br i1 %t5834, label %fixslow1210, label %fixmerge1211
fixslow1210:
  %t5835 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1211
fixmerge1211:
  %t5836 = phi i64 [ %t5833, %fixfast1209 ], [ %t5835, %fixslow1210 ]
  %t5837 = musttail call fastcc i64 @"scheme.base:code_1077"(i64 %self, i64 1, i64 %t5836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5837
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5838 = icmp sge i64 %argc, 2
  br i1 %t5838, label %argok1213, label %arityerr1212
arityerr1212:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1213:
  %t5839 = call ptr @rt_alloc_words(i64 8)
  %t5840 = getelementptr i64, ptr %t5839, i64 0
  store i64 %a0, ptr %t5840
  %t5841 = getelementptr i64, ptr %t5839, i64 1
  store i64 %a1, ptr %t5841
  %t5842 = getelementptr i64, ptr %t5839, i64 2
  store i64 %a2, ptr %t5842
  %t5843 = getelementptr i64, ptr %t5839, i64 3
  store i64 %a3, ptr %t5843
  %t5844 = getelementptr i64, ptr %t5839, i64 4
  store i64 %a4, ptr %t5844
  %t5845 = getelementptr i64, ptr %t5839, i64 5
  store i64 %a5, ptr %t5845
  %t5846 = getelementptr i64, ptr %t5839, i64 6
  store i64 %a6, ptr %t5846
  %t5847 = getelementptr i64, ptr %t5839, i64 7
  store i64 %a7, ptr %t5847
  %t5848 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5839, ptr %overflow)
  %t5849 = call i64 @rt_null_p(i64 %t5848)
  %t5850 = icmp ne i64 %t5849, 1
  br i1 %t5850, label %then1214, label %else1215
then1214:
  %t5851 = call i64 @rt_string_length(i64 %a1)
  %t5852 = call ptr @rt_alloc_words(i64 5)
  %t5853 = ptrtoint ptr %t5852 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5852
  %t5854 = or i64 %t5853, 4
  %t5855 = getelementptr i64, ptr %t5852, i64 1
  store i64 %t5851, ptr %t5855
  %t5856 = getelementptr i64, ptr %t5852, i64 2
  store i64 %a0, ptr %t5856
  %t5857 = getelementptr i64, ptr %t5852, i64 3
  store i64 %a1, ptr %t5857
  %t5858 = getelementptr i64, ptr %t5852, i64 4
  store i64 %t5854, ptr %t5858
  %t5859 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5854, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5859
else1215:
  %t5860 = call i64 @rt_cons(i64 %a1, i64 %t5848)
  %t5861 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5861)
  %t5862 = and i64 %t5861, -8
  %t5863 = inttoptr i64 %t5862 to ptr
  %t5864 = load i64, ptr %t5863
  %t5865 = inttoptr i64 %t5864 to ptr
  %t5866 = call fastcc i64%t5865(i64 %t5861, i64 1, i64 %t5860, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5867 = call ptr @rt_alloc_words(i64 5)
  %t5868 = ptrtoint ptr %t5867 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1077" to i64), ptr %t5867
  %t5869 = or i64 %t5868, 4
  %t5870 = getelementptr i64, ptr %t5867, i64 1
  store i64 %t5866, ptr %t5870
  %t5871 = getelementptr i64, ptr %t5867, i64 2
  store i64 %a0, ptr %t5871
  %t5872 = getelementptr i64, ptr %t5867, i64 3
  store i64 %t5860, ptr %t5872
  %t5873 = getelementptr i64, ptr %t5867, i64 4
  store i64 %t5869, ptr %t5873
  %t5874 = musttail call fastcc i64 @"scheme.base:code_1077"(i64 %t5869, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5874
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5875 = call i64 @rt_null_p(i64 2)
  %t5876 = icmp ne i64 %t5875, 1
  br i1 %t5876, label %then1216, label %else1217
then1216:
  %t5877 = call i64 @rt_string_length(i64 %a1)
  %t5878 = call ptr @rt_alloc_words(i64 5)
  %t5879 = ptrtoint ptr %t5878 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5878
  %t5880 = or i64 %t5879, 4
  %t5881 = getelementptr i64, ptr %t5878, i64 1
  store i64 %t5877, ptr %t5881
  %t5882 = getelementptr i64, ptr %t5878, i64 2
  store i64 %a0, ptr %t5882
  %t5883 = getelementptr i64, ptr %t5878, i64 3
  store i64 %a1, ptr %t5883
  %t5884 = getelementptr i64, ptr %t5878, i64 4
  store i64 %t5880, ptr %t5884
  %t5885 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5880, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5885
else1217:
  %t5886 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5887 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5887)
  %t5888 = and i64 %t5887, -8
  %t5889 = inttoptr i64 %t5888 to ptr
  %t5890 = load i64, ptr %t5889
  %t5891 = inttoptr i64 %t5890 to ptr
  %t5892 = call fastcc i64%t5891(i64 %t5887, i64 1, i64 %t5886, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5893 = call ptr @rt_alloc_words(i64 5)
  %t5894 = ptrtoint ptr %t5893 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1077" to i64), ptr %t5893
  %t5895 = or i64 %t5894, 4
  %t5896 = getelementptr i64, ptr %t5893, i64 1
  store i64 %t5892, ptr %t5896
  %t5897 = getelementptr i64, ptr %t5893, i64 2
  store i64 %a0, ptr %t5897
  %t5898 = getelementptr i64, ptr %t5893, i64 3
  store i64 %t5886, ptr %t5898
  %t5899 = getelementptr i64, ptr %t5893, i64 4
  store i64 %t5895, ptr %t5899
  %t5900 = musttail call fastcc i64 @"scheme.base:code_1077"(i64 %t5895, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5900
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5905 = icmp eq i64 %argc, 1
  br i1 %t5905, label %argok1219, label %arityerr1218
arityerr1218:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1219:
  %t5906 = call i64 @rt_cdr(i64 %a0)
  %t5907 = call i64 @rt_null_p(i64 %t5906)
  %t5908 = icmp ne i64 %t5907, 1
  br i1 %t5908, label %then1220, label %else1221
then1220:
  %t5909 = call i64 @rt_car(i64 %a0)
  %t5910 = call i64 @rt_string_length(i64 %t5909)
  ret i64 %t5910
else1221:
  %t5911 = call i64 @rt_car(i64 %a0)
  %t5912 = call i64 @rt_string_length(i64 %t5911)
  %t5913 = call i64 @rt_cdr(i64 %a0)
  %t5914 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5914)
  %t5915 = and i64 %t5914, -8
  %t5916 = inttoptr i64 %t5915 to ptr
  %t5917 = load i64, ptr %t5916
  %t5918 = inttoptr i64 %t5917 to ptr
  %t5919 = call fastcc i64%t5918(i64 %t5914, i64 1, i64 %t5913, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5920 = or i64 %t5912, %t5919
  %t5921 = and i64 %t5920, 7
  %t5922 = icmp eq i64 %t5921, 0
  br i1 %t5922, label %fixfast1222, label %fixslow1223
fixfast1222:
  %t5923 = icmp slt i64 %t5912, %t5919
  %t5924 = select i1 %t5923, i64 257, i64 1
  br label %fixmerge1224
fixslow1223:
  %t5925 = call i64 @rt_lt(i64 %t5912, i64 %t5919)
  br label %fixmerge1224
fixmerge1224:
  %t5926 = phi i64 [ %t5924, %fixfast1222 ], [ %t5925, %fixslow1223 ]
  %t5927 = icmp ne i64 %t5926, 1
  br i1 %t5927, label %then1225, label %else1226
then1225:
  ret i64 %t5912
else1226:
  ret i64 %t5919
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5932 = icmp eq i64 %argc, 2
  br i1 %t5932, label %argok1228, label %arityerr1227
arityerr1227:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1228:
  %t5933 = call i64 @rt_null_p(i64 %a0)
  %t5934 = icmp ne i64 %t5933, 1
  br i1 %t5934, label %then1229, label %else1230
then1229:
  ret i64 2
else1230:
  %t5935 = call i64 @rt_car(i64 %a0)
  %t5936 = call i64 @rt_string_ref(i64 %t5935, i64 %a1)
  %t5937 = call i64 @rt_cdr(i64 %a0)
  %t5938 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5938)
  %t5939 = and i64 %t5938, -8
  %t5940 = inttoptr i64 %t5939 to ptr
  %t5941 = load i64, ptr %t5940
  %t5942 = inttoptr i64 %t5941 to ptr
  %t5943 = call fastcc i64%t5942(i64 %t5938, i64 2, i64 %t5937, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5944 = call i64 @rt_cons(i64 %t5936, i64 %t5943)
  ret i64 %t5944
}

define fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5949 = icmp eq i64 %argc, 1
  br i1 %t5949, label %argok1232, label %arityerr1231
arityerr1231:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1232:
  %t5950 = and i64 %self, -8
  %t5951 = inttoptr i64 %t5950 to ptr
  %t5952 = getelementptr i64, ptr %t5951, i64 1
  %t5953 = load i64, ptr %t5952
  %t5954 = or i64 %a0, %t5953
  %t5955 = and i64 %t5954, 7
  %t5956 = icmp eq i64 %t5955, 0
  br i1 %t5956, label %fixfast1233, label %fixslow1234
fixfast1233:
  %t5957 = icmp eq i64 %a0, %t5953
  %t5958 = select i1 %t5957, i64 257, i64 1
  br label %fixmerge1235
fixslow1234:
  %t5959 = call i64 @rt_num_eq(i64 %a0, i64 %t5953)
  br label %fixmerge1235
fixmerge1235:
  %t5960 = phi i64 [ %t5958, %fixfast1233 ], [ %t5959, %fixslow1234 ]
  %t5961 = icmp ne i64 %t5960, 1
  br i1 %t5961, label %then1236, label %else1237
then1236:
  %t5962 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5962)
  %t5963 = and i64 %t5962, -8
  %t5964 = inttoptr i64 %t5963 to ptr
  %t5965 = load i64, ptr %t5964
  %t5966 = inttoptr i64 %t5965 to ptr
  %t5967 = musttail call fastcc i64 %t5966(i64 %t5962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5967
else1237:
  %t5968 = and i64 %self, -8
  %t5969 = inttoptr i64 %t5968 to ptr
  %t5970 = getelementptr i64, ptr %t5969, i64 2
  %t5971 = load i64, ptr %t5970
  %t5972 = and i64 %self, -8
  %t5973 = inttoptr i64 %t5972 to ptr
  %t5974 = getelementptr i64, ptr %t5973, i64 3
  %t5975 = load i64, ptr %t5974
  %t5976 = call i64 @rt_string_set(i64 %t5971, i64 %a0, i64 %t5975)
  %t5977 = or i64 %a0, 8
  %t5978 = and i64 %t5977, 7
  %t5979 = icmp eq i64 %t5978, 0
  br i1 %t5979, label %fixfast1238, label %fixslow1239
fixfast1238:
  %t5980 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5981 = extractvalue {i64, i1} %t5980, 0
  %t5982 = extractvalue {i64, i1} %t5980, 1
  br i1 %t5982, label %fixslow1239, label %fixmerge1240
fixslow1239:
  %t5983 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1240
fixmerge1240:
  %t5984 = phi i64 [ %t5981, %fixfast1238 ], [ %t5983, %fixslow1239 ]
  %t5985 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 1, i64 %t5984, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5985
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5986 = icmp sge i64 %argc, 2
  br i1 %t5986, label %argok1242, label %arityerr1241
arityerr1241:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1242:
  %t5987 = call ptr @rt_alloc_words(i64 8)
  %t5988 = getelementptr i64, ptr %t5987, i64 0
  store i64 %a0, ptr %t5988
  %t5989 = getelementptr i64, ptr %t5987, i64 1
  store i64 %a1, ptr %t5989
  %t5990 = getelementptr i64, ptr %t5987, i64 2
  store i64 %a2, ptr %t5990
  %t5991 = getelementptr i64, ptr %t5987, i64 3
  store i64 %a3, ptr %t5991
  %t5992 = getelementptr i64, ptr %t5987, i64 4
  store i64 %a4, ptr %t5992
  %t5993 = getelementptr i64, ptr %t5987, i64 5
  store i64 %a5, ptr %t5993
  %t5994 = getelementptr i64, ptr %t5987, i64 6
  store i64 %a6, ptr %t5994
  %t5995 = getelementptr i64, ptr %t5987, i64 7
  store i64 %a7, ptr %t5995
  %t5996 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5987, ptr %overflow)
  %t5997 = call i64 @rt_string_length(i64 %a0)
  %t5998 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5998)
  %t5999 = and i64 %t5998, -8
  %t6000 = inttoptr i64 %t5999 to ptr
  %t6001 = load i64, ptr %t6000
  %t6002 = inttoptr i64 %t6001 to ptr
  %t6003 = call fastcc i64%t6002(i64 %t5998, i64 1, i64 %t5996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6004 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6004)
  %t6005 = and i64 %t6004, -8
  %t6006 = inttoptr i64 %t6005 to ptr
  %t6007 = load i64, ptr %t6006
  %t6008 = inttoptr i64 %t6007 to ptr
  %t6009 = call fastcc i64%t6008(i64 %t6004, i64 2, i64 %t5996, i64 %t5997, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6010 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6011 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6011)
  %t6012 = and i64 %t6011, -8
  %t6013 = inttoptr i64 %t6012 to ptr
  %t6014 = load i64, ptr %t6013
  %t6015 = inttoptr i64 %t6014 to ptr
  %t6016 = call fastcc i64%t6015(i64 %t6011, i64 4, i64 %t6010, i64 %t6003, i64 %t6009, i64 %t5997, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6017 = call ptr @rt_alloc_words(i64 5)
  %t6018 = ptrtoint ptr %t6017 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t6017
  %t6019 = or i64 %t6018, 4
  %t6020 = getelementptr i64, ptr %t6017, i64 1
  store i64 %t6009, ptr %t6020
  %t6021 = getelementptr i64, ptr %t6017, i64 2
  store i64 %a0, ptr %t6021
  %t6022 = getelementptr i64, ptr %t6017, i64 3
  store i64 %a1, ptr %t6022
  %t6023 = getelementptr i64, ptr %t6017, i64 4
  store i64 %t6019, ptr %t6023
  %t6024 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t6019, i64 1, i64 %t6003, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6024
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6025 = call i64 @rt_string_length(i64 %a0)
  %t6026 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6026)
  %t6027 = and i64 %t6026, -8
  %t6028 = inttoptr i64 %t6027 to ptr
  %t6029 = load i64, ptr %t6028
  %t6030 = inttoptr i64 %t6029 to ptr
  %t6031 = call fastcc i64%t6030(i64 %t6026, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6032 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6032)
  %t6033 = and i64 %t6032, -8
  %t6034 = inttoptr i64 %t6033 to ptr
  %t6035 = load i64, ptr %t6034
  %t6036 = inttoptr i64 %t6035 to ptr
  %t6037 = call fastcc i64%t6036(i64 %t6032, i64 2, i64 2, i64 %t6025, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6038 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6039 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6039)
  %t6040 = and i64 %t6039, -8
  %t6041 = inttoptr i64 %t6040 to ptr
  %t6042 = load i64, ptr %t6041
  %t6043 = inttoptr i64 %t6042 to ptr
  %t6044 = call fastcc i64%t6043(i64 %t6039, i64 4, i64 %t6038, i64 %t6031, i64 %t6037, i64 %t6025, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6045 = call ptr @rt_alloc_words(i64 5)
  %t6046 = ptrtoint ptr %t6045 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t6045
  %t6047 = or i64 %t6046, 4
  %t6048 = getelementptr i64, ptr %t6045, i64 1
  store i64 %t6037, ptr %t6048
  %t6049 = getelementptr i64, ptr %t6045, i64 2
  store i64 %a0, ptr %t6049
  %t6050 = getelementptr i64, ptr %t6045, i64 3
  store i64 %a1, ptr %t6050
  %t6051 = getelementptr i64, ptr %t6045, i64 4
  store i64 %t6047, ptr %t6051
  %t6052 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t6047, i64 1, i64 %t6031, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6052
}

define fastcc i64 @"scheme.base:code_1119"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6057 = icmp eq i64 %argc, 1
  br i1 %t6057, label %argok1244, label %arityerr1243
arityerr1243:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1244:
  %t6058 = or i64 %a0, 0
  %t6059 = and i64 %t6058, 7
  %t6060 = icmp eq i64 %t6059, 0
  br i1 %t6060, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t6061 = icmp slt i64 %a0, 0
  %t6062 = select i1 %t6061, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t6063 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1247
fixmerge1247:
  %t6064 = phi i64 [ %t6062, %fixfast1245 ], [ %t6063, %fixslow1246 ]
  %t6065 = icmp ne i64 %t6064, 1
  br i1 %t6065, label %then1248, label %else1249
then1248:
  %t6066 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6066)
  %t6067 = and i64 %t6066, -8
  %t6068 = inttoptr i64 %t6067 to ptr
  %t6069 = load i64, ptr %t6068
  %t6070 = inttoptr i64 %t6069 to ptr
  %t6071 = musttail call fastcc i64 %t6070(i64 %t6066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6071
else1249:
  %t6072 = and i64 %self, -8
  %t6073 = inttoptr i64 %t6072 to ptr
  %t6074 = getelementptr i64, ptr %t6073, i64 1
  %t6075 = load i64, ptr %t6074
  %t6076 = and i64 %self, -8
  %t6077 = inttoptr i64 %t6076 to ptr
  %t6078 = getelementptr i64, ptr %t6077, i64 2
  %t6079 = load i64, ptr %t6078
  %t6080 = or i64 %t6079, %a0
  %t6081 = and i64 %t6080, 7
  %t6082 = icmp eq i64 %t6081, 0
  br i1 %t6082, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t6083 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6079, i64 %a0)
  %t6084 = extractvalue {i64, i1} %t6083, 0
  %t6085 = extractvalue {i64, i1} %t6083, 1
  br i1 %t6085, label %fixslow1251, label %fixmerge1252
fixslow1251:
  %t6086 = call i64 @rt_add(i64 %t6079, i64 %a0)
  br label %fixmerge1252
fixmerge1252:
  %t6087 = phi i64 [ %t6084, %fixfast1250 ], [ %t6086, %fixslow1251 ]
  %t6088 = and i64 %self, -8
  %t6089 = inttoptr i64 %t6088 to ptr
  %t6090 = getelementptr i64, ptr %t6089, i64 3
  %t6091 = load i64, ptr %t6090
  %t6092 = and i64 %self, -8
  %t6093 = inttoptr i64 %t6092 to ptr
  %t6094 = getelementptr i64, ptr %t6093, i64 4
  %t6095 = load i64, ptr %t6094
  %t6096 = or i64 %t6095, %a0
  %t6097 = and i64 %t6096, 7
  %t6098 = icmp eq i64 %t6097, 0
  br i1 %t6098, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t6099 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6095, i64 %a0)
  %t6100 = extractvalue {i64, i1} %t6099, 0
  %t6101 = extractvalue {i64, i1} %t6099, 1
  br i1 %t6101, label %fixslow1254, label %fixmerge1255
fixslow1254:
  %t6102 = call i64 @rt_add(i64 %t6095, i64 %a0)
  br label %fixmerge1255
fixmerge1255:
  %t6103 = phi i64 [ %t6100, %fixfast1253 ], [ %t6102, %fixslow1254 ]
  %t6104 = call i64 @rt_string_ref(i64 %t6091, i64 %t6103)
  %t6105 = call i64 @rt_string_set(i64 %t6075, i64 %t6087, i64 %t6104)
  %t6106 = or i64 %a0, 8
  %t6107 = and i64 %t6106, 7
  %t6108 = icmp eq i64 %t6107, 0
  br i1 %t6108, label %fixfast1256, label %fixslow1257
fixfast1256:
  %t6109 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6110 = extractvalue {i64, i1} %t6109, 0
  %t6111 = extractvalue {i64, i1} %t6109, 1
  br i1 %t6111, label %fixslow1257, label %fixmerge1258
fixslow1257:
  %t6112 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1258
fixmerge1258:
  %t6113 = phi i64 [ %t6110, %fixfast1256 ], [ %t6112, %fixslow1257 ]
  %t6114 = musttail call fastcc i64 @"scheme.base:code_1119"(i64 %self, i64 1, i64 %t6113, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6114
}

define fastcc i64 @"scheme.base:code_1121"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6115 = icmp eq i64 %argc, 1
  br i1 %t6115, label %argok1260, label %arityerr1259
arityerr1259:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1260:
  %t6116 = and i64 %self, -8
  %t6117 = inttoptr i64 %t6116 to ptr
  %t6118 = getelementptr i64, ptr %t6117, i64 1
  %t6119 = load i64, ptr %t6118
  %t6120 = and i64 %self, -8
  %t6121 = inttoptr i64 %t6120 to ptr
  %t6122 = getelementptr i64, ptr %t6121, i64 2
  %t6123 = load i64, ptr %t6122
  %t6124 = or i64 %t6119, %t6123
  %t6125 = and i64 %t6124, 7
  %t6126 = icmp eq i64 %t6125, 0
  br i1 %t6126, label %fixfast1261, label %fixslow1262
fixfast1261:
  %t6127 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6119, i64 %t6123)
  %t6128 = extractvalue {i64, i1} %t6127, 0
  %t6129 = extractvalue {i64, i1} %t6127, 1
  br i1 %t6129, label %fixslow1262, label %fixmerge1263
fixslow1262:
  %t6130 = call i64 @rt_sub(i64 %t6119, i64 %t6123)
  br label %fixmerge1263
fixmerge1263:
  %t6131 = phi i64 [ %t6128, %fixfast1261 ], [ %t6130, %fixslow1262 ]
  %t6132 = or i64 %a0, %t6131
  %t6133 = and i64 %t6132, 7
  %t6134 = icmp eq i64 %t6133, 0
  br i1 %t6134, label %fixfast1264, label %fixslow1265
fixfast1264:
  %t6135 = icmp eq i64 %a0, %t6131
  %t6136 = select i1 %t6135, i64 257, i64 1
  br label %fixmerge1266
fixslow1265:
  %t6137 = call i64 @rt_num_eq(i64 %a0, i64 %t6131)
  br label %fixmerge1266
fixmerge1266:
  %t6138 = phi i64 [ %t6136, %fixfast1264 ], [ %t6137, %fixslow1265 ]
  %t6139 = icmp ne i64 %t6138, 1
  br i1 %t6139, label %then1267, label %else1268
then1267:
  %t6140 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6140)
  %t6141 = and i64 %t6140, -8
  %t6142 = inttoptr i64 %t6141 to ptr
  %t6143 = load i64, ptr %t6142
  %t6144 = inttoptr i64 %t6143 to ptr
  %t6145 = musttail call fastcc i64 %t6144(i64 %t6140, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6145
else1268:
  %t6146 = and i64 %self, -8
  %t6147 = inttoptr i64 %t6146 to ptr
  %t6148 = getelementptr i64, ptr %t6147, i64 3
  %t6149 = load i64, ptr %t6148
  %t6150 = and i64 %self, -8
  %t6151 = inttoptr i64 %t6150 to ptr
  %t6152 = getelementptr i64, ptr %t6151, i64 4
  %t6153 = load i64, ptr %t6152
  %t6154 = or i64 %t6153, %a0
  %t6155 = and i64 %t6154, 7
  %t6156 = icmp eq i64 %t6155, 0
  br i1 %t6156, label %fixfast1269, label %fixslow1270
fixfast1269:
  %t6157 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6153, i64 %a0)
  %t6158 = extractvalue {i64, i1} %t6157, 0
  %t6159 = extractvalue {i64, i1} %t6157, 1
  br i1 %t6159, label %fixslow1270, label %fixmerge1271
fixslow1270:
  %t6160 = call i64 @rt_add(i64 %t6153, i64 %a0)
  br label %fixmerge1271
fixmerge1271:
  %t6161 = phi i64 [ %t6158, %fixfast1269 ], [ %t6160, %fixslow1270 ]
  %t6162 = and i64 %self, -8
  %t6163 = inttoptr i64 %t6162 to ptr
  %t6164 = getelementptr i64, ptr %t6163, i64 5
  %t6165 = load i64, ptr %t6164
  %t6166 = and i64 %self, -8
  %t6167 = inttoptr i64 %t6166 to ptr
  %t6168 = getelementptr i64, ptr %t6167, i64 2
  %t6169 = load i64, ptr %t6168
  %t6170 = or i64 %t6169, %a0
  %t6171 = and i64 %t6170, 7
  %t6172 = icmp eq i64 %t6171, 0
  br i1 %t6172, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t6173 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6169, i64 %a0)
  %t6174 = extractvalue {i64, i1} %t6173, 0
  %t6175 = extractvalue {i64, i1} %t6173, 1
  br i1 %t6175, label %fixslow1273, label %fixmerge1274
fixslow1273:
  %t6176 = call i64 @rt_add(i64 %t6169, i64 %a0)
  br label %fixmerge1274
fixmerge1274:
  %t6177 = phi i64 [ %t6174, %fixfast1272 ], [ %t6176, %fixslow1273 ]
  %t6178 = call i64 @rt_string_ref(i64 %t6165, i64 %t6177)
  %t6179 = call i64 @rt_string_set(i64 %t6149, i64 %t6161, i64 %t6178)
  %t6180 = or i64 %a0, 8
  %t6181 = and i64 %t6180, 7
  %t6182 = icmp eq i64 %t6181, 0
  br i1 %t6182, label %fixfast1275, label %fixslow1276
fixfast1275:
  %t6183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6184 = extractvalue {i64, i1} %t6183, 0
  %t6185 = extractvalue {i64, i1} %t6183, 1
  br i1 %t6185, label %fixslow1276, label %fixmerge1277
fixslow1276:
  %t6186 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1277
fixmerge1277:
  %t6187 = phi i64 [ %t6184, %fixfast1275 ], [ %t6186, %fixslow1276 ]
  %t6188 = musttail call fastcc i64 @"scheme.base:code_1121"(i64 %self, i64 1, i64 %t6187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6188
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6189 = icmp sge i64 %argc, 3
  br i1 %t6189, label %argok1279, label %arityerr1278
arityerr1278:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1279:
  %t6190 = call ptr @rt_alloc_words(i64 8)
  %t6191 = getelementptr i64, ptr %t6190, i64 0
  store i64 %a0, ptr %t6191
  %t6192 = getelementptr i64, ptr %t6190, i64 1
  store i64 %a1, ptr %t6192
  %t6193 = getelementptr i64, ptr %t6190, i64 2
  store i64 %a2, ptr %t6193
  %t6194 = getelementptr i64, ptr %t6190, i64 3
  store i64 %a3, ptr %t6194
  %t6195 = getelementptr i64, ptr %t6190, i64 4
  store i64 %a4, ptr %t6195
  %t6196 = getelementptr i64, ptr %t6190, i64 5
  store i64 %a5, ptr %t6196
  %t6197 = getelementptr i64, ptr %t6190, i64 6
  store i64 %a6, ptr %t6197
  %t6198 = getelementptr i64, ptr %t6190, i64 7
  store i64 %a7, ptr %t6198
  %t6199 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6190, ptr %overflow)
  %t6200 = call i64 @rt_string_length(i64 %a2)
  %t6201 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6201)
  %t6202 = and i64 %t6201, -8
  %t6203 = inttoptr i64 %t6202 to ptr
  %t6204 = load i64, ptr %t6203
  %t6205 = inttoptr i64 %t6204 to ptr
  %t6206 = call fastcc i64%t6205(i64 %t6201, i64 1, i64 %t6199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6207 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6207)
  %t6208 = and i64 %t6207, -8
  %t6209 = inttoptr i64 %t6208 to ptr
  %t6210 = load i64, ptr %t6209
  %t6211 = inttoptr i64 %t6210 to ptr
  %t6212 = call fastcc i64%t6211(i64 %t6207, i64 2, i64 %t6199, i64 %t6200, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6213 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6214 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6214)
  %t6215 = and i64 %t6214, -8
  %t6216 = inttoptr i64 %t6215 to ptr
  %t6217 = load i64, ptr %t6216
  %t6218 = inttoptr i64 %t6217 to ptr
  %t6219 = call fastcc i64%t6218(i64 %t6214, i64 4, i64 %t6213, i64 %t6206, i64 %t6212, i64 %t6200, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6220 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6221 = or i64 %t6212, %t6206
  %t6222 = and i64 %t6221, 7
  %t6223 = icmp eq i64 %t6222, 0
  br i1 %t6223, label %fixfast1280, label %fixslow1281
fixfast1280:
  %t6224 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6212, i64 %t6206)
  %t6225 = extractvalue {i64, i1} %t6224, 0
  %t6226 = extractvalue {i64, i1} %t6224, 1
  br i1 %t6226, label %fixslow1281, label %fixmerge1282
fixslow1281:
  %t6227 = call i64 @rt_sub(i64 %t6212, i64 %t6206)
  br label %fixmerge1282
fixmerge1282:
  %t6228 = phi i64 [ %t6225, %fixfast1280 ], [ %t6227, %fixslow1281 ]
  %t6229 = or i64 %a1, %t6228
  %t6230 = and i64 %t6229, 7
  %t6231 = icmp eq i64 %t6230, 0
  br i1 %t6231, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t6232 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6228)
  %t6233 = extractvalue {i64, i1} %t6232, 0
  %t6234 = extractvalue {i64, i1} %t6232, 1
  br i1 %t6234, label %fixslow1284, label %fixmerge1285
fixslow1284:
  %t6235 = call i64 @rt_add(i64 %a1, i64 %t6228)
  br label %fixmerge1285
fixmerge1285:
  %t6236 = phi i64 [ %t6233, %fixfast1283 ], [ %t6235, %fixslow1284 ]
  %t6237 = call i64 @rt_string_length(i64 %a0)
  %t6238 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6238)
  %t6239 = and i64 %t6238, -8
  %t6240 = inttoptr i64 %t6239 to ptr
  %t6241 = load i64, ptr %t6240
  %t6242 = inttoptr i64 %t6241 to ptr
  %t6243 = call fastcc i64%t6242(i64 %t6238, i64 4, i64 %t6220, i64 %a1, i64 %t6236, i64 %t6237, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6244 = or i64 %t6206, %a1
  %t6245 = and i64 %t6244, 7
  %t6246 = icmp eq i64 %t6245, 0
  br i1 %t6246, label %fixfast1286, label %fixslow1287
fixfast1286:
  %t6247 = icmp slt i64 %t6206, %a1
  %t6248 = select i1 %t6247, i64 257, i64 1
  br label %fixmerge1288
fixslow1287:
  %t6249 = call i64 @rt_lt(i64 %t6206, i64 %a1)
  br label %fixmerge1288
fixmerge1288:
  %t6250 = phi i64 [ %t6248, %fixfast1286 ], [ %t6249, %fixslow1287 ]
  %t6251 = icmp ne i64 %t6250, 1
  br i1 %t6251, label %then1289, label %else1290
then1289:
  %t6252 = call ptr @rt_alloc_words(i64 6)
  %t6253 = ptrtoint ptr %t6252 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1119" to i64), ptr %t6252
  %t6254 = or i64 %t6253, 4
  %t6255 = getelementptr i64, ptr %t6252, i64 1
  store i64 %a0, ptr %t6255
  %t6256 = getelementptr i64, ptr %t6252, i64 2
  store i64 %a1, ptr %t6256
  %t6257 = getelementptr i64, ptr %t6252, i64 3
  store i64 %a2, ptr %t6257
  %t6258 = getelementptr i64, ptr %t6252, i64 4
  store i64 %t6206, ptr %t6258
  %t6259 = getelementptr i64, ptr %t6252, i64 5
  store i64 %t6254, ptr %t6259
  %t6260 = or i64 %t6212, %t6206
  %t6261 = and i64 %t6260, 7
  %t6262 = icmp eq i64 %t6261, 0
  br i1 %t6262, label %fixfast1291, label %fixslow1292
fixfast1291:
  %t6263 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6212, i64 %t6206)
  %t6264 = extractvalue {i64, i1} %t6263, 0
  %t6265 = extractvalue {i64, i1} %t6263, 1
  br i1 %t6265, label %fixslow1292, label %fixmerge1293
fixslow1292:
  %t6266 = call i64 @rt_sub(i64 %t6212, i64 %t6206)
  br label %fixmerge1293
fixmerge1293:
  %t6267 = phi i64 [ %t6264, %fixfast1291 ], [ %t6266, %fixslow1292 ]
  %t6268 = or i64 %t6267, 8
  %t6269 = and i64 %t6268, 7
  %t6270 = icmp eq i64 %t6269, 0
  br i1 %t6270, label %fixfast1294, label %fixslow1295
fixfast1294:
  %t6271 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6267, i64 8)
  %t6272 = extractvalue {i64, i1} %t6271, 0
  %t6273 = extractvalue {i64, i1} %t6271, 1
  br i1 %t6273, label %fixslow1295, label %fixmerge1296
fixslow1295:
  %t6274 = call i64 @rt_sub(i64 %t6267, i64 8)
  br label %fixmerge1296
fixmerge1296:
  %t6275 = phi i64 [ %t6272, %fixfast1294 ], [ %t6274, %fixslow1295 ]
  %t6276 = musttail call fastcc i64 @"scheme.base:code_1119"(i64 %t6254, i64 1, i64 %t6275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6276
else1290:
  %t6277 = call ptr @rt_alloc_words(i64 7)
  %t6278 = ptrtoint ptr %t6277 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1121" to i64), ptr %t6277
  %t6279 = or i64 %t6278, 4
  %t6280 = getelementptr i64, ptr %t6277, i64 1
  store i64 %t6212, ptr %t6280
  %t6281 = getelementptr i64, ptr %t6277, i64 2
  store i64 %t6206, ptr %t6281
  %t6282 = getelementptr i64, ptr %t6277, i64 3
  store i64 %a0, ptr %t6282
  %t6283 = getelementptr i64, ptr %t6277, i64 4
  store i64 %a1, ptr %t6283
  %t6284 = getelementptr i64, ptr %t6277, i64 5
  store i64 %a2, ptr %t6284
  %t6285 = getelementptr i64, ptr %t6277, i64 6
  store i64 %t6279, ptr %t6285
  %t6286 = musttail call fastcc i64 @"scheme.base:code_1121"(i64 %t6279, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6286
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6287 = call i64 @rt_string_length(i64 %a2)
  %t6288 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6288)
  %t6289 = and i64 %t6288, -8
  %t6290 = inttoptr i64 %t6289 to ptr
  %t6291 = load i64, ptr %t6290
  %t6292 = inttoptr i64 %t6291 to ptr
  %t6293 = call fastcc i64%t6292(i64 %t6288, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6294 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6294)
  %t6295 = and i64 %t6294, -8
  %t6296 = inttoptr i64 %t6295 to ptr
  %t6297 = load i64, ptr %t6296
  %t6298 = inttoptr i64 %t6297 to ptr
  %t6299 = call fastcc i64%t6298(i64 %t6294, i64 2, i64 2, i64 %t6287, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6300 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6301 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6301)
  %t6302 = and i64 %t6301, -8
  %t6303 = inttoptr i64 %t6302 to ptr
  %t6304 = load i64, ptr %t6303
  %t6305 = inttoptr i64 %t6304 to ptr
  %t6306 = call fastcc i64%t6305(i64 %t6301, i64 4, i64 %t6300, i64 %t6293, i64 %t6299, i64 %t6287, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6307 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6308 = or i64 %t6299, %t6293
  %t6309 = and i64 %t6308, 7
  %t6310 = icmp eq i64 %t6309, 0
  br i1 %t6310, label %fixfast1297, label %fixslow1298
fixfast1297:
  %t6311 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6299, i64 %t6293)
  %t6312 = extractvalue {i64, i1} %t6311, 0
  %t6313 = extractvalue {i64, i1} %t6311, 1
  br i1 %t6313, label %fixslow1298, label %fixmerge1299
fixslow1298:
  %t6314 = call i64 @rt_sub(i64 %t6299, i64 %t6293)
  br label %fixmerge1299
fixmerge1299:
  %t6315 = phi i64 [ %t6312, %fixfast1297 ], [ %t6314, %fixslow1298 ]
  %t6316 = or i64 %a1, %t6315
  %t6317 = and i64 %t6316, 7
  %t6318 = icmp eq i64 %t6317, 0
  br i1 %t6318, label %fixfast1300, label %fixslow1301
fixfast1300:
  %t6319 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6315)
  %t6320 = extractvalue {i64, i1} %t6319, 0
  %t6321 = extractvalue {i64, i1} %t6319, 1
  br i1 %t6321, label %fixslow1301, label %fixmerge1302
fixslow1301:
  %t6322 = call i64 @rt_add(i64 %a1, i64 %t6315)
  br label %fixmerge1302
fixmerge1302:
  %t6323 = phi i64 [ %t6320, %fixfast1300 ], [ %t6322, %fixslow1301 ]
  %t6324 = call i64 @rt_string_length(i64 %a0)
  %t6325 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6325)
  %t6326 = and i64 %t6325, -8
  %t6327 = inttoptr i64 %t6326 to ptr
  %t6328 = load i64, ptr %t6327
  %t6329 = inttoptr i64 %t6328 to ptr
  %t6330 = call fastcc i64%t6329(i64 %t6325, i64 4, i64 %t6307, i64 %a1, i64 %t6323, i64 %t6324, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6331 = or i64 %t6293, %a1
  %t6332 = and i64 %t6331, 7
  %t6333 = icmp eq i64 %t6332, 0
  br i1 %t6333, label %fixfast1303, label %fixslow1304
fixfast1303:
  %t6334 = icmp slt i64 %t6293, %a1
  %t6335 = select i1 %t6334, i64 257, i64 1
  br label %fixmerge1305
fixslow1304:
  %t6336 = call i64 @rt_lt(i64 %t6293, i64 %a1)
  br label %fixmerge1305
fixmerge1305:
  %t6337 = phi i64 [ %t6335, %fixfast1303 ], [ %t6336, %fixslow1304 ]
  %t6338 = icmp ne i64 %t6337, 1
  br i1 %t6338, label %then1306, label %else1307
then1306:
  %t6339 = call ptr @rt_alloc_words(i64 6)
  %t6340 = ptrtoint ptr %t6339 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1119" to i64), ptr %t6339
  %t6341 = or i64 %t6340, 4
  %t6342 = getelementptr i64, ptr %t6339, i64 1
  store i64 %a0, ptr %t6342
  %t6343 = getelementptr i64, ptr %t6339, i64 2
  store i64 %a1, ptr %t6343
  %t6344 = getelementptr i64, ptr %t6339, i64 3
  store i64 %a2, ptr %t6344
  %t6345 = getelementptr i64, ptr %t6339, i64 4
  store i64 %t6293, ptr %t6345
  %t6346 = getelementptr i64, ptr %t6339, i64 5
  store i64 %t6341, ptr %t6346
  %t6347 = or i64 %t6299, %t6293
  %t6348 = and i64 %t6347, 7
  %t6349 = icmp eq i64 %t6348, 0
  br i1 %t6349, label %fixfast1308, label %fixslow1309
fixfast1308:
  %t6350 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6299, i64 %t6293)
  %t6351 = extractvalue {i64, i1} %t6350, 0
  %t6352 = extractvalue {i64, i1} %t6350, 1
  br i1 %t6352, label %fixslow1309, label %fixmerge1310
fixslow1309:
  %t6353 = call i64 @rt_sub(i64 %t6299, i64 %t6293)
  br label %fixmerge1310
fixmerge1310:
  %t6354 = phi i64 [ %t6351, %fixfast1308 ], [ %t6353, %fixslow1309 ]
  %t6355 = or i64 %t6354, 8
  %t6356 = and i64 %t6355, 7
  %t6357 = icmp eq i64 %t6356, 0
  br i1 %t6357, label %fixfast1311, label %fixslow1312
fixfast1311:
  %t6358 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6354, i64 8)
  %t6359 = extractvalue {i64, i1} %t6358, 0
  %t6360 = extractvalue {i64, i1} %t6358, 1
  br i1 %t6360, label %fixslow1312, label %fixmerge1313
fixslow1312:
  %t6361 = call i64 @rt_sub(i64 %t6354, i64 8)
  br label %fixmerge1313
fixmerge1313:
  %t6362 = phi i64 [ %t6359, %fixfast1311 ], [ %t6361, %fixslow1312 ]
  %t6363 = musttail call fastcc i64 @"scheme.base:code_1119"(i64 %t6341, i64 1, i64 %t6362, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6363
else1307:
  %t6364 = call ptr @rt_alloc_words(i64 7)
  %t6365 = ptrtoint ptr %t6364 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1121" to i64), ptr %t6364
  %t6366 = or i64 %t6365, 4
  %t6367 = getelementptr i64, ptr %t6364, i64 1
  store i64 %t6299, ptr %t6367
  %t6368 = getelementptr i64, ptr %t6364, i64 2
  store i64 %t6293, ptr %t6368
  %t6369 = getelementptr i64, ptr %t6364, i64 3
  store i64 %a0, ptr %t6369
  %t6370 = getelementptr i64, ptr %t6364, i64 4
  store i64 %a1, ptr %t6370
  %t6371 = getelementptr i64, ptr %t6364, i64 5
  store i64 %a2, ptr %t6371
  %t6372 = getelementptr i64, ptr %t6364, i64 6
  store i64 %t6366, ptr %t6372
  %t6373 = musttail call fastcc i64 @"scheme.base:code_1121"(i64 %t6366, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6373
}

define fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6378 = icmp eq i64 %argc, 1
  br i1 %t6378, label %argok1315, label %arityerr1314
arityerr1314:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1315:
  %t6379 = and i64 %self, -8
  %t6380 = inttoptr i64 %t6379 to ptr
  %t6381 = getelementptr i64, ptr %t6380, i64 1
  %t6382 = load i64, ptr %t6381
  %t6383 = or i64 %a0, %t6382
  %t6384 = and i64 %t6383, 7
  %t6385 = icmp eq i64 %t6384, 0
  br i1 %t6385, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t6386 = icmp eq i64 %a0, %t6382
  %t6387 = select i1 %t6386, i64 257, i64 1
  br label %fixmerge1318
fixslow1317:
  %t6388 = call i64 @rt_num_eq(i64 %a0, i64 %t6382)
  br label %fixmerge1318
fixmerge1318:
  %t6389 = phi i64 [ %t6387, %fixfast1316 ], [ %t6388, %fixslow1317 ]
  %t6390 = icmp ne i64 %t6389, 1
  br i1 %t6390, label %then1319, label %else1320
then1319:
  %t6391 = and i64 %self, -8
  %t6392 = inttoptr i64 %t6391 to ptr
  %t6393 = getelementptr i64, ptr %t6392, i64 2
  %t6394 = load i64, ptr %t6393
  ret i64 %t6394
else1320:
  %t6395 = and i64 %self, -8
  %t6396 = inttoptr i64 %t6395 to ptr
  %t6397 = getelementptr i64, ptr %t6396, i64 2
  %t6398 = load i64, ptr %t6397
  %t6399 = and i64 %self, -8
  %t6400 = inttoptr i64 %t6399 to ptr
  %t6401 = getelementptr i64, ptr %t6400, i64 3
  %t6402 = load i64, ptr %t6401
  %t6403 = or i64 %a0, %t6402
  %t6404 = and i64 %t6403, 7
  %t6405 = icmp eq i64 %t6404, 0
  br i1 %t6405, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t6406 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6402)
  %t6407 = extractvalue {i64, i1} %t6406, 0
  %t6408 = extractvalue {i64, i1} %t6406, 1
  br i1 %t6408, label %fixslow1322, label %fixmerge1323
fixslow1322:
  %t6409 = call i64 @rt_sub(i64 %a0, i64 %t6402)
  br label %fixmerge1323
fixmerge1323:
  %t6410 = phi i64 [ %t6407, %fixfast1321 ], [ %t6409, %fixslow1322 ]
  %t6411 = and i64 %self, -8
  %t6412 = inttoptr i64 %t6411 to ptr
  %t6413 = getelementptr i64, ptr %t6412, i64 4
  %t6414 = load i64, ptr %t6413
  %t6415 = call i64 @rt_bytevector_u8_ref(i64 %t6414, i64 %a0)
  %t6416 = call i64 @rt_bytevector_u8_set(i64 %t6398, i64 %t6410, i64 %t6415)
  %t6417 = or i64 %a0, 8
  %t6418 = and i64 %t6417, 7
  %t6419 = icmp eq i64 %t6418, 0
  br i1 %t6419, label %fixfast1324, label %fixslow1325
fixfast1324:
  %t6420 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6421 = extractvalue {i64, i1} %t6420, 0
  %t6422 = extractvalue {i64, i1} %t6420, 1
  br i1 %t6422, label %fixslow1325, label %fixmerge1326
fixslow1325:
  %t6423 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1326
fixmerge1326:
  %t6424 = phi i64 [ %t6421, %fixfast1324 ], [ %t6423, %fixslow1325 ]
  %t6425 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 1, i64 %t6424, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6425
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6426 = icmp sge i64 %argc, 1
  br i1 %t6426, label %argok1328, label %arityerr1327
arityerr1327:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1328:
  %t6427 = call ptr @rt_alloc_words(i64 8)
  %t6428 = getelementptr i64, ptr %t6427, i64 0
  store i64 %a0, ptr %t6428
  %t6429 = getelementptr i64, ptr %t6427, i64 1
  store i64 %a1, ptr %t6429
  %t6430 = getelementptr i64, ptr %t6427, i64 2
  store i64 %a2, ptr %t6430
  %t6431 = getelementptr i64, ptr %t6427, i64 3
  store i64 %a3, ptr %t6431
  %t6432 = getelementptr i64, ptr %t6427, i64 4
  store i64 %a4, ptr %t6432
  %t6433 = getelementptr i64, ptr %t6427, i64 5
  store i64 %a5, ptr %t6433
  %t6434 = getelementptr i64, ptr %t6427, i64 6
  store i64 %a6, ptr %t6434
  %t6435 = getelementptr i64, ptr %t6427, i64 7
  store i64 %a7, ptr %t6435
  %t6436 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6427, ptr %overflow)
  %t6437 = call i64 @rt_bytevector_length(i64 %a0)
  %t6438 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6438)
  %t6439 = and i64 %t6438, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = load i64, ptr %t6440
  %t6442 = inttoptr i64 %t6441 to ptr
  %t6443 = call fastcc i64%t6442(i64 %t6438, i64 1, i64 %t6436, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6444 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6444)
  %t6445 = and i64 %t6444, -8
  %t6446 = inttoptr i64 %t6445 to ptr
  %t6447 = load i64, ptr %t6446
  %t6448 = inttoptr i64 %t6447 to ptr
  %t6449 = call fastcc i64%t6448(i64 %t6444, i64 2, i64 %t6436, i64 %t6437, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6450 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6451 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6451)
  %t6452 = and i64 %t6451, -8
  %t6453 = inttoptr i64 %t6452 to ptr
  %t6454 = load i64, ptr %t6453
  %t6455 = inttoptr i64 %t6454 to ptr
  %t6456 = call fastcc i64%t6455(i64 %t6451, i64 4, i64 %t6450, i64 %t6443, i64 %t6449, i64 %t6437, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6457 = or i64 %t6449, %t6443
  %t6458 = and i64 %t6457, 7
  %t6459 = icmp eq i64 %t6458, 0
  br i1 %t6459, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t6460 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6449, i64 %t6443)
  %t6461 = extractvalue {i64, i1} %t6460, 0
  %t6462 = extractvalue {i64, i1} %t6460, 1
  br i1 %t6462, label %fixslow1330, label %fixmerge1331
fixslow1330:
  %t6463 = call i64 @rt_sub(i64 %t6449, i64 %t6443)
  br label %fixmerge1331
fixmerge1331:
  %t6464 = phi i64 [ %t6461, %fixfast1329 ], [ %t6463, %fixslow1330 ]
  %t6465 = call i64 @rt_make_bytevector(i64 %t6464, i64 0)
  %t6466 = call ptr @rt_alloc_words(i64 6)
  %t6467 = ptrtoint ptr %t6466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6466
  %t6468 = or i64 %t6467, 4
  %t6469 = getelementptr i64, ptr %t6466, i64 1
  store i64 %t6449, ptr %t6469
  %t6470 = getelementptr i64, ptr %t6466, i64 2
  store i64 %t6465, ptr %t6470
  %t6471 = getelementptr i64, ptr %t6466, i64 3
  store i64 %t6443, ptr %t6471
  %t6472 = getelementptr i64, ptr %t6466, i64 4
  store i64 %a0, ptr %t6472
  %t6473 = getelementptr i64, ptr %t6466, i64 5
  store i64 %t6468, ptr %t6473
  %t6474 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6468, i64 1, i64 %t6443, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6474
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6475 = call i64 @rt_bytevector_length(i64 %a0)
  %t6476 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6476)
  %t6477 = and i64 %t6476, -8
  %t6478 = inttoptr i64 %t6477 to ptr
  %t6479 = load i64, ptr %t6478
  %t6480 = inttoptr i64 %t6479 to ptr
  %t6481 = call fastcc i64%t6480(i64 %t6476, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6482 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6482)
  %t6483 = and i64 %t6482, -8
  %t6484 = inttoptr i64 %t6483 to ptr
  %t6485 = load i64, ptr %t6484
  %t6486 = inttoptr i64 %t6485 to ptr
  %t6487 = call fastcc i64%t6486(i64 %t6482, i64 2, i64 2, i64 %t6475, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6488 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6489 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6489)
  %t6490 = and i64 %t6489, -8
  %t6491 = inttoptr i64 %t6490 to ptr
  %t6492 = load i64, ptr %t6491
  %t6493 = inttoptr i64 %t6492 to ptr
  %t6494 = call fastcc i64%t6493(i64 %t6489, i64 4, i64 %t6488, i64 %t6481, i64 %t6487, i64 %t6475, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6495 = or i64 %t6487, %t6481
  %t6496 = and i64 %t6495, 7
  %t6497 = icmp eq i64 %t6496, 0
  br i1 %t6497, label %fixfast1332, label %fixslow1333
fixfast1332:
  %t6498 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6487, i64 %t6481)
  %t6499 = extractvalue {i64, i1} %t6498, 0
  %t6500 = extractvalue {i64, i1} %t6498, 1
  br i1 %t6500, label %fixslow1333, label %fixmerge1334
fixslow1333:
  %t6501 = call i64 @rt_sub(i64 %t6487, i64 %t6481)
  br label %fixmerge1334
fixmerge1334:
  %t6502 = phi i64 [ %t6499, %fixfast1332 ], [ %t6501, %fixslow1333 ]
  %t6503 = call i64 @rt_make_bytevector(i64 %t6502, i64 0)
  %t6504 = call ptr @rt_alloc_words(i64 6)
  %t6505 = ptrtoint ptr %t6504 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6504
  %t6506 = or i64 %t6505, 4
  %t6507 = getelementptr i64, ptr %t6504, i64 1
  store i64 %t6487, ptr %t6507
  %t6508 = getelementptr i64, ptr %t6504, i64 2
  store i64 %t6503, ptr %t6508
  %t6509 = getelementptr i64, ptr %t6504, i64 3
  store i64 %t6481, ptr %t6509
  %t6510 = getelementptr i64, ptr %t6504, i64 4
  store i64 %a0, ptr %t6510
  %t6511 = getelementptr i64, ptr %t6504, i64 5
  store i64 %t6506, ptr %t6511
  %t6512 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6506, i64 1, i64 %t6481, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6512
}

define fastcc i64 @"scheme.base:code_1154"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6517 = icmp eq i64 %argc, 1
  br i1 %t6517, label %argok1336, label %arityerr1335
arityerr1335:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1336:
  %t6518 = or i64 %a0, 0
  %t6519 = and i64 %t6518, 7
  %t6520 = icmp eq i64 %t6519, 0
  br i1 %t6520, label %fixfast1337, label %fixslow1338
fixfast1337:
  %t6521 = icmp slt i64 %a0, 0
  %t6522 = select i1 %t6521, i64 257, i64 1
  br label %fixmerge1339
fixslow1338:
  %t6523 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1339
fixmerge1339:
  %t6524 = phi i64 [ %t6522, %fixfast1337 ], [ %t6523, %fixslow1338 ]
  %t6525 = icmp ne i64 %t6524, 1
  br i1 %t6525, label %then1340, label %else1341
then1340:
  %t6526 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6526)
  %t6527 = and i64 %t6526, -8
  %t6528 = inttoptr i64 %t6527 to ptr
  %t6529 = load i64, ptr %t6528
  %t6530 = inttoptr i64 %t6529 to ptr
  %t6531 = musttail call fastcc i64 %t6530(i64 %t6526, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6531
else1341:
  %t6532 = and i64 %self, -8
  %t6533 = inttoptr i64 %t6532 to ptr
  %t6534 = getelementptr i64, ptr %t6533, i64 1
  %t6535 = load i64, ptr %t6534
  %t6536 = and i64 %self, -8
  %t6537 = inttoptr i64 %t6536 to ptr
  %t6538 = getelementptr i64, ptr %t6537, i64 2
  %t6539 = load i64, ptr %t6538
  %t6540 = or i64 %t6539, %a0
  %t6541 = and i64 %t6540, 7
  %t6542 = icmp eq i64 %t6541, 0
  br i1 %t6542, label %fixfast1342, label %fixslow1343
fixfast1342:
  %t6543 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6539, i64 %a0)
  %t6544 = extractvalue {i64, i1} %t6543, 0
  %t6545 = extractvalue {i64, i1} %t6543, 1
  br i1 %t6545, label %fixslow1343, label %fixmerge1344
fixslow1343:
  %t6546 = call i64 @rt_add(i64 %t6539, i64 %a0)
  br label %fixmerge1344
fixmerge1344:
  %t6547 = phi i64 [ %t6544, %fixfast1342 ], [ %t6546, %fixslow1343 ]
  %t6548 = and i64 %self, -8
  %t6549 = inttoptr i64 %t6548 to ptr
  %t6550 = getelementptr i64, ptr %t6549, i64 3
  %t6551 = load i64, ptr %t6550
  %t6552 = and i64 %self, -8
  %t6553 = inttoptr i64 %t6552 to ptr
  %t6554 = getelementptr i64, ptr %t6553, i64 4
  %t6555 = load i64, ptr %t6554
  %t6556 = or i64 %t6555, %a0
  %t6557 = and i64 %t6556, 7
  %t6558 = icmp eq i64 %t6557, 0
  br i1 %t6558, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t6559 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6555, i64 %a0)
  %t6560 = extractvalue {i64, i1} %t6559, 0
  %t6561 = extractvalue {i64, i1} %t6559, 1
  br i1 %t6561, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t6562 = call i64 @rt_add(i64 %t6555, i64 %a0)
  br label %fixmerge1347
fixmerge1347:
  %t6563 = phi i64 [ %t6560, %fixfast1345 ], [ %t6562, %fixslow1346 ]
  %t6564 = call i64 @rt_bytevector_u8_ref(i64 %t6551, i64 %t6563)
  %t6565 = call i64 @rt_bytevector_u8_set(i64 %t6535, i64 %t6547, i64 %t6564)
  %t6566 = or i64 %a0, 8
  %t6567 = and i64 %t6566, 7
  %t6568 = icmp eq i64 %t6567, 0
  br i1 %t6568, label %fixfast1348, label %fixslow1349
fixfast1348:
  %t6569 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6570 = extractvalue {i64, i1} %t6569, 0
  %t6571 = extractvalue {i64, i1} %t6569, 1
  br i1 %t6571, label %fixslow1349, label %fixmerge1350
fixslow1349:
  %t6572 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1350
fixmerge1350:
  %t6573 = phi i64 [ %t6570, %fixfast1348 ], [ %t6572, %fixslow1349 ]
  %t6574 = musttail call fastcc i64 @"scheme.base:code_1154"(i64 %self, i64 1, i64 %t6573, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6574
}

define fastcc i64 @"scheme.base:code_1156"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6575 = icmp eq i64 %argc, 1
  br i1 %t6575, label %argok1352, label %arityerr1351
arityerr1351:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1352:
  %t6576 = and i64 %self, -8
  %t6577 = inttoptr i64 %t6576 to ptr
  %t6578 = getelementptr i64, ptr %t6577, i64 1
  %t6579 = load i64, ptr %t6578
  %t6580 = and i64 %self, -8
  %t6581 = inttoptr i64 %t6580 to ptr
  %t6582 = getelementptr i64, ptr %t6581, i64 2
  %t6583 = load i64, ptr %t6582
  %t6584 = or i64 %t6579, %t6583
  %t6585 = and i64 %t6584, 7
  %t6586 = icmp eq i64 %t6585, 0
  br i1 %t6586, label %fixfast1353, label %fixslow1354
fixfast1353:
  %t6587 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6579, i64 %t6583)
  %t6588 = extractvalue {i64, i1} %t6587, 0
  %t6589 = extractvalue {i64, i1} %t6587, 1
  br i1 %t6589, label %fixslow1354, label %fixmerge1355
fixslow1354:
  %t6590 = call i64 @rt_sub(i64 %t6579, i64 %t6583)
  br label %fixmerge1355
fixmerge1355:
  %t6591 = phi i64 [ %t6588, %fixfast1353 ], [ %t6590, %fixslow1354 ]
  %t6592 = or i64 %a0, %t6591
  %t6593 = and i64 %t6592, 7
  %t6594 = icmp eq i64 %t6593, 0
  br i1 %t6594, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t6595 = icmp eq i64 %a0, %t6591
  %t6596 = select i1 %t6595, i64 257, i64 1
  br label %fixmerge1358
fixslow1357:
  %t6597 = call i64 @rt_num_eq(i64 %a0, i64 %t6591)
  br label %fixmerge1358
fixmerge1358:
  %t6598 = phi i64 [ %t6596, %fixfast1356 ], [ %t6597, %fixslow1357 ]
  %t6599 = icmp ne i64 %t6598, 1
  br i1 %t6599, label %then1359, label %else1360
then1359:
  %t6600 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6600)
  %t6601 = and i64 %t6600, -8
  %t6602 = inttoptr i64 %t6601 to ptr
  %t6603 = load i64, ptr %t6602
  %t6604 = inttoptr i64 %t6603 to ptr
  %t6605 = musttail call fastcc i64 %t6604(i64 %t6600, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6605
else1360:
  %t6606 = and i64 %self, -8
  %t6607 = inttoptr i64 %t6606 to ptr
  %t6608 = getelementptr i64, ptr %t6607, i64 3
  %t6609 = load i64, ptr %t6608
  %t6610 = and i64 %self, -8
  %t6611 = inttoptr i64 %t6610 to ptr
  %t6612 = getelementptr i64, ptr %t6611, i64 4
  %t6613 = load i64, ptr %t6612
  %t6614 = or i64 %t6613, %a0
  %t6615 = and i64 %t6614, 7
  %t6616 = icmp eq i64 %t6615, 0
  br i1 %t6616, label %fixfast1361, label %fixslow1362
fixfast1361:
  %t6617 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6613, i64 %a0)
  %t6618 = extractvalue {i64, i1} %t6617, 0
  %t6619 = extractvalue {i64, i1} %t6617, 1
  br i1 %t6619, label %fixslow1362, label %fixmerge1363
fixslow1362:
  %t6620 = call i64 @rt_add(i64 %t6613, i64 %a0)
  br label %fixmerge1363
fixmerge1363:
  %t6621 = phi i64 [ %t6618, %fixfast1361 ], [ %t6620, %fixslow1362 ]
  %t6622 = and i64 %self, -8
  %t6623 = inttoptr i64 %t6622 to ptr
  %t6624 = getelementptr i64, ptr %t6623, i64 5
  %t6625 = load i64, ptr %t6624
  %t6626 = and i64 %self, -8
  %t6627 = inttoptr i64 %t6626 to ptr
  %t6628 = getelementptr i64, ptr %t6627, i64 2
  %t6629 = load i64, ptr %t6628
  %t6630 = or i64 %t6629, %a0
  %t6631 = and i64 %t6630, 7
  %t6632 = icmp eq i64 %t6631, 0
  br i1 %t6632, label %fixfast1364, label %fixslow1365
fixfast1364:
  %t6633 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6629, i64 %a0)
  %t6634 = extractvalue {i64, i1} %t6633, 0
  %t6635 = extractvalue {i64, i1} %t6633, 1
  br i1 %t6635, label %fixslow1365, label %fixmerge1366
fixslow1365:
  %t6636 = call i64 @rt_add(i64 %t6629, i64 %a0)
  br label %fixmerge1366
fixmerge1366:
  %t6637 = phi i64 [ %t6634, %fixfast1364 ], [ %t6636, %fixslow1365 ]
  %t6638 = call i64 @rt_bytevector_u8_ref(i64 %t6625, i64 %t6637)
  %t6639 = call i64 @rt_bytevector_u8_set(i64 %t6609, i64 %t6621, i64 %t6638)
  %t6640 = or i64 %a0, 8
  %t6641 = and i64 %t6640, 7
  %t6642 = icmp eq i64 %t6641, 0
  br i1 %t6642, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t6643 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6644 = extractvalue {i64, i1} %t6643, 0
  %t6645 = extractvalue {i64, i1} %t6643, 1
  br i1 %t6645, label %fixslow1368, label %fixmerge1369
fixslow1368:
  %t6646 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1369
fixmerge1369:
  %t6647 = phi i64 [ %t6644, %fixfast1367 ], [ %t6646, %fixslow1368 ]
  %t6648 = musttail call fastcc i64 @"scheme.base:code_1156"(i64 %self, i64 1, i64 %t6647, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6648
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6649 = icmp sge i64 %argc, 3
  br i1 %t6649, label %argok1371, label %arityerr1370
arityerr1370:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1371:
  %t6650 = call ptr @rt_alloc_words(i64 8)
  %t6651 = getelementptr i64, ptr %t6650, i64 0
  store i64 %a0, ptr %t6651
  %t6652 = getelementptr i64, ptr %t6650, i64 1
  store i64 %a1, ptr %t6652
  %t6653 = getelementptr i64, ptr %t6650, i64 2
  store i64 %a2, ptr %t6653
  %t6654 = getelementptr i64, ptr %t6650, i64 3
  store i64 %a3, ptr %t6654
  %t6655 = getelementptr i64, ptr %t6650, i64 4
  store i64 %a4, ptr %t6655
  %t6656 = getelementptr i64, ptr %t6650, i64 5
  store i64 %a5, ptr %t6656
  %t6657 = getelementptr i64, ptr %t6650, i64 6
  store i64 %a6, ptr %t6657
  %t6658 = getelementptr i64, ptr %t6650, i64 7
  store i64 %a7, ptr %t6658
  %t6659 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6650, ptr %overflow)
  %t6660 = call i64 @rt_bytevector_length(i64 %a2)
  %t6661 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6661)
  %t6662 = and i64 %t6661, -8
  %t6663 = inttoptr i64 %t6662 to ptr
  %t6664 = load i64, ptr %t6663
  %t6665 = inttoptr i64 %t6664 to ptr
  %t6666 = call fastcc i64%t6665(i64 %t6661, i64 1, i64 %t6659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6667 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6667)
  %t6668 = and i64 %t6667, -8
  %t6669 = inttoptr i64 %t6668 to ptr
  %t6670 = load i64, ptr %t6669
  %t6671 = inttoptr i64 %t6670 to ptr
  %t6672 = call fastcc i64%t6671(i64 %t6667, i64 2, i64 %t6659, i64 %t6660, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6673 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6674 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6674)
  %t6675 = and i64 %t6674, -8
  %t6676 = inttoptr i64 %t6675 to ptr
  %t6677 = load i64, ptr %t6676
  %t6678 = inttoptr i64 %t6677 to ptr
  %t6679 = call fastcc i64%t6678(i64 %t6674, i64 4, i64 %t6673, i64 %t6666, i64 %t6672, i64 %t6660, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6680 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6681 = or i64 %t6672, %t6666
  %t6682 = and i64 %t6681, 7
  %t6683 = icmp eq i64 %t6682, 0
  br i1 %t6683, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t6684 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6672, i64 %t6666)
  %t6685 = extractvalue {i64, i1} %t6684, 0
  %t6686 = extractvalue {i64, i1} %t6684, 1
  br i1 %t6686, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t6687 = call i64 @rt_sub(i64 %t6672, i64 %t6666)
  br label %fixmerge1374
fixmerge1374:
  %t6688 = phi i64 [ %t6685, %fixfast1372 ], [ %t6687, %fixslow1373 ]
  %t6689 = or i64 %a1, %t6688
  %t6690 = and i64 %t6689, 7
  %t6691 = icmp eq i64 %t6690, 0
  br i1 %t6691, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t6692 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6688)
  %t6693 = extractvalue {i64, i1} %t6692, 0
  %t6694 = extractvalue {i64, i1} %t6692, 1
  br i1 %t6694, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t6695 = call i64 @rt_add(i64 %a1, i64 %t6688)
  br label %fixmerge1377
fixmerge1377:
  %t6696 = phi i64 [ %t6693, %fixfast1375 ], [ %t6695, %fixslow1376 ]
  %t6697 = call i64 @rt_bytevector_length(i64 %a0)
  %t6698 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6698)
  %t6699 = and i64 %t6698, -8
  %t6700 = inttoptr i64 %t6699 to ptr
  %t6701 = load i64, ptr %t6700
  %t6702 = inttoptr i64 %t6701 to ptr
  %t6703 = call fastcc i64%t6702(i64 %t6698, i64 4, i64 %t6680, i64 %a1, i64 %t6696, i64 %t6697, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6704 = or i64 %t6666, %a1
  %t6705 = and i64 %t6704, 7
  %t6706 = icmp eq i64 %t6705, 0
  br i1 %t6706, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t6707 = icmp slt i64 %t6666, %a1
  %t6708 = select i1 %t6707, i64 257, i64 1
  br label %fixmerge1380
fixslow1379:
  %t6709 = call i64 @rt_lt(i64 %t6666, i64 %a1)
  br label %fixmerge1380
fixmerge1380:
  %t6710 = phi i64 [ %t6708, %fixfast1378 ], [ %t6709, %fixslow1379 ]
  %t6711 = icmp ne i64 %t6710, 1
  br i1 %t6711, label %then1381, label %else1382
then1381:
  %t6712 = call ptr @rt_alloc_words(i64 6)
  %t6713 = ptrtoint ptr %t6712 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1154" to i64), ptr %t6712
  %t6714 = or i64 %t6713, 4
  %t6715 = getelementptr i64, ptr %t6712, i64 1
  store i64 %a0, ptr %t6715
  %t6716 = getelementptr i64, ptr %t6712, i64 2
  store i64 %a1, ptr %t6716
  %t6717 = getelementptr i64, ptr %t6712, i64 3
  store i64 %a2, ptr %t6717
  %t6718 = getelementptr i64, ptr %t6712, i64 4
  store i64 %t6666, ptr %t6718
  %t6719 = getelementptr i64, ptr %t6712, i64 5
  store i64 %t6714, ptr %t6719
  %t6720 = or i64 %t6672, %t6666
  %t6721 = and i64 %t6720, 7
  %t6722 = icmp eq i64 %t6721, 0
  br i1 %t6722, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t6723 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6672, i64 %t6666)
  %t6724 = extractvalue {i64, i1} %t6723, 0
  %t6725 = extractvalue {i64, i1} %t6723, 1
  br i1 %t6725, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t6726 = call i64 @rt_sub(i64 %t6672, i64 %t6666)
  br label %fixmerge1385
fixmerge1385:
  %t6727 = phi i64 [ %t6724, %fixfast1383 ], [ %t6726, %fixslow1384 ]
  %t6728 = or i64 %t6727, 8
  %t6729 = and i64 %t6728, 7
  %t6730 = icmp eq i64 %t6729, 0
  br i1 %t6730, label %fixfast1386, label %fixslow1387
fixfast1386:
  %t6731 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6727, i64 8)
  %t6732 = extractvalue {i64, i1} %t6731, 0
  %t6733 = extractvalue {i64, i1} %t6731, 1
  br i1 %t6733, label %fixslow1387, label %fixmerge1388
fixslow1387:
  %t6734 = call i64 @rt_sub(i64 %t6727, i64 8)
  br label %fixmerge1388
fixmerge1388:
  %t6735 = phi i64 [ %t6732, %fixfast1386 ], [ %t6734, %fixslow1387 ]
  %t6736 = musttail call fastcc i64 @"scheme.base:code_1154"(i64 %t6714, i64 1, i64 %t6735, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6736
else1382:
  %t6737 = call ptr @rt_alloc_words(i64 7)
  %t6738 = ptrtoint ptr %t6737 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1156" to i64), ptr %t6737
  %t6739 = or i64 %t6738, 4
  %t6740 = getelementptr i64, ptr %t6737, i64 1
  store i64 %t6672, ptr %t6740
  %t6741 = getelementptr i64, ptr %t6737, i64 2
  store i64 %t6666, ptr %t6741
  %t6742 = getelementptr i64, ptr %t6737, i64 3
  store i64 %a0, ptr %t6742
  %t6743 = getelementptr i64, ptr %t6737, i64 4
  store i64 %a1, ptr %t6743
  %t6744 = getelementptr i64, ptr %t6737, i64 5
  store i64 %a2, ptr %t6744
  %t6745 = getelementptr i64, ptr %t6737, i64 6
  store i64 %t6739, ptr %t6745
  %t6746 = musttail call fastcc i64 @"scheme.base:code_1156"(i64 %t6739, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6746
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6747 = call i64 @rt_bytevector_length(i64 %a2)
  %t6748 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6748)
  %t6749 = and i64 %t6748, -8
  %t6750 = inttoptr i64 %t6749 to ptr
  %t6751 = load i64, ptr %t6750
  %t6752 = inttoptr i64 %t6751 to ptr
  %t6753 = call fastcc i64%t6752(i64 %t6748, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6754 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6754)
  %t6755 = and i64 %t6754, -8
  %t6756 = inttoptr i64 %t6755 to ptr
  %t6757 = load i64, ptr %t6756
  %t6758 = inttoptr i64 %t6757 to ptr
  %t6759 = call fastcc i64%t6758(i64 %t6754, i64 2, i64 2, i64 %t6747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6760 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6761 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6761)
  %t6762 = and i64 %t6761, -8
  %t6763 = inttoptr i64 %t6762 to ptr
  %t6764 = load i64, ptr %t6763
  %t6765 = inttoptr i64 %t6764 to ptr
  %t6766 = call fastcc i64%t6765(i64 %t6761, i64 4, i64 %t6760, i64 %t6753, i64 %t6759, i64 %t6747, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6767 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6768 = or i64 %t6759, %t6753
  %t6769 = and i64 %t6768, 7
  %t6770 = icmp eq i64 %t6769, 0
  br i1 %t6770, label %fixfast1389, label %fixslow1390
fixfast1389:
  %t6771 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6759, i64 %t6753)
  %t6772 = extractvalue {i64, i1} %t6771, 0
  %t6773 = extractvalue {i64, i1} %t6771, 1
  br i1 %t6773, label %fixslow1390, label %fixmerge1391
fixslow1390:
  %t6774 = call i64 @rt_sub(i64 %t6759, i64 %t6753)
  br label %fixmerge1391
fixmerge1391:
  %t6775 = phi i64 [ %t6772, %fixfast1389 ], [ %t6774, %fixslow1390 ]
  %t6776 = or i64 %a1, %t6775
  %t6777 = and i64 %t6776, 7
  %t6778 = icmp eq i64 %t6777, 0
  br i1 %t6778, label %fixfast1392, label %fixslow1393
fixfast1392:
  %t6779 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6775)
  %t6780 = extractvalue {i64, i1} %t6779, 0
  %t6781 = extractvalue {i64, i1} %t6779, 1
  br i1 %t6781, label %fixslow1393, label %fixmerge1394
fixslow1393:
  %t6782 = call i64 @rt_add(i64 %a1, i64 %t6775)
  br label %fixmerge1394
fixmerge1394:
  %t6783 = phi i64 [ %t6780, %fixfast1392 ], [ %t6782, %fixslow1393 ]
  %t6784 = call i64 @rt_bytevector_length(i64 %a0)
  %t6785 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6785)
  %t6786 = and i64 %t6785, -8
  %t6787 = inttoptr i64 %t6786 to ptr
  %t6788 = load i64, ptr %t6787
  %t6789 = inttoptr i64 %t6788 to ptr
  %t6790 = call fastcc i64%t6789(i64 %t6785, i64 4, i64 %t6767, i64 %a1, i64 %t6783, i64 %t6784, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6791 = or i64 %t6753, %a1
  %t6792 = and i64 %t6791, 7
  %t6793 = icmp eq i64 %t6792, 0
  br i1 %t6793, label %fixfast1395, label %fixslow1396
fixfast1395:
  %t6794 = icmp slt i64 %t6753, %a1
  %t6795 = select i1 %t6794, i64 257, i64 1
  br label %fixmerge1397
fixslow1396:
  %t6796 = call i64 @rt_lt(i64 %t6753, i64 %a1)
  br label %fixmerge1397
fixmerge1397:
  %t6797 = phi i64 [ %t6795, %fixfast1395 ], [ %t6796, %fixslow1396 ]
  %t6798 = icmp ne i64 %t6797, 1
  br i1 %t6798, label %then1398, label %else1399
then1398:
  %t6799 = call ptr @rt_alloc_words(i64 6)
  %t6800 = ptrtoint ptr %t6799 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1154" to i64), ptr %t6799
  %t6801 = or i64 %t6800, 4
  %t6802 = getelementptr i64, ptr %t6799, i64 1
  store i64 %a0, ptr %t6802
  %t6803 = getelementptr i64, ptr %t6799, i64 2
  store i64 %a1, ptr %t6803
  %t6804 = getelementptr i64, ptr %t6799, i64 3
  store i64 %a2, ptr %t6804
  %t6805 = getelementptr i64, ptr %t6799, i64 4
  store i64 %t6753, ptr %t6805
  %t6806 = getelementptr i64, ptr %t6799, i64 5
  store i64 %t6801, ptr %t6806
  %t6807 = or i64 %t6759, %t6753
  %t6808 = and i64 %t6807, 7
  %t6809 = icmp eq i64 %t6808, 0
  br i1 %t6809, label %fixfast1400, label %fixslow1401
fixfast1400:
  %t6810 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6759, i64 %t6753)
  %t6811 = extractvalue {i64, i1} %t6810, 0
  %t6812 = extractvalue {i64, i1} %t6810, 1
  br i1 %t6812, label %fixslow1401, label %fixmerge1402
fixslow1401:
  %t6813 = call i64 @rt_sub(i64 %t6759, i64 %t6753)
  br label %fixmerge1402
fixmerge1402:
  %t6814 = phi i64 [ %t6811, %fixfast1400 ], [ %t6813, %fixslow1401 ]
  %t6815 = or i64 %t6814, 8
  %t6816 = and i64 %t6815, 7
  %t6817 = icmp eq i64 %t6816, 0
  br i1 %t6817, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t6818 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6814, i64 8)
  %t6819 = extractvalue {i64, i1} %t6818, 0
  %t6820 = extractvalue {i64, i1} %t6818, 1
  br i1 %t6820, label %fixslow1404, label %fixmerge1405
fixslow1404:
  %t6821 = call i64 @rt_sub(i64 %t6814, i64 8)
  br label %fixmerge1405
fixmerge1405:
  %t6822 = phi i64 [ %t6819, %fixfast1403 ], [ %t6821, %fixslow1404 ]
  %t6823 = musttail call fastcc i64 @"scheme.base:code_1154"(i64 %t6801, i64 1, i64 %t6822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6823
else1399:
  %t6824 = call ptr @rt_alloc_words(i64 7)
  %t6825 = ptrtoint ptr %t6824 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1156" to i64), ptr %t6824
  %t6826 = or i64 %t6825, 4
  %t6827 = getelementptr i64, ptr %t6824, i64 1
  store i64 %t6759, ptr %t6827
  %t6828 = getelementptr i64, ptr %t6824, i64 2
  store i64 %t6753, ptr %t6828
  %t6829 = getelementptr i64, ptr %t6824, i64 3
  store i64 %a0, ptr %t6829
  %t6830 = getelementptr i64, ptr %t6824, i64 4
  store i64 %a1, ptr %t6830
  %t6831 = getelementptr i64, ptr %t6824, i64 5
  store i64 %a2, ptr %t6831
  %t6832 = getelementptr i64, ptr %t6824, i64 6
  store i64 %t6826, ptr %t6832
  %t6833 = musttail call fastcc i64 @"scheme.base:code_1156"(i64 %t6826, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6833
}

define fastcc i64 @"scheme.base:code_1172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6838 = icmp eq i64 %argc, 1
  br i1 %t6838, label %argok1407, label %arityerr1406
arityerr1406:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1407:
  %t6839 = and i64 %self, -8
  %t6840 = inttoptr i64 %t6839 to ptr
  %t6841 = getelementptr i64, ptr %t6840, i64 1
  %t6842 = load i64, ptr %t6841
  %t6843 = or i64 %a0, %t6842
  %t6844 = and i64 %t6843, 7
  %t6845 = icmp eq i64 %t6844, 0
  br i1 %t6845, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6846 = icmp eq i64 %a0, %t6842
  %t6847 = select i1 %t6846, i64 257, i64 1
  br label %fixmerge1410
fixslow1409:
  %t6848 = call i64 @rt_num_eq(i64 %a0, i64 %t6842)
  br label %fixmerge1410
fixmerge1410:
  %t6849 = phi i64 [ %t6847, %fixfast1408 ], [ %t6848, %fixslow1409 ]
  %t6850 = icmp ne i64 %t6849, 1
  br i1 %t6850, label %then1411, label %else1412
then1411:
  %t6851 = and i64 %self, -8
  %t6852 = inttoptr i64 %t6851 to ptr
  %t6853 = getelementptr i64, ptr %t6852, i64 3
  %t6854 = load i64, ptr %t6853
  %t6855 = call i64 @rt_cdr(i64 %t6854)
  %t6856 = and i64 %self, -8
  %t6857 = inttoptr i64 %t6856 to ptr
  %t6858 = getelementptr i64, ptr %t6857, i64 4
  %t6859 = load i64, ptr %t6858
  %t6860 = and i64 %self, -8
  %t6861 = inttoptr i64 %t6860 to ptr
  %t6862 = getelementptr i64, ptr %t6861, i64 1
  %t6863 = load i64, ptr %t6862
  %t6864 = or i64 %t6859, %t6863
  %t6865 = and i64 %t6864, 7
  %t6866 = icmp eq i64 %t6865, 0
  br i1 %t6866, label %fixfast1413, label %fixslow1414
fixfast1413:
  %t6867 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6859, i64 %t6863)
  %t6868 = extractvalue {i64, i1} %t6867, 0
  %t6869 = extractvalue {i64, i1} %t6867, 1
  br i1 %t6869, label %fixslow1414, label %fixmerge1415
fixslow1414:
  %t6870 = call i64 @rt_add(i64 %t6859, i64 %t6863)
  br label %fixmerge1415
fixmerge1415:
  %t6871 = phi i64 [ %t6868, %fixfast1413 ], [ %t6870, %fixslow1414 ]
  %t6872 = and i64 %self, -8
  %t6873 = inttoptr i64 %t6872 to ptr
  %t6874 = getelementptr i64, ptr %t6873, i64 2
  %t6875 = load i64, ptr %t6874
  %t6876 = musttail call fastcc i64 @"scheme.base:code_1170"(i64 %t6875, i64 2, i64 %t6855, i64 %t6871, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6876
else1412:
  %t6877 = and i64 %self, -8
  %t6878 = inttoptr i64 %t6877 to ptr
  %t6879 = getelementptr i64, ptr %t6878, i64 5
  %t6880 = load i64, ptr %t6879
  %t6881 = and i64 %self, -8
  %t6882 = inttoptr i64 %t6881 to ptr
  %t6883 = getelementptr i64, ptr %t6882, i64 4
  %t6884 = load i64, ptr %t6883
  %t6885 = or i64 %t6884, %a0
  %t6886 = and i64 %t6885, 7
  %t6887 = icmp eq i64 %t6886, 0
  br i1 %t6887, label %fixfast1416, label %fixslow1417
fixfast1416:
  %t6888 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6884, i64 %a0)
  %t6889 = extractvalue {i64, i1} %t6888, 0
  %t6890 = extractvalue {i64, i1} %t6888, 1
  br i1 %t6890, label %fixslow1417, label %fixmerge1418
fixslow1417:
  %t6891 = call i64 @rt_add(i64 %t6884, i64 %a0)
  br label %fixmerge1418
fixmerge1418:
  %t6892 = phi i64 [ %t6889, %fixfast1416 ], [ %t6891, %fixslow1417 ]
  %t6893 = and i64 %self, -8
  %t6894 = inttoptr i64 %t6893 to ptr
  %t6895 = getelementptr i64, ptr %t6894, i64 6
  %t6896 = load i64, ptr %t6895
  %t6897 = call i64 @rt_bytevector_u8_ref(i64 %t6896, i64 %a0)
  %t6898 = call i64 @rt_bytevector_u8_set(i64 %t6880, i64 %t6892, i64 %t6897)
  %t6899 = or i64 %a0, 8
  %t6900 = and i64 %t6899, 7
  %t6901 = icmp eq i64 %t6900, 0
  br i1 %t6901, label %fixfast1419, label %fixslow1420
fixfast1419:
  %t6902 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6903 = extractvalue {i64, i1} %t6902, 0
  %t6904 = extractvalue {i64, i1} %t6902, 1
  br i1 %t6904, label %fixslow1420, label %fixmerge1421
fixslow1420:
  %t6905 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1421
fixmerge1421:
  %t6906 = phi i64 [ %t6903, %fixfast1419 ], [ %t6905, %fixslow1420 ]
  %t6907 = musttail call fastcc i64 @"scheme.base:code_1172"(i64 %self, i64 1, i64 %t6906, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6907
}

define fastcc i64 @"scheme.base:code_1170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6908 = icmp eq i64 %argc, 2
  br i1 %t6908, label %argok1423, label %arityerr1422
arityerr1422:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1423:
  %t6909 = call i64 @rt_null_p(i64 %a0)
  %t6910 = icmp ne i64 %t6909, 1
  br i1 %t6910, label %then1424, label %else1425
then1424:
  %t6911 = and i64 %self, -8
  %t6912 = inttoptr i64 %t6911 to ptr
  %t6913 = getelementptr i64, ptr %t6912, i64 1
  %t6914 = load i64, ptr %t6913
  ret i64 %t6914
else1425:
  %t6915 = call i64 @rt_car(i64 %a0)
  %t6916 = call i64 @rt_bytevector_length(i64 %t6915)
  %t6917 = call ptr @rt_alloc_words(i64 8)
  %t6918 = ptrtoint ptr %t6917 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1172" to i64), ptr %t6917
  %t6919 = or i64 %t6918, 4
  %t6920 = getelementptr i64, ptr %t6917, i64 1
  store i64 %t6916, ptr %t6920
  %t6921 = and i64 %self, -8
  %t6922 = inttoptr i64 %t6921 to ptr
  %t6923 = getelementptr i64, ptr %t6922, i64 2
  %t6924 = load i64, ptr %t6923
  %t6925 = getelementptr i64, ptr %t6917, i64 2
  store i64 %t6924, ptr %t6925
  %t6926 = getelementptr i64, ptr %t6917, i64 3
  store i64 %a0, ptr %t6926
  %t6927 = getelementptr i64, ptr %t6917, i64 4
  store i64 %a1, ptr %t6927
  %t6928 = and i64 %self, -8
  %t6929 = inttoptr i64 %t6928 to ptr
  %t6930 = getelementptr i64, ptr %t6929, i64 1
  %t6931 = load i64, ptr %t6930
  %t6932 = getelementptr i64, ptr %t6917, i64 5
  store i64 %t6931, ptr %t6932
  %t6933 = getelementptr i64, ptr %t6917, i64 6
  store i64 %t6915, ptr %t6933
  %t6934 = getelementptr i64, ptr %t6917, i64 7
  store i64 %t6919, ptr %t6934
  %t6935 = musttail call fastcc i64 @"scheme.base:code_1172"(i64 %t6919, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6935
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6936 = icmp sge i64 %argc, 0
  br i1 %t6936, label %argok1427, label %arityerr1426
arityerr1426:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1427:
  %t6937 = call ptr @rt_alloc_words(i64 8)
  %t6938 = getelementptr i64, ptr %t6937, i64 0
  store i64 %a0, ptr %t6938
  %t6939 = getelementptr i64, ptr %t6937, i64 1
  store i64 %a1, ptr %t6939
  %t6940 = getelementptr i64, ptr %t6937, i64 2
  store i64 %a2, ptr %t6940
  %t6941 = getelementptr i64, ptr %t6937, i64 3
  store i64 %a3, ptr %t6941
  %t6942 = getelementptr i64, ptr %t6937, i64 4
  store i64 %a4, ptr %t6942
  %t6943 = getelementptr i64, ptr %t6937, i64 5
  store i64 %a5, ptr %t6943
  %t6944 = getelementptr i64, ptr %t6937, i64 6
  store i64 %a6, ptr %t6944
  %t6945 = getelementptr i64, ptr %t6937, i64 7
  store i64 %a7, ptr %t6945
  %t6946 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6937, ptr %overflow)
  %t6947 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6947)
  %t6948 = and i64 %t6947, -8
  %t6949 = inttoptr i64 %t6948 to ptr
  %t6950 = load i64, ptr %t6949
  %t6951 = inttoptr i64 %t6950 to ptr
  %t6952 = call fastcc i64%t6951(i64 %t6947, i64 1, i64 %t6946, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6953 = call i64 @rt_make_bytevector(i64 %t6952, i64 0)
  %t6954 = call ptr @rt_alloc_words(i64 3)
  %t6955 = ptrtoint ptr %t6954 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1170" to i64), ptr %t6954
  %t6956 = or i64 %t6955, 4
  %t6957 = getelementptr i64, ptr %t6954, i64 1
  store i64 %t6953, ptr %t6957
  %t6958 = getelementptr i64, ptr %t6954, i64 2
  store i64 %t6956, ptr %t6958
  %t6959 = musttail call fastcc i64 @"scheme.base:code_1170"(i64 %t6956, i64 2, i64 %t6946, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6959
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6960 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6960)
  %t6961 = and i64 %t6960, -8
  %t6962 = inttoptr i64 %t6961 to ptr
  %t6963 = load i64, ptr %t6962
  %t6964 = inttoptr i64 %t6963 to ptr
  %t6965 = call fastcc i64%t6964(i64 %t6960, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6966 = call i64 @rt_make_bytevector(i64 %t6965, i64 0)
  %t6967 = call ptr @rt_alloc_words(i64 3)
  %t6968 = ptrtoint ptr %t6967 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1170" to i64), ptr %t6967
  %t6969 = or i64 %t6968, 4
  %t6970 = getelementptr i64, ptr %t6967, i64 1
  store i64 %t6966, ptr %t6970
  %t6971 = getelementptr i64, ptr %t6967, i64 2
  store i64 %t6969, ptr %t6971
  %t6972 = musttail call fastcc i64 @"scheme.base:code_1170"(i64 %t6969, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6972
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6977 = icmp eq i64 %argc, 1
  br i1 %t6977, label %argok1429, label %arityerr1428
arityerr1428:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1429:
  %t6978 = call i64 @rt_null_p(i64 %a0)
  %t6979 = icmp ne i64 %t6978, 1
  br i1 %t6979, label %then1430, label %else1431
then1430:
  ret i64 0
else1431:
  %t6980 = call i64 @rt_car(i64 %a0)
  %t6981 = call i64 @rt_bytevector_length(i64 %t6980)
  %t6982 = call i64 @rt_cdr(i64 %a0)
  %t6983 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6983)
  %t6984 = and i64 %t6983, -8
  %t6985 = inttoptr i64 %t6984 to ptr
  %t6986 = load i64, ptr %t6985
  %t6987 = inttoptr i64 %t6986 to ptr
  %t6988 = call fastcc i64%t6987(i64 %t6983, i64 1, i64 %t6982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6989 = or i64 %t6981, %t6988
  %t6990 = and i64 %t6989, 7
  %t6991 = icmp eq i64 %t6990, 0
  br i1 %t6991, label %fixfast1432, label %fixslow1433
fixfast1432:
  %t6992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6981, i64 %t6988)
  %t6993 = extractvalue {i64, i1} %t6992, 0
  %t6994 = extractvalue {i64, i1} %t6992, 1
  br i1 %t6994, label %fixslow1433, label %fixmerge1434
fixslow1433:
  %t6995 = call i64 @rt_add(i64 %t6981, i64 %t6988)
  br label %fixmerge1434
fixmerge1434:
  %t6996 = phi i64 [ %t6993, %fixfast1432 ], [ %t6995, %fixslow1433 ]
  ret i64 %t6996
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7002 = icmp eq i64 %argc, 2
  br i1 %t7002, label %argok1436, label %arityerr1435
arityerr1435:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1436:
  %t7003 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7003)
  %t7004 = and i64 %t7003, -8
  %t7005 = inttoptr i64 %t7004 to ptr
  %t7006 = load i64, ptr %t7005
  %t7007 = inttoptr i64 %t7006 to ptr
  %t7008 = call fastcc i64%t7007(i64 %t7003, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7009 = or i64 %a0, %t7008
  %t7010 = and i64 %t7009, 7
  %t7011 = icmp eq i64 %t7010, 0
  br i1 %t7011, label %fixfast1437, label %fixslow1438
fixfast1437:
  %t7012 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t7008)
  %t7013 = extractvalue {i64, i1} %t7012, 0
  %t7014 = extractvalue {i64, i1} %t7012, 1
  br i1 %t7014, label %fixslow1438, label %fixmerge1439
fixslow1438:
  %t7015 = call i64 @rt_sub(i64 %a0, i64 %t7008)
  br label %fixmerge1439
fixmerge1439:
  %t7016 = phi i64 [ %t7013, %fixfast1437 ], [ %t7015, %fixslow1438 ]
  %t7017 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7017)
  %t7018 = and i64 %t7017, -8
  %t7019 = inttoptr i64 %t7018 to ptr
  %t7020 = load i64, ptr %t7019
  %t7021 = inttoptr i64 %t7020 to ptr
  %t7022 = call fastcc i64%t7021(i64 %t7017, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7023 = or i64 %a0, %t7022
  %t7024 = and i64 %t7023, 7
  %t7025 = icmp eq i64 %t7024, 0
  br i1 %t7025, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t7026 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t7022)
  %t7027 = extractvalue {i64, i1} %t7026, 0
  %t7028 = extractvalue {i64, i1} %t7026, 1
  br i1 %t7028, label %fixslow1441, label %fixmerge1442
fixslow1441:
  %t7029 = call i64 @rt_add(i64 %a0, i64 %t7022)
  br label %fixmerge1442
fixmerge1442:
  %t7030 = phi i64 [ %t7027, %fixfast1440 ], [ %t7029, %fixslow1441 ]
  %t7031 = call i64 @rt_exact_p(i64 %a0)
  %t7032 = icmp ne i64 %t7031, 1
  br i1 %t7032, label %then1443, label %else1444
then1443:
  %t7033 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1445
else1444:
  br label %merge1445
merge1445:
  %t7034 = phi i64 [ %t7033, %then1443 ], [ 1, %else1444 ]
  %t7035 = icmp ne i64 %t7034, 1
  br i1 %t7035, label %then1446, label %else1447
then1446:
  %t7036 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t7036)
  %t7037 = and i64 %t7036, -8
  %t7038 = inttoptr i64 %t7037 to ptr
  %t7039 = load i64, ptr %t7038
  %t7040 = inttoptr i64 %t7039 to ptr
  %t7041 = musttail call fastcc i64 %t7040(i64 %t7036, i64 2, i64 %t7016, i64 %t7030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7041
else1447:
  %t7042 = call i64 @rt_exact_to_inexact(i64 %t7016)
  %t7043 = call i64 @rt_exact_to_inexact(i64 %t7030)
  %t7044 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t7044)
  %t7045 = and i64 %t7044, -8
  %t7046 = inttoptr i64 %t7045 to ptr
  %t7047 = load i64, ptr %t7046
  %t7048 = inttoptr i64 %t7047 to ptr
  %t7049 = musttail call fastcc i64 %t7048(i64 %t7044, i64 2, i64 %t7042, i64 %t7043, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7049
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7054 = icmp eq i64 %argc, 2
  br i1 %t7054, label %argok1449, label %arityerr1448
arityerr1448:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1449:
  %t7055 = or i64 %a0, 0
  %t7056 = and i64 %t7055, 7
  %t7057 = icmp eq i64 %t7056, 0
  br i1 %t7057, label %fixfast1450, label %fixslow1451
fixfast1450:
  %t7058 = icmp slt i64 %a0, 0
  %t7059 = select i1 %t7058, i64 257, i64 1
  br label %fixmerge1452
fixslow1451:
  %t7060 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1452
fixmerge1452:
  %t7061 = phi i64 [ %t7059, %fixfast1450 ], [ %t7060, %fixslow1451 ]
  %t7062 = icmp ne i64 %t7061, 1
  br i1 %t7062, label %then1453, label %else1454
then1453:
  br label %merge1455
else1454:
  %t7063 = or i64 %a0, 0
  %t7064 = and i64 %t7063, 7
  %t7065 = icmp eq i64 %t7064, 0
  br i1 %t7065, label %fixfast1456, label %fixslow1457
fixfast1456:
  %t7066 = icmp eq i64 %a0, 0
  %t7067 = select i1 %t7066, i64 257, i64 1
  br label %fixmerge1458
fixslow1457:
  %t7068 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1458
fixmerge1458:
  %t7069 = phi i64 [ %t7067, %fixfast1456 ], [ %t7068, %fixslow1457 ]
  br label %merge1455
merge1455:
  %t7070 = phi i64 [ 257, %then1453 ], [ %t7069, %fixmerge1458 ]
  %t7071 = icmp ne i64 %t7070, 1
  br i1 %t7071, label %then1459, label %else1460
then1459:
  %t7072 = or i64 0, %a1
  %t7073 = and i64 %t7072, 7
  %t7074 = icmp eq i64 %t7073, 0
  br i1 %t7074, label %fixfast1462, label %fixslow1463
fixfast1462:
  %t7075 = icmp slt i64 0, %a1
  %t7076 = select i1 %t7075, i64 257, i64 1
  br label %fixmerge1464
fixslow1463:
  %t7077 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1464
fixmerge1464:
  %t7078 = phi i64 [ %t7076, %fixfast1462 ], [ %t7077, %fixslow1463 ]
  %t7079 = icmp ne i64 %t7078, 1
  br i1 %t7079, label %then1465, label %else1466
then1465:
  br label %merge1467
else1466:
  %t7080 = or i64 0, %a1
  %t7081 = and i64 %t7080, 7
  %t7082 = icmp eq i64 %t7081, 0
  br i1 %t7082, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t7083 = icmp eq i64 0, %a1
  %t7084 = select i1 %t7083, i64 257, i64 1
  br label %fixmerge1470
fixslow1469:
  %t7085 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1470
fixmerge1470:
  %t7086 = phi i64 [ %t7084, %fixfast1468 ], [ %t7085, %fixslow1469 ]
  br label %merge1467
merge1467:
  %t7087 = phi i64 [ 257, %then1465 ], [ %t7086, %fixmerge1470 ]
  br label %merge1461
else1460:
  br label %merge1461
merge1461:
  %t7088 = phi i64 [ %t7087, %merge1467 ], [ 1, %else1460 ]
  %t7089 = icmp ne i64 %t7088, 1
  br i1 %t7089, label %then1471, label %else1472
then1471:
  ret i64 0
else1472:
  %t7090 = or i64 0, %a0
  %t7091 = and i64 %t7090, 7
  %t7092 = icmp eq i64 %t7091, 0
  br i1 %t7092, label %fixfast1473, label %fixslow1474
fixfast1473:
  %t7093 = icmp slt i64 0, %a0
  %t7094 = select i1 %t7093, i64 257, i64 1
  br label %fixmerge1475
fixslow1474:
  %t7095 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1475
fixmerge1475:
  %t7096 = phi i64 [ %t7094, %fixfast1473 ], [ %t7095, %fixslow1474 ]
  %t7097 = icmp ne i64 %t7096, 1
  br i1 %t7097, label %then1476, label %else1477
then1476:
  %t7098 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7098)
  %t7099 = and i64 %t7098, -8
  %t7100 = inttoptr i64 %t7099 to ptr
  %t7101 = load i64, ptr %t7100
  %t7102 = inttoptr i64 %t7101 to ptr
  %t7103 = call fastcc i64%t7102(i64 %t7098, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7104 = or i64 %t7103, %a1
  %t7105 = and i64 %t7104, 7
  %t7106 = icmp eq i64 %t7105, 0
  br i1 %t7106, label %fixfast1478, label %fixslow1479
fixfast1478:
  %t7107 = icmp slt i64 %t7103, %a1
  %t7108 = select i1 %t7107, i64 257, i64 1
  br label %fixmerge1480
fixslow1479:
  %t7109 = call i64 @rt_lt(i64 %t7103, i64 %a1)
  br label %fixmerge1480
fixmerge1480:
  %t7110 = phi i64 [ %t7108, %fixfast1478 ], [ %t7109, %fixslow1479 ]
  %t7111 = icmp ne i64 %t7110, 1
  br i1 %t7111, label %then1481, label %else1482
then1481:
  br label %merge1483
else1482:
  %t7112 = or i64 %t7103, %a1
  %t7113 = and i64 %t7112, 7
  %t7114 = icmp eq i64 %t7113, 0
  br i1 %t7114, label %fixfast1484, label %fixslow1485
fixfast1484:
  %t7115 = icmp eq i64 %t7103, %a1
  %t7116 = select i1 %t7115, i64 257, i64 1
  br label %fixmerge1486
fixslow1485:
  %t7117 = call i64 @rt_num_eq(i64 %t7103, i64 %a1)
  br label %fixmerge1486
fixmerge1486:
  %t7118 = phi i64 [ %t7116, %fixfast1484 ], [ %t7117, %fixslow1485 ]
  br label %merge1483
merge1483:
  %t7119 = phi i64 [ 257, %then1481 ], [ %t7118, %fixmerge1486 ]
  %t7120 = icmp ne i64 %t7119, 1
  br i1 %t7120, label %then1487, label %else1488
then1487:
  %t7121 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7121)
  %t7122 = and i64 %t7121, -8
  %t7123 = inttoptr i64 %t7122 to ptr
  %t7124 = load i64, ptr %t7123
  %t7125 = inttoptr i64 %t7124 to ptr
  %t7126 = musttail call fastcc i64 %t7125(i64 %t7121, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7126
else1488:
  %t7127 = call i64 @rt_make_string(ptr @.str.lit.45, i64 69)
  %t7128 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7128)
  %t7129 = and i64 %t7128, -8
  %t7130 = inttoptr i64 %t7129 to ptr
  %t7131 = load i64, ptr %t7130
  %t7132 = inttoptr i64 %t7131 to ptr
  %t7133 = musttail call fastcc i64 %t7132(i64 %t7128, i64 3, i64 %t7127, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7133
else1477:
  %t7134 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7134)
  %t7135 = and i64 %t7134, -8
  %t7136 = inttoptr i64 %t7135 to ptr
  %t7137 = load i64, ptr %t7136
  %t7138 = inttoptr i64 %t7137 to ptr
  %t7139 = call fastcc i64%t7138(i64 %t7134, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7140 = or i64 %a0, %t7139
  %t7141 = and i64 %t7140, 7
  %t7142 = icmp eq i64 %t7141, 0
  br i1 %t7142, label %fixfast1489, label %fixslow1490
fixfast1489:
  %t7143 = icmp slt i64 %a0, %t7139
  %t7144 = select i1 %t7143, i64 257, i64 1
  br label %fixmerge1491
fixslow1490:
  %t7145 = call i64 @rt_lt(i64 %a0, i64 %t7139)
  br label %fixmerge1491
fixmerge1491:
  %t7146 = phi i64 [ %t7144, %fixfast1489 ], [ %t7145, %fixslow1490 ]
  %t7147 = icmp ne i64 %t7146, 1
  br i1 %t7147, label %then1492, label %else1493
then1492:
  br label %merge1494
else1493:
  %t7148 = or i64 %a0, %t7139
  %t7149 = and i64 %t7148, 7
  %t7150 = icmp eq i64 %t7149, 0
  br i1 %t7150, label %fixfast1495, label %fixslow1496
fixfast1495:
  %t7151 = icmp eq i64 %a0, %t7139
  %t7152 = select i1 %t7151, i64 257, i64 1
  br label %fixmerge1497
fixslow1496:
  %t7153 = call i64 @rt_num_eq(i64 %a0, i64 %t7139)
  br label %fixmerge1497
fixmerge1497:
  %t7154 = phi i64 [ %t7152, %fixfast1495 ], [ %t7153, %fixslow1496 ]
  br label %merge1494
merge1494:
  %t7155 = phi i64 [ 257, %then1492 ], [ %t7154, %fixmerge1497 ]
  %t7156 = icmp ne i64 %t7155, 1
  br i1 %t7156, label %then1498, label %else1499
then1498:
  %t7157 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7157)
  %t7158 = and i64 %t7157, -8
  %t7159 = inttoptr i64 %t7158 to ptr
  %t7160 = load i64, ptr %t7159
  %t7161 = inttoptr i64 %t7160 to ptr
  %t7162 = musttail call fastcc i64 %t7161(i64 %t7157, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7162
else1499:
  %t7163 = call i64 @rt_make_string(ptr @.str.lit.46, i64 69)
  %t7164 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7164)
  %t7165 = and i64 %t7164, -8
  %t7166 = inttoptr i64 %t7165 to ptr
  %t7167 = load i64, ptr %t7166
  %t7168 = inttoptr i64 %t7167 to ptr
  %t7169 = musttail call fastcc i64 %t7168(i64 %t7164, i64 3, i64 %t7163, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7169
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7174 = icmp eq i64 %argc, 1
  br i1 %t7174, label %argok1501, label %arityerr1500
arityerr1500:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1501:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7179 = icmp eq i64 %argc, 1
  br i1 %t7179, label %argok1503, label %arityerr1502
arityerr1502:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1503:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1210"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7184 = icmp eq i64 %argc, 1
  br i1 %t7184, label %argok1505, label %arityerr1504
arityerr1504:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1505:
  %t7185 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7186 = or i64 %t7185, %a0
  %t7187 = and i64 %t7186, 7
  %t7188 = icmp eq i64 %t7187, 0
  br i1 %t7188, label %fixfast1506, label %fixslow1507
fixfast1506:
  %t7189 = icmp slt i64 %t7185, %a0
  %t7190 = select i1 %t7189, i64 257, i64 1
  br label %fixmerge1508
fixslow1507:
  %t7191 = call i64 @rt_lt(i64 %t7185, i64 %a0)
  br label %fixmerge1508
fixmerge1508:
  %t7192 = phi i64 [ %t7190, %fixfast1506 ], [ %t7191, %fixslow1507 ]
  %t7193 = icmp ne i64 %t7192, 1
  br i1 %t7193, label %then1509, label %else1510
then1509:
  %t7194 = call i64 @rt_make_string(ptr @.str.lit.47, i64 59)
  %t7195 = and i64 %self, -8
  %t7196 = inttoptr i64 %t7195 to ptr
  %t7197 = getelementptr i64, ptr %t7196, i64 1
  %t7198 = load i64, ptr %t7197
  %t7199 = and i64 %self, -8
  %t7200 = inttoptr i64 %t7199 to ptr
  %t7201 = getelementptr i64, ptr %t7200, i64 2
  %t7202 = load i64, ptr %t7201
  %t7203 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7203)
  %t7204 = and i64 %t7203, -8
  %t7205 = inttoptr i64 %t7204 to ptr
  %t7206 = load i64, ptr %t7205
  %t7207 = inttoptr i64 %t7206 to ptr
  %t7208 = musttail call fastcc i64 %t7207(i64 %t7203, i64 3, i64 %t7194, i64 %t7198, i64 %t7202, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7208
else1510:
  %t7209 = and i64 %self, -8
  %t7210 = inttoptr i64 %t7209 to ptr
  %t7211 = getelementptr i64, ptr %t7210, i64 1
  %t7212 = load i64, ptr %t7211
  %t7213 = or i64 %t7212, %a0
  %t7214 = and i64 %t7213, 7
  %t7215 = icmp eq i64 %t7214, 0
  br i1 %t7215, label %fixfast1511, label %fixslow1512
fixfast1511:
  %t7216 = ashr i64 %t7212, 3
  %t7217 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7216, i64 %a0)
  %t7218 = extractvalue {i64, i1} %t7217, 0
  %t7219 = extractvalue {i64, i1} %t7217, 1
  br i1 %t7219, label %fixslow1512, label %fixmerge1513
fixslow1512:
  %t7220 = call i64 @rt_mul(i64 %t7212, i64 %a0)
  br label %fixmerge1513
fixmerge1513:
  %t7221 = phi i64 [ %t7218, %fixfast1511 ], [ %t7220, %fixslow1512 ]
  %t7222 = and i64 %self, -8
  %t7223 = inttoptr i64 %t7222 to ptr
  %t7224 = getelementptr i64, ptr %t7223, i64 2
  %t7225 = load i64, ptr %t7224
  %t7226 = or i64 %t7225, %a0
  %t7227 = and i64 %t7226, 7
  %t7228 = icmp eq i64 %t7227, 0
  br i1 %t7228, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t7229 = ashr i64 %t7225, 3
  %t7230 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7229, i64 %a0)
  %t7231 = extractvalue {i64, i1} %t7230, 0
  %t7232 = extractvalue {i64, i1} %t7230, 1
  br i1 %t7232, label %fixslow1515, label %fixmerge1516
fixslow1515:
  %t7233 = call i64 @rt_mul(i64 %t7225, i64 %a0)
  br label %fixmerge1516
fixmerge1516:
  %t7234 = phi i64 [ %t7231, %fixfast1514 ], [ %t7233, %fixslow1515 ]
  %t7235 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7235)
  %t7236 = and i64 %t7235, -8
  %t7237 = inttoptr i64 %t7236 to ptr
  %t7238 = load i64, ptr %t7237
  %t7239 = inttoptr i64 %t7238 to ptr
  %t7240 = call fastcc i64%t7239(i64 %t7235, i64 2, i64 %t7221, i64 %t7234, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7241 = icmp ne i64 %t7240, 1
  br i1 %t7241, label %then1517, label %else1518
then1517:
  %t7242 = call i64 @rt_exact_to_inexact(i64 %t7240)
  %t7243 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7244 = call i64 @rt_div(i64 %t7242, i64 %t7243)
  ret i64 %t7244
else1518:
  %t7245 = or i64 %a0, 8
  %t7246 = and i64 %t7245, 7
  %t7247 = icmp eq i64 %t7246, 0
  br i1 %t7247, label %fixfast1519, label %fixslow1520
fixfast1519:
  %t7248 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7249 = extractvalue {i64, i1} %t7248, 0
  %t7250 = extractvalue {i64, i1} %t7248, 1
  br i1 %t7250, label %fixslow1520, label %fixmerge1521
fixslow1520:
  %t7251 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1521
fixmerge1521:
  %t7252 = phi i64 [ %t7249, %fixfast1519 ], [ %t7251, %fixslow1520 ]
  %t7253 = musttail call fastcc i64 @"scheme.base:code_1210"(i64 %self, i64 1, i64 %t7252, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7253
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7254 = icmp eq i64 %argc, 2
  br i1 %t7254, label %argok1523, label %arityerr1522
arityerr1522:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1523:
  %t7255 = call i64 @rt_flonum_lit(ptr @.flo.lit.48)
  %t7256 = or i64 %a0, %t7255
  %t7257 = and i64 %t7256, 7
  %t7258 = icmp eq i64 %t7257, 0
  br i1 %t7258, label %fixfast1524, label %fixslow1525
fixfast1524:
  %t7259 = icmp slt i64 %a0, %t7255
  %t7260 = select i1 %t7259, i64 257, i64 1
  br label %fixmerge1526
fixslow1525:
  %t7261 = call i64 @rt_lt(i64 %a0, i64 %t7255)
  br label %fixmerge1526
fixmerge1526:
  %t7262 = phi i64 [ %t7260, %fixfast1524 ], [ %t7261, %fixslow1525 ]
  %t7263 = icmp ne i64 %t7262, 1
  br i1 %t7263, label %then1527, label %else1528
then1527:
  br label %merge1529
else1528:
  %t7264 = or i64 %a0, %t7255
  %t7265 = and i64 %t7264, 7
  %t7266 = icmp eq i64 %t7265, 0
  br i1 %t7266, label %fixfast1530, label %fixslow1531
fixfast1530:
  %t7267 = icmp eq i64 %a0, %t7255
  %t7268 = select i1 %t7267, i64 257, i64 1
  br label %fixmerge1532
fixslow1531:
  %t7269 = call i64 @rt_num_eq(i64 %a0, i64 %t7255)
  br label %fixmerge1532
fixmerge1532:
  %t7270 = phi i64 [ %t7268, %fixfast1530 ], [ %t7269, %fixslow1531 ]
  br label %merge1529
merge1529:
  %t7271 = phi i64 [ 257, %then1527 ], [ %t7270, %fixmerge1532 ]
  %t7272 = icmp ne i64 %t7271, 1
  br i1 %t7272, label %then1533, label %else1534
then1533:
  %t7273 = call i64 @rt_flonum_lit(ptr @.flo.lit.49)
  %t7274 = or i64 %t7273, %a1
  %t7275 = and i64 %t7274, 7
  %t7276 = icmp eq i64 %t7275, 0
  br i1 %t7276, label %fixfast1536, label %fixslow1537
fixfast1536:
  %t7277 = icmp slt i64 %t7273, %a1
  %t7278 = select i1 %t7277, i64 257, i64 1
  br label %fixmerge1538
fixslow1537:
  %t7279 = call i64 @rt_lt(i64 %t7273, i64 %a1)
  br label %fixmerge1538
fixmerge1538:
  %t7280 = phi i64 [ %t7278, %fixfast1536 ], [ %t7279, %fixslow1537 ]
  %t7281 = icmp ne i64 %t7280, 1
  br i1 %t7281, label %then1539, label %else1540
then1539:
  br label %merge1541
else1540:
  %t7282 = or i64 %t7273, %a1
  %t7283 = and i64 %t7282, 7
  %t7284 = icmp eq i64 %t7283, 0
  br i1 %t7284, label %fixfast1542, label %fixslow1543
fixfast1542:
  %t7285 = icmp eq i64 %t7273, %a1
  %t7286 = select i1 %t7285, i64 257, i64 1
  br label %fixmerge1544
fixslow1543:
  %t7287 = call i64 @rt_num_eq(i64 %t7273, i64 %a1)
  br label %fixmerge1544
fixmerge1544:
  %t7288 = phi i64 [ %t7286, %fixfast1542 ], [ %t7287, %fixslow1543 ]
  br label %merge1541
merge1541:
  %t7289 = phi i64 [ 257, %then1539 ], [ %t7288, %fixmerge1544 ]
  br label %merge1535
else1534:
  br label %merge1535
merge1535:
  %t7290 = phi i64 [ %t7289, %merge1541 ], [ 1, %else1534 ]
  %t7291 = icmp ne i64 %t7290, 1
  br i1 %t7291, label %then1545, label %else1546
then1545:
  %t7292 = call i64 @rt_flonum_lit(ptr @.flo.lit.50)
  ret i64 %t7292
else1546:
  %t7293 = call ptr @rt_alloc_words(i64 4)
  %t7294 = ptrtoint ptr %t7293 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1210" to i64), ptr %t7293
  %t7295 = or i64 %t7294, 4
  %t7296 = getelementptr i64, ptr %t7293, i64 1
  store i64 %a0, ptr %t7296
  %t7297 = getelementptr i64, ptr %t7293, i64 2
  store i64 %a1, ptr %t7297
  %t7298 = getelementptr i64, ptr %t7293, i64 3
  store i64 %t7295, ptr %t7298
  %t7299 = musttail call fastcc i64 @"scheme.base:code_1210"(i64 %t7295, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7299
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7304 = icmp eq i64 %argc, 2
  br i1 %t7304, label %argok1548, label %arityerr1547
arityerr1547:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1548:
  %t7305 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7305)
  %t7306 = and i64 %t7305, -8
  %t7307 = inttoptr i64 %t7306 to ptr
  %t7308 = load i64, ptr %t7307
  %t7309 = inttoptr i64 %t7308 to ptr
  %t7310 = call fastcc i64%t7309(i64 %t7305, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7311 = call i64 @rt_exact_to_inexact(i64 %t7310)
  %t7312 = or i64 %t7311, %a1
  %t7313 = and i64 %t7312, 7
  %t7314 = icmp eq i64 %t7313, 0
  br i1 %t7314, label %fixfast1549, label %fixslow1550
fixfast1549:
  %t7315 = icmp slt i64 %t7311, %a1
  %t7316 = select i1 %t7315, i64 257, i64 1
  br label %fixmerge1551
fixslow1550:
  %t7317 = call i64 @rt_lt(i64 %t7311, i64 %a1)
  br label %fixmerge1551
fixmerge1551:
  %t7318 = phi i64 [ %t7316, %fixfast1549 ], [ %t7317, %fixslow1550 ]
  %t7319 = icmp ne i64 %t7318, 1
  br i1 %t7319, label %then1552, label %else1553
then1552:
  br label %merge1554
else1553:
  %t7320 = or i64 %t7311, %a1
  %t7321 = and i64 %t7320, 7
  %t7322 = icmp eq i64 %t7321, 0
  br i1 %t7322, label %fixfast1555, label %fixslow1556
fixfast1555:
  %t7323 = icmp eq i64 %t7311, %a1
  %t7324 = select i1 %t7323, i64 257, i64 1
  br label %fixmerge1557
fixslow1556:
  %t7325 = call i64 @rt_num_eq(i64 %t7311, i64 %a1)
  br label %fixmerge1557
fixmerge1557:
  %t7326 = phi i64 [ %t7324, %fixfast1555 ], [ %t7325, %fixslow1556 ]
  br label %merge1554
merge1554:
  %t7327 = phi i64 [ 257, %then1552 ], [ %t7326, %fixmerge1557 ]
  %t7328 = icmp ne i64 %t7327, 1
  br i1 %t7328, label %then1558, label %else1559
then1558:
  ret i64 %t7310
else1559:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7333 = icmp eq i64 %argc, 1
  br i1 %t7333, label %argok1561, label %arityerr1560
arityerr1560:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1561:
  %t7334 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7334)
  %t7335 = and i64 %t7334, -8
  %t7336 = inttoptr i64 %t7335 to ptr
  %t7337 = load i64, ptr %t7336
  %t7338 = inttoptr i64 %t7337 to ptr
  %t7339 = call fastcc i64%t7338(i64 %t7334, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7340 = call i64 @rt_inexact_to_exact(i64 %t7339)
  %t7341 = call i64 @rt_exact_to_inexact(i64 %t7340)
  %t7342 = or i64 %t7341, %a0
  %t7343 = and i64 %t7342, 7
  %t7344 = icmp eq i64 %t7343, 0
  br i1 %t7344, label %fixfast1562, label %fixslow1563
fixfast1562:
  %t7345 = icmp slt i64 %t7341, %a0
  %t7346 = select i1 %t7345, i64 257, i64 1
  br label %fixmerge1564
fixslow1563:
  %t7347 = call i64 @rt_lt(i64 %t7341, i64 %a0)
  br label %fixmerge1564
fixmerge1564:
  %t7348 = phi i64 [ %t7346, %fixfast1562 ], [ %t7347, %fixslow1563 ]
  %t7349 = icmp ne i64 %t7348, 1
  br i1 %t7349, label %then1565, label %else1566
then1565:
  %t7350 = or i64 %t7340, 8
  %t7351 = and i64 %t7350, 7
  %t7352 = icmp eq i64 %t7351, 0
  br i1 %t7352, label %fixfast1567, label %fixslow1568
fixfast1567:
  %t7353 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7340, i64 8)
  %t7354 = extractvalue {i64, i1} %t7353, 0
  %t7355 = extractvalue {i64, i1} %t7353, 1
  br i1 %t7355, label %fixslow1568, label %fixmerge1569
fixslow1568:
  %t7356 = call i64 @rt_add(i64 %t7340, i64 8)
  br label %fixmerge1569
fixmerge1569:
  %t7357 = phi i64 [ %t7354, %fixfast1567 ], [ %t7356, %fixslow1568 ]
  ret i64 %t7357
else1566:
  ret i64 %t7340
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7362 = icmp sge i64 %argc, 0
  br i1 %t7362, label %argok1571, label %arityerr1570
arityerr1570:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1571:
  %t7363 = call ptr @rt_alloc_words(i64 8)
  %t7364 = getelementptr i64, ptr %t7363, i64 0
  store i64 %a0, ptr %t7364
  %t7365 = getelementptr i64, ptr %t7363, i64 1
  store i64 %a1, ptr %t7365
  %t7366 = getelementptr i64, ptr %t7363, i64 2
  store i64 %a2, ptr %t7366
  %t7367 = getelementptr i64, ptr %t7363, i64 3
  store i64 %a3, ptr %t7367
  %t7368 = getelementptr i64, ptr %t7363, i64 4
  store i64 %a4, ptr %t7368
  %t7369 = getelementptr i64, ptr %t7363, i64 5
  store i64 %a5, ptr %t7369
  %t7370 = getelementptr i64, ptr %t7363, i64 6
  store i64 %a6, ptr %t7370
  %t7371 = getelementptr i64, ptr %t7363, i64 7
  store i64 %a7, ptr %t7371
  %t7372 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7363, ptr %overflow)
  %t7373 = call i64 @rt_pair_p(i64 %t7372)
  %t7374 = icmp ne i64 %t7373, 1
  br i1 %t7374, label %then1572, label %else1573
then1572:
  %t7375 = call i64 @rt_cdr(i64 %t7372)
  %t7376 = call i64 @rt_null_p(i64 %t7375)
  br label %merge1574
else1573:
  br label %merge1574
merge1574:
  %t7377 = phi i64 [ %t7376, %then1572 ], [ 1, %else1573 ]
  %t7378 = icmp ne i64 %t7377, 1
  br i1 %t7378, label %then1575, label %else1576
then1575:
  %t7379 = call i64 @rt_car(i64 %t7372)
  ret i64 %t7379
else1576:
  %t7380 = call i64 @rt_list_to_mv(i64 %t7372)
  ret i64 %t7380
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7381 = call i64 @rt_pair_p(i64 2)
  %t7382 = icmp ne i64 %t7381, 1
  br i1 %t7382, label %then1577, label %else1578
then1577:
  %t7383 = call i64 @rt_cdr(i64 2)
  %t7384 = call i64 @rt_null_p(i64 %t7383)
  br label %merge1579
else1578:
  br label %merge1579
merge1579:
  %t7385 = phi i64 [ %t7384, %then1577 ], [ 1, %else1578 ]
  %t7386 = icmp ne i64 %t7385, 1
  br i1 %t7386, label %then1580, label %else1581
then1580:
  %t7387 = call i64 @rt_car(i64 2)
  ret i64 %t7387
else1581:
  %t7388 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7388
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7393 = icmp eq i64 %argc, 2
  br i1 %t7393, label %argok1583, label %arityerr1582
arityerr1582:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1583:
  call void @rt_check_callable(i64 %a0)
  %t7394 = and i64 %a0, -8
  %t7395 = inttoptr i64 %t7394 to ptr
  %t7396 = load i64, ptr %t7395
  %t7397 = inttoptr i64 %t7396 to ptr
  %t7398 = call fastcc i64%t7397(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7399 = call i64 @rt_mv_p(i64 %t7398)
  %t7400 = icmp ne i64 %t7399, 1
  br i1 %t7400, label %then1584, label %else1585
then1584:
  %t7401 = call i64 @rt_mv_to_list(i64 %t7398)
  call void @rt_check_callable(i64 %a1)
  %t7402 = and i64 %a1, -8
  %t7403 = inttoptr i64 %t7402 to ptr
  %t7404 = load i64, ptr %t7403
  %t7405 = inttoptr i64 %t7404 to ptr
  %t7406 = call i64 @rt_list_length(i64 %t7401)
  %t7407 = add i64 0, %t7406
  %t7408 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7401, i64 8)
  %t7420 = getelementptr i64, ptr %t7408, i64 0
  %t7412 = load i64, ptr %t7420
  %t7421 = getelementptr i64, ptr %t7408, i64 1
  %t7413 = load i64, ptr %t7421
  %t7422 = getelementptr i64, ptr %t7408, i64 2
  %t7414 = load i64, ptr %t7422
  %t7423 = getelementptr i64, ptr %t7408, i64 3
  %t7415 = load i64, ptr %t7423
  %t7424 = getelementptr i64, ptr %t7408, i64 4
  %t7416 = load i64, ptr %t7424
  %t7425 = getelementptr i64, ptr %t7408, i64 5
  %t7417 = load i64, ptr %t7425
  %t7426 = getelementptr i64, ptr %t7408, i64 6
  %t7418 = load i64, ptr %t7426
  %t7427 = getelementptr i64, ptr %t7408, i64 7
  %t7419 = load i64, ptr %t7427
  %t7409 = icmp sgt i64 %t7407, 8
  %t7410 = getelementptr i64, ptr %t7408, i64 8
  %t7411 = select i1 %t7409, ptr %t7410, ptr null
  %t7428 = musttail call fastcc i64 %t7405(i64 %a1, i64 %t7407, i64 %t7412, i64 %t7413, i64 %t7414, i64 %t7415, i64 %t7416, i64 %t7417, i64 %t7418, i64 %t7419, ptr %t7411)
  ret i64 %t7428
else1585:
  call void @rt_check_callable(i64 %a1)
  %t7429 = and i64 %a1, -8
  %t7430 = inttoptr i64 %t7429 to ptr
  %t7431 = load i64, ptr %t7430
  %t7432 = inttoptr i64 %t7431 to ptr
  %t7433 = musttail call fastcc i64 %t7432(i64 %a1, i64 1, i64 %t7398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7433
}

define fastcc i64 @"scheme.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7440 = icmp eq i64 %argc, 0
  br i1 %t7440, label %argok1587, label %arityerr1586
arityerr1586:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1587:
  %t7441 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7442 = call i64 @rt_make_vector(i64 %t7441, i64 2)
  %t7443 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7443)
  %t7444 = and i64 %t7443, -8
  %t7445 = inttoptr i64 %t7444 to ptr
  %t7446 = load i64, ptr %t7445
  %t7447 = inttoptr i64 %t7446 to ptr
  %t7448 = call fastcc i64%t7447(i64 %t7443, i64 3, i64 0, i64 %t7442, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7449 = call i64 @rt_make_hash_table(i64 %t7448)
  ret i64 %t7449
}

define fastcc i64 @"scheme.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7454 = icmp eq i64 %argc, 0
  br i1 %t7454, label %argok1589, label %arityerr1588
arityerr1588:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1589:
  %t7455 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7456 = call i64 @rt_make_vector(i64 %t7455, i64 2)
  %t7457 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7457)
  %t7458 = and i64 %t7457, -8
  %t7459 = inttoptr i64 %t7458 to ptr
  %t7460 = load i64, ptr %t7459
  %t7461 = inttoptr i64 %t7460 to ptr
  %t7462 = call fastcc i64%t7461(i64 %t7457, i64 3, i64 0, i64 %t7456, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7463 = call i64 @rt_make_hash_table(i64 %t7462)
  ret i64 %t7463
}

define fastcc i64 @"scheme.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7468 = icmp eq i64 %argc, 1
  br i1 %t7468, label %argok1591, label %arityerr1590
arityerr1590:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1591:
  %t7469 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t7469
}

define fastcc i64 @"scheme.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7474 = icmp eq i64 %argc, 1
  br i1 %t7474, label %argok1593, label %arityerr1592
arityerr1592:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1593:
  %t7475 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7476 = call i64 @rt_vector_ref(i64 %t7475, i64 0)
  ret i64 %t7476
}

define fastcc i64 @"scheme.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7481 = icmp eq i64 %argc, 1
  br i1 %t7481, label %argok1595, label %arityerr1594
arityerr1594:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1595:
  %t7482 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7483 = call i64 @rt_vector_ref(i64 %t7482, i64 8)
  ret i64 %t7483
}

define fastcc i64 @"scheme.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7488 = icmp eq i64 %argc, 1
  br i1 %t7488, label %argok1597, label %arityerr1596
arityerr1596:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1597:
  %t7489 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7490 = call i64 @rt_vector_ref(i64 %t7489, i64 16)
  ret i64 %t7490
}

define fastcc i64 @"scheme.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7495 = icmp eq i64 %argc, 2
  br i1 %t7495, label %argok1599, label %arityerr1598
arityerr1598:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1599:
  %t7496 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7497 = call i64 @rt_vector_set(i64 %t7496, i64 0, i64 %a1)
  ret i64 %t7497
}

define fastcc i64 @"scheme.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7502 = icmp eq i64 %argc, 2
  br i1 %t7502, label %argok1601, label %arityerr1600
arityerr1600:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1601:
  %t7503 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7504 = call i64 @rt_vector_set(i64 %t7503, i64 8, i64 %a1)
  ret i64 %t7504
}

define fastcc i64 @"scheme.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7509 = icmp eq i64 %argc, 2
  br i1 %t7509, label %argok1603, label %arityerr1602
arityerr1602:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1603:
  %t7510 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7510)
  %t7511 = and i64 %t7510, -8
  %t7512 = inttoptr i64 %t7511 to ptr
  %t7513 = load i64, ptr %t7512
  %t7514 = inttoptr i64 %t7513 to ptr
  %t7515 = call fastcc i64%t7514(i64 %t7510, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7516 = icmp ne i64 %t7515, 1
  br i1 %t7516, label %then1604, label %else1605
then1604:
  %t7517 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t7517
else1605:
  %t7518 = call i64 @rt_hash(i64 %a1)
  ret i64 %t7518
}

define fastcc i64 @"scheme.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7523 = icmp eq i64 %argc, 3
  br i1 %t7523, label %argok1607, label %arityerr1606
arityerr1606:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1607:
  %t7524 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7524)
  %t7525 = and i64 %t7524, -8
  %t7526 = inttoptr i64 %t7525 to ptr
  %t7527 = load i64, ptr %t7526
  %t7528 = inttoptr i64 %t7527 to ptr
  %t7529 = call fastcc i64%t7528(i64 %t7524, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7530 = icmp ne i64 %t7529, 1
  br i1 %t7530, label %then1608, label %else1609
then1608:
  %t7531 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t7531
else1609:
  %t7532 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t7532
}

define fastcc i64 @"scheme.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7537 = icmp eq i64 %argc, 3
  br i1 %t7537, label %argok1611, label %arityerr1610
arityerr1610:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1611:
  %t7538 = load i64, ptr @"scheme.base:%ht-hash"
  call void @rt_check_callable(i64 %t7538)
  %t7539 = and i64 %t7538, -8
  %t7540 = inttoptr i64 %t7539 to ptr
  %t7541 = load i64, ptr %t7540
  %t7542 = inttoptr i64 %t7541 to ptr
  %t7543 = call fastcc i64%t7542(i64 %t7538, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7544 = call i64 @rt_remainder(i64 %t7543, i64 %a2)
  ret i64 %t7544
}

define fastcc i64 @"scheme.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7549 = icmp eq i64 %argc, 3
  br i1 %t7549, label %argok1613, label %arityerr1612
arityerr1612:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1613:
  %t7550 = call i64 @rt_null_p(i64 %a2)
  %t7551 = icmp ne i64 %t7550, 1
  br i1 %t7551, label %then1614, label %else1615
then1614:
  ret i64 1
else1615:
  %t7552 = call i64 @rt_car(i64 %a2)
  %t7553 = call i64 @rt_car(i64 %t7552)
  %t7554 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7554)
  %t7555 = and i64 %t7554, -8
  %t7556 = inttoptr i64 %t7555 to ptr
  %t7557 = load i64, ptr %t7556
  %t7558 = inttoptr i64 %t7557 to ptr
  %t7559 = call fastcc i64%t7558(i64 %t7554, i64 3, i64 %a0, i64 %a1, i64 %t7553, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7560 = icmp ne i64 %t7559, 1
  br i1 %t7560, label %then1616, label %else1617
then1616:
  %t7561 = call i64 @rt_car(i64 %a2)
  ret i64 %t7561
else1617:
  %t7562 = call i64 @rt_cdr(i64 %a2)
  %t7563 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7563)
  %t7564 = and i64 %t7563, -8
  %t7565 = inttoptr i64 %t7564 to ptr
  %t7566 = load i64, ptr %t7565
  %t7567 = inttoptr i64 %t7566 to ptr
  %t7568 = musttail call fastcc i64 %t7567(i64 %t7563, i64 3, i64 %a0, i64 %a1, i64 %t7562, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7568
}

define fastcc i64 @"scheme.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7573 = icmp eq i64 %argc, 3
  br i1 %t7573, label %argok1619, label %arityerr1618
arityerr1618:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1619:
  %t7574 = call i64 @rt_null_p(i64 %a2)
  %t7575 = icmp ne i64 %t7574, 1
  br i1 %t7575, label %then1620, label %else1621
then1620:
  ret i64 2
else1621:
  %t7576 = call i64 @rt_car(i64 %a2)
  %t7577 = call i64 @rt_car(i64 %t7576)
  %t7578 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7578)
  %t7579 = and i64 %t7578, -8
  %t7580 = inttoptr i64 %t7579 to ptr
  %t7581 = load i64, ptr %t7580
  %t7582 = inttoptr i64 %t7581 to ptr
  %t7583 = call fastcc i64%t7582(i64 %t7578, i64 3, i64 %a0, i64 %a1, i64 %t7577, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7584 = icmp ne i64 %t7583, 1
  br i1 %t7584, label %then1622, label %else1623
then1622:
  %t7585 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t7585
else1623:
  %t7586 = call i64 @rt_car(i64 %a2)
  %t7587 = call i64 @rt_cdr(i64 %a2)
  %t7588 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7588)
  %t7589 = and i64 %t7588, -8
  %t7590 = inttoptr i64 %t7589 to ptr
  %t7591 = load i64, ptr %t7590
  %t7592 = inttoptr i64 %t7591 to ptr
  %t7593 = call fastcc i64%t7592(i64 %t7588, i64 3, i64 %a0, i64 %a1, i64 %t7587, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7594 = call i64 @rt_cons(i64 %t7586, i64 %t7593)
  ret i64 %t7594
}

define fastcc i64 @"scheme.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7599 = icmp eq i64 %argc, 3
  br i1 %t7599, label %argok1625, label %arityerr1624
arityerr1624:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1625:
  %t7600 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7600)
  %t7601 = and i64 %t7600, -8
  %t7602 = inttoptr i64 %t7601 to ptr
  %t7603 = load i64, ptr %t7602
  %t7604 = inttoptr i64 %t7603 to ptr
  %t7605 = call fastcc i64%t7604(i64 %t7600, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7606 = call i64 @rt_vector_length(i64 %t7605)
  %t7607 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7607)
  %t7608 = and i64 %t7607, -8
  %t7609 = inttoptr i64 %t7608 to ptr
  %t7610 = load i64, ptr %t7609
  %t7611 = inttoptr i64 %t7610 to ptr
  %t7612 = call fastcc i64%t7611(i64 %t7607, i64 3, i64 %a0, i64 %a1, i64 %t7606, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7613 = call i64 @rt_vector_ref(i64 %t7605, i64 %t7612)
  %t7614 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7614)
  %t7615 = and i64 %t7614, -8
  %t7616 = inttoptr i64 %t7615 to ptr
  %t7617 = load i64, ptr %t7616
  %t7618 = inttoptr i64 %t7617 to ptr
  %t7619 = call fastcc i64%t7618(i64 %t7614, i64 3, i64 %a0, i64 %a1, i64 %t7613, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7620 = icmp ne i64 %t7619, 1
  br i1 %t7620, label %then1626, label %else1627
then1626:
  %t7621 = call i64 @rt_cdr(i64 %t7619)
  ret i64 %t7621
else1627:
  ret i64 %a2
}

define fastcc i64 @"scheme.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7626 = icmp eq i64 %argc, 2
  br i1 %t7626, label %argok1629, label %arityerr1628
arityerr1628:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1629:
  %t7627 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7627)
  %t7628 = and i64 %t7627, -8
  %t7629 = inttoptr i64 %t7628 to ptr
  %t7630 = load i64, ptr %t7629
  %t7631 = inttoptr i64 %t7630 to ptr
  %t7632 = call fastcc i64%t7631(i64 %t7627, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7633 = call i64 @rt_vector_length(i64 %t7632)
  %t7634 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7634)
  %t7635 = and i64 %t7634, -8
  %t7636 = inttoptr i64 %t7635 to ptr
  %t7637 = load i64, ptr %t7636
  %t7638 = inttoptr i64 %t7637 to ptr
  %t7639 = call fastcc i64%t7638(i64 %t7634, i64 3, i64 %a0, i64 %a1, i64 %t7633, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7640 = call i64 @rt_vector_ref(i64 %t7632, i64 %t7639)
  %t7641 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7641)
  %t7642 = and i64 %t7641, -8
  %t7643 = inttoptr i64 %t7642 to ptr
  %t7644 = load i64, ptr %t7643
  %t7645 = inttoptr i64 %t7644 to ptr
  %t7646 = call fastcc i64%t7645(i64 %t7641, i64 3, i64 %a0, i64 %a1, i64 %t7640, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7647 = icmp ne i64 %t7646, 1
  br i1 %t7647, label %then1630, label %else1631
then1630:
  ret i64 257
else1631:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7652 = icmp eq i64 %argc, 2
  br i1 %t7652, label %argok1633, label %arityerr1632
arityerr1632:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1633:
  %t7653 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7653)
  %t7654 = and i64 %t7653, -8
  %t7655 = inttoptr i64 %t7654 to ptr
  %t7656 = load i64, ptr %t7655
  %t7657 = inttoptr i64 %t7656 to ptr
  %t7658 = call fastcc i64%t7657(i64 %t7653, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7659 = call i64 @rt_vector_length(i64 %t7658)
  %t7660 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7660)
  %t7661 = and i64 %t7660, -8
  %t7662 = inttoptr i64 %t7661 to ptr
  %t7663 = load i64, ptr %t7662
  %t7664 = inttoptr i64 %t7663 to ptr
  %t7665 = call fastcc i64%t7664(i64 %t7660, i64 3, i64 %a0, i64 %a1, i64 %t7659, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7666 = call i64 @rt_vector_ref(i64 %t7658, i64 %t7665)
  %t7667 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7667)
  %t7668 = and i64 %t7667, -8
  %t7669 = inttoptr i64 %t7668 to ptr
  %t7670 = load i64, ptr %t7669
  %t7671 = inttoptr i64 %t7670 to ptr
  %t7672 = call fastcc i64%t7671(i64 %t7667, i64 3, i64 %a0, i64 %a1, i64 %t7666, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7673 = icmp ne i64 %t7672, 1
  br i1 %t7673, label %then1634, label %else1635
then1634:
  %t7674 = call i64 @rt_cdr(i64 %t7672)
  ret i64 %t7674
else1635:
  %t7675 = call i64 @rt_make_string(ptr @.str.lit.51, i64 29)
  %t7676 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7676)
  %t7677 = and i64 %t7676, -8
  %t7678 = inttoptr i64 %t7677 to ptr
  %t7679 = load i64, ptr %t7678
  %t7680 = inttoptr i64 %t7679 to ptr
  %t7681 = musttail call fastcc i64 %t7680(i64 %t7676, i64 2, i64 %t7675, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7681
}

define fastcc i64 @"scheme.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7686 = icmp eq i64 %argc, 3
  br i1 %t7686, label %argok1637, label %arityerr1636
arityerr1636:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1637:
  %t7687 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7687)
  %t7688 = and i64 %t7687, -8
  %t7689 = inttoptr i64 %t7688 to ptr
  %t7690 = load i64, ptr %t7689
  %t7691 = inttoptr i64 %t7690 to ptr
  %t7692 = call fastcc i64%t7691(i64 %t7687, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7693 = call i64 @rt_vector_length(i64 %t7692)
  %t7694 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7694)
  %t7695 = and i64 %t7694, -8
  %t7696 = inttoptr i64 %t7695 to ptr
  %t7697 = load i64, ptr %t7696
  %t7698 = inttoptr i64 %t7697 to ptr
  %t7699 = call fastcc i64%t7698(i64 %t7694, i64 3, i64 %a0, i64 %a1, i64 %t7693, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7700 = call i64 @rt_vector_ref(i64 %t7692, i64 %t7699)
  %t7701 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7701)
  %t7702 = and i64 %t7701, -8
  %t7703 = inttoptr i64 %t7702 to ptr
  %t7704 = load i64, ptr %t7703
  %t7705 = inttoptr i64 %t7704 to ptr
  %t7706 = call fastcc i64%t7705(i64 %t7701, i64 3, i64 %a0, i64 %a1, i64 %t7700, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7707 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t7708 = icmp ne i64 %t7706, 1
  br i1 %t7708, label %then1638, label %else1639
then1638:
  %t7709 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7709)
  %t7710 = and i64 %t7709, -8
  %t7711 = inttoptr i64 %t7710 to ptr
  %t7712 = load i64, ptr %t7711
  %t7713 = inttoptr i64 %t7712 to ptr
  %t7714 = call fastcc i64%t7713(i64 %t7709, i64 3, i64 %a0, i64 %a1, i64 %t7700, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1640
else1639:
  br label %merge1640
merge1640:
  %t7715 = phi i64 [ %t7714, %then1638 ], [ %t7700, %else1639 ]
  %t7716 = call i64 @rt_cons(i64 %t7707, i64 %t7715)
  %t7717 = call i64 @rt_vector_set(i64 %t7692, i64 %t7699, i64 %t7716)
  %t7718 = icmp ne i64 %t7706, 1
  br i1 %t7718, label %then1641, label %else1642
then1641:
  ret i64 1
else1642:
  %t7719 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7719)
  %t7720 = and i64 %t7719, -8
  %t7721 = inttoptr i64 %t7720 to ptr
  %t7722 = load i64, ptr %t7721
  %t7723 = inttoptr i64 %t7722 to ptr
  %t7724 = call fastcc i64%t7723(i64 %t7719, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7725 = or i64 %t7724, 8
  %t7726 = and i64 %t7725, 7
  %t7727 = icmp eq i64 %t7726, 0
  br i1 %t7727, label %fixfast1643, label %fixslow1644
fixfast1643:
  %t7728 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7724, i64 8)
  %t7729 = extractvalue {i64, i1} %t7728, 0
  %t7730 = extractvalue {i64, i1} %t7728, 1
  br i1 %t7730, label %fixslow1644, label %fixmerge1645
fixslow1644:
  %t7731 = call i64 @rt_add(i64 %t7724, i64 8)
  br label %fixmerge1645
fixmerge1645:
  %t7732 = phi i64 [ %t7729, %fixfast1643 ], [ %t7731, %fixslow1644 ]
  %t7733 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7733)
  %t7734 = and i64 %t7733, -8
  %t7735 = inttoptr i64 %t7734 to ptr
  %t7736 = load i64, ptr %t7735
  %t7737 = inttoptr i64 %t7736 to ptr
  %t7738 = call fastcc i64%t7737(i64 %t7733, i64 2, i64 %a0, i64 %t7732, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7739 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7739)
  %t7740 = and i64 %t7739, -8
  %t7741 = inttoptr i64 %t7740 to ptr
  %t7742 = load i64, ptr %t7741
  %t7743 = inttoptr i64 %t7742 to ptr
  %t7744 = call fastcc i64%t7743(i64 %t7739, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7745 = load i64, ptr @"scheme.base:%ht-load-factor"
  %t7746 = or i64 %t7745, %t7693
  %t7747 = and i64 %t7746, 7
  %t7748 = icmp eq i64 %t7747, 0
  br i1 %t7748, label %fixfast1646, label %fixslow1647
fixfast1646:
  %t7749 = ashr i64 %t7745, 3
  %t7750 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7749, i64 %t7693)
  %t7751 = extractvalue {i64, i1} %t7750, 0
  %t7752 = extractvalue {i64, i1} %t7750, 1
  br i1 %t7752, label %fixslow1647, label %fixmerge1648
fixslow1647:
  %t7753 = call i64 @rt_mul(i64 %t7745, i64 %t7693)
  br label %fixmerge1648
fixmerge1648:
  %t7754 = phi i64 [ %t7751, %fixfast1646 ], [ %t7753, %fixslow1647 ]
  %t7755 = or i64 %t7754, %t7744
  %t7756 = and i64 %t7755, 7
  %t7757 = icmp eq i64 %t7756, 0
  br i1 %t7757, label %fixfast1649, label %fixslow1650
fixfast1649:
  %t7758 = icmp slt i64 %t7754, %t7744
  %t7759 = select i1 %t7758, i64 257, i64 1
  br label %fixmerge1651
fixslow1650:
  %t7760 = call i64 @rt_lt(i64 %t7754, i64 %t7744)
  br label %fixmerge1651
fixmerge1651:
  %t7761 = phi i64 [ %t7759, %fixfast1649 ], [ %t7760, %fixslow1650 ]
  %t7762 = icmp ne i64 %t7761, 1
  br i1 %t7762, label %then1652, label %else1653
then1652:
  %t7763 = load i64, ptr @"scheme.base:%ht-grow!"
  call void @rt_check_callable(i64 %t7763)
  %t7764 = and i64 %t7763, -8
  %t7765 = inttoptr i64 %t7764 to ptr
  %t7766 = load i64, ptr %t7765
  %t7767 = inttoptr i64 %t7766 to ptr
  %t7768 = musttail call fastcc i64 %t7767(i64 %t7763, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7768
else1653:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7773 = icmp eq i64 %argc, 2
  br i1 %t7773, label %argok1655, label %arityerr1654
arityerr1654:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1655:
  %t7774 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7774)
  %t7775 = and i64 %t7774, -8
  %t7776 = inttoptr i64 %t7775 to ptr
  %t7777 = load i64, ptr %t7776
  %t7778 = inttoptr i64 %t7777 to ptr
  %t7779 = call fastcc i64%t7778(i64 %t7774, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7780 = call i64 @rt_vector_length(i64 %t7779)
  %t7781 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7781)
  %t7782 = and i64 %t7781, -8
  %t7783 = inttoptr i64 %t7782 to ptr
  %t7784 = load i64, ptr %t7783
  %t7785 = inttoptr i64 %t7784 to ptr
  %t7786 = call fastcc i64%t7785(i64 %t7781, i64 3, i64 %a0, i64 %a1, i64 %t7780, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7787 = call i64 @rt_vector_ref(i64 %t7779, i64 %t7786)
  %t7788 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7788)
  %t7789 = and i64 %t7788, -8
  %t7790 = inttoptr i64 %t7789 to ptr
  %t7791 = load i64, ptr %t7790
  %t7792 = inttoptr i64 %t7791 to ptr
  %t7793 = call fastcc i64%t7792(i64 %t7788, i64 3, i64 %a0, i64 %a1, i64 %t7787, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7794 = icmp ne i64 %t7793, 1
  br i1 %t7794, label %then1656, label %else1657
then1656:
  %t7795 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7795)
  %t7796 = and i64 %t7795, -8
  %t7797 = inttoptr i64 %t7796 to ptr
  %t7798 = load i64, ptr %t7797
  %t7799 = inttoptr i64 %t7798 to ptr
  %t7800 = call fastcc i64%t7799(i64 %t7795, i64 3, i64 %a0, i64 %a1, i64 %t7787, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7801 = call i64 @rt_vector_set(i64 %t7779, i64 %t7786, i64 %t7800)
  %t7802 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7802)
  %t7803 = and i64 %t7802, -8
  %t7804 = inttoptr i64 %t7803 to ptr
  %t7805 = load i64, ptr %t7804
  %t7806 = inttoptr i64 %t7805 to ptr
  %t7807 = call fastcc i64%t7806(i64 %t7802, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7808 = or i64 %t7807, 8
  %t7809 = and i64 %t7808, 7
  %t7810 = icmp eq i64 %t7809, 0
  br i1 %t7810, label %fixfast1658, label %fixslow1659
fixfast1658:
  %t7811 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7807, i64 8)
  %t7812 = extractvalue {i64, i1} %t7811, 0
  %t7813 = extractvalue {i64, i1} %t7811, 1
  br i1 %t7813, label %fixslow1659, label %fixmerge1660
fixslow1659:
  %t7814 = call i64 @rt_sub(i64 %t7807, i64 8)
  br label %fixmerge1660
fixmerge1660:
  %t7815 = phi i64 [ %t7812, %fixfast1658 ], [ %t7814, %fixslow1659 ]
  %t7816 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7816)
  %t7817 = and i64 %t7816, -8
  %t7818 = inttoptr i64 %t7817 to ptr
  %t7819 = load i64, ptr %t7818
  %t7820 = inttoptr i64 %t7819 to ptr
  %t7821 = musttail call fastcc i64 %t7820(i64 %t7816, i64 2, i64 %a0, i64 %t7815, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7821
else1657:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1313"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7826 = icmp eq i64 %argc, 1
  br i1 %t7826, label %argok1662, label %arityerr1661
arityerr1661:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1662:
  %t7827 = call i64 @rt_null_p(i64 %a0)
  %t7828 = icmp ne i64 %t7827, 1
  br i1 %t7828, label %then1663, label %else1664
then1663:
  ret i64 1
else1664:
  %t7829 = call i64 @rt_car(i64 %a0)
  %t7830 = and i64 %self, -8
  %t7831 = inttoptr i64 %t7830 to ptr
  %t7832 = getelementptr i64, ptr %t7831, i64 1
  %t7833 = load i64, ptr %t7832
  %t7834 = call i64 @rt_car(i64 %t7829)
  %t7835 = and i64 %self, -8
  %t7836 = inttoptr i64 %t7835 to ptr
  %t7837 = getelementptr i64, ptr %t7836, i64 2
  %t7838 = load i64, ptr %t7837
  %t7839 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7839)
  %t7840 = and i64 %t7839, -8
  %t7841 = inttoptr i64 %t7840 to ptr
  %t7842 = load i64, ptr %t7841
  %t7843 = inttoptr i64 %t7842 to ptr
  %t7844 = call fastcc i64%t7843(i64 %t7839, i64 3, i64 %t7833, i64 %t7834, i64 %t7838, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7845 = and i64 %self, -8
  %t7846 = inttoptr i64 %t7845 to ptr
  %t7847 = getelementptr i64, ptr %t7846, i64 3
  %t7848 = load i64, ptr %t7847
  %t7849 = and i64 %self, -8
  %t7850 = inttoptr i64 %t7849 to ptr
  %t7851 = getelementptr i64, ptr %t7850, i64 3
  %t7852 = load i64, ptr %t7851
  %t7853 = call i64 @rt_vector_ref(i64 %t7852, i64 %t7844)
  %t7854 = call i64 @rt_cons(i64 %t7829, i64 %t7853)
  %t7855 = call i64 @rt_vector_set(i64 %t7848, i64 %t7844, i64 %t7854)
  %t7856 = call i64 @rt_cdr(i64 %a0)
  %t7857 = musttail call fastcc i64 @"scheme.base:code_1313"(i64 %self, i64 1, i64 %t7856, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7857
}

define fastcc i64 @"scheme.base:code_1311"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7858 = icmp eq i64 %argc, 1
  br i1 %t7858, label %argok1666, label %arityerr1665
arityerr1665:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1666:
  %t7859 = and i64 %self, -8
  %t7860 = inttoptr i64 %t7859 to ptr
  %t7861 = getelementptr i64, ptr %t7860, i64 1
  %t7862 = load i64, ptr %t7861
  %t7863 = call i64 @rt_vector_length(i64 %t7862)
  %t7864 = or i64 %a0, %t7863
  %t7865 = and i64 %t7864, 7
  %t7866 = icmp eq i64 %t7865, 0
  br i1 %t7866, label %fixfast1667, label %fixslow1668
fixfast1667:
  %t7867 = icmp slt i64 %a0, %t7863
  %t7868 = select i1 %t7867, i64 257, i64 1
  br label %fixmerge1669
fixslow1668:
  %t7869 = call i64 @rt_lt(i64 %a0, i64 %t7863)
  br label %fixmerge1669
fixmerge1669:
  %t7870 = phi i64 [ %t7868, %fixfast1667 ], [ %t7869, %fixslow1668 ]
  %t7871 = icmp ne i64 %t7870, 1
  br i1 %t7871, label %then1670, label %else1671
then1670:
  %t7872 = call ptr @rt_alloc_words(i64 5)
  %t7873 = ptrtoint ptr %t7872 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1313" to i64), ptr %t7872
  %t7874 = or i64 %t7873, 4
  %t7875 = and i64 %self, -8
  %t7876 = inttoptr i64 %t7875 to ptr
  %t7877 = getelementptr i64, ptr %t7876, i64 2
  %t7878 = load i64, ptr %t7877
  %t7879 = getelementptr i64, ptr %t7872, i64 1
  store i64 %t7878, ptr %t7879
  %t7880 = and i64 %self, -8
  %t7881 = inttoptr i64 %t7880 to ptr
  %t7882 = getelementptr i64, ptr %t7881, i64 3
  %t7883 = load i64, ptr %t7882
  %t7884 = getelementptr i64, ptr %t7872, i64 2
  store i64 %t7883, ptr %t7884
  %t7885 = and i64 %self, -8
  %t7886 = inttoptr i64 %t7885 to ptr
  %t7887 = getelementptr i64, ptr %t7886, i64 4
  %t7888 = load i64, ptr %t7887
  %t7889 = getelementptr i64, ptr %t7872, i64 3
  store i64 %t7888, ptr %t7889
  %t7890 = getelementptr i64, ptr %t7872, i64 4
  store i64 %t7874, ptr %t7890
  %t7891 = and i64 %self, -8
  %t7892 = inttoptr i64 %t7891 to ptr
  %t7893 = getelementptr i64, ptr %t7892, i64 1
  %t7894 = load i64, ptr %t7893
  %t7895 = call i64 @rt_vector_ref(i64 %t7894, i64 %a0)
  %t7896 = call fastcc i64 @"scheme.base:code_1313"(i64 %t7874, i64 1, i64 %t7895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7897 = or i64 %a0, 8
  %t7898 = and i64 %t7897, 7
  %t7899 = icmp eq i64 %t7898, 0
  br i1 %t7899, label %fixfast1672, label %fixslow1673
fixfast1672:
  %t7900 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7901 = extractvalue {i64, i1} %t7900, 0
  %t7902 = extractvalue {i64, i1} %t7900, 1
  br i1 %t7902, label %fixslow1673, label %fixmerge1674
fixslow1673:
  %t7903 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1674
fixmerge1674:
  %t7904 = phi i64 [ %t7901, %fixfast1672 ], [ %t7903, %fixslow1673 ]
  %t7905 = musttail call fastcc i64 @"scheme.base:code_1311"(i64 %self, i64 1, i64 %t7904, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7905
else1671:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7906 = icmp eq i64 %argc, 1
  br i1 %t7906, label %argok1676, label %arityerr1675
arityerr1675:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1676:
  %t7907 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7907)
  %t7908 = and i64 %t7907, -8
  %t7909 = inttoptr i64 %t7908 to ptr
  %t7910 = load i64, ptr %t7909
  %t7911 = inttoptr i64 %t7910 to ptr
  %t7912 = call fastcc i64%t7911(i64 %t7907, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7913 = call i64 @rt_vector_length(i64 %t7912)
  %t7914 = or i64 16, %t7913
  %t7915 = and i64 %t7914, 7
  %t7916 = icmp eq i64 %t7915, 0
  br i1 %t7916, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t7917 = ashr i64 16, 3
  %t7918 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7917, i64 %t7913)
  %t7919 = extractvalue {i64, i1} %t7918, 0
  %t7920 = extractvalue {i64, i1} %t7918, 1
  br i1 %t7920, label %fixslow1678, label %fixmerge1679
fixslow1678:
  %t7921 = call i64 @rt_mul(i64 16, i64 %t7913)
  br label %fixmerge1679
fixmerge1679:
  %t7922 = phi i64 [ %t7919, %fixfast1677 ], [ %t7921, %fixslow1678 ]
  %t7923 = call i64 @rt_make_vector(i64 %t7922, i64 2)
  %t7924 = call ptr @rt_alloc_words(i64 6)
  %t7925 = ptrtoint ptr %t7924 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1311" to i64), ptr %t7924
  %t7926 = or i64 %t7925, 4
  %t7927 = getelementptr i64, ptr %t7924, i64 1
  store i64 %t7912, ptr %t7927
  %t7928 = getelementptr i64, ptr %t7924, i64 2
  store i64 %a0, ptr %t7928
  %t7929 = getelementptr i64, ptr %t7924, i64 3
  store i64 %t7922, ptr %t7929
  %t7930 = getelementptr i64, ptr %t7924, i64 4
  store i64 %t7923, ptr %t7930
  %t7931 = getelementptr i64, ptr %t7924, i64 5
  store i64 %t7926, ptr %t7931
  %t7932 = call fastcc i64 @"scheme.base:code_1311"(i64 %t7926, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7933 = load i64, ptr @"scheme.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t7933)
  %t7934 = and i64 %t7933, -8
  %t7935 = inttoptr i64 %t7934 to ptr
  %t7936 = load i64, ptr %t7935
  %t7937 = inttoptr i64 %t7936 to ptr
  %t7938 = musttail call fastcc i64 %t7937(i64 %t7933, i64 2, i64 %a0, i64 %t7923, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7938
}

define fastcc i64 @"scheme.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7943 = icmp eq i64 %argc, 1
  br i1 %t7943, label %argok1681, label %arityerr1680
arityerr1680:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1681:
  %t7944 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7944)
  %t7945 = and i64 %t7944, -8
  %t7946 = inttoptr i64 %t7945 to ptr
  %t7947 = load i64, ptr %t7946
  %t7948 = inttoptr i64 %t7947 to ptr
  %t7949 = musttail call fastcc i64 %t7948(i64 %t7944, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7949
}

define fastcc i64 @"scheme.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7954 = icmp eq i64 %argc, 2
  br i1 %t7954, label %argok1683, label %arityerr1682
arityerr1682:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1683:
  %t7955 = call i64 @rt_null_p(i64 %a0)
  %t7956 = icmp ne i64 %t7955, 1
  br i1 %t7956, label %then1684, label %else1685
then1684:
  ret i64 %a1
else1685:
  %t7957 = call i64 @rt_car(i64 %a0)
  %t7958 = call i64 @rt_car(i64 %t7957)
  %t7959 = call i64 @rt_car(i64 %a0)
  %t7960 = call i64 @rt_cdr(i64 %t7959)
  %t7961 = call i64 @rt_cons(i64 %t7958, i64 %t7960)
  %t7962 = call i64 @rt_cdr(i64 %a0)
  %t7963 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7963)
  %t7964 = and i64 %t7963, -8
  %t7965 = inttoptr i64 %t7964 to ptr
  %t7966 = load i64, ptr %t7965
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = call fastcc i64%t7967(i64 %t7963, i64 2, i64 %t7962, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7969 = call i64 @rt_cons(i64 %t7961, i64 %t7968)
  ret i64 %t7969
}

define fastcc i64 @"scheme.base:code_1328"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7974 = icmp eq i64 %argc, 2
  br i1 %t7974, label %argok1687, label %arityerr1686
arityerr1686:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1687:
  %t7975 = and i64 %self, -8
  %t7976 = inttoptr i64 %t7975 to ptr
  %t7977 = getelementptr i64, ptr %t7976, i64 1
  %t7978 = load i64, ptr %t7977
  %t7979 = call i64 @rt_vector_length(i64 %t7978)
  %t7980 = or i64 %a0, %t7979
  %t7981 = and i64 %t7980, 7
  %t7982 = icmp eq i64 %t7981, 0
  br i1 %t7982, label %fixfast1688, label %fixslow1689
fixfast1688:
  %t7983 = icmp slt i64 %a0, %t7979
  %t7984 = select i1 %t7983, i64 257, i64 1
  br label %fixmerge1690
fixslow1689:
  %t7985 = call i64 @rt_lt(i64 %a0, i64 %t7979)
  br label %fixmerge1690
fixmerge1690:
  %t7986 = phi i64 [ %t7984, %fixfast1688 ], [ %t7985, %fixslow1689 ]
  %t7987 = icmp ne i64 %t7986, 1
  br i1 %t7987, label %then1691, label %else1692
then1691:
  %t7988 = or i64 %a0, 8
  %t7989 = and i64 %t7988, 7
  %t7990 = icmp eq i64 %t7989, 0
  br i1 %t7990, label %fixfast1693, label %fixslow1694
fixfast1693:
  %t7991 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7992 = extractvalue {i64, i1} %t7991, 0
  %t7993 = extractvalue {i64, i1} %t7991, 1
  br i1 %t7993, label %fixslow1694, label %fixmerge1695
fixslow1694:
  %t7994 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1695
fixmerge1695:
  %t7995 = phi i64 [ %t7992, %fixfast1693 ], [ %t7994, %fixslow1694 ]
  %t7996 = and i64 %self, -8
  %t7997 = inttoptr i64 %t7996 to ptr
  %t7998 = getelementptr i64, ptr %t7997, i64 1
  %t7999 = load i64, ptr %t7998
  %t8000 = call i64 @rt_vector_ref(i64 %t7999, i64 %a0)
  %t8001 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t8001)
  %t8002 = and i64 %t8001, -8
  %t8003 = inttoptr i64 %t8002 to ptr
  %t8004 = load i64, ptr %t8003
  %t8005 = inttoptr i64 %t8004 to ptr
  %t8006 = call fastcc i64%t8005(i64 %t8001, i64 2, i64 %t8000, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8007 = musttail call fastcc i64 @"scheme.base:code_1328"(i64 %self, i64 2, i64 %t7995, i64 %t8006, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8007
else1692:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8008 = icmp eq i64 %argc, 1
  br i1 %t8008, label %argok1697, label %arityerr1696
arityerr1696:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1697:
  %t8009 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t8009)
  %t8010 = and i64 %t8009, -8
  %t8011 = inttoptr i64 %t8010 to ptr
  %t8012 = load i64, ptr %t8011
  %t8013 = inttoptr i64 %t8012 to ptr
  %t8014 = call fastcc i64%t8013(i64 %t8009, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8015 = call ptr @rt_alloc_words(i64 3)
  %t8016 = ptrtoint ptr %t8015 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1328" to i64), ptr %t8015
  %t8017 = or i64 %t8016, 4
  %t8018 = getelementptr i64, ptr %t8015, i64 1
  store i64 %t8014, ptr %t8018
  %t8019 = getelementptr i64, ptr %t8015, i64 2
  store i64 %t8017, ptr %t8019
  %t8020 = musttail call fastcc i64 @"scheme.base:code_1328"(i64 %t8017, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8020
}

define fastcc i64 @"scheme.base:code_1333"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8025 = icmp eq i64 %argc, 1
  br i1 %t8025, label %argok1699, label %arityerr1698
arityerr1698:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1699:
  %t8026 = call i64 @rt_car(i64 %a0)
  ret i64 %t8026
}

define fastcc i64 @"scheme.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8027 = icmp eq i64 %argc, 1
  br i1 %t8027, label %argok1701, label %arityerr1700
arityerr1700:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1701:
  %t8028 = call ptr @rt_alloc_words(i64 1)
  %t8029 = ptrtoint ptr %t8028 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1333" to i64), ptr %t8028
  %t8030 = or i64 %t8029, 4
  %t8031 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8031)
  %t8032 = and i64 %t8031, -8
  %t8033 = inttoptr i64 %t8032 to ptr
  %t8034 = load i64, ptr %t8033
  %t8035 = inttoptr i64 %t8034 to ptr
  %t8036 = call fastcc i64%t8035(i64 %t8031, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8037 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8037)
  %t8038 = and i64 %t8037, -8
  %t8039 = inttoptr i64 %t8038 to ptr
  %t8040 = load i64, ptr %t8039
  %t8041 = inttoptr i64 %t8040 to ptr
  %t8042 = musttail call fastcc i64 %t8041(i64 %t8037, i64 2, i64 %t8030, i64 %t8036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8042
}

define fastcc i64 @"scheme.base:code_1338"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8047 = icmp eq i64 %argc, 1
  br i1 %t8047, label %argok1703, label %arityerr1702
arityerr1702:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1703:
  %t8048 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t8048
}

define fastcc i64 @"scheme.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8049 = icmp eq i64 %argc, 1
  br i1 %t8049, label %argok1705, label %arityerr1704
arityerr1704:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1705:
  %t8050 = call ptr @rt_alloc_words(i64 1)
  %t8051 = ptrtoint ptr %t8050 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1338" to i64), ptr %t8050
  %t8052 = or i64 %t8051, 4
  %t8053 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8053)
  %t8054 = and i64 %t8053, -8
  %t8055 = inttoptr i64 %t8054 to ptr
  %t8056 = load i64, ptr %t8055
  %t8057 = inttoptr i64 %t8056 to ptr
  %t8058 = call fastcc i64%t8057(i64 %t8053, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8059 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8059)
  %t8060 = and i64 %t8059, -8
  %t8061 = inttoptr i64 %t8060 to ptr
  %t8062 = load i64, ptr %t8061
  %t8063 = inttoptr i64 %t8062 to ptr
  %t8064 = musttail call fastcc i64 %t8063(i64 %t8059, i64 2, i64 %t8052, i64 %t8058, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8064
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8069 = icmp eq i64 %argc, 3
  br i1 %t8069, label %argok1707, label %arityerr1706
arityerr1706:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1707:
  %t8070 = call i64 @rt_car(i64 %a2)
  %t8071 = call i64 @rt_cdr(i64 %a2)
  %t8072 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t8073 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t8072, i64 1, i64 %t8071, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8074 = call i64 @rt_intern(ptr @.str.sym.52)
  %t8075 = call i64 @rt_eq_p(i64 %t8070, i64 %t8074)
  %t8076 = icmp ne i64 %t8075, 1
  br i1 %t8076, label %then1708, label %else1709
then1708:
  %t8077 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8078 = call i64 @rt_make_string(ptr @.str.lit.53, i64 45)
  %t8079 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8079)
  %t8080 = and i64 %t8079, -8
  %t8081 = inttoptr i64 %t8080 to ptr
  %t8082 = load i64, ptr %t8081
  %t8083 = inttoptr i64 %t8082 to ptr
  %t8084 = musttail call fastcc i64 %t8083(i64 %t8079, i64 3, i64 %t8077, i64 %t8078, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8084
else1709:
  %t8085 = call i64 @rt_intern(ptr @.str.sym.54)
  %t8086 = call i64 @rt_eq_p(i64 %t8070, i64 %t8085)
  %t8087 = icmp ne i64 %t8086, 1
  br i1 %t8087, label %then1710, label %else1711
then1710:
  %t8088 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8089 = call i64 @rt_make_string(ptr @.str.lit.55, i64 41)
  %t8090 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8090)
  %t8091 = and i64 %t8090, -8
  %t8092 = inttoptr i64 %t8091 to ptr
  %t8093 = load i64, ptr %t8092
  %t8094 = inttoptr i64 %t8093 to ptr
  %t8095 = musttail call fastcc i64 %t8094(i64 %t8090, i64 3, i64 %t8088, i64 %t8089, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8095
else1711:
  %t8096 = call i64 @rt_intern(ptr @.str.sym.56)
  %t8097 = call i64 @rt_eq_p(i64 %t8070, i64 %t8096)
  %t8098 = icmp ne i64 %t8097, 1
  br i1 %t8098, label %then1712, label %else1713
then1712:
  %t8099 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8100 = call i64 @rt_make_string(ptr @.str.lit.57, i64 13)
  %t8101 = call i64 @rt_string_ref(i64 %a0, i64 %t8073)
  %t8102 = call i64 @rt_char_to_integer(i64 %t8101)
  %t8103 = or i64 %t8102, 728
  %t8104 = and i64 %t8103, 7
  %t8105 = icmp eq i64 %t8104, 0
  br i1 %t8105, label %fixfast1714, label %fixslow1715
fixfast1714:
  %t8106 = icmp eq i64 %t8102, 728
  %t8107 = select i1 %t8106, i64 257, i64 1
  br label %fixmerge1716
fixslow1715:
  %t8108 = call i64 @rt_num_eq(i64 %t8102, i64 728)
  br label %fixmerge1716
fixmerge1716:
  %t8109 = phi i64 [ %t8107, %fixfast1714 ], [ %t8108, %fixslow1715 ]
  %t8110 = icmp ne i64 %t8109, 1
  br i1 %t8110, label %then1717, label %else1718
then1717:
  %t8111 = call i64 @rt_make_string(ptr @.str.lit.58, i64 6)
  br label %merge1719
else1718:
  %t8112 = or i64 %t8102, 280
  %t8113 = and i64 %t8112, 7
  %t8114 = icmp eq i64 %t8113, 0
  br i1 %t8114, label %fixfast1720, label %fixslow1721
fixfast1720:
  %t8115 = icmp eq i64 %t8102, 280
  %t8116 = select i1 %t8115, i64 257, i64 1
  br label %fixmerge1722
fixslow1721:
  %t8117 = call i64 @rt_num_eq(i64 %t8102, i64 280)
  br label %fixmerge1722
fixmerge1722:
  %t8118 = phi i64 [ %t8116, %fixfast1720 ], [ %t8117, %fixslow1721 ]
  %t8119 = icmp ne i64 %t8118, 1
  br i1 %t8119, label %then1723, label %else1724
then1723:
  %t8120 = or i64 %t8073, 8
  %t8121 = and i64 %t8120, 7
  %t8122 = icmp eq i64 %t8121, 0
  br i1 %t8122, label %fixfast1726, label %fixslow1727
fixfast1726:
  %t8123 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8073, i64 8)
  %t8124 = extractvalue {i64, i1} %t8123, 0
  %t8125 = extractvalue {i64, i1} %t8123, 1
  br i1 %t8125, label %fixslow1727, label %fixmerge1728
fixslow1727:
  %t8126 = call i64 @rt_add(i64 %t8073, i64 8)
  br label %fixmerge1728
fixmerge1728:
  %t8127 = phi i64 [ %t8124, %fixfast1726 ], [ %t8126, %fixslow1727 ]
  %t8128 = or i64 %t8127, %a1
  %t8129 = and i64 %t8128, 7
  %t8130 = icmp eq i64 %t8129, 0
  br i1 %t8130, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t8131 = icmp slt i64 %t8127, %a1
  %t8132 = select i1 %t8131, i64 257, i64 1
  br label %fixmerge1731
fixslow1730:
  %t8133 = call i64 @rt_lt(i64 %t8127, i64 %a1)
  br label %fixmerge1731
fixmerge1731:
  %t8134 = phi i64 [ %t8132, %fixfast1729 ], [ %t8133, %fixslow1730 ]
  %t8135 = icmp ne i64 %t8134, 1
  br i1 %t8135, label %then1732, label %else1733
then1732:
  %t8136 = or i64 %t8073, 8
  %t8137 = and i64 %t8136, 7
  %t8138 = icmp eq i64 %t8137, 0
  br i1 %t8138, label %fixfast1735, label %fixslow1736
fixfast1735:
  %t8139 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8073, i64 8)
  %t8140 = extractvalue {i64, i1} %t8139, 0
  %t8141 = extractvalue {i64, i1} %t8139, 1
  br i1 %t8141, label %fixslow1736, label %fixmerge1737
fixslow1736:
  %t8142 = call i64 @rt_add(i64 %t8073, i64 8)
  br label %fixmerge1737
fixmerge1737:
  %t8143 = phi i64 [ %t8140, %fixfast1735 ], [ %t8142, %fixslow1736 ]
  %t8144 = call i64 @rt_string_ref(i64 %a0, i64 %t8143)
  %t8145 = call i64 @rt_char_to_integer(i64 %t8144)
  %t8146 = or i64 %t8145, 936
  %t8147 = and i64 %t8146, 7
  %t8148 = icmp eq i64 %t8147, 0
  br i1 %t8148, label %fixfast1738, label %fixslow1739
fixfast1738:
  %t8149 = icmp eq i64 %t8145, 936
  %t8150 = select i1 %t8149, i64 257, i64 1
  br label %fixmerge1740
fixslow1739:
  %t8151 = call i64 @rt_num_eq(i64 %t8145, i64 936)
  br label %fixmerge1740
fixmerge1740:
  %t8152 = phi i64 [ %t8150, %fixfast1738 ], [ %t8151, %fixslow1739 ]
  br label %merge1734
else1733:
  br label %merge1734
merge1734:
  %t8153 = phi i64 [ %t8152, %fixmerge1740 ], [ 1, %else1733 ]
  br label %merge1725
else1724:
  br label %merge1725
merge1725:
  %t8154 = phi i64 [ %t8153, %merge1734 ], [ 1, %else1724 ]
  %t8155 = icmp ne i64 %t8154, 1
  br i1 %t8155, label %then1741, label %else1742
then1741:
  %t8156 = call i64 @rt_make_string(ptr @.str.lit.59, i64 15)
  br label %merge1743
else1742:
  %t8157 = or i64 %t8102, 280
  %t8158 = and i64 %t8157, 7
  %t8159 = icmp eq i64 %t8158, 0
  br i1 %t8159, label %fixfast1744, label %fixslow1745
fixfast1744:
  %t8160 = icmp eq i64 %t8102, 280
  %t8161 = select i1 %t8160, i64 257, i64 1
  br label %fixmerge1746
fixslow1745:
  %t8162 = call i64 @rt_num_eq(i64 %t8102, i64 280)
  br label %fixmerge1746
fixmerge1746:
  %t8163 = phi i64 [ %t8161, %fixfast1744 ], [ %t8162, %fixslow1745 ]
  %t8164 = icmp ne i64 %t8163, 1
  br i1 %t8164, label %then1747, label %else1748
then1747:
  %t8165 = call i64 @rt_make_string(ptr @.str.lit.60, i64 9)
  br label %merge1749
else1748:
  %t8166 = call i64 @rt_make_string(ptr @.str.lit.61, i64 6)
  br label %merge1749
merge1749:
  %t8167 = phi i64 [ %t8165, %then1747 ], [ %t8166, %else1748 ]
  br label %merge1743
merge1743:
  %t8168 = phi i64 [ %t8156, %then1741 ], [ %t8167, %merge1749 ]
  br label %merge1719
merge1719:
  %t8169 = phi i64 [ %t8111, %then1717 ], [ %t8168, %merge1743 ]
  %t8170 = call i64 @rt_string_append(i64 %t8100, i64 %t8169)
  %t8171 = call i64 @rt_make_string(ptr @.str.lit.62, i64 16)
  %t8172 = call i64 @rt_string_append(i64 %t8170, i64 %t8171)
  %t8173 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8173)
  %t8174 = and i64 %t8173, -8
  %t8175 = inttoptr i64 %t8174 to ptr
  %t8176 = load i64, ptr %t8175
  %t8177 = inttoptr i64 %t8176 to ptr
  %t8178 = musttail call fastcc i64 %t8177(i64 %t8173, i64 3, i64 %t8099, i64 %t8172, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8178
else1713:
  %t8179 = call i64 @rt_intern(ptr @.str.sym.63)
  %t8180 = call i64 @rt_eq_p(i64 %t8070, i64 %t8179)
  %t8181 = icmp ne i64 %t8180, 1
  br i1 %t8181, label %then1750, label %else1751
then1750:
  %t8182 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8183 = call i64 @rt_make_string(ptr @.str.lit.64, i64 37)
  %t8184 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8184)
  %t8185 = and i64 %t8184, -8
  %t8186 = inttoptr i64 %t8185 to ptr
  %t8187 = load i64, ptr %t8186
  %t8188 = inttoptr i64 %t8187 to ptr
  %t8189 = musttail call fastcc i64 %t8188(i64 %t8184, i64 3, i64 %t8182, i64 %t8183, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8189
else1751:
  %t8190 = call i64 @rt_intern(ptr @.str.sym.65)
  %t8191 = call i64 @rt_eq_p(i64 %t8070, i64 %t8190)
  %t8192 = icmp ne i64 %t8191, 1
  br i1 %t8192, label %then1752, label %else1753
then1752:
  %t8193 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8194 = call i64 @rt_make_string(ptr @.str.lit.66, i64 22)
  %t8195 = load i64, ptr @"emit.internal:rd-token-at"
  %t8196 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8195, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8197 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8197)
  %t8198 = and i64 %t8197, -8
  %t8199 = inttoptr i64 %t8198 to ptr
  %t8200 = load i64, ptr %t8199
  %t8201 = inttoptr i64 %t8200 to ptr
  %t8202 = musttail call fastcc i64 %t8201(i64 %t8197, i64 3, i64 %t8193, i64 %t8194, i64 %t8196, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8202
else1753:
  %t8203 = call i64 @rt_intern(ptr @.str.sym.67)
  %t8204 = call i64 @rt_eq_p(i64 %t8070, i64 %t8203)
  %t8205 = icmp ne i64 %t8204, 1
  br i1 %t8205, label %then1754, label %else1755
then1754:
  %t8206 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8207 = call i64 @rt_make_string(ptr @.str.lit.68, i64 44)
  %t8208 = load i64, ptr @"emit.internal:rd-token-at"
  %t8209 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8208, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8210 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8210)
  %t8211 = and i64 %t8210, -8
  %t8212 = inttoptr i64 %t8211 to ptr
  %t8213 = load i64, ptr %t8212
  %t8214 = inttoptr i64 %t8213 to ptr
  %t8215 = musttail call fastcc i64 %t8214(i64 %t8210, i64 3, i64 %t8206, i64 %t8207, i64 %t8209, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8215
else1755:
  %t8216 = call i64 @rt_intern(ptr @.str.sym.69)
  %t8217 = call i64 @rt_eq_p(i64 %t8070, i64 %t8216)
  %t8218 = icmp ne i64 %t8217, 1
  br i1 %t8218, label %then1756, label %else1757
then1756:
  %t8219 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8220 = call i64 @rt_make_string(ptr @.str.lit.70, i64 21)
  %t8221 = load i64, ptr @"emit.internal:rd-token-at"
  %t8222 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8221, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8223 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8223)
  %t8224 = and i64 %t8223, -8
  %t8225 = inttoptr i64 %t8224 to ptr
  %t8226 = load i64, ptr %t8225
  %t8227 = inttoptr i64 %t8226 to ptr
  %t8228 = musttail call fastcc i64 %t8227(i64 %t8223, i64 3, i64 %t8219, i64 %t8220, i64 %t8222, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8228
else1757:
  %t8229 = call i64 @rt_intern(ptr @.str.sym.71)
  %t8230 = call i64 @rt_eq_p(i64 %t8070, i64 %t8229)
  %t8231 = icmp ne i64 %t8230, 1
  br i1 %t8231, label %then1758, label %else1759
then1758:
  %t8232 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8233 = call i64 @rt_make_string(ptr @.str.lit.72, i64 47)
  %t8234 = load i64, ptr @"emit.internal:rd-token-at"
  %t8235 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8234, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8236 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8236)
  %t8237 = and i64 %t8236, -8
  %t8238 = inttoptr i64 %t8237 to ptr
  %t8239 = load i64, ptr %t8238
  %t8240 = inttoptr i64 %t8239 to ptr
  %t8241 = musttail call fastcc i64 %t8240(i64 %t8236, i64 3, i64 %t8232, i64 %t8233, i64 %t8235, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8241
else1759:
  %t8242 = call i64 @rt_intern(ptr @.str.sym.73)
  %t8243 = call i64 @rt_eq_p(i64 %t8070, i64 %t8242)
  %t8244 = icmp ne i64 %t8243, 1
  br i1 %t8244, label %then1760, label %else1761
then1760:
  %t8245 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8246 = call i64 @rt_make_string(ptr @.str.lit.74, i64 55)
  %t8247 = load i64, ptr @"emit.internal:rd-token-at"
  %t8248 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8247, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8249 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8249)
  %t8250 = and i64 %t8249, -8
  %t8251 = inttoptr i64 %t8250 to ptr
  %t8252 = load i64, ptr %t8251
  %t8253 = inttoptr i64 %t8252 to ptr
  %t8254 = musttail call fastcc i64 %t8253(i64 %t8249, i64 3, i64 %t8245, i64 %t8246, i64 %t8248, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8254
else1761:
  %t8255 = call i64 @rt_intern(ptr @.str.sym.75)
  %t8256 = call i64 @rt_eq_p(i64 %t8070, i64 %t8255)
  %t8257 = icmp ne i64 %t8256, 1
  br i1 %t8257, label %then1762, label %else1763
then1762:
  %t8258 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8259 = call i64 @rt_make_string(ptr @.str.lit.76, i64 21)
  %t8260 = load i64, ptr @"emit.internal:rd-token-at"
  %t8261 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8260, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8262 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8262)
  %t8263 = and i64 %t8262, -8
  %t8264 = inttoptr i64 %t8263 to ptr
  %t8265 = load i64, ptr %t8264
  %t8266 = inttoptr i64 %t8265 to ptr
  %t8267 = musttail call fastcc i64 %t8266(i64 %t8262, i64 3, i64 %t8258, i64 %t8259, i64 %t8261, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8267
else1763:
  %t8268 = call i64 @rt_intern(ptr @.str.sym.77)
  %t8269 = call i64 @rt_eq_p(i64 %t8070, i64 %t8268)
  %t8270 = icmp ne i64 %t8269, 1
  br i1 %t8270, label %then1764, label %else1765
then1764:
  %t8271 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8272 = call i64 @rt_make_string(ptr @.str.lit.78, i64 49)
  %t8273 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8273)
  %t8274 = and i64 %t8273, -8
  %t8275 = inttoptr i64 %t8274 to ptr
  %t8276 = load i64, ptr %t8275
  %t8277 = inttoptr i64 %t8276 to ptr
  %t8278 = musttail call fastcc i64 %t8277(i64 %t8273, i64 3, i64 %t8271, i64 %t8272, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8278
else1765:
  %t8279 = call i64 @rt_intern(ptr @.str.sym.79)
  %t8280 = call i64 @rt_eq_p(i64 %t8070, i64 %t8279)
  %t8281 = icmp ne i64 %t8280, 1
  br i1 %t8281, label %then1766, label %else1767
then1766:
  %t8282 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8283 = call i64 @rt_make_string(ptr @.str.lit.80, i64 23)
  %t8284 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8284)
  %t8285 = and i64 %t8284, -8
  %t8286 = inttoptr i64 %t8285 to ptr
  %t8287 = load i64, ptr %t8286
  %t8288 = inttoptr i64 %t8287 to ptr
  %t8289 = musttail call fastcc i64 %t8288(i64 %t8284, i64 3, i64 %t8282, i64 %t8283, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8289
else1767:
  %t8290 = call i64 @rt_intern(ptr @.str.sym.81)
  %t8291 = call i64 @rt_eq_p(i64 %t8070, i64 %t8290)
  %t8292 = icmp ne i64 %t8291, 1
  br i1 %t8292, label %then1768, label %else1769
then1768:
  %t8293 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8294 = call i64 @rt_make_string(ptr @.str.lit.82, i64 56)
  %t8295 = call i64 @rt_make_string(ptr @.str.lit.83, i64 38)
  %t8296 = call i64 @rt_string_append(i64 %t8294, i64 %t8295)
  %t8297 = load i64, ptr @"emit.internal:rd-token-at"
  %t8298 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8297, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8299 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8299)
  %t8300 = and i64 %t8299, -8
  %t8301 = inttoptr i64 %t8300 to ptr
  %t8302 = load i64, ptr %t8301
  %t8303 = inttoptr i64 %t8302 to ptr
  %t8304 = musttail call fastcc i64 %t8303(i64 %t8299, i64 3, i64 %t8293, i64 %t8296, i64 %t8298, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8304
else1769:
  %t8305 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8306 = call i64 @rt_make_string(ptr @.str.lit.84, i64 19)
  %t8307 = load i64, ptr @"emit.internal:rd-token-at"
  %t8308 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8307, i64 3, i64 %a0, i64 %a1, i64 %t8073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8309 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8309)
  %t8310 = and i64 %t8309, -8
  %t8311 = inttoptr i64 %t8310 to ptr
  %t8312 = load i64, ptr %t8311
  %t8313 = inttoptr i64 %t8312 to ptr
  %t8314 = musttail call fastcc i64 %t8313(i64 %t8309, i64 3, i64 %t8305, i64 %t8306, i64 %t8308, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8314
}

define fastcc i64 @"scheme.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8319 = icmp eq i64 %argc, 1
  br i1 %t8319, label %argok1771, label %arityerr1770
arityerr1770:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1771:
  %t8320 = call i64 @rt_string_length(i64 %a0)
  %t8321 = load i64, ptr @"emit.internal:rd-state"
  %t8322 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8321, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8323 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8324 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8323, i64 4, i64 %a0, i64 %t8320, i64 0, i64 %t8322, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8325 = load i64, ptr @"emit.internal:rd-datum"
  %t8326 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8325, i64 4, i64 %a0, i64 %t8320, i64 %t8324, i64 %t8322, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8327 = load i64, ptr @"emit.internal:rd-finish"
  %t8328 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8327, i64 2, i64 %t8322, i64 %t8326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8329 = call i64 @rt_cdr(i64 %t8328)
  %t8330 = load i64, ptr @"emit.internal:rd-fail?"
  %t8331 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8330, i64 1, i64 %t8329, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8332 = icmp ne i64 %t8331, 1
  br i1 %t8332, label %then1772, label %else1773
then1772:
  %t8333 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8333)
  %t8334 = and i64 %t8333, -8
  %t8335 = inttoptr i64 %t8334 to ptr
  %t8336 = load i64, ptr %t8335
  %t8337 = inttoptr i64 %t8336 to ptr
  %t8338 = musttail call fastcc i64 %t8337(i64 %t8333, i64 3, i64 %a0, i64 %t8320, i64 %t8328, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8338
else1773:
  %t8339 = call i64 @rt_car(i64 %t8328)
  ret i64 %t8339
}

define fastcc i64 @"scheme.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8344 = icmp eq i64 %argc, 1
  br i1 %t8344, label %argok1775, label %arityerr1774
arityerr1774:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1775:
  %t8345 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8345)
  %t8346 = and i64 %t8345, -8
  %t8347 = inttoptr i64 %t8346 to ptr
  %t8348 = load i64, ptr %t8347
  %t8349 = inttoptr i64 %t8348 to ptr
  %t8350 = musttail call fastcc i64 %t8349(i64 %t8345, i64 2, i64 %a0, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8350
}

define fastcc i64 @"scheme.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8355 = icmp eq i64 %argc, 1
  br i1 %t8355, label %argok1777, label %arityerr1776
arityerr1776:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1777:
  %t8356 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8356)
  %t8357 = and i64 %t8356, -8
  %t8358 = inttoptr i64 %t8357 to ptr
  %t8359 = load i64, ptr %t8358
  %t8360 = inttoptr i64 %t8359 to ptr
  %t8361 = musttail call fastcc i64 %t8360(i64 %t8356, i64 2, i64 %a0, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8361
}

define fastcc i64 @"scheme.base:code_1404"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8366 = icmp eq i64 %argc, 2
  br i1 %t8366, label %argok1779, label %arityerr1778
arityerr1778:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1779:
  %t8367 = load i64, ptr @"emit.internal:rd-fail?"
  %t8368 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8367, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8369 = icmp ne i64 %t8368, 1
  br i1 %t8369, label %then1780, label %else1781
then1780:
  %t8370 = and i64 %self, -8
  %t8371 = inttoptr i64 %t8370 to ptr
  %t8372 = getelementptr i64, ptr %t8371, i64 1
  %t8373 = load i64, ptr %t8372
  %t8374 = and i64 %self, -8
  %t8375 = inttoptr i64 %t8374 to ptr
  %t8376 = getelementptr i64, ptr %t8375, i64 2
  %t8377 = load i64, ptr %t8376
  %t8378 = call i64 @rt_intern(ptr @.str.sym.52)
  %t8379 = call i64 @rt_cons(i64 %t8378, i64 %a0)
  %t8380 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8380)
  %t8381 = and i64 %t8380, -8
  %t8382 = inttoptr i64 %t8381 to ptr
  %t8383 = load i64, ptr %t8382
  %t8384 = inttoptr i64 %t8383 to ptr
  %t8385 = musttail call fastcc i64 %t8384(i64 %t8380, i64 3, i64 %t8373, i64 %t8377, i64 %t8379, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8385
else1781:
  %t8386 = and i64 %self, -8
  %t8387 = inttoptr i64 %t8386 to ptr
  %t8388 = getelementptr i64, ptr %t8387, i64 2
  %t8389 = load i64, ptr %t8388
  %t8390 = or i64 %a0, %t8389
  %t8391 = and i64 %t8390, 7
  %t8392 = icmp eq i64 %t8391, 0
  br i1 %t8392, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t8393 = icmp slt i64 %a0, %t8389
  %t8394 = select i1 %t8393, i64 257, i64 1
  br label %fixmerge1784
fixslow1783:
  %t8395 = call i64 @rt_lt(i64 %a0, i64 %t8389)
  br label %fixmerge1784
fixmerge1784:
  %t8396 = phi i64 [ %t8394, %fixfast1782 ], [ %t8395, %fixslow1783 ]
  %t8397 = icmp ne i64 %t8396, 1
  br i1 %t8397, label %then1785, label %else1786
then1785:
  %t8398 = and i64 %self, -8
  %t8399 = inttoptr i64 %t8398 to ptr
  %t8400 = getelementptr i64, ptr %t8399, i64 3
  %t8401 = load i64, ptr %t8400
  %t8402 = load i64, ptr @"emit.internal:rd-state-child"
  %t8403 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t8402, i64 1, i64 %t8401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8404 = and i64 %self, -8
  %t8405 = inttoptr i64 %t8404 to ptr
  %t8406 = getelementptr i64, ptr %t8405, i64 1
  %t8407 = load i64, ptr %t8406
  %t8408 = and i64 %self, -8
  %t8409 = inttoptr i64 %t8408 to ptr
  %t8410 = getelementptr i64, ptr %t8409, i64 2
  %t8411 = load i64, ptr %t8410
  %t8412 = load i64, ptr @"emit.internal:rd-datum"
  %t8413 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8412, i64 4, i64 %t8407, i64 %t8411, i64 %a0, i64 %t8403, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8414 = load i64, ptr @"emit.internal:rd-finish"
  %t8415 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8414, i64 2, i64 %t8403, i64 %t8413, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8416 = call i64 @rt_cdr(i64 %t8415)
  %t8417 = load i64, ptr @"emit.internal:rd-fail?"
  %t8418 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8417, i64 1, i64 %t8416, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8419 = icmp ne i64 %t8418, 1
  br i1 %t8419, label %then1787, label %else1788
then1787:
  %t8420 = and i64 %self, -8
  %t8421 = inttoptr i64 %t8420 to ptr
  %t8422 = getelementptr i64, ptr %t8421, i64 1
  %t8423 = load i64, ptr %t8422
  %t8424 = and i64 %self, -8
  %t8425 = inttoptr i64 %t8424 to ptr
  %t8426 = getelementptr i64, ptr %t8425, i64 2
  %t8427 = load i64, ptr %t8426
  %t8428 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8428)
  %t8429 = and i64 %t8428, -8
  %t8430 = inttoptr i64 %t8429 to ptr
  %t8431 = load i64, ptr %t8430
  %t8432 = inttoptr i64 %t8431 to ptr
  %t8433 = musttail call fastcc i64 %t8432(i64 %t8428, i64 3, i64 %t8423, i64 %t8427, i64 %t8415, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8433
else1788:
  %t8434 = and i64 %self, -8
  %t8435 = inttoptr i64 %t8434 to ptr
  %t8436 = getelementptr i64, ptr %t8435, i64 1
  %t8437 = load i64, ptr %t8436
  %t8438 = and i64 %self, -8
  %t8439 = inttoptr i64 %t8438 to ptr
  %t8440 = getelementptr i64, ptr %t8439, i64 2
  %t8441 = load i64, ptr %t8440
  %t8442 = call i64 @rt_cdr(i64 %t8415)
  %t8443 = and i64 %self, -8
  %t8444 = inttoptr i64 %t8443 to ptr
  %t8445 = getelementptr i64, ptr %t8444, i64 3
  %t8446 = load i64, ptr %t8445
  %t8447 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8448 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8447, i64 4, i64 %t8437, i64 %t8441, i64 %t8442, i64 %t8446, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8449 = call i64 @rt_car(i64 %t8415)
  %t8450 = call i64 @rt_cons(i64 %t8449, i64 %a1)
  %t8451 = musttail call fastcc i64 @"scheme.base:code_1404"(i64 %self, i64 2, i64 %t8448, i64 %t8450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8451
else1786:
  %t8452 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t8452)
  %t8453 = and i64 %t8452, -8
  %t8454 = inttoptr i64 %t8453 to ptr
  %t8455 = load i64, ptr %t8454
  %t8456 = inttoptr i64 %t8455 to ptr
  %t8457 = musttail call fastcc i64 %t8456(i64 %t8452, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8457
}

define fastcc i64 @"scheme.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8458 = icmp eq i64 %argc, 2
  br i1 %t8458, label %argok1790, label %arityerr1789
arityerr1789:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1790:
  %t8459 = call i64 @rt_string_length(i64 %a0)
  %t8460 = load i64, ptr @"emit.internal:rd-state"
  %t8461 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8460, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8462 = call ptr @rt_alloc_words(i64 5)
  %t8463 = ptrtoint ptr %t8462 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1404" to i64), ptr %t8462
  %t8464 = or i64 %t8463, 4
  %t8465 = getelementptr i64, ptr %t8462, i64 1
  store i64 %a0, ptr %t8465
  %t8466 = getelementptr i64, ptr %t8462, i64 2
  store i64 %t8459, ptr %t8466
  %t8467 = getelementptr i64, ptr %t8462, i64 3
  store i64 %t8461, ptr %t8467
  %t8468 = getelementptr i64, ptr %t8462, i64 4
  store i64 %t8464, ptr %t8468
  %t8469 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8470 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8469, i64 4, i64 %a0, i64 %t8459, i64 0, i64 %t8461, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8471 = musttail call fastcc i64 @"scheme.base:code_1404"(i64 %t8464, i64 2, i64 %t8470, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8471
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8476 = icmp eq i64 %argc, 1
  br i1 %t8476, label %argok1792, label %arityerr1791
arityerr1791:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1792:
  %t8477 = load i64, ptr @"emit.internal:%port-rtd"
  %t8478 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t8477, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8479 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t8478)
  ret i64 %t8479
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8484 = icmp eq i64 %argc, 1
  br i1 %t8484, label %argok1794, label %arityerr1793
arityerr1793:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1794:
  %t8485 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8485)
  %t8486 = and i64 %t8485, -8
  %t8487 = inttoptr i64 %t8486 to ptr
  %t8488 = load i64, ptr %t8487
  %t8489 = inttoptr i64 %t8488 to ptr
  %t8490 = call fastcc i64%t8489(i64 %t8485, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8491 = icmp ne i64 %t8490, 1
  br i1 %t8491, label %then1795, label %else1796
then1795:
  %t8492 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t8492
else1796:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8497 = icmp eq i64 %argc, 1
  br i1 %t8497, label %argok1798, label %arityerr1797
arityerr1797:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1798:
  %t8498 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8498)
  %t8499 = and i64 %t8498, -8
  %t8500 = inttoptr i64 %t8499 to ptr
  %t8501 = load i64, ptr %t8500
  %t8502 = inttoptr i64 %t8501 to ptr
  %t8503 = call fastcc i64%t8502(i64 %t8498, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8504 = icmp ne i64 %t8503, 1
  br i1 %t8504, label %then1799, label %else1800
then1799:
  %t8505 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8506 = call i64 @rt_not(i64 %t8505)
  ret i64 %t8506
else1800:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8511 = icmp eq i64 %argc, 1
  br i1 %t8511, label %argok1802, label %arityerr1801
arityerr1801:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1802:
  %t8512 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8512)
  %t8513 = and i64 %t8512, -8
  %t8514 = inttoptr i64 %t8513 to ptr
  %t8515 = load i64, ptr %t8514
  %t8516 = inttoptr i64 %t8515 to ptr
  %t8517 = musttail call fastcc i64 %t8516(i64 %t8512, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8517
}

define fastcc i64 @"scheme.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8522 = icmp eq i64 %argc, 1
  br i1 %t8522, label %argok1804, label %arityerr1803
arityerr1803:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1804:
  %t8523 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t8523
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8528 = icmp eq i64 %argc, 1
  br i1 %t8528, label %argok1806, label %arityerr1805
arityerr1805:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1806:
  %t8529 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8529)
  %t8530 = and i64 %t8529, -8
  %t8531 = inttoptr i64 %t8530 to ptr
  %t8532 = load i64, ptr %t8531
  %t8533 = inttoptr i64 %t8532 to ptr
  %t8534 = call fastcc i64%t8533(i64 %t8529, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8535 = icmp ne i64 %t8534, 1
  br i1 %t8535, label %then1807, label %else1808
then1807:
  %t8536 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8537 = call i64 @rt_not(i64 %t8536)
  ret i64 %t8537
else1808:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8542 = icmp eq i64 %argc, 1
  br i1 %t8542, label %argok1810, label %arityerr1809
arityerr1809:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1810:
  %t8543 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8543)
  %t8544 = and i64 %t8543, -8
  %t8545 = inttoptr i64 %t8544 to ptr
  %t8546 = load i64, ptr %t8545
  %t8547 = inttoptr i64 %t8546 to ptr
  %t8548 = call fastcc i64%t8547(i64 %t8543, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8549 = icmp ne i64 %t8548, 1
  br i1 %t8549, label %then1811, label %else1812
then1811:
  %t8550 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8551 = call i64 @rt_not(i64 %t8550)
  ret i64 %t8551
else1812:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8556 = icmp eq i64 %argc, 2
  br i1 %t8556, label %argok1814, label %arityerr1813
arityerr1813:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1814:
  %t8557 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8557)
  %t8558 = and i64 %t8557, -8
  %t8559 = inttoptr i64 %t8558 to ptr
  %t8560 = load i64, ptr %t8559
  %t8561 = inttoptr i64 %t8560 to ptr
  %t8562 = call fastcc i64%t8561(i64 %t8557, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8563 = call i64 @rt_not(i64 %t8562)
  %t8564 = icmp ne i64 %t8563, 1
  br i1 %t8564, label %then1815, label %else1816
then1815:
  %t8565 = call i64 @rt_make_string(ptr @.str.lit.85, i64 17)
  %t8566 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8566)
  %t8567 = and i64 %t8566, -8
  %t8568 = inttoptr i64 %t8567 to ptr
  %t8569 = load i64, ptr %t8568
  %t8570 = inttoptr i64 %t8569 to ptr
  %t8571 = musttail call fastcc i64 %t8570(i64 %t8566, i64 3, i64 %a1, i64 %t8565, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8571
else1816:
  %t8572 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8573 = icmp ne i64 %t8572, 1
  br i1 %t8573, label %then1817, label %else1818
then1817:
  %t8574 = call i64 @rt_make_string(ptr @.str.lit.86, i64 14)
  %t8575 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8575)
  %t8576 = and i64 %t8575, -8
  %t8577 = inttoptr i64 %t8576 to ptr
  %t8578 = load i64, ptr %t8577
  %t8579 = inttoptr i64 %t8578 to ptr
  %t8580 = musttail call fastcc i64 %t8579(i64 %t8575, i64 3, i64 %a1, i64 %t8574, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8580
else1818:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8585 = icmp eq i64 %argc, 2
  br i1 %t8585, label %argok1820, label %arityerr1819
arityerr1819:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1820:
  %t8586 = call i64 @rt_null_p(i64 %a0)
  %t8587 = icmp ne i64 %t8586, 1
  br i1 %t8587, label %then1821, label %else1822
then1821:
  %t8588 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8588)
  %t8589 = and i64 %t8588, -8
  %t8590 = inttoptr i64 %t8589 to ptr
  %t8591 = load i64, ptr %t8590
  %t8592 = inttoptr i64 %t8591 to ptr
  %t8593 = call fastcc i64%t8592(i64 %t8588, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8594 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8594)
  %t8595 = and i64 %t8594, -8
  %t8596 = inttoptr i64 %t8595 to ptr
  %t8597 = load i64, ptr %t8596
  %t8598 = inttoptr i64 %t8597 to ptr
  %t8599 = musttail call fastcc i64 %t8598(i64 %t8594, i64 2, i64 %t8593, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8599
else1822:
  %t8600 = call i64 @rt_cdr(i64 %a0)
  %t8601 = call i64 @rt_null_p(i64 %t8600)
  %t8602 = icmp ne i64 %t8601, 1
  br i1 %t8602, label %then1823, label %else1824
then1823:
  %t8603 = call i64 @rt_car(i64 %a0)
  %t8604 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8604)
  %t8605 = and i64 %t8604, -8
  %t8606 = inttoptr i64 %t8605 to ptr
  %t8607 = load i64, ptr %t8606
  %t8608 = inttoptr i64 %t8607 to ptr
  %t8609 = musttail call fastcc i64 %t8608(i64 %t8604, i64 2, i64 %t8603, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8609
else1824:
  %t8610 = call i64 @rt_make_string(ptr @.str.lit.87, i64 18)
  %t8611 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8611)
  %t8612 = and i64 %t8611, -8
  %t8613 = inttoptr i64 %t8612 to ptr
  %t8614 = load i64, ptr %t8613
  %t8615 = inttoptr i64 %t8614 to ptr
  %t8616 = musttail call fastcc i64 %t8615(i64 %t8611, i64 3, i64 %a1, i64 %t8610, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8616
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8621 = icmp eq i64 %argc, 2
  br i1 %t8621, label %argok1826, label %arityerr1825
arityerr1825:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1826:
  %t8622 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8622)
  %t8623 = and i64 %t8622, -8
  %t8624 = inttoptr i64 %t8623 to ptr
  %t8625 = load i64, ptr %t8624
  %t8626 = inttoptr i64 %t8625 to ptr
  %t8627 = call fastcc i64%t8626(i64 %t8622, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8628 = call i64 @rt_not(i64 %t8627)
  %t8629 = icmp ne i64 %t8628, 1
  br i1 %t8629, label %then1827, label %else1828
then1827:
  %t8630 = call i64 @rt_make_string(ptr @.str.lit.88, i64 18)
  %t8631 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8631)
  %t8632 = and i64 %t8631, -8
  %t8633 = inttoptr i64 %t8632 to ptr
  %t8634 = load i64, ptr %t8633
  %t8635 = inttoptr i64 %t8634 to ptr
  %t8636 = musttail call fastcc i64 %t8635(i64 %t8631, i64 3, i64 %a1, i64 %t8630, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8636
else1828:
  %t8637 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8638 = icmp ne i64 %t8637, 1
  br i1 %t8638, label %then1829, label %else1830
then1829:
  %t8639 = call i64 @rt_make_string(ptr @.str.lit.89, i64 14)
  %t8640 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8640)
  %t8641 = and i64 %t8640, -8
  %t8642 = inttoptr i64 %t8641 to ptr
  %t8643 = load i64, ptr %t8642
  %t8644 = inttoptr i64 %t8643 to ptr
  %t8645 = musttail call fastcc i64 %t8644(i64 %t8640, i64 3, i64 %a1, i64 %t8639, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8645
else1830:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8650 = icmp eq i64 %argc, 1
  br i1 %t8650, label %argok1832, label %arityerr1831
arityerr1831:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1832:
  %t8651 = load i64, ptr @"emit.internal:%make-port"
  %t8652 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8651, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8652
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8657 = icmp eq i64 %argc, 1
  br i1 %t8657, label %argok1834, label %arityerr1833
arityerr1833:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1834:
  %t8658 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8659 = load i64, ptr @"emit.internal:%port-buf"
  %t8660 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8659, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8661 = call i64 @rt_string_length(i64 %t8660)
  %t8662 = or i64 %t8661, %t8658
  %t8663 = and i64 %t8662, 7
  %t8664 = icmp eq i64 %t8663, 0
  br i1 %t8664, label %fixfast1835, label %fixslow1836
fixfast1835:
  %t8665 = icmp slt i64 %t8661, %t8658
  %t8666 = select i1 %t8665, i64 257, i64 1
  br label %fixmerge1837
fixslow1836:
  %t8667 = call i64 @rt_lt(i64 %t8661, i64 %t8658)
  br label %fixmerge1837
fixmerge1837:
  %t8668 = phi i64 [ %t8666, %fixfast1835 ], [ %t8667, %fixslow1836 ]
  %t8669 = icmp ne i64 %t8668, 1
  br i1 %t8669, label %then1838, label %else1839
then1838:
  ret i64 257
else1839:
  %t8670 = or i64 %t8658, %t8661
  %t8671 = and i64 %t8670, 7
  %t8672 = icmp eq i64 %t8671, 0
  br i1 %t8672, label %fixfast1840, label %fixslow1841
fixfast1840:
  %t8673 = icmp eq i64 %t8658, %t8661
  %t8674 = select i1 %t8673, i64 257, i64 1
  br label %fixmerge1842
fixslow1841:
  %t8675 = call i64 @rt_num_eq(i64 %t8658, i64 %t8661)
  br label %fixmerge1842
fixmerge1842:
  %t8676 = phi i64 [ %t8674, %fixfast1840 ], [ %t8675, %fixslow1841 ]
  ret i64 %t8676
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8681 = icmp sge i64 %argc, 0
  br i1 %t8681, label %argok1844, label %arityerr1843
arityerr1843:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1844:
  %t8682 = call ptr @rt_alloc_words(i64 8)
  %t8683 = getelementptr i64, ptr %t8682, i64 0
  store i64 %a0, ptr %t8683
  %t8684 = getelementptr i64, ptr %t8682, i64 1
  store i64 %a1, ptr %t8684
  %t8685 = getelementptr i64, ptr %t8682, i64 2
  store i64 %a2, ptr %t8685
  %t8686 = getelementptr i64, ptr %t8682, i64 3
  store i64 %a3, ptr %t8686
  %t8687 = getelementptr i64, ptr %t8682, i64 4
  store i64 %a4, ptr %t8687
  %t8688 = getelementptr i64, ptr %t8682, i64 5
  store i64 %a5, ptr %t8688
  %t8689 = getelementptr i64, ptr %t8682, i64 6
  store i64 %a6, ptr %t8689
  %t8690 = getelementptr i64, ptr %t8682, i64 7
  store i64 %a7, ptr %t8690
  %t8691 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8682, ptr %overflow)
  %t8692 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8693 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8693)
  %t8694 = and i64 %t8693, -8
  %t8695 = inttoptr i64 %t8694 to ptr
  %t8696 = load i64, ptr %t8695
  %t8697 = inttoptr i64 %t8696 to ptr
  %t8698 = call fastcc i64%t8697(i64 %t8693, i64 2, i64 %t8691, i64 %t8692, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8699 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8699)
  %t8700 = and i64 %t8699, -8
  %t8701 = inttoptr i64 %t8700 to ptr
  %t8702 = load i64, ptr %t8701
  %t8703 = inttoptr i64 %t8702 to ptr
  %t8704 = call fastcc i64%t8703(i64 %t8699, i64 1, i64 %t8698, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8705 = icmp ne i64 %t8704, 1
  br i1 %t8705, label %then1845, label %else1846
then1845:
  %t8706 = call i64 @rt_eof_object()
  ret i64 %t8706
else1846:
  %t8707 = call i64 @rt_record_ref(i64 %t8698, i64 24)
  %t8708 = or i64 %t8707, 8
  %t8709 = and i64 %t8708, 7
  %t8710 = icmp eq i64 %t8709, 0
  br i1 %t8710, label %fixfast1847, label %fixslow1848
fixfast1847:
  %t8711 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8707, i64 8)
  %t8712 = extractvalue {i64, i1} %t8711, 0
  %t8713 = extractvalue {i64, i1} %t8711, 1
  br i1 %t8713, label %fixslow1848, label %fixmerge1849
fixslow1848:
  %t8714 = call i64 @rt_add(i64 %t8707, i64 8)
  br label %fixmerge1849
fixmerge1849:
  %t8715 = phi i64 [ %t8712, %fixfast1847 ], [ %t8714, %fixslow1848 ]
  %t8716 = call i64 @rt_record_set(i64 %t8698, i64 24, i64 %t8715)
  %t8717 = load i64, ptr @"emit.internal:%port-buf"
  %t8718 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8717, i64 1, i64 %t8698, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8719 = call i64 @rt_string_ref(i64 %t8718, i64 %t8707)
  ret i64 %t8719
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8720 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8721 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8721)
  %t8722 = and i64 %t8721, -8
  %t8723 = inttoptr i64 %t8722 to ptr
  %t8724 = load i64, ptr %t8723
  %t8725 = inttoptr i64 %t8724 to ptr
  %t8726 = call fastcc i64%t8725(i64 %t8721, i64 2, i64 2, i64 %t8720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8727 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8727)
  %t8728 = and i64 %t8727, -8
  %t8729 = inttoptr i64 %t8728 to ptr
  %t8730 = load i64, ptr %t8729
  %t8731 = inttoptr i64 %t8730 to ptr
  %t8732 = call fastcc i64%t8731(i64 %t8727, i64 1, i64 %t8726, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8733 = icmp ne i64 %t8732, 1
  br i1 %t8733, label %then1850, label %else1851
then1850:
  %t8734 = call i64 @rt_eof_object()
  ret i64 %t8734
else1851:
  %t8735 = call i64 @rt_record_ref(i64 %t8726, i64 24)
  %t8736 = or i64 %t8735, 8
  %t8737 = and i64 %t8736, 7
  %t8738 = icmp eq i64 %t8737, 0
  br i1 %t8738, label %fixfast1852, label %fixslow1853
fixfast1852:
  %t8739 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8735, i64 8)
  %t8740 = extractvalue {i64, i1} %t8739, 0
  %t8741 = extractvalue {i64, i1} %t8739, 1
  br i1 %t8741, label %fixslow1853, label %fixmerge1854
fixslow1853:
  %t8742 = call i64 @rt_add(i64 %t8735, i64 8)
  br label %fixmerge1854
fixmerge1854:
  %t8743 = phi i64 [ %t8740, %fixfast1852 ], [ %t8742, %fixslow1853 ]
  %t8744 = call i64 @rt_record_set(i64 %t8726, i64 24, i64 %t8743)
  %t8745 = load i64, ptr @"emit.internal:%port-buf"
  %t8746 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8745, i64 1, i64 %t8726, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8747 = call i64 @rt_string_ref(i64 %t8746, i64 %t8735)
  ret i64 %t8747
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8752 = icmp sge i64 %argc, 0
  br i1 %t8752, label %argok1856, label %arityerr1855
arityerr1855:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1856:
  %t8753 = call ptr @rt_alloc_words(i64 8)
  %t8754 = getelementptr i64, ptr %t8753, i64 0
  store i64 %a0, ptr %t8754
  %t8755 = getelementptr i64, ptr %t8753, i64 1
  store i64 %a1, ptr %t8755
  %t8756 = getelementptr i64, ptr %t8753, i64 2
  store i64 %a2, ptr %t8756
  %t8757 = getelementptr i64, ptr %t8753, i64 3
  store i64 %a3, ptr %t8757
  %t8758 = getelementptr i64, ptr %t8753, i64 4
  store i64 %a4, ptr %t8758
  %t8759 = getelementptr i64, ptr %t8753, i64 5
  store i64 %a5, ptr %t8759
  %t8760 = getelementptr i64, ptr %t8753, i64 6
  store i64 %a6, ptr %t8760
  %t8761 = getelementptr i64, ptr %t8753, i64 7
  store i64 %a7, ptr %t8761
  %t8762 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8753, ptr %overflow)
  %t8763 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8764 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8764)
  %t8765 = and i64 %t8764, -8
  %t8766 = inttoptr i64 %t8765 to ptr
  %t8767 = load i64, ptr %t8766
  %t8768 = inttoptr i64 %t8767 to ptr
  %t8769 = call fastcc i64%t8768(i64 %t8764, i64 2, i64 %t8762, i64 %t8763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8770 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8770)
  %t8771 = and i64 %t8770, -8
  %t8772 = inttoptr i64 %t8771 to ptr
  %t8773 = load i64, ptr %t8772
  %t8774 = inttoptr i64 %t8773 to ptr
  %t8775 = call fastcc i64%t8774(i64 %t8770, i64 1, i64 %t8769, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8776 = icmp ne i64 %t8775, 1
  br i1 %t8776, label %then1857, label %else1858
then1857:
  %t8777 = call i64 @rt_eof_object()
  ret i64 %t8777
else1858:
  %t8778 = load i64, ptr @"emit.internal:%port-buf"
  %t8779 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8778, i64 1, i64 %t8769, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8780 = call i64 @rt_record_ref(i64 %t8769, i64 24)
  %t8781 = call i64 @rt_string_ref(i64 %t8779, i64 %t8780)
  ret i64 %t8781
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8782 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8783 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8783)
  %t8784 = and i64 %t8783, -8
  %t8785 = inttoptr i64 %t8784 to ptr
  %t8786 = load i64, ptr %t8785
  %t8787 = inttoptr i64 %t8786 to ptr
  %t8788 = call fastcc i64%t8787(i64 %t8783, i64 2, i64 2, i64 %t8782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8789 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8789)
  %t8790 = and i64 %t8789, -8
  %t8791 = inttoptr i64 %t8790 to ptr
  %t8792 = load i64, ptr %t8791
  %t8793 = inttoptr i64 %t8792 to ptr
  %t8794 = call fastcc i64%t8793(i64 %t8789, i64 1, i64 %t8788, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8795 = icmp ne i64 %t8794, 1
  br i1 %t8795, label %then1859, label %else1860
then1859:
  %t8796 = call i64 @rt_eof_object()
  ret i64 %t8796
else1860:
  %t8797 = load i64, ptr @"emit.internal:%port-buf"
  %t8798 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8797, i64 1, i64 %t8788, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8799 = call i64 @rt_record_ref(i64 %t8788, i64 24)
  %t8800 = call i64 @rt_string_ref(i64 %t8798, i64 %t8799)
  ret i64 %t8800
}

define fastcc i64 @"scheme.base:code_1453"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8805 = icmp eq i64 %argc, 1
  br i1 %t8805, label %argok1862, label %arityerr1861
arityerr1861:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1862:
  %t8806 = and i64 %self, -8
  %t8807 = inttoptr i64 %t8806 to ptr
  %t8808 = getelementptr i64, ptr %t8807, i64 1
  %t8809 = load i64, ptr %t8808
  %t8810 = or i64 %t8809, %a0
  %t8811 = and i64 %t8810, 7
  %t8812 = icmp eq i64 %t8811, 0
  br i1 %t8812, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t8813 = icmp slt i64 %t8809, %a0
  %t8814 = select i1 %t8813, i64 257, i64 1
  br label %fixmerge1865
fixslow1864:
  %t8815 = call i64 @rt_lt(i64 %t8809, i64 %a0)
  br label %fixmerge1865
fixmerge1865:
  %t8816 = phi i64 [ %t8814, %fixfast1863 ], [ %t8815, %fixslow1864 ]
  %t8817 = icmp ne i64 %t8816, 1
  br i1 %t8817, label %then1866, label %else1867
then1866:
  br label %merge1868
else1867:
  %t8818 = or i64 %a0, %t8809
  %t8819 = and i64 %t8818, 7
  %t8820 = icmp eq i64 %t8819, 0
  br i1 %t8820, label %fixfast1869, label %fixslow1870
fixfast1869:
  %t8821 = icmp eq i64 %a0, %t8809
  %t8822 = select i1 %t8821, i64 257, i64 1
  br label %fixmerge1871
fixslow1870:
  %t8823 = call i64 @rt_num_eq(i64 %a0, i64 %t8809)
  br label %fixmerge1871
fixmerge1871:
  %t8824 = phi i64 [ %t8822, %fixfast1869 ], [ %t8823, %fixslow1870 ]
  br label %merge1868
merge1868:
  %t8825 = phi i64 [ 257, %then1866 ], [ %t8824, %fixmerge1871 ]
  %t8826 = icmp ne i64 %t8825, 1
  br i1 %t8826, label %then1872, label %else1873
then1872:
  %t8827 = and i64 %self, -8
  %t8828 = inttoptr i64 %t8827 to ptr
  %t8829 = getelementptr i64, ptr %t8828, i64 2
  %t8830 = load i64, ptr %t8829
  %t8831 = call i64 @rt_record_ref(i64 %t8830, i64 24)
  %t8832 = and i64 %self, -8
  %t8833 = inttoptr i64 %t8832 to ptr
  %t8834 = getelementptr i64, ptr %t8833, i64 2
  %t8835 = load i64, ptr %t8834
  %t8836 = and i64 %self, -8
  %t8837 = inttoptr i64 %t8836 to ptr
  %t8838 = getelementptr i64, ptr %t8837, i64 1
  %t8839 = load i64, ptr %t8838
  %t8840 = call i64 @rt_record_set(i64 %t8835, i64 24, i64 %t8839)
  %t8841 = and i64 %self, -8
  %t8842 = inttoptr i64 %t8841 to ptr
  %t8843 = getelementptr i64, ptr %t8842, i64 3
  %t8844 = load i64, ptr %t8843
  %t8845 = and i64 %self, -8
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = getelementptr i64, ptr %t8846, i64 1
  %t8848 = load i64, ptr %t8847
  %t8849 = call i64 @rt_substring(i64 %t8844, i64 %t8831, i64 %t8848)
  ret i64 %t8849
else1873:
  %t8850 = and i64 %self, -8
  %t8851 = inttoptr i64 %t8850 to ptr
  %t8852 = getelementptr i64, ptr %t8851, i64 3
  %t8853 = load i64, ptr %t8852
  %t8854 = call i64 @rt_string_ref(i64 %t8853, i64 %a0)
  %t8855 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8855)
  %t8856 = and i64 %t8855, -8
  %t8857 = inttoptr i64 %t8856 to ptr
  %t8858 = load i64, ptr %t8857
  %t8859 = inttoptr i64 %t8858 to ptr
  %t8860 = call fastcc i64%t8859(i64 %t8855, i64 2, i64 %t8854, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8861 = icmp ne i64 %t8860, 1
  br i1 %t8861, label %then1874, label %else1875
then1874:
  %t8862 = and i64 %self, -8
  %t8863 = inttoptr i64 %t8862 to ptr
  %t8864 = getelementptr i64, ptr %t8863, i64 2
  %t8865 = load i64, ptr %t8864
  %t8866 = call i64 @rt_record_ref(i64 %t8865, i64 24)
  %t8867 = and i64 %self, -8
  %t8868 = inttoptr i64 %t8867 to ptr
  %t8869 = getelementptr i64, ptr %t8868, i64 2
  %t8870 = load i64, ptr %t8869
  %t8871 = or i64 %a0, 8
  %t8872 = and i64 %t8871, 7
  %t8873 = icmp eq i64 %t8872, 0
  br i1 %t8873, label %fixfast1876, label %fixslow1877
fixfast1876:
  %t8874 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8875 = extractvalue {i64, i1} %t8874, 0
  %t8876 = extractvalue {i64, i1} %t8874, 1
  br i1 %t8876, label %fixslow1877, label %fixmerge1878
fixslow1877:
  %t8877 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1878
fixmerge1878:
  %t8878 = phi i64 [ %t8875, %fixfast1876 ], [ %t8877, %fixslow1877 ]
  %t8879 = call i64 @rt_record_set(i64 %t8870, i64 24, i64 %t8878)
  %t8880 = and i64 %self, -8
  %t8881 = inttoptr i64 %t8880 to ptr
  %t8882 = getelementptr i64, ptr %t8881, i64 3
  %t8883 = load i64, ptr %t8882
  %t8884 = call i64 @rt_substring(i64 %t8883, i64 %t8866, i64 %a0)
  ret i64 %t8884
else1875:
  %t8885 = or i64 %a0, 8
  %t8886 = and i64 %t8885, 7
  %t8887 = icmp eq i64 %t8886, 0
  br i1 %t8887, label %fixfast1879, label %fixslow1880
fixfast1879:
  %t8888 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8889 = extractvalue {i64, i1} %t8888, 0
  %t8890 = extractvalue {i64, i1} %t8888, 1
  br i1 %t8890, label %fixslow1880, label %fixmerge1881
fixslow1880:
  %t8891 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1881
fixmerge1881:
  %t8892 = phi i64 [ %t8889, %fixfast1879 ], [ %t8891, %fixslow1880 ]
  %t8893 = musttail call fastcc i64 @"scheme.base:code_1453"(i64 %self, i64 1, i64 %t8892, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8893
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8894 = icmp sge i64 %argc, 0
  br i1 %t8894, label %argok1883, label %arityerr1882
arityerr1882:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1883:
  %t8895 = call ptr @rt_alloc_words(i64 8)
  %t8896 = getelementptr i64, ptr %t8895, i64 0
  store i64 %a0, ptr %t8896
  %t8897 = getelementptr i64, ptr %t8895, i64 1
  store i64 %a1, ptr %t8897
  %t8898 = getelementptr i64, ptr %t8895, i64 2
  store i64 %a2, ptr %t8898
  %t8899 = getelementptr i64, ptr %t8895, i64 3
  store i64 %a3, ptr %t8899
  %t8900 = getelementptr i64, ptr %t8895, i64 4
  store i64 %a4, ptr %t8900
  %t8901 = getelementptr i64, ptr %t8895, i64 5
  store i64 %a5, ptr %t8901
  %t8902 = getelementptr i64, ptr %t8895, i64 6
  store i64 %a6, ptr %t8902
  %t8903 = getelementptr i64, ptr %t8895, i64 7
  store i64 %a7, ptr %t8903
  %t8904 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8895, ptr %overflow)
  %t8905 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8906 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8906)
  %t8907 = and i64 %t8906, -8
  %t8908 = inttoptr i64 %t8907 to ptr
  %t8909 = load i64, ptr %t8908
  %t8910 = inttoptr i64 %t8909 to ptr
  %t8911 = call fastcc i64%t8910(i64 %t8906, i64 2, i64 %t8904, i64 %t8905, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8912 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8912)
  %t8913 = and i64 %t8912, -8
  %t8914 = inttoptr i64 %t8913 to ptr
  %t8915 = load i64, ptr %t8914
  %t8916 = inttoptr i64 %t8915 to ptr
  %t8917 = call fastcc i64%t8916(i64 %t8912, i64 1, i64 %t8911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8918 = icmp ne i64 %t8917, 1
  br i1 %t8918, label %then1884, label %else1885
then1884:
  %t8919 = call i64 @rt_eof_object()
  ret i64 %t8919
else1885:
  %t8920 = load i64, ptr @"emit.internal:%port-buf"
  %t8921 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8920, i64 1, i64 %t8911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8922 = call i64 @rt_string_length(i64 %t8921)
  %t8923 = call ptr @rt_alloc_words(i64 5)
  %t8924 = ptrtoint ptr %t8923 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1453" to i64), ptr %t8923
  %t8925 = or i64 %t8924, 4
  %t8926 = getelementptr i64, ptr %t8923, i64 1
  store i64 %t8922, ptr %t8926
  %t8927 = getelementptr i64, ptr %t8923, i64 2
  store i64 %t8911, ptr %t8927
  %t8928 = getelementptr i64, ptr %t8923, i64 3
  store i64 %t8921, ptr %t8928
  %t8929 = getelementptr i64, ptr %t8923, i64 4
  store i64 %t8925, ptr %t8929
  %t8930 = call i64 @rt_record_ref(i64 %t8911, i64 24)
  %t8931 = musttail call fastcc i64 @"scheme.base:code_1453"(i64 %t8925, i64 1, i64 %t8930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8931
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8932 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8933 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8933)
  %t8934 = and i64 %t8933, -8
  %t8935 = inttoptr i64 %t8934 to ptr
  %t8936 = load i64, ptr %t8935
  %t8937 = inttoptr i64 %t8936 to ptr
  %t8938 = call fastcc i64%t8937(i64 %t8933, i64 2, i64 2, i64 %t8932, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8939 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8939)
  %t8940 = and i64 %t8939, -8
  %t8941 = inttoptr i64 %t8940 to ptr
  %t8942 = load i64, ptr %t8941
  %t8943 = inttoptr i64 %t8942 to ptr
  %t8944 = call fastcc i64%t8943(i64 %t8939, i64 1, i64 %t8938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8945 = icmp ne i64 %t8944, 1
  br i1 %t8945, label %then1886, label %else1887
then1886:
  %t8946 = call i64 @rt_eof_object()
  ret i64 %t8946
else1887:
  %t8947 = load i64, ptr @"emit.internal:%port-buf"
  %t8948 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8947, i64 1, i64 %t8938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8949 = call i64 @rt_string_length(i64 %t8948)
  %t8950 = call ptr @rt_alloc_words(i64 5)
  %t8951 = ptrtoint ptr %t8950 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1453" to i64), ptr %t8950
  %t8952 = or i64 %t8951, 4
  %t8953 = getelementptr i64, ptr %t8950, i64 1
  store i64 %t8949, ptr %t8953
  %t8954 = getelementptr i64, ptr %t8950, i64 2
  store i64 %t8938, ptr %t8954
  %t8955 = getelementptr i64, ptr %t8950, i64 3
  store i64 %t8948, ptr %t8955
  %t8956 = getelementptr i64, ptr %t8950, i64 4
  store i64 %t8952, ptr %t8956
  %t8957 = call i64 @rt_record_ref(i64 %t8938, i64 24)
  %t8958 = musttail call fastcc i64 @"scheme.base:code_1453"(i64 %t8952, i64 1, i64 %t8957, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8958
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8963 = icmp sge i64 %argc, 1
  br i1 %t8963, label %argok1889, label %arityerr1888
arityerr1888:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1889:
  %t8964 = call ptr @rt_alloc_words(i64 8)
  %t8965 = getelementptr i64, ptr %t8964, i64 0
  store i64 %a0, ptr %t8965
  %t8966 = getelementptr i64, ptr %t8964, i64 1
  store i64 %a1, ptr %t8966
  %t8967 = getelementptr i64, ptr %t8964, i64 2
  store i64 %a2, ptr %t8967
  %t8968 = getelementptr i64, ptr %t8964, i64 3
  store i64 %a3, ptr %t8968
  %t8969 = getelementptr i64, ptr %t8964, i64 4
  store i64 %a4, ptr %t8969
  %t8970 = getelementptr i64, ptr %t8964, i64 5
  store i64 %a5, ptr %t8970
  %t8971 = getelementptr i64, ptr %t8964, i64 6
  store i64 %a6, ptr %t8971
  %t8972 = getelementptr i64, ptr %t8964, i64 7
  store i64 %a7, ptr %t8972
  %t8973 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8964, ptr %overflow)
  %t8974 = call i64 @rt_intern(ptr @.str.sym.93)
  %t8975 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8975)
  %t8976 = and i64 %t8975, -8
  %t8977 = inttoptr i64 %t8976 to ptr
  %t8978 = load i64, ptr %t8977
  %t8979 = inttoptr i64 %t8978 to ptr
  %t8980 = call fastcc i64%t8979(i64 %t8975, i64 2, i64 %t8973, i64 %t8974, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8981 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8981)
  %t8982 = and i64 %t8981, -8
  %t8983 = inttoptr i64 %t8982 to ptr
  %t8984 = load i64, ptr %t8983
  %t8985 = inttoptr i64 %t8984 to ptr
  %t8986 = call fastcc i64%t8985(i64 %t8981, i64 1, i64 %t8980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8987 = icmp ne i64 %t8986, 1
  br i1 %t8987, label %then1890, label %else1891
then1890:
  %t8988 = call i64 @rt_eof_object()
  ret i64 %t8988
else1891:
  %t8989 = load i64, ptr @"emit.internal:%port-buf"
  %t8990 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8989, i64 1, i64 %t8980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8991 = call i64 @rt_string_length(i64 %t8990)
  %t8992 = call i64 @rt_record_ref(i64 %t8980, i64 24)
  %t8993 = or i64 %t8992, %a0
  %t8994 = and i64 %t8993, 7
  %t8995 = icmp eq i64 %t8994, 0
  br i1 %t8995, label %fixfast1892, label %fixslow1893
fixfast1892:
  %t8996 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8992, i64 %a0)
  %t8997 = extractvalue {i64, i1} %t8996, 0
  %t8998 = extractvalue {i64, i1} %t8996, 1
  br i1 %t8998, label %fixslow1893, label %fixmerge1894
fixslow1893:
  %t8999 = call i64 @rt_add(i64 %t8992, i64 %a0)
  br label %fixmerge1894
fixmerge1894:
  %t9000 = phi i64 [ %t8997, %fixfast1892 ], [ %t8999, %fixslow1893 ]
  %t9001 = or i64 %t8991, %t9000
  %t9002 = and i64 %t9001, 7
  %t9003 = icmp eq i64 %t9002, 0
  br i1 %t9003, label %fixfast1895, label %fixslow1896
fixfast1895:
  %t9004 = icmp slt i64 %t8991, %t9000
  %t9005 = select i1 %t9004, i64 257, i64 1
  br label %fixmerge1897
fixslow1896:
  %t9006 = call i64 @rt_lt(i64 %t8991, i64 %t9000)
  br label %fixmerge1897
fixmerge1897:
  %t9007 = phi i64 [ %t9005, %fixfast1895 ], [ %t9006, %fixslow1896 ]
  %t9008 = icmp ne i64 %t9007, 1
  br i1 %t9008, label %then1898, label %else1899
then1898:
  br label %merge1900
else1899:
  %t9009 = or i64 %t8992, %a0
  %t9010 = and i64 %t9009, 7
  %t9011 = icmp eq i64 %t9010, 0
  br i1 %t9011, label %fixfast1901, label %fixslow1902
fixfast1901:
  %t9012 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8992, i64 %a0)
  %t9013 = extractvalue {i64, i1} %t9012, 0
  %t9014 = extractvalue {i64, i1} %t9012, 1
  br i1 %t9014, label %fixslow1902, label %fixmerge1903
fixslow1902:
  %t9015 = call i64 @rt_add(i64 %t8992, i64 %a0)
  br label %fixmerge1903
fixmerge1903:
  %t9016 = phi i64 [ %t9013, %fixfast1901 ], [ %t9015, %fixslow1902 ]
  br label %merge1900
merge1900:
  %t9017 = phi i64 [ %t8991, %then1898 ], [ %t9016, %fixmerge1903 ]
  %t9018 = call i64 @rt_record_set(i64 %t8980, i64 24, i64 %t9017)
  %t9019 = call i64 @rt_substring(i64 %t8990, i64 %t8992, i64 %t9017)
  ret i64 %t9019
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9020 = call i64 @rt_intern(ptr @.str.sym.93)
  %t9021 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t9021)
  %t9022 = and i64 %t9021, -8
  %t9023 = inttoptr i64 %t9022 to ptr
  %t9024 = load i64, ptr %t9023
  %t9025 = inttoptr i64 %t9024 to ptr
  %t9026 = call fastcc i64%t9025(i64 %t9021, i64 2, i64 2, i64 %t9020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9027 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t9027)
  %t9028 = and i64 %t9027, -8
  %t9029 = inttoptr i64 %t9028 to ptr
  %t9030 = load i64, ptr %t9029
  %t9031 = inttoptr i64 %t9030 to ptr
  %t9032 = call fastcc i64%t9031(i64 %t9027, i64 1, i64 %t9026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9033 = icmp ne i64 %t9032, 1
  br i1 %t9033, label %then1904, label %else1905
then1904:
  %t9034 = call i64 @rt_eof_object()
  ret i64 %t9034
else1905:
  %t9035 = load i64, ptr @"emit.internal:%port-buf"
  %t9036 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9035, i64 1, i64 %t9026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9037 = call i64 @rt_string_length(i64 %t9036)
  %t9038 = call i64 @rt_record_ref(i64 %t9026, i64 24)
  %t9039 = or i64 %t9038, %a0
  %t9040 = and i64 %t9039, 7
  %t9041 = icmp eq i64 %t9040, 0
  br i1 %t9041, label %fixfast1906, label %fixslow1907
fixfast1906:
  %t9042 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9038, i64 %a0)
  %t9043 = extractvalue {i64, i1} %t9042, 0
  %t9044 = extractvalue {i64, i1} %t9042, 1
  br i1 %t9044, label %fixslow1907, label %fixmerge1908
fixslow1907:
  %t9045 = call i64 @rt_add(i64 %t9038, i64 %a0)
  br label %fixmerge1908
fixmerge1908:
  %t9046 = phi i64 [ %t9043, %fixfast1906 ], [ %t9045, %fixslow1907 ]
  %t9047 = or i64 %t9037, %t9046
  %t9048 = and i64 %t9047, 7
  %t9049 = icmp eq i64 %t9048, 0
  br i1 %t9049, label %fixfast1909, label %fixslow1910
fixfast1909:
  %t9050 = icmp slt i64 %t9037, %t9046
  %t9051 = select i1 %t9050, i64 257, i64 1
  br label %fixmerge1911
fixslow1910:
  %t9052 = call i64 @rt_lt(i64 %t9037, i64 %t9046)
  br label %fixmerge1911
fixmerge1911:
  %t9053 = phi i64 [ %t9051, %fixfast1909 ], [ %t9052, %fixslow1910 ]
  %t9054 = icmp ne i64 %t9053, 1
  br i1 %t9054, label %then1912, label %else1913
then1912:
  br label %merge1914
else1913:
  %t9055 = or i64 %t9038, %a0
  %t9056 = and i64 %t9055, 7
  %t9057 = icmp eq i64 %t9056, 0
  br i1 %t9057, label %fixfast1915, label %fixslow1916
fixfast1915:
  %t9058 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9038, i64 %a0)
  %t9059 = extractvalue {i64, i1} %t9058, 0
  %t9060 = extractvalue {i64, i1} %t9058, 1
  br i1 %t9060, label %fixslow1916, label %fixmerge1917
fixslow1916:
  %t9061 = call i64 @rt_add(i64 %t9038, i64 %a0)
  br label %fixmerge1917
fixmerge1917:
  %t9062 = phi i64 [ %t9059, %fixfast1915 ], [ %t9061, %fixslow1916 ]
  br label %merge1914
merge1914:
  %t9063 = phi i64 [ %t9037, %then1912 ], [ %t9062, %fixmerge1917 ]
  %t9064 = call i64 @rt_record_set(i64 %t9026, i64 24, i64 %t9063)
  %t9065 = call i64 @rt_substring(i64 %t9036, i64 %t9038, i64 %t9063)
  ret i64 %t9065
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9070 = icmp eq i64 %argc, 0
  br i1 %t9070, label %argok1919, label %arityerr1918
arityerr1918:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1919:
  %t9071 = call i64 @rt_port_open_output_string()
  %t9072 = icmp ne i64 %t9071, 1
  br i1 %t9072, label %then1920, label %else1921
then1920:
  %t9073 = load i64, ptr @"emit.internal:%make-port"
  %t9074 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9073, i64 6, i64 %t9071, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t9074
else1921:
  %t9075 = call i64 @rt_intern(ptr @.str.sym.94)
  %t9076 = call i64 @rt_make_string(ptr @.str.lit.95, i64 33)
  %t9077 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9077)
  %t9078 = and i64 %t9077, -8
  %t9079 = inttoptr i64 %t9078 to ptr
  %t9080 = load i64, ptr %t9079
  %t9081 = inttoptr i64 %t9080 to ptr
  %t9082 = musttail call fastcc i64 %t9081(i64 %t9077, i64 2, i64 %t9075, i64 %t9076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9082
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9087 = icmp eq i64 %argc, 1
  br i1 %t9087, label %argok1923, label %arityerr1922
arityerr1922:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1923:
  %t9088 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9088)
  %t9089 = and i64 %t9088, -8
  %t9090 = inttoptr i64 %t9089 to ptr
  %t9091 = load i64, ptr %t9090
  %t9092 = inttoptr i64 %t9091 to ptr
  %t9093 = call fastcc i64%t9092(i64 %t9088, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9094 = call i64 @rt_not(i64 %t9093)
  %t9095 = icmp ne i64 %t9094, 1
  br i1 %t9095, label %then1924, label %else1925
then1924:
  %t9096 = call i64 @rt_intern(ptr @.str.sym.96)
  %t9097 = call i64 @rt_make_string(ptr @.str.lit.97, i64 18)
  %t9098 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9098)
  %t9099 = and i64 %t9098, -8
  %t9100 = inttoptr i64 %t9099 to ptr
  %t9101 = load i64, ptr %t9100
  %t9102 = inttoptr i64 %t9101 to ptr
  %t9103 = musttail call fastcc i64 %t9102(i64 %t9098, i64 3, i64 %t9096, i64 %t9097, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9103
else1925:
  %t9104 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9105 = call i64 @rt_not(i64 %t9104)
  %t9106 = icmp ne i64 %t9105, 1
  br i1 %t9106, label %then1926, label %else1927
then1926:
  %t9107 = call i64 @rt_intern(ptr @.str.sym.96)
  %t9108 = call i64 @rt_make_string(ptr @.str.lit.98, i64 17)
  %t9109 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9109)
  %t9110 = and i64 %t9109, -8
  %t9111 = inttoptr i64 %t9110 to ptr
  %t9112 = load i64, ptr %t9111
  %t9113 = inttoptr i64 %t9112 to ptr
  %t9114 = musttail call fastcc i64 %t9113(i64 %t9109, i64 3, i64 %t9107, i64 %t9108, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9114
else1927:
  %t9115 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9116 = call i64 @rt_port_get_output_string(i64 %t9115)
  ret i64 %t9116
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9121 = icmp eq i64 %argc, 1
  br i1 %t9121, label %argok1929, label %arityerr1928
arityerr1928:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1929:
  %t9122 = call i64 @rt_intern(ptr @.str.sym.99)
  %t9123 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9123)
  %t9124 = and i64 %t9123, -8
  %t9125 = inttoptr i64 %t9124 to ptr
  %t9126 = load i64, ptr %t9125
  %t9127 = inttoptr i64 %t9126 to ptr
  %t9128 = call fastcc i64%t9127(i64 %t9123, i64 2, i64 %a0, i64 %t9122, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9129 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9130 = call i64 @rt_port_flush(i64 %t9129)
  ret i64 %t9130
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9135 = icmp eq i64 %argc, 1
  br i1 %t9135, label %argok1931, label %arityerr1930
arityerr1930:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1931:
  %t9136 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t9136)
  %t9137 = and i64 %t9136, -8
  %t9138 = inttoptr i64 %t9137 to ptr
  %t9139 = load i64, ptr %t9138
  %t9140 = inttoptr i64 %t9139 to ptr
  %t9141 = call fastcc i64%t9140(i64 %t9136, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9142 = call i64 @rt_not(i64 %t9141)
  %t9143 = icmp ne i64 %t9142, 1
  br i1 %t9143, label %then1932, label %else1933
then1932:
  %t9144 = call i64 @rt_intern(ptr @.str.sym.100)
  %t9145 = call i64 @rt_make_string(ptr @.str.lit.101, i64 10)
  %t9146 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9146)
  %t9147 = and i64 %t9146, -8
  %t9148 = inttoptr i64 %t9147 to ptr
  %t9149 = load i64, ptr %t9148
  %t9150 = inttoptr i64 %t9149 to ptr
  %t9151 = musttail call fastcc i64 %t9150(i64 %t9146, i64 3, i64 %t9144, i64 %t9145, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9151
else1933:
  %t9152 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9153 = icmp ne i64 %t9152, 1
  br i1 %t9153, label %then1934, label %else1935
then1934:
  %t9154 = icmp ne i64 1, 1
  br i1 %t9154, label %then1936, label %else1937
then1936:
  ret i64 1
else1937:
  ret i64 17
else1935:
  %t9155 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t9156 = call i64 @rt_not(i64 %t9155)
  %t9157 = icmp ne i64 %t9156, 1
  br i1 %t9157, label %then1938, label %else1939
then1938:
  %t9158 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9159 = call i64 @rt_port_close(i64 %t9158)
  br label %merge1940
else1939:
  br label %merge1940
merge1940:
  %t9160 = phi i64 [ %t9159, %then1938 ], [ 17, %else1939 ]
  %t9161 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t9162 = icmp ne i64 1, 1
  br i1 %t9162, label %then1941, label %else1942
then1941:
  ret i64 1
else1942:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9167 = icmp eq i64 %argc, 1
  br i1 %t9167, label %argok1944, label %arityerr1943
arityerr1943:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1944:
  %t9168 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9168)
  %t9169 = and i64 %t9168, -8
  %t9170 = inttoptr i64 %t9169 to ptr
  %t9171 = load i64, ptr %t9170
  %t9172 = inttoptr i64 %t9171 to ptr
  %t9173 = call fastcc i64%t9172(i64 %t9168, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9174 = icmp ne i64 %t9173, 1
  br i1 %t9174, label %then1945, label %else1946
then1945:
  %t9175 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9175)
  %t9176 = and i64 %t9175, -8
  %t9177 = inttoptr i64 %t9176 to ptr
  %t9178 = load i64, ptr %t9177
  %t9179 = inttoptr i64 %t9178 to ptr
  %t9180 = musttail call fastcc i64 %t9179(i64 %t9175, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9180
else1946:
  %t9181 = call i64 @rt_intern(ptr @.str.sym.102)
  %t9182 = call i64 @rt_make_string(ptr @.str.lit.103, i64 17)
  %t9183 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9183)
  %t9184 = and i64 %t9183, -8
  %t9185 = inttoptr i64 %t9184 to ptr
  %t9186 = load i64, ptr %t9185
  %t9187 = inttoptr i64 %t9186 to ptr
  %t9188 = musttail call fastcc i64 %t9187(i64 %t9183, i64 3, i64 %t9181, i64 %t9182, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9188
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9193 = icmp eq i64 %argc, 1
  br i1 %t9193, label %argok1948, label %arityerr1947
arityerr1947:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1948:
  %t9194 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9194)
  %t9195 = and i64 %t9194, -8
  %t9196 = inttoptr i64 %t9195 to ptr
  %t9197 = load i64, ptr %t9196
  %t9198 = inttoptr i64 %t9197 to ptr
  %t9199 = call fastcc i64%t9198(i64 %t9194, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9200 = icmp ne i64 %t9199, 1
  br i1 %t9200, label %then1949, label %else1950
then1949:
  %t9201 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9201)
  %t9202 = and i64 %t9201, -8
  %t9203 = inttoptr i64 %t9202 to ptr
  %t9204 = load i64, ptr %t9203
  %t9205 = inttoptr i64 %t9204 to ptr
  %t9206 = musttail call fastcc i64 %t9205(i64 %t9201, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9206
else1950:
  %t9207 = call i64 @rt_intern(ptr @.str.sym.104)
  %t9208 = call i64 @rt_make_string(ptr @.str.lit.105, i64 18)
  %t9209 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9209)
  %t9210 = and i64 %t9209, -8
  %t9211 = inttoptr i64 %t9210 to ptr
  %t9212 = load i64, ptr %t9211
  %t9213 = inttoptr i64 %t9212 to ptr
  %t9214 = musttail call fastcc i64 %t9213(i64 %t9209, i64 3, i64 %t9207, i64 %t9208, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9214
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9222 = icmp sge i64 %argc, 0
  br i1 %t9222, label %argok1952, label %arityerr1951
arityerr1951:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1952:
  %t9223 = call ptr @rt_alloc_words(i64 8)
  %t9224 = getelementptr i64, ptr %t9223, i64 0
  store i64 %a0, ptr %t9224
  %t9225 = getelementptr i64, ptr %t9223, i64 1
  store i64 %a1, ptr %t9225
  %t9226 = getelementptr i64, ptr %t9223, i64 2
  store i64 %a2, ptr %t9226
  %t9227 = getelementptr i64, ptr %t9223, i64 3
  store i64 %a3, ptr %t9227
  %t9228 = getelementptr i64, ptr %t9223, i64 4
  store i64 %a4, ptr %t9228
  %t9229 = getelementptr i64, ptr %t9223, i64 5
  store i64 %a5, ptr %t9229
  %t9230 = getelementptr i64, ptr %t9223, i64 6
  store i64 %a6, ptr %t9230
  %t9231 = getelementptr i64, ptr %t9223, i64 7
  store i64 %a7, ptr %t9231
  %t9232 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9223, ptr %overflow)
  %t9233 = call i64 @rt_null_p(i64 %t9232)
  %t9234 = icmp ne i64 %t9233, 1
  br i1 %t9234, label %then1953, label %else1954
then1953:
  %t9235 = load i64, ptr @"scheme.base:%stdout-port"
  %t9236 = call i64 @rt_not(i64 %t9235)
  %t9237 = icmp ne i64 %t9236, 1
  br i1 %t9237, label %then1955, label %else1956
then1955:
  %t9238 = load i64, ptr @"emit.internal:%make-port"
  %t9239 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9238, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9240 = call i64 @rt_root(i64 %t9239)
  store i64 %t9240, ptr @"scheme.base:%stdout-port"
  %t9241 = call i64 @rt_set_current_output(i64 0)
  br label %merge1957
else1956:
  br label %merge1957
merge1957:
  %t9242 = phi i64 [ %t9241, %then1955 ], [ 17, %else1956 ]
  %t9243 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9243
else1954:
  %t9244 = call i64 @rt_car(i64 %t9232)
  %t9245 = call i64 @rt_root(i64 %t9244)
  store i64 %t9245, ptr @"scheme.base:%stdout-port"
  %t9246 = call i64 @rt_record_ref(i64 %t9244, i64 0)
  %t9247 = call i64 @rt_set_current_output(i64 %t9246)
  %t9248 = icmp ne i64 1, 1
  br i1 %t9248, label %then1958, label %else1959
then1958:
  ret i64 1
else1959:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9249 = call i64 @rt_null_p(i64 2)
  %t9250 = icmp ne i64 %t9249, 1
  br i1 %t9250, label %then1960, label %else1961
then1960:
  %t9251 = load i64, ptr @"scheme.base:%stdout-port"
  %t9252 = call i64 @rt_not(i64 %t9251)
  %t9253 = icmp ne i64 %t9252, 1
  br i1 %t9253, label %then1962, label %else1963
then1962:
  %t9254 = load i64, ptr @"emit.internal:%make-port"
  %t9255 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9254, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9256 = call i64 @rt_root(i64 %t9255)
  store i64 %t9256, ptr @"scheme.base:%stdout-port"
  %t9257 = call i64 @rt_set_current_output(i64 0)
  br label %merge1964
else1963:
  br label %merge1964
merge1964:
  %t9258 = phi i64 [ %t9257, %then1962 ], [ 17, %else1963 ]
  %t9259 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9259
else1961:
  %t9260 = call i64 @rt_car(i64 2)
  %t9261 = call i64 @rt_root(i64 %t9260)
  store i64 %t9261, ptr @"scheme.base:%stdout-port"
  %t9262 = call i64 @rt_record_ref(i64 %t9260, i64 0)
  %t9263 = call i64 @rt_set_current_output(i64 %t9262)
  %t9264 = icmp ne i64 1, 1
  br i1 %t9264, label %then1965, label %else1966
then1965:
  ret i64 1
else1966:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9269 = icmp sge i64 %argc, 0
  br i1 %t9269, label %argok1968, label %arityerr1967
arityerr1967:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1968:
  %t9270 = call ptr @rt_alloc_words(i64 8)
  %t9271 = getelementptr i64, ptr %t9270, i64 0
  store i64 %a0, ptr %t9271
  %t9272 = getelementptr i64, ptr %t9270, i64 1
  store i64 %a1, ptr %t9272
  %t9273 = getelementptr i64, ptr %t9270, i64 2
  store i64 %a2, ptr %t9273
  %t9274 = getelementptr i64, ptr %t9270, i64 3
  store i64 %a3, ptr %t9274
  %t9275 = getelementptr i64, ptr %t9270, i64 4
  store i64 %a4, ptr %t9275
  %t9276 = getelementptr i64, ptr %t9270, i64 5
  store i64 %a5, ptr %t9276
  %t9277 = getelementptr i64, ptr %t9270, i64 6
  store i64 %a6, ptr %t9277
  %t9278 = getelementptr i64, ptr %t9270, i64 7
  store i64 %a7, ptr %t9278
  %t9279 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9270, ptr %overflow)
  %t9280 = call i64 @rt_null_p(i64 %t9279)
  %t9281 = icmp ne i64 %t9280, 1
  br i1 %t9281, label %then1969, label %else1970
then1969:
  %t9282 = load i64, ptr @"scheme.base:%stderr-port"
  %t9283 = call i64 @rt_not(i64 %t9282)
  %t9284 = icmp ne i64 %t9283, 1
  br i1 %t9284, label %then1971, label %else1972
then1971:
  %t9285 = load i64, ptr @"emit.internal:%make-port"
  %t9286 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9285, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9287 = call i64 @rt_root(i64 %t9286)
  store i64 %t9287, ptr @"scheme.base:%stderr-port"
  br label %merge1973
else1972:
  br label %merge1973
merge1973:
  %t9288 = phi i64 [ 17, %then1971 ], [ 17, %else1972 ]
  %t9289 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9289
else1970:
  %t9290 = call i64 @rt_car(i64 %t9279)
  %t9291 = call i64 @rt_root(i64 %t9290)
  store i64 %t9291, ptr @"scheme.base:%stderr-port"
  %t9292 = icmp ne i64 1, 1
  br i1 %t9292, label %then1974, label %else1975
then1974:
  ret i64 1
else1975:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9293 = call i64 @rt_null_p(i64 2)
  %t9294 = icmp ne i64 %t9293, 1
  br i1 %t9294, label %then1976, label %else1977
then1976:
  %t9295 = load i64, ptr @"scheme.base:%stderr-port"
  %t9296 = call i64 @rt_not(i64 %t9295)
  %t9297 = icmp ne i64 %t9296, 1
  br i1 %t9297, label %then1978, label %else1979
then1978:
  %t9298 = load i64, ptr @"emit.internal:%make-port"
  %t9299 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9298, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9300 = call i64 @rt_root(i64 %t9299)
  store i64 %t9300, ptr @"scheme.base:%stderr-port"
  br label %merge1980
else1979:
  br label %merge1980
merge1980:
  %t9301 = phi i64 [ 17, %then1978 ], [ 17, %else1979 ]
  %t9302 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9302
else1977:
  %t9303 = call i64 @rt_car(i64 2)
  %t9304 = call i64 @rt_root(i64 %t9303)
  store i64 %t9304, ptr @"scheme.base:%stderr-port"
  %t9305 = icmp ne i64 1, 1
  br i1 %t9305, label %then1981, label %else1982
then1981:
  ret i64 1
else1982:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9310 = icmp sge i64 %argc, 0
  br i1 %t9310, label %argok1984, label %arityerr1983
arityerr1983:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1984:
  %t9311 = call ptr @rt_alloc_words(i64 8)
  %t9312 = getelementptr i64, ptr %t9311, i64 0
  store i64 %a0, ptr %t9312
  %t9313 = getelementptr i64, ptr %t9311, i64 1
  store i64 %a1, ptr %t9313
  %t9314 = getelementptr i64, ptr %t9311, i64 2
  store i64 %a2, ptr %t9314
  %t9315 = getelementptr i64, ptr %t9311, i64 3
  store i64 %a3, ptr %t9315
  %t9316 = getelementptr i64, ptr %t9311, i64 4
  store i64 %a4, ptr %t9316
  %t9317 = getelementptr i64, ptr %t9311, i64 5
  store i64 %a5, ptr %t9317
  %t9318 = getelementptr i64, ptr %t9311, i64 6
  store i64 %a6, ptr %t9318
  %t9319 = getelementptr i64, ptr %t9311, i64 7
  store i64 %a7, ptr %t9319
  %t9320 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9311, ptr %overflow)
  %t9321 = call i64 @rt_null_p(i64 %t9320)
  %t9322 = icmp ne i64 %t9321, 1
  br i1 %t9322, label %then1985, label %else1986
then1985:
  %t9323 = load i64, ptr @"scheme.base:%stdin-port"
  %t9324 = call i64 @rt_not(i64 %t9323)
  %t9325 = icmp ne i64 %t9324, 1
  br i1 %t9325, label %then1987, label %else1988
then1987:
  %t9326 = load i64, ptr @"emit.internal:%make-port"
  %t9327 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9326, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9328 = call i64 @rt_root(i64 %t9327)
  store i64 %t9328, ptr @"scheme.base:%stdin-port"
  br label %merge1989
else1988:
  br label %merge1989
merge1989:
  %t9329 = phi i64 [ 17, %then1987 ], [ 17, %else1988 ]
  %t9330 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9330
else1986:
  %t9331 = call i64 @rt_car(i64 %t9320)
  %t9332 = call i64 @rt_root(i64 %t9331)
  store i64 %t9332, ptr @"scheme.base:%stdin-port"
  %t9333 = icmp ne i64 1, 1
  br i1 %t9333, label %then1990, label %else1991
then1990:
  ret i64 1
else1991:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9334 = call i64 @rt_null_p(i64 2)
  %t9335 = icmp ne i64 %t9334, 1
  br i1 %t9335, label %then1992, label %else1993
then1992:
  %t9336 = load i64, ptr @"scheme.base:%stdin-port"
  %t9337 = call i64 @rt_not(i64 %t9336)
  %t9338 = icmp ne i64 %t9337, 1
  br i1 %t9338, label %then1994, label %else1995
then1994:
  %t9339 = load i64, ptr @"emit.internal:%make-port"
  %t9340 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9339, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9341 = call i64 @rt_root(i64 %t9340)
  store i64 %t9341, ptr @"scheme.base:%stdin-port"
  br label %merge1996
else1995:
  br label %merge1996
merge1996:
  %t9342 = phi i64 [ 17, %then1994 ], [ 17, %else1995 ]
  %t9343 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9343
else1993:
  %t9344 = call i64 @rt_car(i64 2)
  %t9345 = call i64 @rt_root(i64 %t9344)
  store i64 %t9345, ptr @"scheme.base:%stdin-port"
  %t9346 = icmp ne i64 1, 1
  br i1 %t9346, label %then1997, label %else1998
then1997:
  ret i64 1
else1998:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1487"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9351 = icmp eq i64 %argc, 0
  br i1 %t9351, label %argok2000, label %arityerr1999
arityerr1999:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2000:
  %t9352 = icmp ne i64 1, 1
  br i1 %t9352, label %then2001, label %else2002
then2001:
  ret i64 1
else2002:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1489"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9353 = icmp eq i64 %argc, 0
  br i1 %t9353, label %argok2004, label %arityerr2003
arityerr2003:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2004:
  %t9354 = and i64 %self, -8
  %t9355 = inttoptr i64 %t9354 to ptr
  %t9356 = getelementptr i64, ptr %t9355, i64 2
  %t9357 = load i64, ptr %t9356
  %t9358 = and i64 %self, -8
  %t9359 = inttoptr i64 %t9358 to ptr
  %t9360 = getelementptr i64, ptr %t9359, i64 1
  %t9361 = load i64, ptr %t9360
  call void @rt_check_callable(i64 %t9361)
  %t9362 = and i64 %t9361, -8
  %t9363 = inttoptr i64 %t9362 to ptr
  %t9364 = load i64, ptr %t9363
  %t9365 = inttoptr i64 %t9364 to ptr
  %t9366 = musttail call fastcc i64 %t9365(i64 %t9361, i64 1, i64 %t9357, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9366
}

define fastcc i64 @"scheme.base:code_1491"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9367 = icmp eq i64 %argc, 0
  br i1 %t9367, label %argok2006, label %arityerr2005
arityerr2005:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2006:
  %t9368 = and i64 %self, -8
  %t9369 = inttoptr i64 %t9368 to ptr
  %t9370 = getelementptr i64, ptr %t9369, i64 1
  %t9371 = load i64, ptr %t9370
  %t9372 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9372)
  %t9373 = and i64 %t9372, -8
  %t9374 = inttoptr i64 %t9373 to ptr
  %t9375 = load i64, ptr %t9374
  %t9376 = inttoptr i64 %t9375 to ptr
  %t9377 = musttail call fastcc i64 %t9376(i64 %t9372, i64 1, i64 %t9371, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9377
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9378 = icmp eq i64 %argc, 2
  br i1 %t9378, label %argok2008, label %arityerr2007
arityerr2007:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok2008:
  %t9379 = call ptr @rt_alloc_words(i64 1)
  %t9380 = ptrtoint ptr %t9379 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1487" to i64), ptr %t9379
  %t9381 = or i64 %t9380, 4
  %t9382 = call ptr @rt_alloc_words(i64 3)
  %t9383 = ptrtoint ptr %t9382 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1489" to i64), ptr %t9382
  %t9384 = getelementptr i64, ptr %t9382, i64 1
  store i64 %a1, ptr %t9384
  %t9385 = getelementptr i64, ptr %t9382, i64 2
  store i64 %a0, ptr %t9385
  %t9386 = or i64 %t9383, 4
  %t9387 = call ptr @rt_alloc_words(i64 2)
  %t9388 = ptrtoint ptr %t9387 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1491" to i64), ptr %t9387
  %t9389 = getelementptr i64, ptr %t9387, i64 1
  store i64 %a0, ptr %t9389
  %t9390 = or i64 %t9388, 4
  %t9391 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t9391)
  %t9392 = and i64 %t9391, -8
  %t9393 = inttoptr i64 %t9392 to ptr
  %t9394 = load i64, ptr %t9393
  %t9395 = inttoptr i64 %t9394 to ptr
  %t9396 = musttail call fastcc i64 %t9395(i64 %t9391, i64 3, i64 %t9381, i64 %t9386, i64 %t9390, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9396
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
  %t878 = call ptr @rt_alloc_words(i64 1)
  %t879 = ptrtoint ptr %t878 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-list" to i64), ptr %t878
  %t880 = or i64 %t879, 4
  %t881 = call i64 @rt_root(i64 %t880)
  store i64 %t881, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t904 = call ptr @rt_alloc_words(i64 1)
  %t905 = ptrtoint ptr %t904 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax-fold" to i64), ptr %t904
  %t906 = or i64 %t905, 4
  %t907 = call i64 @rt_root(i64 %t906)
  store i64 %t907, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t916 = call ptr @rt_alloc_words(i64 1)
  %t917 = ptrtoint ptr %t916 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax" to i64), ptr %t916
  %t918 = or i64 %t917, 4
  %t919 = call i64 @rt_root(i64 %t918)
  store i64 %t919, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t958 = call ptr @rt_alloc_words(i64 1)
  %t959 = ptrtoint ptr %t958 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:max" to i64), ptr %t958
  %t960 = or i64 %t959, 4
  %t961 = call i64 @rt_root(i64 %t960)
  store i64 %t961, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t1000 = call ptr @rt_alloc_words(i64 1)
  %t1001 = ptrtoint ptr %t1000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:min" to i64), ptr %t1000
  %t1002 = or i64 %t1001, 4
  %t1003 = call i64 @rt_root(i64 %t1002)
  store i64 %t1003, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t1006 = call ptr @rt_alloc_words(i64 1)
  %t1007 = ptrtoint ptr %t1006 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:complex?" to i64), ptr %t1006
  %t1008 = or i64 %t1007, 4
  %t1009 = call i64 @rt_root(i64 %t1008)
  store i64 %t1009, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t1014 = call ptr @rt_alloc_words(i64 1)
  %t1015 = ptrtoint ptr %t1014 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer?" to i64), ptr %t1014
  %t1016 = or i64 %t1015, 4
  %t1017 = call i64 @rt_root(i64 %t1016)
  store i64 %t1017, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t1022 = call ptr @rt_alloc_words(i64 1)
  %t1023 = ptrtoint ptr %t1022 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rational?" to i64), ptr %t1022
  %t1024 = or i64 %t1023, 4
  %t1025 = call i64 @rt_root(i64 %t1024)
  store i64 %t1025, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t1034 = call ptr @rt_alloc_words(i64 1)
  %t1035 = ptrtoint ptr %t1034 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:positive?" to i64), ptr %t1034
  %t1036 = or i64 %t1035, 4
  %t1037 = call i64 @rt_root(i64 %t1036)
  store i64 %t1037, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t1046 = call ptr @rt_alloc_words(i64 1)
  %t1047 = ptrtoint ptr %t1046 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:negative?" to i64), ptr %t1046
  %t1048 = or i64 %t1047, 4
  %t1049 = call i64 @rt_root(i64 %t1048)
  store i64 %t1049, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t1059 = call ptr @rt_alloc_words(i64 1)
  %t1060 = ptrtoint ptr %t1059 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:even?" to i64), ptr %t1059
  %t1061 = or i64 %t1060, 4
  %t1062 = call i64 @rt_root(i64 %t1061)
  store i64 %t1062, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1073 = call ptr @rt_alloc_words(i64 1)
  %t1074 = ptrtoint ptr %t1073 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:odd?" to i64), ptr %t1073
  %t1075 = or i64 %t1074, 4
  %t1076 = call i64 @rt_root(i64 %t1075)
  store i64 %t1076, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1094 = call ptr @rt_alloc_words(i64 1)
  %t1095 = ptrtoint ptr %t1094 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:abs" to i64), ptr %t1094
  %t1096 = or i64 %t1095, 4
  %t1097 = call i64 @rt_root(i64 %t1096)
  store i64 %t1097, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1108 = call ptr @rt_alloc_words(i64 1)
  %t1109 = ptrtoint ptr %t1108 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:square" to i64), ptr %t1108
  %t1110 = or i64 %t1109, 4
  %t1111 = call i64 @rt_root(i64 %t1110)
  store i64 %t1111, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1128 = call ptr @rt_alloc_words(i64 1)
  %t1129 = ptrtoint ptr %t1128 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd2" to i64), ptr %t1128
  %t1130 = or i64 %t1129, 4
  %t1131 = call i64 @rt_root(i64 %t1130)
  store i64 %t1131, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1161 = call ptr @rt_alloc_words(i64 1)
  %t1162 = ptrtoint ptr %t1161 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd-fold" to i64), ptr %t1161
  %t1163 = or i64 %t1162, 4
  %t1164 = call i64 @rt_root(i64 %t1163)
  store i64 %t1164, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1206 = call ptr @rt_alloc_words(i64 1)
  %t1207 = ptrtoint ptr %t1206 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%lcm-fold" to i64), ptr %t1206
  %t1208 = or i64 %t1207, 4
  %t1209 = call i64 @rt_root(i64 %t1208)
  store i64 %t1209, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1233 = call ptr @rt_alloc_words(i64 1)
  %t1234 = ptrtoint ptr %t1233 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:gcd" to i64), ptr %t1233
  %t1235 = or i64 %t1234, 4
  %t1236 = call i64 @rt_root(i64 %t1235)
  store i64 %t1236, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1260 = call ptr @rt_alloc_words(i64 1)
  %t1261 = ptrtoint ptr %t1260 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:lcm" to i64), ptr %t1260
  %t1262 = or i64 %t1261, 4
  %t1263 = call i64 @rt_root(i64 %t1262)
  store i64 %t1263, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1314 = call ptr @rt_alloc_words(i64 1)
  %t1315 = ptrtoint ptr %t1314 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%expt-exact" to i64), ptr %t1314
  %t1316 = or i64 %t1315, 4
  %t1317 = call i64 @rt_root(i64 %t1316)
  store i64 %t1317, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1346 = call ptr @rt_alloc_words(i64 1)
  %t1347 = ptrtoint ptr %t1346 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:expt" to i64), ptr %t1346
  %t1348 = or i64 %t1347, 4
  %t1349 = call i64 @rt_root(i64 %t1348)
  store i64 %t1349, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1375 = call ptr @rt_alloc_words(i64 1)
  %t1376 = ptrtoint ptr %t1375 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt-loop" to i64), ptr %t1375
  %t1377 = or i64 %t1376, 4
  %t1378 = call i64 @rt_root(i64 %t1377)
  store i64 %t1378, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1394 = call ptr @rt_alloc_words(i64 1)
  %t1395 = ptrtoint ptr %t1394 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt" to i64), ptr %t1394
  %t1396 = or i64 %t1395, 4
  %t1397 = call i64 @rt_root(i64 %t1396)
  store i64 %t1397, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1428 = call ptr @rt_alloc_words(i64 1)
  %t1429 = ptrtoint ptr %t1428 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64), ptr %t1428
  %t1430 = or i64 %t1429, 4
  %t1431 = call i64 @rt_root(i64 %t1430)
  store i64 %t1431, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1436 = call ptr @rt_alloc_words(i64 1)
  %t1437 = ptrtoint ptr %t1436 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor" to i64), ptr %t1436
  %t1438 = or i64 %t1437, 4
  %t1439 = call i64 @rt_root(i64 %t1438)
  store i64 %t1439, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1444 = call ptr @rt_alloc_words(i64 1)
  %t1445 = ptrtoint ptr %t1444 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64), ptr %t1444
  %t1446 = or i64 %t1445, 4
  %t1447 = call i64 @rt_root(i64 %t1446)
  store i64 %t1447, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1452 = call ptr @rt_alloc_words(i64 1)
  %t1453 = ptrtoint ptr %t1452 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64), ptr %t1452
  %t1454 = or i64 %t1453, 4
  %t1455 = call i64 @rt_root(i64 %t1454)
  store i64 %t1455, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1460 = call ptr @rt_alloc_words(i64 1)
  %t1461 = ptrtoint ptr %t1460 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:round" to i64), ptr %t1460
  %t1462 = or i64 %t1461, 4
  %t1463 = call i64 @rt_root(i64 %t1462)
  store i64 %t1463, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1466 = call ptr @rt_alloc_words(i64 1)
  %t1467 = ptrtoint ptr %t1466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64), ptr %t1466
  %t1468 = or i64 %t1467, 4
  %t1469 = call i64 @rt_root(i64 %t1468)
  store i64 %t1469, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1472 = call ptr @rt_alloc_words(i64 1)
  %t1473 = ptrtoint ptr %t1472 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64), ptr %t1472
  %t1474 = or i64 %t1473, 4
  %t1475 = call i64 @rt_root(i64 %t1474)
  store i64 %t1475, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1478 = call ptr @rt_alloc_words(i64 1)
  %t1479 = ptrtoint ptr %t1478 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64), ptr %t1478
  %t1480 = or i64 %t1479, 4
  %t1481 = call i64 @rt_root(i64 %t1480)
  store i64 %t1481, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1493 = call ptr @rt_alloc_words(i64 1)
  %t1494 = ptrtoint ptr %t1493 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64), ptr %t1493
  %t1495 = or i64 %t1494, 4
  %t1496 = call i64 @rt_root(i64 %t1495)
  store i64 %t1496, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1506 = call ptr @rt_alloc_words(i64 1)
  %t1507 = ptrtoint ptr %t1506 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64), ptr %t1506
  %t1508 = or i64 %t1507, 4
  %t1509 = call i64 @rt_root(i64 %t1508)
  store i64 %t1509, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1524 = call ptr @rt_alloc_words(i64 1)
  %t1525 = ptrtoint ptr %t1524 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64), ptr %t1524
  %t1526 = or i64 %t1525, 4
  %t1527 = call i64 @rt_root(i64 %t1526)
  store i64 %t1527, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1538 = call ptr @rt_alloc_words(i64 1)
  %t1539 = ptrtoint ptr %t1538 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64), ptr %t1538
  %t1540 = or i64 %t1539, 4
  %t1541 = call i64 @rt_root(i64 %t1540)
  store i64 %t1541, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1555 = call ptr @rt_alloc_words(i64 1)
  %t1556 = ptrtoint ptr %t1555 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64), ptr %t1555
  %t1557 = or i64 %t1556, 4
  %t1558 = call i64 @rt_root(i64 %t1557)
  store i64 %t1558, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1561 = call ptr @rt_alloc_words(i64 1)
  %t1562 = ptrtoint ptr %t1561 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64), ptr %t1561
  %t1563 = or i64 %t1562, 4
  %t1564 = call i64 @rt_root(i64 %t1563)
  store i64 %t1564, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1567 = call ptr @rt_alloc_words(i64 1)
  %t1568 = ptrtoint ptr %t1567 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact" to i64), ptr %t1567
  %t1569 = or i64 %t1568, 4
  %t1570 = call i64 @rt_root(i64 %t1569)
  store i64 %t1570, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1573 = call ptr @rt_alloc_words(i64 1)
  %t1574 = ptrtoint ptr %t1573 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:void" to i64), ptr %t1573
  %t1575 = or i64 %t1574, 4
  %t1576 = call i64 @rt_root(i64 %t1575)
  store i64 %t1576, ptr @"scheme.base:void"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1590 = call ptr @rt_alloc_words(i64 1)
  %t1591 = ptrtoint ptr %t1590 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string" to i64), ptr %t1590
  %t1592 = or i64 %t1591, 4
  %t1593 = call i64 @rt_root(i64 %t1592)
  store i64 %t1593, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1607 = call ptr @rt_alloc_words(i64 1)
  %t1608 = ptrtoint ptr %t1607 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64), ptr %t1607
  %t1609 = or i64 %t1608, 4
  %t1610 = call i64 @rt_root(i64 %t1609)
  store i64 %t1610, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1630 = call ptr @rt_alloc_words(i64 1)
  %t1631 = ptrtoint ptr %t1630 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64), ptr %t1630
  %t1632 = or i64 %t1631, 4
  %t1633 = call i64 @rt_root(i64 %t1632)
  store i64 %t1633, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1671 = call ptr @rt_alloc_words(i64 1)
  %t1672 = ptrtoint ptr %t1671 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64), ptr %t1671
  %t1673 = or i64 %t1672, 4
  %t1674 = call i64 @rt_root(i64 %t1673)
  store i64 %t1674, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1712 = call ptr @rt_alloc_words(i64 1)
  %t1713 = ptrtoint ptr %t1712 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64), ptr %t1712
  %t1714 = or i64 %t1713, 4
  %t1715 = call i64 @rt_root(i64 %t1714)
  store i64 %t1715, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1753 = call ptr @rt_alloc_words(i64 1)
  %t1754 = ptrtoint ptr %t1753 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64), ptr %t1753
  %t1755 = or i64 %t1754, 4
  %t1756 = call i64 @rt_root(i64 %t1755)
  store i64 %t1756, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1802 = call ptr @rt_alloc_words(i64 1)
  %t1803 = ptrtoint ptr %t1802 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64), ptr %t1802
  %t1804 = or i64 %t1803, 4
  %t1805 = call i64 @rt_root(i64 %t1804)
  store i64 %t1805, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1851 = call ptr @rt_alloc_words(i64 1)
  %t1852 = ptrtoint ptr %t1851 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64), ptr %t1851
  %t1853 = or i64 %t1852, 4
  %t1854 = call i64 @rt_root(i64 %t1853)
  store i64 %t1854, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t1964 = call ptr @rt_alloc_words(i64 1)
  %t1965 = ptrtoint ptr %t1964 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64), ptr %t1964
  %t1966 = or i64 %t1965, 4
  %t1967 = call i64 @rt_root(i64 %t1966)
  store i64 %t1967, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t1975 = call ptr @rt_alloc_words(i64 1)
  %t1976 = ptrtoint ptr %t1975 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64), ptr %t1975
  %t1977 = or i64 %t1976, 4
  %t1978 = call i64 @rt_root(i64 %t1977)
  store i64 %t1978, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2006 = call ptr @rt_alloc_words(i64 1)
  %t2007 = ptrtoint ptr %t2006 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64), ptr %t2006
  %t2008 = or i64 %t2007, 4
  %t2009 = call i64 @rt_root(i64 %t2008)
  store i64 %t2009, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2043 = call ptr @rt_alloc_words(i64 1)
  %t2044 = ptrtoint ptr %t2043 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64), ptr %t2043
  %t2045 = or i64 %t2044, 4
  %t2046 = call i64 @rt_root(i64 %t2045)
  store i64 %t2046, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2079 = call ptr @rt_alloc_words(i64 1)
  %t2080 = ptrtoint ptr %t2079 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64), ptr %t2079
  %t2081 = or i64 %t2080, 4
  %t2082 = call i64 @rt_root(i64 %t2081)
  store i64 %t2082, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2246 = call ptr @rt_alloc_words(i64 1)
  %t2247 = ptrtoint ptr %t2246 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64), ptr %t2246
  %t2248 = or i64 %t2247, 4
  %t2249 = call i64 @rt_root(i64 %t2248)
  store i64 %t2249, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2305 = call ptr @rt_alloc_words(i64 1)
  %t2306 = ptrtoint ptr %t2305 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64), ptr %t2305
  %t2307 = or i64 %t2306, 4
  %t2308 = call i64 @rt_root(i64 %t2307)
  store i64 %t2308, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2332 = call ptr @rt_alloc_words(i64 1)
  %t2333 = ptrtoint ptr %t2332 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64), ptr %t2332
  %t2334 = or i64 %t2333, 4
  %t2335 = call i64 @rt_root(i64 %t2334)
  store i64 %t2335, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2361 = call ptr @rt_alloc_words(i64 1)
  %t2362 = ptrtoint ptr %t2361 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error" to i64), ptr %t2361
  %t2363 = or i64 %t2362, 4
  %t2364 = call i64 @rt_root(i64 %t2363)
  store i64 %t2364, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2390 = call ptr @rt_alloc_words(i64 1)
  %t2391 = ptrtoint ptr %t2390 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64), ptr %t2390
  %t2392 = or i64 %t2391, 4
  %t2393 = call i64 @rt_root(i64 %t2392)
  store i64 %t2393, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2394 = call i64 @rt_root(i64 2)
  store i64 %t2394, ptr @"scheme.base:*winds*"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2403 = call ptr @rt_alloc_words(i64 1)
  %t2404 = ptrtoint ptr %t2403 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_639" to i64), ptr %t2403
  %t2405 = or i64 %t2404, 4
  %t2406 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2405)
  %t2407 = call i64 @rt_root(i64 2)
  store i64 %t2407, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2432 = call ptr @rt_alloc_words(i64 1)
  %t2433 = ptrtoint ptr %t2432 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%unwind-to" to i64), ptr %t2432
  %t2434 = or i64 %t2433, 4
  %t2435 = call i64 @rt_root(i64 %t2434)
  store i64 %t2435, ptr @"scheme.base:%unwind-to"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2443 = call ptr @rt_alloc_words(i64 1)
  %t2444 = ptrtoint ptr %t2443 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:unwind-all!" to i64), ptr %t2443
  %t2445 = or i64 %t2444, 4
  %t2446 = call i64 @rt_root(i64 %t2445)
  store i64 %t2446, ptr @"scheme.base:unwind-all!"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2558 = call ptr @rt_alloc_words(i64 1)
  %t2559 = ptrtoint ptr %t2558 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:dynamic-wind" to i64), ptr %t2558
  %t2560 = or i64 %t2559, 4
  %t2561 = call i64 @rt_root(i64 %t2560)
  store i64 %t2561, ptr @"scheme.base:dynamic-wind"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2718 = call ptr @rt_alloc_words(i64 1)
  %t2719 = ptrtoint ptr %t2718 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64), ptr %t2718
  %t2720 = or i64 %t2719, 4
  %t2721 = call i64 @rt_root(i64 %t2720)
  store i64 %t2721, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2729 = call ptr @rt_alloc_words(i64 1)
  %t2730 = ptrtoint ptr %t2729 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64), ptr %t2729
  %t2731 = or i64 %t2730, 4
  %t2732 = call i64 @rt_root(i64 %t2731)
  store i64 %t2732, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2767 = call ptr @rt_alloc_words(i64 1)
  %t2768 = ptrtoint ptr %t2767 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64), ptr %t2767
  %t2769 = or i64 %t2768, 4
  %t2770 = call i64 @rt_root(i64 %t2769)
  store i64 %t2770, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2789 = call ptr @rt_alloc_words(i64 1)
  %t2790 = ptrtoint ptr %t2789 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise" to i64), ptr %t2789
  %t2791 = or i64 %t2790, 4
  %t2792 = call i64 @rt_root(i64 %t2791)
  store i64 %t2792, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2847 = call ptr @rt_alloc_words(i64 1)
  %t2848 = ptrtoint ptr %t2847 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64), ptr %t2847
  %t2849 = or i64 %t2848, 4
  %t2850 = call i64 @rt_root(i64 %t2849)
  store i64 %t2850, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2906 = call ptr @rt_alloc_words(i64 1)
  %t2907 = ptrtoint ptr %t2906 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:features" to i64), ptr %t2906
  %t2908 = or i64 %t2907, 4
  %t2909 = call i64 @rt_root(i64 %t2908)
  store i64 %t2909, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2912 = call ptr @rt_alloc_words(i64 1)
  %t2913 = ptrtoint ptr %t2912 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64), ptr %t2912
  %t2914 = or i64 %t2913, 4
  %t2915 = call i64 @rt_root(i64 %t2914)
  store i64 %t2915, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2918 = call ptr @rt_alloc_words(i64 1)
  %t2919 = ptrtoint ptr %t2918 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64), ptr %t2918
  %t2920 = or i64 %t2919, 4
  %t2921 = call i64 @rt_root(i64 %t2920)
  store i64 %t2921, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2924 = call ptr @rt_alloc_words(i64 1)
  %t2925 = ptrtoint ptr %t2924 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64), ptr %t2924
  %t2926 = or i64 %t2925, 4
  %t2927 = call i64 @rt_root(i64 %t2926)
  store i64 %t2927, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t2934 = call ptr @rt_alloc_words(i64 1)
  %t2935 = ptrtoint ptr %t2934 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64), ptr %t2934
  %t2936 = or i64 %t2935, 4
  %t2937 = call i64 @rt_root(i64 %t2936)
  store i64 %t2937, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t2944 = call ptr @rt_alloc_words(i64 1)
  %t2945 = ptrtoint ptr %t2944 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64), ptr %t2944
  %t2946 = or i64 %t2945, 4
  %t2947 = call i64 @rt_root(i64 %t2946)
  store i64 %t2947, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3086 = call ptr @rt_alloc_words(i64 1)
  %t3087 = ptrtoint ptr %t3086 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64), ptr %t3086
  %t3088 = or i64 %t3087, 4
  %t3089 = call i64 @rt_root(i64 %t3088)
  store i64 %t3089, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3170 = call ptr @rt_alloc_words(i64 1)
  %t3171 = ptrtoint ptr %t3170 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64), ptr %t3170
  %t3172 = or i64 %t3171, 4
  %t3173 = call i64 @rt_root(i64 %t3172)
  store i64 %t3173, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3211 = call ptr @rt_alloc_words(i64 1)
  %t3212 = ptrtoint ptr %t3211 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64), ptr %t3211
  %t3213 = or i64 %t3212, 4
  %t3214 = call i64 @rt_root(i64 %t3213)
  store i64 %t3214, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3238 = call ptr @rt_alloc_words(i64 1)
  %t3239 = ptrtoint ptr %t3238 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector" to i64), ptr %t3238
  %t3240 = or i64 %t3239, 4
  %t3241 = call i64 @rt_root(i64 %t3240)
  store i64 %t3241, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3279 = call ptr @rt_alloc_words(i64 1)
  %t3280 = ptrtoint ptr %t3279 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->bytevector" to i64), ptr %t3279
  %t3281 = or i64 %t3280, 4
  %t3282 = call i64 @rt_root(i64 %t3281)
  store i64 %t3282, ptr @"scheme.base:list->bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3306 = call ptr @rt_alloc_words(i64 1)
  %t3307 = ptrtoint ptr %t3306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64), ptr %t3306
  %t3308 = or i64 %t3307, 4
  %t3309 = call i64 @rt_root(i64 %t3308)
  store i64 %t3309, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3314 = call ptr @rt_alloc_words(i64 1)
  %t3315 = ptrtoint ptr %t3314 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64), ptr %t3314
  %t3316 = or i64 %t3315, 4
  %t3317 = call i64 @rt_root(i64 %t3316)
  store i64 %t3317, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3327 = call ptr @rt_alloc_words(i64 1)
  %t3328 = ptrtoint ptr %t3327 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64), ptr %t3327
  %t3329 = or i64 %t3328, 4
  %t3330 = call i64 @rt_root(i64 %t3329)
  store i64 %t3330, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3392 = call ptr @rt_alloc_words(i64 1)
  %t3393 = ptrtoint ptr %t3392 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64), ptr %t3392
  %t3394 = or i64 %t3393, 4
  %t3395 = call i64 @rt_root(i64 %t3394)
  store i64 %t3395, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3411 = call ptr @rt_alloc_words(i64 1)
  %t3412 = ptrtoint ptr %t3411 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assv" to i64), ptr %t3411
  %t3413 = or i64 %t3412, 4
  %t3414 = call i64 @rt_root(i64 %t3413)
  store i64 %t3414, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3441 = call ptr @rt_alloc_words(i64 1)
  %t3442 = ptrtoint ptr %t3441 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64), ptr %t3441
  %t3443 = or i64 %t3442, 4
  %t3444 = call i64 @rt_root(i64 %t3443)
  store i64 %t3444, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3470 = call ptr @rt_alloc_words(i64 1)
  %t3471 = ptrtoint ptr %t3470 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64), ptr %t3470
  %t3472 = or i64 %t3471, 4
  %t3473 = call i64 @rt_root(i64 %t3472)
  store i64 %t3473, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3499 = call ptr @rt_alloc_words(i64 1)
  %t3500 = ptrtoint ptr %t3499 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64), ptr %t3499
  %t3501 = or i64 %t3500, 4
  %t3502 = call i64 @rt_root(i64 %t3501)
  store i64 %t3502, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3517 = call ptr @rt_alloc_words(i64 1)
  %t3518 = ptrtoint ptr %t3517 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64), ptr %t3517
  %t3519 = or i64 %t3518, 4
  %t3520 = call i64 @rt_root(i64 %t3519)
  store i64 %t3520, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3620 = call ptr @rt_alloc_words(i64 1)
  %t3621 = ptrtoint ptr %t3620 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64), ptr %t3620
  %t3622 = or i64 %t3621, 4
  %t3623 = call i64 @rt_root(i64 %t3622)
  store i64 %t3623, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3642 = call ptr @rt_alloc_words(i64 1)
  %t3643 = ptrtoint ptr %t3642 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64), ptr %t3642
  %t3644 = or i64 %t3643, 4
  %t3645 = call i64 @rt_root(i64 %t3644)
  store i64 %t3645, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t3657 = call ptr @rt_alloc_words(i64 1)
  %t3658 = ptrtoint ptr %t3657 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64), ptr %t3657
  %t3659 = or i64 %t3658, 4
  %t3660 = call i64 @rt_root(i64 %t3659)
  store i64 %t3660, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3704 = call ptr @rt_alloc_words(i64 1)
  %t3705 = ptrtoint ptr %t3704 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3704
  %t3706 = or i64 %t3705, 4
  %t3707 = call i64 @rt_root(i64 %t3706)
  store i64 %t3707, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t3751 = call ptr @rt_alloc_words(i64 1)
  %t3752 = ptrtoint ptr %t3751 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3751
  %t3753 = or i64 %t3752, 4
  %t3754 = call i64 @rt_root(i64 %t3753)
  store i64 %t3754, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t3799 = call ptr @rt_alloc_words(i64 1)
  %t3800 = ptrtoint ptr %t3799 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3799
  %t3801 = or i64 %t3800, 4
  %t3802 = call i64 @rt_root(i64 %t3801)
  store i64 %t3802, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t3847 = call ptr @rt_alloc_words(i64 1)
  %t3848 = ptrtoint ptr %t3847 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3847
  %t3849 = or i64 %t3848, 4
  %t3850 = call i64 @rt_root(i64 %t3849)
  store i64 %t3850, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t3960 = call ptr @rt_alloc_words(i64 1)
  %t3961 = ptrtoint ptr %t3960 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t3960
  %t3962 = or i64 %t3961, 4
  %t3963 = call i64 @rt_root(i64 %t3962)
  store i64 %t3963, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4099 = call ptr @rt_alloc_words(i64 1)
  %t4100 = ptrtoint ptr %t4099 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t4099
  %t4101 = or i64 %t4100, 4
  %t4102 = call i64 @rt_root(i64 %t4101)
  store i64 %t4102, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4238 = call ptr @rt_alloc_words(i64 1)
  %t4239 = ptrtoint ptr %t4238 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t4238
  %t4240 = or i64 %t4239, 4
  %t4241 = call i64 @rt_root(i64 %t4240)
  store i64 %t4241, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4262 = call ptr @rt_alloc_words(i64 1)
  %t4263 = ptrtoint ptr %t4262 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t4262
  %t4264 = or i64 %t4263, 4
  %t4265 = call i64 @rt_root(i64 %t4264)
  store i64 %t4265, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4370 = call ptr @rt_alloc_words(i64 1)
  %t4371 = ptrtoint ptr %t4370 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4370
  %t4372 = or i64 %t4371, 4
  %t4373 = call i64 @rt_root(i64 %t4372)
  store i64 %t4373, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4691 = call ptr @rt_alloc_words(i64 1)
  %t4692 = ptrtoint ptr %t4691 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4691
  %t4693 = or i64 %t4692, 4
  %t4694 = call i64 @rt_root(i64 %t4693)
  store i64 %t4694, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t4883 = call ptr @rt_alloc_words(i64 1)
  %t4884 = ptrtoint ptr %t4883 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4883
  %t4885 = or i64 %t4884, 4
  %t4886 = call i64 @rt_root(i64 %t4885)
  store i64 %t4886, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5061 = call ptr @rt_alloc_words(i64 1)
  %t5062 = ptrtoint ptr %t5061 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t5061
  %t5063 = or i64 %t5062, 4
  %t5064 = call i64 @rt_root(i64 %t5063)
  store i64 %t5064, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5088 = call ptr @rt_alloc_words(i64 1)
  %t5089 = ptrtoint ptr %t5088 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t5088
  %t5090 = or i64 %t5089, 4
  %t5091 = call i64 @rt_root(i64 %t5090)
  store i64 %t5091, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5105 = call ptr @rt_alloc_words(i64 1)
  %t5106 = ptrtoint ptr %t5105 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t5105
  %t5107 = or i64 %t5106, 4
  %t5108 = call i64 @rt_root(i64 %t5107)
  store i64 %t5108, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5244 = call ptr @rt_alloc_words(i64 1)
  %t5245 = ptrtoint ptr %t5244 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t5244
  %t5246 = or i64 %t5245, 4
  %t5247 = call i64 @rt_root(i64 %t5246)
  store i64 %t5247, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5313 = call ptr @rt_alloc_words(i64 1)
  %t5314 = ptrtoint ptr %t5313 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5313
  %t5315 = or i64 %t5314, 4
  %t5316 = call i64 @rt_root(i64 %t5315)
  store i64 %t5316, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5472 = call ptr @rt_alloc_words(i64 1)
  %t5473 = ptrtoint ptr %t5472 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5472
  %t5474 = or i64 %t5473, 4
  %t5475 = call i64 @rt_root(i64 %t5474)
  store i64 %t5475, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5518 = call ptr @rt_alloc_words(i64 1)
  %t5519 = ptrtoint ptr %t5518 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64), ptr %t5518
  %t5520 = or i64 %t5519, 4
  %t5521 = call i64 @rt_root(i64 %t5520)
  store i64 %t5521, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5540 = call ptr @rt_alloc_words(i64 1)
  %t5541 = ptrtoint ptr %t5540 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64), ptr %t5540
  %t5542 = or i64 %t5541, 4
  %t5543 = call i64 @rt_root(i64 %t5542)
  store i64 %t5543, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5586 = call ptr @rt_alloc_words(i64 1)
  %t5587 = ptrtoint ptr %t5586 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64), ptr %t5586
  %t5588 = or i64 %t5587, 4
  %t5589 = call i64 @rt_root(i64 %t5588)
  store i64 %t5589, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t5699 = call ptr @rt_alloc_words(i64 1)
  %t5700 = ptrtoint ptr %t5699 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64), ptr %t5699
  %t5701 = or i64 %t5700, 4
  %t5702 = call i64 @rt_root(i64 %t5701)
  store i64 %t5702, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t5723 = call ptr @rt_alloc_words(i64 1)
  %t5724 = ptrtoint ptr %t5723 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64), ptr %t5723
  %t5725 = or i64 %t5724, 4
  %t5726 = call i64 @rt_root(i64 %t5725)
  store i64 %t5726, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t5901 = call ptr @rt_alloc_words(i64 1)
  %t5902 = ptrtoint ptr %t5901 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5901
  %t5903 = or i64 %t5902, 4
  %t5904 = call i64 @rt_root(i64 %t5903)
  store i64 %t5904, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t5928 = call ptr @rt_alloc_words(i64 1)
  %t5929 = ptrtoint ptr %t5928 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5928
  %t5930 = or i64 %t5929, 4
  %t5931 = call i64 @rt_root(i64 %t5930)
  store i64 %t5931, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t5945 = call ptr @rt_alloc_words(i64 1)
  %t5946 = ptrtoint ptr %t5945 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5945
  %t5947 = or i64 %t5946, 4
  %t5948 = call i64 @rt_root(i64 %t5947)
  store i64 %t5948, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6053 = call ptr @rt_alloc_words(i64 1)
  %t6054 = ptrtoint ptr %t6053 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t6053
  %t6055 = or i64 %t6054, 4
  %t6056 = call i64 @rt_root(i64 %t6055)
  store i64 %t6056, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6374 = call ptr @rt_alloc_words(i64 1)
  %t6375 = ptrtoint ptr %t6374 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6374
  %t6376 = or i64 %t6375, 4
  %t6377 = call i64 @rt_root(i64 %t6376)
  store i64 %t6377, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6513 = call ptr @rt_alloc_words(i64 1)
  %t6514 = ptrtoint ptr %t6513 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6513
  %t6515 = or i64 %t6514, 4
  %t6516 = call i64 @rt_root(i64 %t6515)
  store i64 %t6516, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6834 = call ptr @rt_alloc_words(i64 1)
  %t6835 = ptrtoint ptr %t6834 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6834
  %t6836 = or i64 %t6835, 4
  %t6837 = call i64 @rt_root(i64 %t6836)
  store i64 %t6837, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t6973 = call ptr @rt_alloc_words(i64 1)
  %t6974 = ptrtoint ptr %t6973 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t6973
  %t6975 = or i64 %t6974, 4
  %t6976 = call i64 @rt_root(i64 %t6975)
  store i64 %t6976, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t6997 = call ptr @rt_alloc_words(i64 1)
  %t6998 = ptrtoint ptr %t6997 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t6997
  %t6999 = or i64 %t6998, 4
  %t7000 = call i64 @rt_root(i64 %t6999)
  store i64 %t7000, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7001 = call i64 @rt_root(i64 8000000)
  store i64 %t7001, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7050 = call ptr @rt_alloc_words(i64 1)
  %t7051 = ptrtoint ptr %t7050 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t7050
  %t7052 = or i64 %t7051, 4
  %t7053 = call i64 @rt_root(i64 %t7052)
  store i64 %t7053, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7170 = call ptr @rt_alloc_words(i64 1)
  %t7171 = ptrtoint ptr %t7170 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t7170
  %t7172 = or i64 %t7171, 4
  %t7173 = call i64 @rt_root(i64 %t7172)
  store i64 %t7173, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7175 = call ptr @rt_alloc_words(i64 1)
  %t7176 = ptrtoint ptr %t7175 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t7175
  %t7177 = or i64 %t7176, 4
  %t7178 = call i64 @rt_root(i64 %t7177)
  store i64 %t7178, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7180 = call ptr @rt_alloc_words(i64 1)
  %t7181 = ptrtoint ptr %t7180 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t7180
  %t7182 = or i64 %t7181, 4
  %t7183 = call i64 @rt_root(i64 %t7182)
  store i64 %t7183, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7300 = call ptr @rt_alloc_words(i64 1)
  %t7301 = ptrtoint ptr %t7300 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t7300
  %t7302 = or i64 %t7301, 4
  %t7303 = call i64 @rt_root(i64 %t7302)
  store i64 %t7303, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7329 = call ptr @rt_alloc_words(i64 1)
  %t7330 = ptrtoint ptr %t7329 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7329
  %t7331 = or i64 %t7330, 4
  %t7332 = call i64 @rt_root(i64 %t7331)
  store i64 %t7332, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7358 = call ptr @rt_alloc_words(i64 1)
  %t7359 = ptrtoint ptr %t7358 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7358
  %t7360 = or i64 %t7359, 4
  %t7361 = call i64 @rt_root(i64 %t7360)
  store i64 %t7361, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7389 = call ptr @rt_alloc_words(i64 1)
  %t7390 = ptrtoint ptr %t7389 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7389
  %t7391 = or i64 %t7390, 4
  %t7392 = call i64 @rt_root(i64 %t7391)
  store i64 %t7392, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7434 = call ptr @rt_alloc_words(i64 1)
  %t7435 = ptrtoint ptr %t7434 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7434
  %t7436 = or i64 %t7435, 4
  %t7437 = call i64 @rt_root(i64 %t7436)
  store i64 %t7437, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7438 = call i64 @rt_root(i64 64)
  store i64 %t7438, ptr @"scheme.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7439 = call i64 @rt_root(i64 24)
  store i64 %t7439, ptr @"scheme.base:%ht-load-factor"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7450 = call ptr @rt_alloc_words(i64 1)
  %t7451 = ptrtoint ptr %t7450 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-hash-table" to i64), ptr %t7450
  %t7452 = or i64 %t7451, 4
  %t7453 = call i64 @rt_root(i64 %t7452)
  store i64 %t7453, ptr @"scheme.base:make-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7464 = call ptr @rt_alloc_words(i64 1)
  %t7465 = ptrtoint ptr %t7464 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-eq-hash-table" to i64), ptr %t7464
  %t7466 = or i64 %t7465, 4
  %t7467 = call i64 @rt_root(i64 %t7466)
  store i64 %t7467, ptr @"scheme.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7470 = call ptr @rt_alloc_words(i64 1)
  %t7471 = ptrtoint ptr %t7470 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table?" to i64), ptr %t7470
  %t7472 = or i64 %t7471, 4
  %t7473 = call i64 @rt_root(i64 %t7472)
  store i64 %t7473, ptr @"scheme.base:hash-table?"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7477 = call ptr @rt_alloc_words(i64 1)
  %t7478 = ptrtoint ptr %t7477 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-count" to i64), ptr %t7477
  %t7479 = or i64 %t7478, 4
  %t7480 = call i64 @rt_root(i64 %t7479)
  store i64 %t7480, ptr @"scheme.base:%ht-count"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7484 = call ptr @rt_alloc_words(i64 1)
  %t7485 = ptrtoint ptr %t7484 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-buckets" to i64), ptr %t7484
  %t7486 = or i64 %t7485, 4
  %t7487 = call i64 @rt_root(i64 %t7486)
  store i64 %t7487, ptr @"scheme.base:%ht-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7491 = call ptr @rt_alloc_words(i64 1)
  %t7492 = ptrtoint ptr %t7491 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-identity?" to i64), ptr %t7491
  %t7493 = or i64 %t7492, 4
  %t7494 = call i64 @rt_root(i64 %t7493)
  store i64 %t7494, ptr @"scheme.base:%ht-identity?"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7498 = call ptr @rt_alloc_words(i64 1)
  %t7499 = ptrtoint ptr %t7498 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-count!" to i64), ptr %t7498
  %t7500 = or i64 %t7499, 4
  %t7501 = call i64 @rt_root(i64 %t7500)
  store i64 %t7501, ptr @"scheme.base:%ht-set-count!"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7505 = call ptr @rt_alloc_words(i64 1)
  %t7506 = ptrtoint ptr %t7505 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-buckets!" to i64), ptr %t7505
  %t7507 = or i64 %t7506, 4
  %t7508 = call i64 @rt_root(i64 %t7507)
  store i64 %t7508, ptr @"scheme.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7519 = call ptr @rt_alloc_words(i64 1)
  %t7520 = ptrtoint ptr %t7519 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-hash" to i64), ptr %t7519
  %t7521 = or i64 %t7520, 4
  %t7522 = call i64 @rt_root(i64 %t7521)
  store i64 %t7522, ptr @"scheme.base:%ht-hash"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7533 = call ptr @rt_alloc_words(i64 1)
  %t7534 = ptrtoint ptr %t7533 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-key=?" to i64), ptr %t7533
  %t7535 = or i64 %t7534, 4
  %t7536 = call i64 @rt_root(i64 %t7535)
  store i64 %t7536, ptr @"scheme.base:%ht-key=?"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7545 = call ptr @rt_alloc_words(i64 1)
  %t7546 = ptrtoint ptr %t7545 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-index" to i64), ptr %t7545
  %t7547 = or i64 %t7546, 4
  %t7548 = call i64 @rt_root(i64 %t7547)
  store i64 %t7548, ptr @"scheme.base:%ht-index"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t7569 = call ptr @rt_alloc_words(i64 1)
  %t7570 = ptrtoint ptr %t7569 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-assoc" to i64), ptr %t7569
  %t7571 = or i64 %t7570, 4
  %t7572 = call i64 @rt_root(i64 %t7571)
  store i64 %t7572, ptr @"scheme.base:%ht-assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t7595 = call ptr @rt_alloc_words(i64 1)
  %t7596 = ptrtoint ptr %t7595 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-remove" to i64), ptr %t7595
  %t7597 = or i64 %t7596, 4
  %t7598 = call i64 @rt_root(i64 %t7597)
  store i64 %t7598, ptr @"scheme.base:%ht-remove"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t7622 = call ptr @rt_alloc_words(i64 1)
  %t7623 = ptrtoint ptr %t7622 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref/default" to i64), ptr %t7622
  %t7624 = or i64 %t7623, 4
  %t7625 = call i64 @rt_root(i64 %t7624)
  store i64 %t7625, ptr @"scheme.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t7648 = call ptr @rt_alloc_words(i64 1)
  %t7649 = ptrtoint ptr %t7648 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-contains?" to i64), ptr %t7648
  %t7650 = or i64 %t7649, 4
  %t7651 = call i64 @rt_root(i64 %t7650)
  store i64 %t7651, ptr @"scheme.base:hash-table-contains?"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t7682 = call ptr @rt_alloc_words(i64 1)
  %t7683 = ptrtoint ptr %t7682 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref" to i64), ptr %t7682
  %t7684 = or i64 %t7683, 4
  %t7685 = call i64 @rt_root(i64 %t7684)
  store i64 %t7685, ptr @"scheme.base:hash-table-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t7769 = call ptr @rt_alloc_words(i64 1)
  %t7770 = ptrtoint ptr %t7769 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-set!" to i64), ptr %t7769
  %t7771 = or i64 %t7770, 4
  %t7772 = call i64 @rt_root(i64 %t7771)
  store i64 %t7772, ptr @"scheme.base:hash-table-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t7822 = call ptr @rt_alloc_words(i64 1)
  %t7823 = ptrtoint ptr %t7822 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-delete!" to i64), ptr %t7822
  %t7824 = or i64 %t7823, 4
  %t7825 = call i64 @rt_root(i64 %t7824)
  store i64 %t7825, ptr @"scheme.base:hash-table-delete!"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t7939 = call ptr @rt_alloc_words(i64 1)
  %t7940 = ptrtoint ptr %t7939 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-grow!" to i64), ptr %t7939
  %t7941 = or i64 %t7940, 4
  %t7942 = call i64 @rt_root(i64 %t7941)
  store i64 %t7942, ptr @"scheme.base:%ht-grow!"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t7950 = call ptr @rt_alloc_words(i64 1)
  %t7951 = ptrtoint ptr %t7950 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-size" to i64), ptr %t7950
  %t7952 = or i64 %t7951, 4
  %t7953 = call i64 @rt_root(i64 %t7952)
  store i64 %t7953, ptr @"scheme.base:hash-table-size"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t7970 = call ptr @rt_alloc_words(i64 1)
  %t7971 = ptrtoint ptr %t7970 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-fold-buckets" to i64), ptr %t7970
  %t7972 = or i64 %t7971, 4
  %t7973 = call i64 @rt_root(i64 %t7972)
  store i64 %t7973, ptr @"scheme.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8021 = call ptr @rt_alloc_words(i64 1)
  %t8022 = ptrtoint ptr %t8021 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table->alist" to i64), ptr %t8021
  %t8023 = or i64 %t8022, 4
  %t8024 = call i64 @rt_root(i64 %t8023)
  store i64 %t8024, ptr @"scheme.base:hash-table->alist"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8043 = call ptr @rt_alloc_words(i64 1)
  %t8044 = ptrtoint ptr %t8043 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-keys" to i64), ptr %t8043
  %t8045 = or i64 %t8044, 4
  %t8046 = call i64 @rt_root(i64 %t8045)
  store i64 %t8046, ptr @"scheme.base:hash-table-keys"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8065 = call ptr @rt_alloc_words(i64 1)
  %t8066 = ptrtoint ptr %t8065 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-values" to i64), ptr %t8065
  %t8067 = or i64 %t8066, 4
  %t8068 = call i64 @rt_root(i64 %t8067)
  store i64 %t8068, ptr @"scheme.base:hash-table-values"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8315 = call ptr @rt_alloc_words(i64 1)
  %t8316 = ptrtoint ptr %t8315 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t8315
  %t8317 = or i64 %t8316, 4
  %t8318 = call i64 @rt_root(i64 %t8317)
  store i64 %t8318, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8340 = call ptr @rt_alloc_words(i64 1)
  %t8341 = ptrtoint ptr %t8340 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-from-string" to i64), ptr %t8340
  %t8342 = or i64 %t8341, 4
  %t8343 = call i64 @rt_root(i64 %t8342)
  store i64 %t8343, ptr @"scheme.base:read-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8351 = call ptr @rt_alloc_words(i64 1)
  %t8352 = ptrtoint ptr %t8351 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string" to i64), ptr %t8351
  %t8353 = or i64 %t8352, 4
  %t8354 = call i64 @rt_root(i64 %t8353)
  store i64 %t8354, ptr @"scheme.base:read-all-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8362 = call ptr @rt_alloc_words(i64 1)
  %t8363 = ptrtoint ptr %t8362 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string-ci" to i64), ptr %t8362
  %t8364 = or i64 %t8363, 4
  %t8365 = call i64 @rt_root(i64 %t8364)
  store i64 %t8365, ptr @"scheme.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8472 = call ptr @rt_alloc_words(i64 1)
  %t8473 = ptrtoint ptr %t8472 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-all" to i64), ptr %t8472
  %t8474 = or i64 %t8473, 4
  %t8475 = call i64 @rt_root(i64 %t8474)
  store i64 %t8475, ptr @"scheme.base:rd-all"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t8480 = call ptr @rt_alloc_words(i64 1)
  %t8481 = ptrtoint ptr %t8480 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t8480
  %t8482 = or i64 %t8481, 4
  %t8483 = call i64 @rt_root(i64 %t8482)
  store i64 %t8483, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t8493 = call ptr @rt_alloc_words(i64 1)
  %t8494 = ptrtoint ptr %t8493 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t8493
  %t8495 = or i64 %t8494, 4
  %t8496 = call i64 @rt_root(i64 %t8495)
  store i64 %t8496, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t8507 = call ptr @rt_alloc_words(i64 1)
  %t8508 = ptrtoint ptr %t8507 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t8507
  %t8509 = or i64 %t8508, 4
  %t8510 = call i64 @rt_root(i64 %t8509)
  store i64 %t8510, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t8518 = call ptr @rt_alloc_words(i64 1)
  %t8519 = ptrtoint ptr %t8518 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t8518
  %t8520 = or i64 %t8519, 4
  %t8521 = call i64 @rt_root(i64 %t8520)
  store i64 %t8521, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t8524 = call ptr @rt_alloc_words(i64 1)
  %t8525 = ptrtoint ptr %t8524 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port-closed?" to i64), ptr %t8524
  %t8526 = or i64 %t8525, 4
  %t8527 = call i64 @rt_root(i64 %t8526)
  store i64 %t8527, ptr @"scheme.base:port-closed?"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t8538 = call ptr @rt_alloc_words(i64 1)
  %t8539 = ptrtoint ptr %t8538 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t8538
  %t8540 = or i64 %t8539, 4
  %t8541 = call i64 @rt_root(i64 %t8540)
  store i64 %t8541, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t8552 = call ptr @rt_alloc_words(i64 1)
  %t8553 = ptrtoint ptr %t8552 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t8552
  %t8554 = or i64 %t8553, 4
  %t8555 = call i64 @rt_root(i64 %t8554)
  store i64 %t8555, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t8581 = call ptr @rt_alloc_words(i64 1)
  %t8582 = ptrtoint ptr %t8581 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t8581
  %t8583 = or i64 %t8582, 4
  %t8584 = call i64 @rt_root(i64 %t8583)
  store i64 %t8584, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t8617 = call ptr @rt_alloc_words(i64 1)
  %t8618 = ptrtoint ptr %t8617 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t8617
  %t8619 = or i64 %t8618, 4
  %t8620 = call i64 @rt_root(i64 %t8619)
  store i64 %t8620, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t8646 = call ptr @rt_alloc_words(i64 1)
  %t8647 = ptrtoint ptr %t8646 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t8646
  %t8648 = or i64 %t8647, 4
  %t8649 = call i64 @rt_root(i64 %t8648)
  store i64 %t8649, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t8653 = call ptr @rt_alloc_words(i64 1)
  %t8654 = ptrtoint ptr %t8653 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t8653
  %t8655 = or i64 %t8654, 4
  %t8656 = call i64 @rt_root(i64 %t8655)
  store i64 %t8656, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t8677 = call ptr @rt_alloc_words(i64 1)
  %t8678 = ptrtoint ptr %t8677 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t8677
  %t8679 = or i64 %t8678, 4
  %t8680 = call i64 @rt_root(i64 %t8679)
  store i64 %t8680, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t8748 = call ptr @rt_alloc_words(i64 1)
  %t8749 = ptrtoint ptr %t8748 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t8748
  %t8750 = or i64 %t8749, 4
  %t8751 = call i64 @rt_root(i64 %t8750)
  store i64 %t8751, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t8801 = call ptr @rt_alloc_words(i64 1)
  %t8802 = ptrtoint ptr %t8801 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t8801
  %t8803 = or i64 %t8802, 4
  %t8804 = call i64 @rt_root(i64 %t8803)
  store i64 %t8804, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_209"() {
entry:
  %t8959 = call ptr @rt_alloc_words(i64 1)
  %t8960 = ptrtoint ptr %t8959 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t8959
  %t8961 = or i64 %t8960, 4
  %t8962 = call i64 @rt_root(i64 %t8961)
  store i64 %t8962, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_210"() {
entry:
  %t9066 = call ptr @rt_alloc_words(i64 1)
  %t9067 = ptrtoint ptr %t9066 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t9066
  %t9068 = or i64 %t9067, 4
  %t9069 = call i64 @rt_root(i64 %t9068)
  store i64 %t9069, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_211"() {
entry:
  %t9083 = call ptr @rt_alloc_words(i64 1)
  %t9084 = ptrtoint ptr %t9083 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t9083
  %t9085 = or i64 %t9084, 4
  %t9086 = call i64 @rt_root(i64 %t9085)
  store i64 %t9086, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_212"() {
entry:
  %t9117 = call ptr @rt_alloc_words(i64 1)
  %t9118 = ptrtoint ptr %t9117 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t9117
  %t9119 = or i64 %t9118, 4
  %t9120 = call i64 @rt_root(i64 %t9119)
  store i64 %t9120, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_213"() {
entry:
  %t9131 = call ptr @rt_alloc_words(i64 1)
  %t9132 = ptrtoint ptr %t9131 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t9131
  %t9133 = or i64 %t9132, 4
  %t9134 = call i64 @rt_root(i64 %t9133)
  store i64 %t9134, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_214"() {
entry:
  %t9163 = call ptr @rt_alloc_words(i64 1)
  %t9164 = ptrtoint ptr %t9163 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t9163
  %t9165 = or i64 %t9164, 4
  %t9166 = call i64 @rt_root(i64 %t9165)
  store i64 %t9166, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_215"() {
entry:
  %t9189 = call ptr @rt_alloc_words(i64 1)
  %t9190 = ptrtoint ptr %t9189 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t9189
  %t9191 = or i64 %t9190, 4
  %t9192 = call i64 @rt_root(i64 %t9191)
  store i64 %t9192, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_216"() {
entry:
  %t9215 = call ptr @rt_alloc_words(i64 1)
  %t9216 = ptrtoint ptr %t9215 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t9215
  %t9217 = or i64 %t9216, 4
  %t9218 = call i64 @rt_root(i64 %t9217)
  store i64 %t9218, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_217"() {
entry:
  %t9219 = call i64 @rt_root(i64 1)
  store i64 %t9219, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_218"() {
entry:
  %t9220 = call i64 @rt_root(i64 1)
  store i64 %t9220, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_219"() {
entry:
  %t9221 = call i64 @rt_root(i64 1)
  store i64 %t9221, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_220"() {
entry:
  %t9265 = call ptr @rt_alloc_words(i64 1)
  %t9266 = ptrtoint ptr %t9265 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9265
  %t9267 = or i64 %t9266, 4
  %t9268 = call i64 @rt_root(i64 %t9267)
  store i64 %t9268, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_221"() {
entry:
  %t9306 = call ptr @rt_alloc_words(i64 1)
  %t9307 = ptrtoint ptr %t9306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9306
  %t9308 = or i64 %t9307, 4
  %t9309 = call i64 @rt_root(i64 %t9308)
  store i64 %t9309, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_222"() {
entry:
  %t9347 = call ptr @rt_alloc_words(i64 1)
  %t9348 = ptrtoint ptr %t9347 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9347
  %t9349 = or i64 %t9348, 4
  %t9350 = call i64 @rt_root(i64 %t9349)
  store i64 %t9350, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_223"() {
entry:
  %t9397 = call ptr @rt_alloc_words(i64 1)
  %t9398 = ptrtoint ptr %t9397 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9397
  %t9399 = or i64 %t9398, 4
  %t9400 = call i64 @rt_root(i64 %t9399)
  store i64 %t9400, ptr @"scheme.base:call-with-port"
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

