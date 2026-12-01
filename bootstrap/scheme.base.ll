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
@.str.sym.40 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.str.sym.41 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.str.sym.42 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.str.sym.43 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.str.lit.44 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.45 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.46 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.flo.lit.47 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.48 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.49 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.str.lit.50 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.sym.51 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.lit.52 = private unnamed_addr constant [46 x i8] c"unterminated block comment #| opened at index\00"
@.str.sym.53 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.lit.54 = private unnamed_addr constant [42 x i8] c"unterminated |identifier| opened at index\00"
@.str.sym.55 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.56 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.57 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.58 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.59 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.60 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.61 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.62 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.lit.63 = private unnamed_addr constant [38 x i8] c"unterminated string \22 opened at index\00"
@.str.sym.64 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.lit.65 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.66 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.67 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.68 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.lit.69 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.70 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.lit.71 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.72 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.lit.73 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.74 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.lit.75 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.76 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.77 = private unnamed_addr constant [50 x i8] c"end of input where a datum was expected, at index\00"
@.str.sym.78 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.79 = private unnamed_addr constant [24 x i8] c"no datum here, at index\00"
@.str.sym.80 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.lit.81 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.82 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.83 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.lit.84 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.85 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.86 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.lit.87 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.88 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.sym.89 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.str.sym.90 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.str.sym.91 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.str.sym.92 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.str.sym.93 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.str.lit.94 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.sym.95 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.str.lit.96 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.97 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.sym.98 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.str.sym.99 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.str.lit.100 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.sym.101 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.str.lit.102 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.sym.103 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.str.lit.104 = private unnamed_addr constant [19 x i8] c"not an output port\00"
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
@"scheme.base:str-map1" = global i64 0
@"scheme.base:str-mapn" = global i64 0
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

define fastcc i64 @"scheme.base:code_241"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t56 = musttail call fastcc i64 @"scheme.base:code_241"(i64 %self, i64 2, i64 %t47, i64 %t55, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_241" to i64), ptr %t58
  %t60 = or i64 %t59, 4
  %t61 = getelementptr i64, ptr %t58, i64 1
  store i64 %t60, ptr %t61
  %t62 = musttail call fastcc i64 @"scheme.base:code_241"(i64 %t60, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t62
}

define fastcc i64 @"scheme.base:code_248"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t73 = musttail call fastcc i64 @"scheme.base:code_248"(i64 %self, i64 2, i64 %t70, i64 %t72, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_248" to i64), ptr %t75
  %t77 = or i64 %t76, 4
  %t78 = getelementptr i64, ptr %t75, i64 1
  store i64 %t77, ptr %t78
  %t79 = musttail call fastcc i64 @"scheme.base:code_248"(i64 %t77, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t79
}

define fastcc i64 @"scheme.base:code_258"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t99 = musttail call fastcc i64 @"scheme.base:code_258"(i64 %self, i64 2, i64 %t96, i64 %t98, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_258" to i64), ptr %t105
  %t107 = or i64 %t106, 4
  %t108 = getelementptr i64, ptr %t105, i64 1
  store i64 %t104, ptr %t108
  %t109 = getelementptr i64, ptr %t105, i64 2
  store i64 %a1, ptr %t109
  %t110 = getelementptr i64, ptr %t105, i64 3
  store i64 %t107, ptr %t110
  %t111 = call i64 @rt_cdr(i64 %a0)
  %t112 = musttail call fastcc i64 @"scheme.base:code_258"(i64 %t107, i64 2, i64 %t104, i64 %t111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t112
}

define fastcc i64 @"scheme.base:code_266"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t128 = musttail call fastcc i64 @"scheme.base:code_266"(i64 %self, i64 2, i64 %t126, i64 %t127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_266" to i64), ptr %t148
  %t150 = or i64 %t149, 4
  %t151 = getelementptr i64, ptr %t148, i64 1
  store i64 %t150, ptr %t151
  %t152 = call i64 @rt_car(i64 %t147)
  %t153 = call i64 @rt_cdr(i64 %t147)
  %t154 = musttail call fastcc i64 @"scheme.base:code_266"(i64 %t150, i64 2, i64 %t152, i64 %t153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_266" to i64), ptr %t163
  %t165 = or i64 %t164, 4
  %t166 = getelementptr i64, ptr %t163, i64 1
  store i64 %t165, ptr %t166
  %t167 = call i64 @rt_car(i64 %t162)
  %t168 = call i64 @rt_cdr(i64 %t162)
  %t169 = musttail call fastcc i64 @"scheme.base:code_266"(i64 %t165, i64 2, i64 %t167, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_278"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_280"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_278" to i64), ptr %t224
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
  store i64 ptrtoint (ptr @"scheme.base:code_280" to i64), ptr %t260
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

define fastcc i64 @"scheme.base:code_329"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_331"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_329" to i64), ptr %t594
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
  store i64 ptrtoint (ptr @"scheme.base:code_331" to i64), ptr %t630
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

define fastcc i64 @"scheme.base:code_353"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t752 = musttail call fastcc i64 @"scheme.base:code_353"(i64 %self, i64 2, i64 %t748, i64 %t749, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_353" to i64), ptr %t754
  %t756 = or i64 %t755, 4
  %t757 = getelementptr i64, ptr %t754, i64 1
  store i64 %t756, ptr %t757
  %t758 = musttail call fastcc i64 @"scheme.base:code_353"(i64 %t756, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_391"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_391" to i64), ptr %t940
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
  store i64 ptrtoint (ptr @"scheme.base:code_391" to i64), ptr %t949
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

define fastcc i64 @"scheme.base:code_400"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_400" to i64), ptr %t982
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
  store i64 ptrtoint (ptr @"scheme.base:code_400" to i64), ptr %t991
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
  %t1273 = or i64 %a0, %a0
  %t1274 = and i64 %t1273, 7
  %t1275 = icmp eq i64 %t1274, 0
  br i1 %t1275, label %fixfast318, label %fixslow319
fixfast318:
  %t1276 = ashr i64 %a0, 3
  %t1277 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1276, i64 %a0)
  %t1278 = extractvalue {i64, i1} %t1277, 0
  %t1279 = extractvalue {i64, i1} %t1277, 1
  br i1 %t1279, label %fixslow319, label %fixmerge320
fixslow319:
  %t1280 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge320
fixmerge320:
  %t1281 = phi i64 [ %t1278, %fixfast318 ], [ %t1280, %fixslow319 ]
  %t1282 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1283 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1283)
  %t1284 = and i64 %t1283, -8
  %t1285 = inttoptr i64 %t1284 to ptr
  %t1286 = load i64, ptr %t1285
  %t1287 = inttoptr i64 %t1286 to ptr
  %t1288 = call fastcc i64%t1287(i64 %t1283, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1289 = icmp ne i64 %t1288, 1
  br i1 %t1289, label %then321, label %else322
then321:
  %t1290 = or i64 %a2, %a0
  %t1291 = and i64 %t1290, 7
  %t1292 = icmp eq i64 %t1291, 0
  br i1 %t1292, label %fixfast324, label %fixslow325
fixfast324:
  %t1293 = ashr i64 %a2, 3
  %t1294 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1293, i64 %a0)
  %t1295 = extractvalue {i64, i1} %t1294, 0
  %t1296 = extractvalue {i64, i1} %t1294, 1
  br i1 %t1296, label %fixslow325, label %fixmerge326
fixslow325:
  %t1297 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge326
fixmerge326:
  %t1298 = phi i64 [ %t1295, %fixfast324 ], [ %t1297, %fixslow325 ]
  br label %merge323
else322:
  br label %merge323
merge323:
  %t1299 = phi i64 [ %t1298, %fixmerge326 ], [ %a2, %else322 ]
  %t1300 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1300)
  %t1301 = and i64 %t1300, -8
  %t1302 = inttoptr i64 %t1301 to ptr
  %t1303 = load i64, ptr %t1302
  %t1304 = inttoptr i64 %t1303 to ptr
  %t1305 = musttail call fastcc i64 %t1304(i64 %t1300, i64 3, i64 %t1281, i64 %t1282, i64 %t1299, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1305
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1310 = icmp eq i64 %argc, 2
  br i1 %t1310, label %argok328, label %arityerr327
arityerr327:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok328:
  %t1311 = call i64 @rt_exact_p(i64 %a1)
  %t1312 = icmp ne i64 %t1311, 1
  br i1 %t1312, label %then329, label %else330
then329:
  %t1313 = or i64 %a1, 0
  %t1314 = and i64 %t1313, 7
  %t1315 = icmp eq i64 %t1314, 0
  br i1 %t1315, label %fixfast331, label %fixslow332
fixfast331:
  %t1316 = icmp slt i64 %a1, 0
  %t1317 = select i1 %t1316, i64 257, i64 1
  br label %fixmerge333
fixslow332:
  %t1318 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge333
fixmerge333:
  %t1319 = phi i64 [ %t1317, %fixfast331 ], [ %t1318, %fixslow332 ]
  %t1320 = icmp ne i64 %t1319, 1
  br i1 %t1320, label %then334, label %else335
then334:
  %t1321 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1321
else335:
  %t1322 = call i64 @rt_exact_p(i64 %a0)
  %t1323 = icmp ne i64 %t1322, 1
  br i1 %t1323, label %then336, label %else337
then336:
  %t1324 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1324)
  %t1325 = and i64 %t1324, -8
  %t1326 = inttoptr i64 %t1325 to ptr
  %t1327 = load i64, ptr %t1326
  %t1328 = inttoptr i64 %t1327 to ptr
  %t1329 = musttail call fastcc i64 %t1328(i64 %t1324, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1329
else337:
  %t1330 = call i64 @rt_flonum_lit(ptr @.flo.lit.0)
  %t1331 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1331)
  %t1332 = and i64 %t1331, -8
  %t1333 = inttoptr i64 %t1332 to ptr
  %t1334 = load i64, ptr %t1333
  %t1335 = inttoptr i64 %t1334 to ptr
  %t1336 = musttail call fastcc i64 %t1335(i64 %t1331, i64 3, i64 %a0, i64 %a1, i64 %t1330, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1336
else330:
  %t1337 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1337
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1342 = icmp eq i64 %argc, 2
  br i1 %t1342, label %argok339, label %arityerr338
arityerr338:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok339:
  %t1343 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1344 = or i64 %a1, %t1343
  %t1345 = and i64 %t1344, 7
  %t1346 = icmp eq i64 %t1345, 0
  br i1 %t1346, label %fixfast340, label %fixslow341
fixfast340:
  %t1347 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1343)
  %t1348 = extractvalue {i64, i1} %t1347, 0
  %t1349 = extractvalue {i64, i1} %t1347, 1
  br i1 %t1349, label %fixslow341, label %fixmerge342
fixslow341:
  %t1350 = call i64 @rt_add(i64 %a1, i64 %t1343)
  br label %fixmerge342
fixmerge342:
  %t1351 = phi i64 [ %t1348, %fixfast340 ], [ %t1350, %fixslow341 ]
  %t1352 = call i64 @rt_quotient(i64 %t1351, i64 16)
  %t1353 = or i64 %t1352, %a1
  %t1354 = and i64 %t1353, 7
  %t1355 = icmp eq i64 %t1354, 0
  br i1 %t1355, label %fixfast343, label %fixslow344
fixfast343:
  %t1356 = icmp slt i64 %t1352, %a1
  %t1357 = select i1 %t1356, i64 257, i64 1
  br label %fixmerge345
fixslow344:
  %t1358 = call i64 @rt_lt(i64 %t1352, i64 %a1)
  br label %fixmerge345
fixmerge345:
  %t1359 = phi i64 [ %t1357, %fixfast343 ], [ %t1358, %fixslow344 ]
  %t1360 = icmp ne i64 %t1359, 1
  br i1 %t1360, label %then346, label %else347
then346:
  %t1361 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1361)
  %t1362 = and i64 %t1361, -8
  %t1363 = inttoptr i64 %t1362 to ptr
  %t1364 = load i64, ptr %t1363
  %t1365 = inttoptr i64 %t1364 to ptr
  %t1366 = musttail call fastcc i64 %t1365(i64 %t1361, i64 2, i64 %a0, i64 %t1352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1366
else347:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1371 = icmp eq i64 %argc, 1
  br i1 %t1371, label %argok349, label %arityerr348
arityerr348:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok349:
  %t1372 = or i64 %a0, 0
  %t1373 = and i64 %t1372, 7
  %t1374 = icmp eq i64 %t1373, 0
  br i1 %t1374, label %fixfast350, label %fixslow351
fixfast350:
  %t1375 = icmp eq i64 %a0, 0
  %t1376 = select i1 %t1375, i64 257, i64 1
  br label %fixmerge352
fixslow351:
  %t1377 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge352
fixmerge352:
  %t1378 = phi i64 [ %t1376, %fixfast350 ], [ %t1377, %fixslow351 ]
  %t1379 = icmp ne i64 %t1378, 1
  br i1 %t1379, label %then353, label %else354
then353:
  ret i64 0
else354:
  %t1380 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1380)
  %t1381 = and i64 %t1380, -8
  %t1382 = inttoptr i64 %t1381 to ptr
  %t1383 = load i64, ptr %t1382
  %t1384 = inttoptr i64 %t1383 to ptr
  %t1385 = musttail call fastcc i64 %t1384(i64 %t1380, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1385
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1390 = icmp eq i64 %argc, 1
  br i1 %t1390, label %argok356, label %arityerr355
arityerr355:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok356:
  %t1391 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1391)
  %t1392 = and i64 %t1391, -8
  %t1393 = inttoptr i64 %t1392 to ptr
  %t1394 = load i64, ptr %t1393
  %t1395 = inttoptr i64 %t1394 to ptr
  %t1396 = call fastcc i64%t1395(i64 %t1391, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1397 = or i64 %t1396, %t1396
  %t1398 = and i64 %t1397, 7
  %t1399 = icmp eq i64 %t1398, 0
  br i1 %t1399, label %fixfast357, label %fixslow358
fixfast357:
  %t1400 = ashr i64 %t1396, 3
  %t1401 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1400, i64 %t1396)
  %t1402 = extractvalue {i64, i1} %t1401, 0
  %t1403 = extractvalue {i64, i1} %t1401, 1
  br i1 %t1403, label %fixslow358, label %fixmerge359
fixslow358:
  %t1404 = call i64 @rt_mul(i64 %t1396, i64 %t1396)
  br label %fixmerge359
fixmerge359:
  %t1405 = phi i64 [ %t1402, %fixfast357 ], [ %t1404, %fixslow358 ]
  %t1406 = or i64 %a0, %t1405
  %t1407 = and i64 %t1406, 7
  %t1408 = icmp eq i64 %t1407, 0
  br i1 %t1408, label %fixfast360, label %fixslow361
fixfast360:
  %t1409 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1405)
  %t1410 = extractvalue {i64, i1} %t1409, 0
  %t1411 = extractvalue {i64, i1} %t1409, 1
  br i1 %t1411, label %fixslow361, label %fixmerge362
fixslow361:
  %t1412 = call i64 @rt_sub(i64 %a0, i64 %t1405)
  br label %fixmerge362
fixmerge362:
  %t1413 = phi i64 [ %t1410, %fixfast360 ], [ %t1412, %fixslow361 ]
  %t1414 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1414)
  %t1415 = and i64 %t1414, -8
  %t1416 = inttoptr i64 %t1415 to ptr
  %t1417 = load i64, ptr %t1416
  %t1418 = inttoptr i64 %t1417 to ptr
  %t1419 = musttail call fastcc i64 %t1418(i64 %t1414, i64 2, i64 %t1396, i64 %t1413, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1419
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1424 = icmp eq i64 %argc, 1
  br i1 %t1424, label %argok364, label %arityerr363
arityerr363:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok364:
  %t1425 = call i64 @rt_exact_p(i64 %a0)
  %t1426 = icmp ne i64 %t1425, 1
  br i1 %t1426, label %then365, label %else366
then365:
  ret i64 %a0
else366:
  %t1427 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1427
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1432 = icmp eq i64 %argc, 1
  br i1 %t1432, label %argok368, label %arityerr367
arityerr367:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok368:
  %t1433 = call i64 @rt_exact_p(i64 %a0)
  %t1434 = icmp ne i64 %t1433, 1
  br i1 %t1434, label %then369, label %else370
then369:
  ret i64 %a0
else370:
  %t1435 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1435
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1440 = icmp eq i64 %argc, 1
  br i1 %t1440, label %argok372, label %arityerr371
arityerr371:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok372:
  %t1441 = call i64 @rt_exact_p(i64 %a0)
  %t1442 = icmp ne i64 %t1441, 1
  br i1 %t1442, label %then373, label %else374
then373:
  ret i64 %a0
else374:
  %t1443 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1443
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1448 = icmp eq i64 %argc, 1
  br i1 %t1448, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok376:
  %t1449 = call i64 @rt_exact_p(i64 %a0)
  %t1450 = icmp ne i64 %t1449, 1
  br i1 %t1450, label %then377, label %else378
then377:
  ret i64 %a0
else378:
  %t1451 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1451
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1456 = icmp eq i64 %argc, 2
  br i1 %t1456, label %argok380, label %arityerr379
arityerr379:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok380:
  %t1457 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1457
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1462 = icmp eq i64 %argc, 2
  br i1 %t1462, label %argok382, label %arityerr381
arityerr381:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok382:
  %t1463 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1463
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1468 = icmp eq i64 %argc, 2
  br i1 %t1468, label %argok384, label %arityerr383
arityerr383:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok384:
  %t1469 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1469
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1474 = icmp eq i64 %argc, 2
  br i1 %t1474, label %argok386, label %arityerr385
arityerr385:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok386:
  %t1475 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1476 = or i64 %a0, %t1475
  %t1477 = and i64 %t1476, 7
  %t1478 = icmp eq i64 %t1477, 0
  br i1 %t1478, label %fixfast387, label %fixslow388
fixfast387:
  %t1479 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1475)
  %t1480 = extractvalue {i64, i1} %t1479, 0
  %t1481 = extractvalue {i64, i1} %t1479, 1
  br i1 %t1481, label %fixslow388, label %fixmerge389
fixslow388:
  %t1482 = call i64 @rt_sub(i64 %a0, i64 %t1475)
  br label %fixmerge389
fixmerge389:
  %t1483 = phi i64 [ %t1480, %fixfast387 ], [ %t1482, %fixslow388 ]
  %t1484 = call i64 @rt_quotient(i64 %t1483, i64 %a1)
  ret i64 %t1484
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1489 = icmp eq i64 %argc, 2
  br i1 %t1489, label %argok391, label %arityerr390
arityerr390:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok391:
  %t1490 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1491 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1492 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1492)
  %t1493 = and i64 %t1492, -8
  %t1494 = inttoptr i64 %t1493 to ptr
  %t1495 = load i64, ptr %t1494
  %t1496 = inttoptr i64 %t1495 to ptr
  %t1497 = musttail call fastcc i64 %t1496(i64 %t1492, i64 2, i64 %t1490, i64 %t1491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1497
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1502 = icmp eq i64 %argc, 2
  br i1 %t1502, label %argok393, label %arityerr392
arityerr392:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok393:
  %t1503 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1503)
  %t1504 = and i64 %t1503, -8
  %t1505 = inttoptr i64 %t1504 to ptr
  %t1506 = load i64, ptr %t1505
  %t1507 = inttoptr i64 %t1506 to ptr
  %t1508 = call fastcc i64%t1507(i64 %t1503, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1509 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1510 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1510)
  %t1511 = and i64 %t1510, -8
  %t1512 = inttoptr i64 %t1511 to ptr
  %t1513 = load i64, ptr %t1512
  %t1514 = inttoptr i64 %t1513 to ptr
  %t1515 = musttail call fastcc i64 %t1514(i64 %t1510, i64 2, i64 %t1508, i64 %t1509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1515
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1520 = icmp eq i64 %argc, 1
  br i1 %t1520, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok395:
  %t1521 = call i64 @rt_integer_p(i64 %a0)
  %t1522 = icmp ne i64 %t1521, 1
  br i1 %t1522, label %then396, label %else397
then396:
  ret i64 %a0
else397:
  %t1523 = call i64 @rt_make_string(ptr @.str.lit.1, i64 25)
  %t1524 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1524)
  %t1525 = and i64 %t1524, -8
  %t1526 = inttoptr i64 %t1525 to ptr
  %t1527 = load i64, ptr %t1526
  %t1528 = inttoptr i64 %t1527 to ptr
  %t1529 = musttail call fastcc i64 %t1528(i64 %t1524, i64 2, i64 %t1523, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1529
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1534 = icmp eq i64 %argc, 1
  br i1 %t1534, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok399:
  %t1535 = call i64 @rt_integer_p(i64 %a0)
  %t1536 = icmp ne i64 %t1535, 1
  br i1 %t1536, label %then400, label %else401
then400:
  %t1537 = call i64 @rt_exact_p(i64 %a0)
  %t1538 = icmp ne i64 %t1537, 1
  br i1 %t1538, label %then402, label %else403
then402:
  ret i64 8
else403:
  %t1539 = call i64 @rt_flonum_lit(ptr @.flo.lit.2)
  ret i64 %t1539
else401:
  %t1540 = call i64 @rt_make_string(ptr @.str.lit.3, i64 27)
  %t1541 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1541)
  %t1542 = and i64 %t1541, -8
  %t1543 = inttoptr i64 %t1542 to ptr
  %t1544 = load i64, ptr %t1543
  %t1545 = inttoptr i64 %t1544 to ptr
  %t1546 = musttail call fastcc i64 %t1545(i64 %t1541, i64 2, i64 %t1540, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1546
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1551 = icmp eq i64 %argc, 1
  br i1 %t1551, label %argok405, label %arityerr404
arityerr404:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok405:
  %t1552 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1552
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1557 = icmp eq i64 %argc, 1
  br i1 %t1557, label %argok407, label %arityerr406
arityerr406:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok407:
  %t1558 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1558
}

define fastcc i64 @"scheme.base:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1563 = icmp eq i64 %argc, 0
  br i1 %t1563, label %argok409, label %arityerr408
arityerr408:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok409:
  %t1564 = icmp ne i64 1, 1
  br i1 %t1564, label %then410, label %else411
then410:
  ret i64 1
else411:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1569 = icmp sge i64 %argc, 0
  br i1 %t1569, label %argok413, label %arityerr412
arityerr412:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok413:
  %t1570 = call ptr @rt_alloc_words(i64 8)
  %t1571 = getelementptr i64, ptr %t1570, i64 0
  store i64 %a0, ptr %t1571
  %t1572 = getelementptr i64, ptr %t1570, i64 1
  store i64 %a1, ptr %t1572
  %t1573 = getelementptr i64, ptr %t1570, i64 2
  store i64 %a2, ptr %t1573
  %t1574 = getelementptr i64, ptr %t1570, i64 3
  store i64 %a3, ptr %t1574
  %t1575 = getelementptr i64, ptr %t1570, i64 4
  store i64 %a4, ptr %t1575
  %t1576 = getelementptr i64, ptr %t1570, i64 5
  store i64 %a5, ptr %t1576
  %t1577 = getelementptr i64, ptr %t1570, i64 6
  store i64 %a6, ptr %t1577
  %t1578 = getelementptr i64, ptr %t1570, i64 7
  store i64 %a7, ptr %t1578
  %t1579 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1570, ptr %overflow)
  %t1580 = call i64 @rt_list_to_string(i64 %t1579)
  ret i64 %t1580
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1581 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1581
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1586 = icmp eq i64 %argc, 1
  br i1 %t1586, label %argok415, label %arityerr414
arityerr414:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok415:
  %t1587 = call i64 @rt_null_p(i64 %a0)
  %t1588 = icmp ne i64 %t1587, 1
  br i1 %t1588, label %then416, label %else417
then416:
  %t1589 = call i64 @rt_make_string(ptr @.str.lit.4, i64 0)
  ret i64 %t1589
else417:
  %t1590 = call i64 @rt_car(i64 %a0)
  %t1591 = call i64 @rt_cdr(i64 %a0)
  %t1592 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1592)
  %t1593 = and i64 %t1592, -8
  %t1594 = inttoptr i64 %t1593 to ptr
  %t1595 = load i64, ptr %t1594
  %t1596 = inttoptr i64 %t1595 to ptr
  %t1597 = call fastcc i64%t1596(i64 %t1592, i64 1, i64 %t1591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1598 = call i64 @rt_string_append(i64 %t1590, i64 %t1597)
  ret i64 %t1598
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1603 = icmp eq i64 %argc, 4
  br i1 %t1603, label %argok419, label %arityerr418
arityerr418:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok419:
  %t1604 = call i64 @rt_char_to_integer(i64 %a1)
  %t1605 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1606 = and i64 %a0, -8
  %t1607 = inttoptr i64 %t1606 to ptr
  %t1608 = load i64, ptr %t1607
  %t1609 = inttoptr i64 %t1608 to ptr
  %t1610 = call fastcc i64%t1609(i64 %a0, i64 2, i64 %t1604, i64 %t1605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1611 = icmp ne i64 %t1610, 1
  br i1 %t1611, label %then420, label %else421
then420:
  %t1612 = call i64 @rt_null_p(i64 %a3)
  %t1613 = icmp ne i64 %t1612, 1
  br i1 %t1613, label %then422, label %else423
then422:
  ret i64 257
else423:
  %t1614 = call i64 @rt_car(i64 %a3)
  %t1615 = call i64 @rt_cdr(i64 %a3)
  %t1616 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1616)
  %t1617 = and i64 %t1616, -8
  %t1618 = inttoptr i64 %t1617 to ptr
  %t1619 = load i64, ptr %t1618
  %t1620 = inttoptr i64 %t1619 to ptr
  %t1621 = musttail call fastcc i64 %t1620(i64 %t1616, i64 4, i64 %a0, i64 %a2, i64 %t1614, i64 %t1615, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1621
else421:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_524"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1626 = icmp eq i64 %argc, 2
  br i1 %t1626, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok425:
  %t1627 = or i64 %a0, %a1
  %t1628 = and i64 %t1627, 7
  %t1629 = icmp eq i64 %t1628, 0
  br i1 %t1629, label %fixfast426, label %fixslow427
fixfast426:
  %t1630 = icmp eq i64 %a0, %a1
  %t1631 = select i1 %t1630, i64 257, i64 1
  br label %fixmerge428
fixslow427:
  %t1632 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge428
fixmerge428:
  %t1633 = phi i64 [ %t1631, %fixfast426 ], [ %t1632, %fixslow427 ]
  ret i64 %t1633
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1634 = icmp sge i64 %argc, 2
  br i1 %t1634, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok430:
  %t1635 = call ptr @rt_alloc_words(i64 8)
  %t1636 = getelementptr i64, ptr %t1635, i64 0
  store i64 %a0, ptr %t1636
  %t1637 = getelementptr i64, ptr %t1635, i64 1
  store i64 %a1, ptr %t1637
  %t1638 = getelementptr i64, ptr %t1635, i64 2
  store i64 %a2, ptr %t1638
  %t1639 = getelementptr i64, ptr %t1635, i64 3
  store i64 %a3, ptr %t1639
  %t1640 = getelementptr i64, ptr %t1635, i64 4
  store i64 %a4, ptr %t1640
  %t1641 = getelementptr i64, ptr %t1635, i64 5
  store i64 %a5, ptr %t1641
  %t1642 = getelementptr i64, ptr %t1635, i64 6
  store i64 %a6, ptr %t1642
  %t1643 = getelementptr i64, ptr %t1635, i64 7
  store i64 %a7, ptr %t1643
  %t1644 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1635, ptr %overflow)
  %t1645 = call ptr @rt_alloc_words(i64 1)
  %t1646 = ptrtoint ptr %t1645 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_524" to i64), ptr %t1645
  %t1647 = or i64 %t1646, 4
  %t1648 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1648)
  %t1649 = and i64 %t1648, -8
  %t1650 = inttoptr i64 %t1649 to ptr
  %t1651 = load i64, ptr %t1650
  %t1652 = inttoptr i64 %t1651 to ptr
  %t1653 = musttail call fastcc i64 %t1652(i64 %t1648, i64 4, i64 %t1647, i64 %a0, i64 %a1, i64 %t1644, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1653
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1654 = call ptr @rt_alloc_words(i64 1)
  %t1655 = ptrtoint ptr %t1654 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_524" to i64), ptr %t1654
  %t1656 = or i64 %t1655, 4
  %t1657 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1657)
  %t1658 = and i64 %t1657, -8
  %t1659 = inttoptr i64 %t1658 to ptr
  %t1660 = load i64, ptr %t1659
  %t1661 = inttoptr i64 %t1660 to ptr
  %t1662 = musttail call fastcc i64 %t1661(i64 %t1657, i64 4, i64 %t1656, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1662
}

define fastcc i64 @"scheme.base:code_534"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1667 = icmp eq i64 %argc, 2
  br i1 %t1667, label %argok432, label %arityerr431
arityerr431:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok432:
  %t1668 = or i64 %a0, %a1
  %t1669 = and i64 %t1668, 7
  %t1670 = icmp eq i64 %t1669, 0
  br i1 %t1670, label %fixfast433, label %fixslow434
fixfast433:
  %t1671 = icmp slt i64 %a0, %a1
  %t1672 = select i1 %t1671, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1673 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge435
fixmerge435:
  %t1674 = phi i64 [ %t1672, %fixfast433 ], [ %t1673, %fixslow434 ]
  ret i64 %t1674
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1675 = icmp sge i64 %argc, 2
  br i1 %t1675, label %argok437, label %arityerr436
arityerr436:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok437:
  %t1676 = call ptr @rt_alloc_words(i64 8)
  %t1677 = getelementptr i64, ptr %t1676, i64 0
  store i64 %a0, ptr %t1677
  %t1678 = getelementptr i64, ptr %t1676, i64 1
  store i64 %a1, ptr %t1678
  %t1679 = getelementptr i64, ptr %t1676, i64 2
  store i64 %a2, ptr %t1679
  %t1680 = getelementptr i64, ptr %t1676, i64 3
  store i64 %a3, ptr %t1680
  %t1681 = getelementptr i64, ptr %t1676, i64 4
  store i64 %a4, ptr %t1681
  %t1682 = getelementptr i64, ptr %t1676, i64 5
  store i64 %a5, ptr %t1682
  %t1683 = getelementptr i64, ptr %t1676, i64 6
  store i64 %a6, ptr %t1683
  %t1684 = getelementptr i64, ptr %t1676, i64 7
  store i64 %a7, ptr %t1684
  %t1685 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1676, ptr %overflow)
  %t1686 = call ptr @rt_alloc_words(i64 1)
  %t1687 = ptrtoint ptr %t1686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_534" to i64), ptr %t1686
  %t1688 = or i64 %t1687, 4
  %t1689 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1689)
  %t1690 = and i64 %t1689, -8
  %t1691 = inttoptr i64 %t1690 to ptr
  %t1692 = load i64, ptr %t1691
  %t1693 = inttoptr i64 %t1692 to ptr
  %t1694 = musttail call fastcc i64 %t1693(i64 %t1689, i64 4, i64 %t1688, i64 %a0, i64 %a1, i64 %t1685, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1694
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1695 = call ptr @rt_alloc_words(i64 1)
  %t1696 = ptrtoint ptr %t1695 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_534" to i64), ptr %t1695
  %t1697 = or i64 %t1696, 4
  %t1698 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1698)
  %t1699 = and i64 %t1698, -8
  %t1700 = inttoptr i64 %t1699 to ptr
  %t1701 = load i64, ptr %t1700
  %t1702 = inttoptr i64 %t1701 to ptr
  %t1703 = musttail call fastcc i64 %t1702(i64 %t1698, i64 4, i64 %t1697, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1703
}

define fastcc i64 @"scheme.base:code_544"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1708 = icmp eq i64 %argc, 2
  br i1 %t1708, label %argok439, label %arityerr438
arityerr438:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok439:
  %t1709 = or i64 %a1, %a0
  %t1710 = and i64 %t1709, 7
  %t1711 = icmp eq i64 %t1710, 0
  br i1 %t1711, label %fixfast440, label %fixslow441
fixfast440:
  %t1712 = icmp slt i64 %a1, %a0
  %t1713 = select i1 %t1712, i64 257, i64 1
  br label %fixmerge442
fixslow441:
  %t1714 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge442
fixmerge442:
  %t1715 = phi i64 [ %t1713, %fixfast440 ], [ %t1714, %fixslow441 ]
  ret i64 %t1715
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1716 = icmp sge i64 %argc, 2
  br i1 %t1716, label %argok444, label %arityerr443
arityerr443:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok444:
  %t1717 = call ptr @rt_alloc_words(i64 8)
  %t1718 = getelementptr i64, ptr %t1717, i64 0
  store i64 %a0, ptr %t1718
  %t1719 = getelementptr i64, ptr %t1717, i64 1
  store i64 %a1, ptr %t1719
  %t1720 = getelementptr i64, ptr %t1717, i64 2
  store i64 %a2, ptr %t1720
  %t1721 = getelementptr i64, ptr %t1717, i64 3
  store i64 %a3, ptr %t1721
  %t1722 = getelementptr i64, ptr %t1717, i64 4
  store i64 %a4, ptr %t1722
  %t1723 = getelementptr i64, ptr %t1717, i64 5
  store i64 %a5, ptr %t1723
  %t1724 = getelementptr i64, ptr %t1717, i64 6
  store i64 %a6, ptr %t1724
  %t1725 = getelementptr i64, ptr %t1717, i64 7
  store i64 %a7, ptr %t1725
  %t1726 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1717, ptr %overflow)
  %t1727 = call ptr @rt_alloc_words(i64 1)
  %t1728 = ptrtoint ptr %t1727 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_544" to i64), ptr %t1727
  %t1729 = or i64 %t1728, 4
  %t1730 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1730)
  %t1731 = and i64 %t1730, -8
  %t1732 = inttoptr i64 %t1731 to ptr
  %t1733 = load i64, ptr %t1732
  %t1734 = inttoptr i64 %t1733 to ptr
  %t1735 = musttail call fastcc i64 %t1734(i64 %t1730, i64 4, i64 %t1729, i64 %a0, i64 %a1, i64 %t1726, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1735
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1736 = call ptr @rt_alloc_words(i64 1)
  %t1737 = ptrtoint ptr %t1736 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_544" to i64), ptr %t1736
  %t1738 = or i64 %t1737, 4
  %t1739 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1739)
  %t1740 = and i64 %t1739, -8
  %t1741 = inttoptr i64 %t1740 to ptr
  %t1742 = load i64, ptr %t1741
  %t1743 = inttoptr i64 %t1742 to ptr
  %t1744 = musttail call fastcc i64 %t1743(i64 %t1739, i64 4, i64 %t1738, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1744
}

define fastcc i64 @"scheme.base:code_554"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1749 = icmp eq i64 %argc, 2
  br i1 %t1749, label %argok446, label %arityerr445
arityerr445:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok446:
  %t1750 = or i64 %a0, %a1
  %t1751 = and i64 %t1750, 7
  %t1752 = icmp eq i64 %t1751, 0
  br i1 %t1752, label %fixfast447, label %fixslow448
fixfast447:
  %t1753 = icmp slt i64 %a0, %a1
  %t1754 = select i1 %t1753, i64 257, i64 1
  br label %fixmerge449
fixslow448:
  %t1755 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge449
fixmerge449:
  %t1756 = phi i64 [ %t1754, %fixfast447 ], [ %t1755, %fixslow448 ]
  %t1757 = icmp ne i64 %t1756, 1
  br i1 %t1757, label %then450, label %else451
then450:
  ret i64 257
else451:
  %t1758 = or i64 %a0, %a1
  %t1759 = and i64 %t1758, 7
  %t1760 = icmp eq i64 %t1759, 0
  br i1 %t1760, label %fixfast452, label %fixslow453
fixfast452:
  %t1761 = icmp eq i64 %a0, %a1
  %t1762 = select i1 %t1761, i64 257, i64 1
  br label %fixmerge454
fixslow453:
  %t1763 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge454
fixmerge454:
  %t1764 = phi i64 [ %t1762, %fixfast452 ], [ %t1763, %fixslow453 ]
  ret i64 %t1764
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1765 = icmp sge i64 %argc, 2
  br i1 %t1765, label %argok456, label %arityerr455
arityerr455:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok456:
  %t1766 = call ptr @rt_alloc_words(i64 8)
  %t1767 = getelementptr i64, ptr %t1766, i64 0
  store i64 %a0, ptr %t1767
  %t1768 = getelementptr i64, ptr %t1766, i64 1
  store i64 %a1, ptr %t1768
  %t1769 = getelementptr i64, ptr %t1766, i64 2
  store i64 %a2, ptr %t1769
  %t1770 = getelementptr i64, ptr %t1766, i64 3
  store i64 %a3, ptr %t1770
  %t1771 = getelementptr i64, ptr %t1766, i64 4
  store i64 %a4, ptr %t1771
  %t1772 = getelementptr i64, ptr %t1766, i64 5
  store i64 %a5, ptr %t1772
  %t1773 = getelementptr i64, ptr %t1766, i64 6
  store i64 %a6, ptr %t1773
  %t1774 = getelementptr i64, ptr %t1766, i64 7
  store i64 %a7, ptr %t1774
  %t1775 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1766, ptr %overflow)
  %t1776 = call ptr @rt_alloc_words(i64 1)
  %t1777 = ptrtoint ptr %t1776 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_554" to i64), ptr %t1776
  %t1778 = or i64 %t1777, 4
  %t1779 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1779)
  %t1780 = and i64 %t1779, -8
  %t1781 = inttoptr i64 %t1780 to ptr
  %t1782 = load i64, ptr %t1781
  %t1783 = inttoptr i64 %t1782 to ptr
  %t1784 = musttail call fastcc i64 %t1783(i64 %t1779, i64 4, i64 %t1778, i64 %a0, i64 %a1, i64 %t1775, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1784
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1785 = call ptr @rt_alloc_words(i64 1)
  %t1786 = ptrtoint ptr %t1785 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_554" to i64), ptr %t1785
  %t1787 = or i64 %t1786, 4
  %t1788 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1788)
  %t1789 = and i64 %t1788, -8
  %t1790 = inttoptr i64 %t1789 to ptr
  %t1791 = load i64, ptr %t1790
  %t1792 = inttoptr i64 %t1791 to ptr
  %t1793 = musttail call fastcc i64 %t1792(i64 %t1788, i64 4, i64 %t1787, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1793
}

define fastcc i64 @"scheme.base:code_564"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1798 = icmp eq i64 %argc, 2
  br i1 %t1798, label %argok458, label %arityerr457
arityerr457:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok458:
  %t1799 = or i64 %a1, %a0
  %t1800 = and i64 %t1799, 7
  %t1801 = icmp eq i64 %t1800, 0
  br i1 %t1801, label %fixfast459, label %fixslow460
fixfast459:
  %t1802 = icmp slt i64 %a1, %a0
  %t1803 = select i1 %t1802, i64 257, i64 1
  br label %fixmerge461
fixslow460:
  %t1804 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge461
fixmerge461:
  %t1805 = phi i64 [ %t1803, %fixfast459 ], [ %t1804, %fixslow460 ]
  %t1806 = icmp ne i64 %t1805, 1
  br i1 %t1806, label %then462, label %else463
then462:
  ret i64 257
else463:
  %t1807 = or i64 %a0, %a1
  %t1808 = and i64 %t1807, 7
  %t1809 = icmp eq i64 %t1808, 0
  br i1 %t1809, label %fixfast464, label %fixslow465
fixfast464:
  %t1810 = icmp eq i64 %a0, %a1
  %t1811 = select i1 %t1810, i64 257, i64 1
  br label %fixmerge466
fixslow465:
  %t1812 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge466
fixmerge466:
  %t1813 = phi i64 [ %t1811, %fixfast464 ], [ %t1812, %fixslow465 ]
  ret i64 %t1813
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1814 = icmp sge i64 %argc, 2
  br i1 %t1814, label %argok468, label %arityerr467
arityerr467:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok468:
  %t1815 = call ptr @rt_alloc_words(i64 8)
  %t1816 = getelementptr i64, ptr %t1815, i64 0
  store i64 %a0, ptr %t1816
  %t1817 = getelementptr i64, ptr %t1815, i64 1
  store i64 %a1, ptr %t1817
  %t1818 = getelementptr i64, ptr %t1815, i64 2
  store i64 %a2, ptr %t1818
  %t1819 = getelementptr i64, ptr %t1815, i64 3
  store i64 %a3, ptr %t1819
  %t1820 = getelementptr i64, ptr %t1815, i64 4
  store i64 %a4, ptr %t1820
  %t1821 = getelementptr i64, ptr %t1815, i64 5
  store i64 %a5, ptr %t1821
  %t1822 = getelementptr i64, ptr %t1815, i64 6
  store i64 %a6, ptr %t1822
  %t1823 = getelementptr i64, ptr %t1815, i64 7
  store i64 %a7, ptr %t1823
  %t1824 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1815, ptr %overflow)
  %t1825 = call ptr @rt_alloc_words(i64 1)
  %t1826 = ptrtoint ptr %t1825 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_564" to i64), ptr %t1825
  %t1827 = or i64 %t1826, 4
  %t1828 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1828)
  %t1829 = and i64 %t1828, -8
  %t1830 = inttoptr i64 %t1829 to ptr
  %t1831 = load i64, ptr %t1830
  %t1832 = inttoptr i64 %t1831 to ptr
  %t1833 = musttail call fastcc i64 %t1832(i64 %t1828, i64 4, i64 %t1827, i64 %a0, i64 %a1, i64 %t1824, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1833
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1834 = call ptr @rt_alloc_words(i64 1)
  %t1835 = ptrtoint ptr %t1834 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_564" to i64), ptr %t1834
  %t1836 = or i64 %t1835, 4
  %t1837 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1837)
  %t1838 = and i64 %t1837, -8
  %t1839 = inttoptr i64 %t1838 to ptr
  %t1840 = load i64, ptr %t1839
  %t1841 = inttoptr i64 %t1840 to ptr
  %t1842 = musttail call fastcc i64 %t1841(i64 %t1837, i64 4, i64 %t1836, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1842
}

define fastcc i64 @"scheme.base:code_577"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1847 = icmp eq i64 %argc, 2
  br i1 %t1847, label %argok470, label %arityerr469
arityerr469:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok470:
  %t1848 = and i64 %self, -8
  %t1849 = inttoptr i64 %t1848 to ptr
  %t1850 = getelementptr i64, ptr %t1849, i64 1
  %t1851 = load i64, ptr %t1850
  %t1852 = or i64 %a0, %t1851
  %t1853 = and i64 %t1852, 7
  %t1854 = icmp eq i64 %t1853, 0
  br i1 %t1854, label %fixfast471, label %fixslow472
fixfast471:
  %t1855 = icmp slt i64 %a0, %t1851
  %t1856 = select i1 %t1855, i64 257, i64 1
  br label %fixmerge473
fixslow472:
  %t1857 = call i64 @rt_lt(i64 %a0, i64 %t1851)
  br label %fixmerge473
fixmerge473:
  %t1858 = phi i64 [ %t1856, %fixfast471 ], [ %t1857, %fixslow472 ]
  %t1859 = icmp ne i64 %t1858, 1
  br i1 %t1859, label %then474, label %else475
then474:
  ret i64 %a1
else475:
  %t1860 = or i64 %a0, 8
  %t1861 = and i64 %t1860, 7
  %t1862 = icmp eq i64 %t1861, 0
  br i1 %t1862, label %fixfast476, label %fixslow477
fixfast476:
  %t1863 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1864 = extractvalue {i64, i1} %t1863, 0
  %t1865 = extractvalue {i64, i1} %t1863, 1
  br i1 %t1865, label %fixslow477, label %fixmerge478
fixslow477:
  %t1866 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge478
fixmerge478:
  %t1867 = phi i64 [ %t1864, %fixfast476 ], [ %t1866, %fixslow477 ]
  %t1868 = and i64 %self, -8
  %t1869 = inttoptr i64 %t1868 to ptr
  %t1870 = getelementptr i64, ptr %t1869, i64 3
  %t1871 = load i64, ptr %t1870
  %t1872 = call i64 @rt_string_ref(i64 %t1871, i64 %a0)
  %t1873 = call i64 @rt_cons(i64 %t1872, i64 %a1)
  %t1874 = musttail call fastcc i64 @"scheme.base:code_577"(i64 %self, i64 2, i64 %t1867, i64 %t1873, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1874
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1875 = icmp sge i64 %argc, 1
  br i1 %t1875, label %argok480, label %arityerr479
arityerr479:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok480:
  %t1876 = call ptr @rt_alloc_words(i64 8)
  %t1877 = getelementptr i64, ptr %t1876, i64 0
  store i64 %a0, ptr %t1877
  %t1878 = getelementptr i64, ptr %t1876, i64 1
  store i64 %a1, ptr %t1878
  %t1879 = getelementptr i64, ptr %t1876, i64 2
  store i64 %a2, ptr %t1879
  %t1880 = getelementptr i64, ptr %t1876, i64 3
  store i64 %a3, ptr %t1880
  %t1881 = getelementptr i64, ptr %t1876, i64 4
  store i64 %a4, ptr %t1881
  %t1882 = getelementptr i64, ptr %t1876, i64 5
  store i64 %a5, ptr %t1882
  %t1883 = getelementptr i64, ptr %t1876, i64 6
  store i64 %a6, ptr %t1883
  %t1884 = getelementptr i64, ptr %t1876, i64 7
  store i64 %a7, ptr %t1884
  %t1885 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t1876, ptr %overflow)
  %t1886 = call i64 @rt_string_length(i64 %a0)
  %t1887 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1887)
  %t1888 = and i64 %t1887, -8
  %t1889 = inttoptr i64 %t1888 to ptr
  %t1890 = load i64, ptr %t1889
  %t1891 = inttoptr i64 %t1890 to ptr
  %t1892 = call fastcc i64%t1891(i64 %t1887, i64 1, i64 %t1885, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1893 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1893)
  %t1894 = and i64 %t1893, -8
  %t1895 = inttoptr i64 %t1894 to ptr
  %t1896 = load i64, ptr %t1895
  %t1897 = inttoptr i64 %t1896 to ptr
  %t1898 = call fastcc i64%t1897(i64 %t1893, i64 2, i64 %t1885, i64 %t1886, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1899 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1900 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1900)
  %t1901 = and i64 %t1900, -8
  %t1902 = inttoptr i64 %t1901 to ptr
  %t1903 = load i64, ptr %t1902
  %t1904 = inttoptr i64 %t1903 to ptr
  %t1905 = call fastcc i64%t1904(i64 %t1900, i64 4, i64 %t1899, i64 %t1892, i64 %t1898, i64 %t1886, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1906 = call ptr @rt_alloc_words(i64 4)
  %t1907 = ptrtoint ptr %t1906 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_577" to i64), ptr %t1906
  %t1908 = or i64 %t1907, 4
  %t1909 = getelementptr i64, ptr %t1906, i64 1
  store i64 %t1892, ptr %t1909
  %t1910 = getelementptr i64, ptr %t1906, i64 2
  store i64 %t1908, ptr %t1910
  %t1911 = getelementptr i64, ptr %t1906, i64 3
  store i64 %a0, ptr %t1911
  %t1912 = or i64 %t1898, 8
  %t1913 = and i64 %t1912, 7
  %t1914 = icmp eq i64 %t1913, 0
  br i1 %t1914, label %fixfast481, label %fixslow482
fixfast481:
  %t1915 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1898, i64 8)
  %t1916 = extractvalue {i64, i1} %t1915, 0
  %t1917 = extractvalue {i64, i1} %t1915, 1
  br i1 %t1917, label %fixslow482, label %fixmerge483
fixslow482:
  %t1918 = call i64 @rt_sub(i64 %t1898, i64 8)
  br label %fixmerge483
fixmerge483:
  %t1919 = phi i64 [ %t1916, %fixfast481 ], [ %t1918, %fixslow482 ]
  %t1920 = musttail call fastcc i64 @"scheme.base:code_577"(i64 %t1908, i64 2, i64 %t1919, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1920
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1921 = call i64 @rt_string_length(i64 %a0)
  %t1922 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1922)
  %t1923 = and i64 %t1922, -8
  %t1924 = inttoptr i64 %t1923 to ptr
  %t1925 = load i64, ptr %t1924
  %t1926 = inttoptr i64 %t1925 to ptr
  %t1927 = call fastcc i64%t1926(i64 %t1922, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1928 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1928)
  %t1929 = and i64 %t1928, -8
  %t1930 = inttoptr i64 %t1929 to ptr
  %t1931 = load i64, ptr %t1930
  %t1932 = inttoptr i64 %t1931 to ptr
  %t1933 = call fastcc i64%t1932(i64 %t1928, i64 2, i64 2, i64 %t1921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1934 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1935 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1935)
  %t1936 = and i64 %t1935, -8
  %t1937 = inttoptr i64 %t1936 to ptr
  %t1938 = load i64, ptr %t1937
  %t1939 = inttoptr i64 %t1938 to ptr
  %t1940 = call fastcc i64%t1939(i64 %t1935, i64 4, i64 %t1934, i64 %t1927, i64 %t1933, i64 %t1921, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1941 = call ptr @rt_alloc_words(i64 4)
  %t1942 = ptrtoint ptr %t1941 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_577" to i64), ptr %t1941
  %t1943 = or i64 %t1942, 4
  %t1944 = getelementptr i64, ptr %t1941, i64 1
  store i64 %t1927, ptr %t1944
  %t1945 = getelementptr i64, ptr %t1941, i64 2
  store i64 %t1943, ptr %t1945
  %t1946 = getelementptr i64, ptr %t1941, i64 3
  store i64 %a0, ptr %t1946
  %t1947 = or i64 %t1933, 8
  %t1948 = and i64 %t1947, 7
  %t1949 = icmp eq i64 %t1948, 0
  br i1 %t1949, label %fixfast484, label %fixslow485
fixfast484:
  %t1950 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1933, i64 8)
  %t1951 = extractvalue {i64, i1} %t1950, 0
  %t1952 = extractvalue {i64, i1} %t1950, 1
  br i1 %t1952, label %fixslow485, label %fixmerge486
fixslow485:
  %t1953 = call i64 @rt_sub(i64 %t1933, i64 8)
  br label %fixmerge486
fixmerge486:
  %t1954 = phi i64 [ %t1951, %fixfast484 ], [ %t1953, %fixslow485 ]
  %t1955 = musttail call fastcc i64 @"scheme.base:code_577"(i64 %t1943, i64 2, i64 %t1954, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1955
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1960 = icmp eq i64 %argc, 2
  br i1 %t1960, label %argok488, label %arityerr487
arityerr487:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok488:
  %t1961 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1961)
  %t1962 = and i64 %t1961, -8
  %t1963 = inttoptr i64 %t1962 to ptr
  %t1964 = load i64, ptr %t1963
  %t1965 = inttoptr i64 %t1964 to ptr
  %t1966 = musttail call fastcc i64 %t1965(i64 %t1961, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1966
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1971 = icmp eq i64 %argc, 1
  br i1 %t1971, label %argok490, label %arityerr489
arityerr489:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok490:
  %t1972 = or i64 %a0, 80
  %t1973 = and i64 %t1972, 7
  %t1974 = icmp eq i64 %t1973, 0
  br i1 %t1974, label %fixfast491, label %fixslow492
fixfast491:
  %t1975 = icmp slt i64 %a0, 80
  %t1976 = select i1 %t1975, i64 257, i64 1
  br label %fixmerge493
fixslow492:
  %t1977 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge493
fixmerge493:
  %t1978 = phi i64 [ %t1976, %fixfast491 ], [ %t1977, %fixslow492 ]
  %t1979 = icmp ne i64 %t1978, 1
  br i1 %t1979, label %then494, label %else495
then494:
  %t1980 = or i64 384, %a0
  %t1981 = and i64 %t1980, 7
  %t1982 = icmp eq i64 %t1981, 0
  br i1 %t1982, label %fixfast496, label %fixslow497
fixfast496:
  %t1983 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1984 = extractvalue {i64, i1} %t1983, 0
  %t1985 = extractvalue {i64, i1} %t1983, 1
  br i1 %t1985, label %fixslow497, label %fixmerge498
fixslow497:
  %t1986 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge498
fixmerge498:
  %t1987 = phi i64 [ %t1984, %fixfast496 ], [ %t1986, %fixslow497 ]
  %t1988 = call i64 @rt_integer_to_char(i64 %t1987)
  ret i64 %t1988
else495:
  %t1989 = or i64 696, %a0
  %t1990 = and i64 %t1989, 7
  %t1991 = icmp eq i64 %t1990, 0
  br i1 %t1991, label %fixfast499, label %fixslow500
fixfast499:
  %t1992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1993 = extractvalue {i64, i1} %t1992, 0
  %t1994 = extractvalue {i64, i1} %t1992, 1
  br i1 %t1994, label %fixslow500, label %fixmerge501
fixslow500:
  %t1995 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge501
fixmerge501:
  %t1996 = phi i64 [ %t1993, %fixfast499 ], [ %t1995, %fixslow500 ]
  %t1997 = call i64 @rt_integer_to_char(i64 %t1996)
  ret i64 %t1997
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2002 = icmp eq i64 %argc, 3
  br i1 %t2002, label %argok503, label %arityerr502
arityerr502:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok503:
  %t2003 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t2004 = or i64 0, %t2003
  %t2005 = and i64 %t2004, 7
  %t2006 = icmp eq i64 %t2005, 0
  br i1 %t2006, label %fixfast504, label %fixslow505
fixfast504:
  %t2007 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t2003)
  %t2008 = extractvalue {i64, i1} %t2007, 0
  %t2009 = extractvalue {i64, i1} %t2007, 1
  br i1 %t2009, label %fixslow505, label %fixmerge506
fixslow505:
  %t2010 = call i64 @rt_sub(i64 0, i64 %t2003)
  br label %fixmerge506
fixmerge506:
  %t2011 = phi i64 [ %t2008, %fixfast504 ], [ %t2010, %fixslow505 ]
  %t2012 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t2012)
  %t2013 = and i64 %t2012, -8
  %t2014 = inttoptr i64 %t2013 to ptr
  %t2015 = load i64, ptr %t2014
  %t2016 = inttoptr i64 %t2015 to ptr
  %t2017 = call fastcc i64%t2016(i64 %t2012, i64 1, i64 %t2011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2018 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t2019 = or i64 %t2018, 0
  %t2020 = and i64 %t2019, 7
  %t2021 = icmp eq i64 %t2020, 0
  br i1 %t2021, label %fixfast507, label %fixslow508
fixfast507:
  %t2022 = icmp eq i64 %t2018, 0
  %t2023 = select i1 %t2022, i64 257, i64 1
  br label %fixmerge509
fixslow508:
  %t2024 = call i64 @rt_num_eq(i64 %t2018, i64 0)
  br label %fixmerge509
fixmerge509:
  %t2025 = phi i64 [ %t2023, %fixfast507 ], [ %t2024, %fixslow508 ]
  %t2026 = icmp ne i64 %t2025, 1
  br i1 %t2026, label %then510, label %else511
then510:
  %t2027 = call i64 @rt_cons(i64 %t2017, i64 %a2)
  ret i64 %t2027
else511:
  %t2028 = call i64 @rt_cons(i64 %t2017, i64 %a2)
  %t2029 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2029)
  %t2030 = and i64 %t2029, -8
  %t2031 = inttoptr i64 %t2030 to ptr
  %t2032 = load i64, ptr %t2031
  %t2033 = inttoptr i64 %t2032 to ptr
  %t2034 = musttail call fastcc i64 %t2033(i64 %t2029, i64 3, i64 %t2018, i64 %a1, i64 %t2028, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2034
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2039 = icmp eq i64 %argc, 1
  br i1 %t2039, label %argok513, label %arityerr512
arityerr512:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok513:
  %t2040 = or i64 %a0, 80
  %t2041 = and i64 %t2040, 7
  %t2042 = icmp eq i64 %t2041, 0
  br i1 %t2042, label %fixfast514, label %fixslow515
fixfast514:
  %t2043 = icmp eq i64 %a0, 80
  %t2044 = select i1 %t2043, i64 257, i64 1
  br label %fixmerge516
fixslow515:
  %t2045 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge516
fixmerge516:
  %t2046 = phi i64 [ %t2044, %fixfast514 ], [ %t2045, %fixslow515 ]
  %t2047 = icmp ne i64 %t2046, 1
  br i1 %t2047, label %then517, label %else518
then517:
  ret i64 257
else518:
  %t2048 = or i64 %a0, 128
  %t2049 = and i64 %t2048, 7
  %t2050 = icmp eq i64 %t2049, 0
  br i1 %t2050, label %fixfast519, label %fixslow520
fixfast519:
  %t2051 = icmp eq i64 %a0, 128
  %t2052 = select i1 %t2051, i64 257, i64 1
  br label %fixmerge521
fixslow520:
  %t2053 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge521
fixmerge521:
  %t2054 = phi i64 [ %t2052, %fixfast519 ], [ %t2053, %fixslow520 ]
  %t2055 = icmp ne i64 %t2054, 1
  br i1 %t2055, label %then522, label %else523
then522:
  ret i64 257
else523:
  %t2056 = or i64 %a0, 64
  %t2057 = and i64 %t2056, 7
  %t2058 = icmp eq i64 %t2057, 0
  br i1 %t2058, label %fixfast524, label %fixslow525
fixfast524:
  %t2059 = icmp eq i64 %a0, 64
  %t2060 = select i1 %t2059, i64 257, i64 1
  br label %fixmerge526
fixslow525:
  %t2061 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge526
fixmerge526:
  %t2062 = phi i64 [ %t2060, %fixfast524 ], [ %t2061, %fixslow525 ]
  %t2063 = icmp ne i64 %t2062, 1
  br i1 %t2063, label %then527, label %else528
then527:
  ret i64 257
else528:
  %t2064 = or i64 %a0, 16
  %t2065 = and i64 %t2064, 7
  %t2066 = icmp eq i64 %t2065, 0
  br i1 %t2066, label %fixfast529, label %fixslow530
fixfast529:
  %t2067 = icmp eq i64 %a0, 16
  %t2068 = select i1 %t2067, i64 257, i64 1
  br label %fixmerge531
fixslow530:
  %t2069 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge531
fixmerge531:
  %t2070 = phi i64 [ %t2068, %fixfast529 ], [ %t2069, %fixslow530 ]
  ret i64 %t2070
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2075 = icmp sge i64 %argc, 1
  br i1 %t2075, label %argok533, label %arityerr532
arityerr532:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok533:
  %t2076 = call ptr @rt_alloc_words(i64 8)
  %t2077 = getelementptr i64, ptr %t2076, i64 0
  store i64 %a0, ptr %t2077
  %t2078 = getelementptr i64, ptr %t2076, i64 1
  store i64 %a1, ptr %t2078
  %t2079 = getelementptr i64, ptr %t2076, i64 2
  store i64 %a2, ptr %t2079
  %t2080 = getelementptr i64, ptr %t2076, i64 3
  store i64 %a3, ptr %t2080
  %t2081 = getelementptr i64, ptr %t2076, i64 4
  store i64 %a4, ptr %t2081
  %t2082 = getelementptr i64, ptr %t2076, i64 5
  store i64 %a5, ptr %t2082
  %t2083 = getelementptr i64, ptr %t2076, i64 6
  store i64 %a6, ptr %t2083
  %t2084 = getelementptr i64, ptr %t2076, i64 7
  store i64 %a7, ptr %t2084
  %t2085 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2076, ptr %overflow)
  %t2086 = call i64 @rt_null_p(i64 %t2085)
  %t2087 = icmp ne i64 %t2086, 1
  br i1 %t2087, label %then534, label %else535
then534:
  br label %merge536
else535:
  %t2088 = call i64 @rt_car(i64 %t2085)
  br label %merge536
merge536:
  %t2089 = phi i64 [ 80, %then534 ], [ %t2088, %else535 ]
  %t2090 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2090)
  %t2091 = and i64 %t2090, -8
  %t2092 = inttoptr i64 %t2091 to ptr
  %t2093 = load i64, ptr %t2092
  %t2094 = inttoptr i64 %t2093 to ptr
  %t2095 = call fastcc i64%t2094(i64 %t2090, i64 1, i64 %t2089, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2096 = icmp ne i64 %t2095, 1
  br i1 %t2096, label %then537, label %else538
then537:
  %t2097 = call i64 @rt_exact_p(i64 %a0)
  %t2098 = icmp ne i64 %t2097, 1
  br i1 %t2098, label %then539, label %else540
then539:
  %t2099 = or i64 %a0, 0
  %t2100 = and i64 %t2099, 7
  %t2101 = icmp eq i64 %t2100, 0
  br i1 %t2101, label %fixfast541, label %fixslow542
fixfast541:
  %t2102 = icmp eq i64 %a0, 0
  %t2103 = select i1 %t2102, i64 257, i64 1
  br label %fixmerge543
fixslow542:
  %t2104 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge543
fixmerge543:
  %t2105 = phi i64 [ %t2103, %fixfast541 ], [ %t2104, %fixslow542 ]
  %t2106 = icmp ne i64 %t2105, 1
  br i1 %t2106, label %then544, label %else545
then544:
  %t2107 = call i64 @rt_make_string(ptr @.str.lit.6, i64 1)
  ret i64 %t2107
else545:
  %t2108 = or i64 %a0, 0
  %t2109 = and i64 %t2108, 7
  %t2110 = icmp eq i64 %t2109, 0
  br i1 %t2110, label %fixfast546, label %fixslow547
fixfast546:
  %t2111 = icmp slt i64 %a0, 0
  %t2112 = select i1 %t2111, i64 257, i64 1
  br label %fixmerge548
fixslow547:
  %t2113 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge548
fixmerge548:
  %t2114 = phi i64 [ %t2112, %fixfast546 ], [ %t2113, %fixslow547 ]
  %t2115 = icmp ne i64 %t2114, 1
  br i1 %t2115, label %then549, label %else550
then549:
  %t2116 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2116)
  %t2117 = and i64 %t2116, -8
  %t2118 = inttoptr i64 %t2117 to ptr
  %t2119 = load i64, ptr %t2118
  %t2120 = inttoptr i64 %t2119 to ptr
  %t2121 = call fastcc i64%t2120(i64 %t2116, i64 3, i64 %a0, i64 %t2089, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2122 = call i64 @rt_cons(i64 11529, i64 %t2121)
  %t2123 = call i64 @rt_list_to_string(i64 %t2122)
  ret i64 %t2123
else550:
  %t2124 = or i64 0, %a0
  %t2125 = and i64 %t2124, 7
  %t2126 = icmp eq i64 %t2125, 0
  br i1 %t2126, label %fixfast551, label %fixslow552
fixfast551:
  %t2127 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2128 = extractvalue {i64, i1} %t2127, 0
  %t2129 = extractvalue {i64, i1} %t2127, 1
  br i1 %t2129, label %fixslow552, label %fixmerge553
fixslow552:
  %t2130 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge553
fixmerge553:
  %t2131 = phi i64 [ %t2128, %fixfast551 ], [ %t2130, %fixslow552 ]
  %t2132 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2132)
  %t2133 = and i64 %t2132, -8
  %t2134 = inttoptr i64 %t2133 to ptr
  %t2135 = load i64, ptr %t2134
  %t2136 = inttoptr i64 %t2135 to ptr
  %t2137 = call fastcc i64%t2136(i64 %t2132, i64 3, i64 %t2131, i64 %t2089, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2138 = call i64 @rt_list_to_string(i64 %t2137)
  ret i64 %t2138
else540:
  %t2139 = or i64 %t2089, 80
  %t2140 = and i64 %t2139, 7
  %t2141 = icmp eq i64 %t2140, 0
  br i1 %t2141, label %fixfast554, label %fixslow555
fixfast554:
  %t2142 = icmp eq i64 %t2089, 80
  %t2143 = select i1 %t2142, i64 257, i64 1
  br label %fixmerge556
fixslow555:
  %t2144 = call i64 @rt_num_eq(i64 %t2089, i64 80)
  br label %fixmerge556
fixmerge556:
  %t2145 = phi i64 [ %t2143, %fixfast554 ], [ %t2144, %fixslow555 ]
  %t2146 = icmp ne i64 %t2145, 1
  br i1 %t2146, label %then557, label %else558
then557:
  %t2147 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2147
else558:
  %t2148 = call i64 @rt_make_string(ptr @.str.lit.7, i64 54)
  %t2149 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2149)
  %t2150 = and i64 %t2149, -8
  %t2151 = inttoptr i64 %t2150 to ptr
  %t2152 = load i64, ptr %t2151
  %t2153 = inttoptr i64 %t2152 to ptr
  %t2154 = musttail call fastcc i64 %t2153(i64 %t2149, i64 2, i64 %t2148, i64 %t2089, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2154
else538:
  %t2155 = call i64 @rt_make_string(ptr @.str.lit.8, i64 33)
  %t2156 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2156)
  %t2157 = and i64 %t2156, -8
  %t2158 = inttoptr i64 %t2157 to ptr
  %t2159 = load i64, ptr %t2158
  %t2160 = inttoptr i64 %t2159 to ptr
  %t2161 = musttail call fastcc i64 %t2160(i64 %t2156, i64 2, i64 %t2155, i64 %t2089, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2161
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2162 = call i64 @rt_null_p(i64 2)
  %t2163 = icmp ne i64 %t2162, 1
  br i1 %t2163, label %then559, label %else560
then559:
  br label %merge561
else560:
  %t2164 = call i64 @rt_car(i64 2)
  br label %merge561
merge561:
  %t2165 = phi i64 [ 80, %then559 ], [ %t2164, %else560 ]
  %t2166 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2166)
  %t2167 = and i64 %t2166, -8
  %t2168 = inttoptr i64 %t2167 to ptr
  %t2169 = load i64, ptr %t2168
  %t2170 = inttoptr i64 %t2169 to ptr
  %t2171 = call fastcc i64%t2170(i64 %t2166, i64 1, i64 %t2165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2172 = icmp ne i64 %t2171, 1
  br i1 %t2172, label %then562, label %else563
then562:
  %t2173 = call i64 @rt_exact_p(i64 %a0)
  %t2174 = icmp ne i64 %t2173, 1
  br i1 %t2174, label %then564, label %else565
then564:
  %t2175 = or i64 %a0, 0
  %t2176 = and i64 %t2175, 7
  %t2177 = icmp eq i64 %t2176, 0
  br i1 %t2177, label %fixfast566, label %fixslow567
fixfast566:
  %t2178 = icmp eq i64 %a0, 0
  %t2179 = select i1 %t2178, i64 257, i64 1
  br label %fixmerge568
fixslow567:
  %t2180 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge568
fixmerge568:
  %t2181 = phi i64 [ %t2179, %fixfast566 ], [ %t2180, %fixslow567 ]
  %t2182 = icmp ne i64 %t2181, 1
  br i1 %t2182, label %then569, label %else570
then569:
  %t2183 = call i64 @rt_make_string(ptr @.str.lit.9, i64 1)
  ret i64 %t2183
else570:
  %t2184 = or i64 %a0, 0
  %t2185 = and i64 %t2184, 7
  %t2186 = icmp eq i64 %t2185, 0
  br i1 %t2186, label %fixfast571, label %fixslow572
fixfast571:
  %t2187 = icmp slt i64 %a0, 0
  %t2188 = select i1 %t2187, i64 257, i64 1
  br label %fixmerge573
fixslow572:
  %t2189 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge573
fixmerge573:
  %t2190 = phi i64 [ %t2188, %fixfast571 ], [ %t2189, %fixslow572 ]
  %t2191 = icmp ne i64 %t2190, 1
  br i1 %t2191, label %then574, label %else575
then574:
  %t2192 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2192)
  %t2193 = and i64 %t2192, -8
  %t2194 = inttoptr i64 %t2193 to ptr
  %t2195 = load i64, ptr %t2194
  %t2196 = inttoptr i64 %t2195 to ptr
  %t2197 = call fastcc i64%t2196(i64 %t2192, i64 3, i64 %a0, i64 %t2165, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2198 = call i64 @rt_cons(i64 11529, i64 %t2197)
  %t2199 = call i64 @rt_list_to_string(i64 %t2198)
  ret i64 %t2199
else575:
  %t2200 = or i64 0, %a0
  %t2201 = and i64 %t2200, 7
  %t2202 = icmp eq i64 %t2201, 0
  br i1 %t2202, label %fixfast576, label %fixslow577
fixfast576:
  %t2203 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2204 = extractvalue {i64, i1} %t2203, 0
  %t2205 = extractvalue {i64, i1} %t2203, 1
  br i1 %t2205, label %fixslow577, label %fixmerge578
fixslow577:
  %t2206 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge578
fixmerge578:
  %t2207 = phi i64 [ %t2204, %fixfast576 ], [ %t2206, %fixslow577 ]
  %t2208 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2208)
  %t2209 = and i64 %t2208, -8
  %t2210 = inttoptr i64 %t2209 to ptr
  %t2211 = load i64, ptr %t2210
  %t2212 = inttoptr i64 %t2211 to ptr
  %t2213 = call fastcc i64%t2212(i64 %t2208, i64 3, i64 %t2207, i64 %t2165, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2214 = call i64 @rt_list_to_string(i64 %t2213)
  ret i64 %t2214
else565:
  %t2215 = or i64 %t2165, 80
  %t2216 = and i64 %t2215, 7
  %t2217 = icmp eq i64 %t2216, 0
  br i1 %t2217, label %fixfast579, label %fixslow580
fixfast579:
  %t2218 = icmp eq i64 %t2165, 80
  %t2219 = select i1 %t2218, i64 257, i64 1
  br label %fixmerge581
fixslow580:
  %t2220 = call i64 @rt_num_eq(i64 %t2165, i64 80)
  br label %fixmerge581
fixmerge581:
  %t2221 = phi i64 [ %t2219, %fixfast579 ], [ %t2220, %fixslow580 ]
  %t2222 = icmp ne i64 %t2221, 1
  br i1 %t2222, label %then582, label %else583
then582:
  %t2223 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2223
else583:
  %t2224 = call i64 @rt_make_string(ptr @.str.lit.10, i64 54)
  %t2225 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2225)
  %t2226 = and i64 %t2225, -8
  %t2227 = inttoptr i64 %t2226 to ptr
  %t2228 = load i64, ptr %t2227
  %t2229 = inttoptr i64 %t2228 to ptr
  %t2230 = musttail call fastcc i64 %t2229(i64 %t2225, i64 2, i64 %t2224, i64 %t2165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2230
else563:
  %t2231 = call i64 @rt_make_string(ptr @.str.lit.11, i64 33)
  %t2232 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2232)
  %t2233 = and i64 %t2232, -8
  %t2234 = inttoptr i64 %t2233 to ptr
  %t2235 = load i64, ptr %t2234
  %t2236 = inttoptr i64 %t2235 to ptr
  %t2237 = musttail call fastcc i64 %t2236(i64 %t2232, i64 2, i64 %t2231, i64 %t2165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2237
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2242 = icmp sge i64 %argc, 1
  br i1 %t2242, label %argok585, label %arityerr584
arityerr584:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok585:
  %t2243 = call ptr @rt_alloc_words(i64 8)
  %t2244 = getelementptr i64, ptr %t2243, i64 0
  store i64 %a0, ptr %t2244
  %t2245 = getelementptr i64, ptr %t2243, i64 1
  store i64 %a1, ptr %t2245
  %t2246 = getelementptr i64, ptr %t2243, i64 2
  store i64 %a2, ptr %t2246
  %t2247 = getelementptr i64, ptr %t2243, i64 3
  store i64 %a3, ptr %t2247
  %t2248 = getelementptr i64, ptr %t2243, i64 4
  store i64 %a4, ptr %t2248
  %t2249 = getelementptr i64, ptr %t2243, i64 5
  store i64 %a5, ptr %t2249
  %t2250 = getelementptr i64, ptr %t2243, i64 6
  store i64 %a6, ptr %t2250
  %t2251 = getelementptr i64, ptr %t2243, i64 7
  store i64 %a7, ptr %t2251
  %t2252 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2243, ptr %overflow)
  %t2253 = call i64 @rt_null_p(i64 %t2252)
  %t2254 = icmp ne i64 %t2253, 1
  br i1 %t2254, label %then586, label %else587
then586:
  br label %merge588
else587:
  %t2255 = call i64 @rt_car(i64 %t2252)
  br label %merge588
merge588:
  %t2256 = phi i64 [ 80, %then586 ], [ %t2255, %else587 ]
  %t2257 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2257)
  %t2258 = and i64 %t2257, -8
  %t2259 = inttoptr i64 %t2258 to ptr
  %t2260 = load i64, ptr %t2259
  %t2261 = inttoptr i64 %t2260 to ptr
  %t2262 = call fastcc i64%t2261(i64 %t2257, i64 1, i64 %t2256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2263 = icmp ne i64 %t2262, 1
  br i1 %t2263, label %then589, label %else590
then589:
  %t2264 = load i64, ptr @"emit.internal:rd-number"
  %t2265 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2264, i64 2, i64 %a0, i64 %t2256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2266 = call i64 @rt_symbol_p(i64 %t2265)
  %t2267 = icmp ne i64 %t2266, 1
  br i1 %t2267, label %then591, label %else592
then591:
  ret i64 1
else592:
  ret i64 %t2265
else590:
  %t2268 = call i64 @rt_make_string(ptr @.str.lit.12, i64 33)
  %t2269 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2269)
  %t2270 = and i64 %t2269, -8
  %t2271 = inttoptr i64 %t2270 to ptr
  %t2272 = load i64, ptr %t2271
  %t2273 = inttoptr i64 %t2272 to ptr
  %t2274 = musttail call fastcc i64 %t2273(i64 %t2269, i64 2, i64 %t2268, i64 %t2256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2274
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2275 = call i64 @rt_null_p(i64 2)
  %t2276 = icmp ne i64 %t2275, 1
  br i1 %t2276, label %then593, label %else594
then593:
  br label %merge595
else594:
  %t2277 = call i64 @rt_car(i64 2)
  br label %merge595
merge595:
  %t2278 = phi i64 [ 80, %then593 ], [ %t2277, %else594 ]
  %t2279 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2279)
  %t2280 = and i64 %t2279, -8
  %t2281 = inttoptr i64 %t2280 to ptr
  %t2282 = load i64, ptr %t2281
  %t2283 = inttoptr i64 %t2282 to ptr
  %t2284 = call fastcc i64%t2283(i64 %t2279, i64 1, i64 %t2278, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2285 = icmp ne i64 %t2284, 1
  br i1 %t2285, label %then596, label %else597
then596:
  %t2286 = load i64, ptr @"emit.internal:rd-number"
  %t2287 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2286, i64 2, i64 %a0, i64 %t2278, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2288 = call i64 @rt_symbol_p(i64 %t2287)
  %t2289 = icmp ne i64 %t2288, 1
  br i1 %t2289, label %then598, label %else599
then598:
  ret i64 1
else599:
  ret i64 %t2287
else597:
  %t2290 = call i64 @rt_make_string(ptr @.str.lit.13, i64 33)
  %t2291 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2291)
  %t2292 = and i64 %t2291, -8
  %t2293 = inttoptr i64 %t2292 to ptr
  %t2294 = load i64, ptr %t2293
  %t2295 = inttoptr i64 %t2294 to ptr
  %t2296 = musttail call fastcc i64 %t2295(i64 %t2291, i64 2, i64 %t2290, i64 %t2278, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2296
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2301 = icmp eq i64 %argc, 3
  br i1 %t2301, label %argok601, label %arityerr600
arityerr600:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok601:
  %t2302 = call i64 @rt_string_p(i64 %a1)
  %t2303 = icmp ne i64 %t2302, 1
  br i1 %t2303, label %then602, label %else603
then602:
  %t2304 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2305 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2305)
  %t2306 = and i64 %t2305, -8
  %t2307 = inttoptr i64 %t2306 to ptr
  %t2308 = load i64, ptr %t2307
  %t2309 = inttoptr i64 %t2308 to ptr
  %t2310 = musttail call fastcc i64 %t2309(i64 %t2305, i64 1, i64 %t2304, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2310
else603:
  %t2311 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2312 = call i64 @rt_make_string(ptr @.str.lit.14, i64 2)
  %t2313 = call i64 @rt_car(i64 %a2)
  %t2314 = call i64 @rt_string_append(i64 %t2312, i64 %t2313)
  %t2315 = call i64 @rt_string_append(i64 %t2311, i64 %t2314)
  %t2316 = call i64 @rt_cdr(i64 %a2)
  %t2317 = call i64 @rt_make_error_object_kind(i64 %t2315, i64 %t2316, i64 %a0)
  %t2318 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2318)
  %t2319 = and i64 %t2318, -8
  %t2320 = inttoptr i64 %t2319 to ptr
  %t2321 = load i64, ptr %t2320
  %t2322 = inttoptr i64 %t2321 to ptr
  %t2323 = musttail call fastcc i64 %t2322(i64 %t2318, i64 1, i64 %t2317, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2323
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2328 = icmp sge i64 %argc, 1
  br i1 %t2328, label %argok605, label %arityerr604
arityerr604:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok605:
  %t2329 = call ptr @rt_alloc_words(i64 8)
  %t2330 = getelementptr i64, ptr %t2329, i64 0
  store i64 %a0, ptr %t2330
  %t2331 = getelementptr i64, ptr %t2329, i64 1
  store i64 %a1, ptr %t2331
  %t2332 = getelementptr i64, ptr %t2329, i64 2
  store i64 %a2, ptr %t2332
  %t2333 = getelementptr i64, ptr %t2329, i64 3
  store i64 %a3, ptr %t2333
  %t2334 = getelementptr i64, ptr %t2329, i64 4
  store i64 %a4, ptr %t2334
  %t2335 = getelementptr i64, ptr %t2329, i64 5
  store i64 %a5, ptr %t2335
  %t2336 = getelementptr i64, ptr %t2329, i64 6
  store i64 %a6, ptr %t2336
  %t2337 = getelementptr i64, ptr %t2329, i64 7
  store i64 %a7, ptr %t2337
  %t2338 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2329, ptr %overflow)
  %t2339 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2340 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2340)
  %t2341 = and i64 %t2340, -8
  %t2342 = inttoptr i64 %t2341 to ptr
  %t2343 = load i64, ptr %t2342
  %t2344 = inttoptr i64 %t2343 to ptr
  %t2345 = musttail call fastcc i64 %t2344(i64 %t2340, i64 3, i64 %t2339, i64 %a0, i64 %t2338, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2345
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2346 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2347 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2347)
  %t2348 = and i64 %t2347, -8
  %t2349 = inttoptr i64 %t2348 to ptr
  %t2350 = load i64, ptr %t2349
  %t2351 = inttoptr i64 %t2350 to ptr
  %t2352 = musttail call fastcc i64 %t2351(i64 %t2347, i64 3, i64 %t2346, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2352
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2357 = icmp sge i64 %argc, 1
  br i1 %t2357, label %argok607, label %arityerr606
arityerr606:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok607:
  %t2358 = call ptr @rt_alloc_words(i64 8)
  %t2359 = getelementptr i64, ptr %t2358, i64 0
  store i64 %a0, ptr %t2359
  %t2360 = getelementptr i64, ptr %t2358, i64 1
  store i64 %a1, ptr %t2360
  %t2361 = getelementptr i64, ptr %t2358, i64 2
  store i64 %a2, ptr %t2361
  %t2362 = getelementptr i64, ptr %t2358, i64 3
  store i64 %a3, ptr %t2362
  %t2363 = getelementptr i64, ptr %t2358, i64 4
  store i64 %a4, ptr %t2363
  %t2364 = getelementptr i64, ptr %t2358, i64 5
  store i64 %a5, ptr %t2364
  %t2365 = getelementptr i64, ptr %t2358, i64 6
  store i64 %a6, ptr %t2365
  %t2366 = getelementptr i64, ptr %t2358, i64 7
  store i64 %a7, ptr %t2366
  %t2367 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2358, ptr %overflow)
  %t2368 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2369 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2369)
  %t2370 = and i64 %t2369, -8
  %t2371 = inttoptr i64 %t2370 to ptr
  %t2372 = load i64, ptr %t2371
  %t2373 = inttoptr i64 %t2372 to ptr
  %t2374 = musttail call fastcc i64 %t2373(i64 %t2369, i64 3, i64 %t2368, i64 %a0, i64 %t2367, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2374
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2375 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2376 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2376)
  %t2377 = and i64 %t2376, -8
  %t2378 = inttoptr i64 %t2377 to ptr
  %t2379 = load i64, ptr %t2378
  %t2380 = inttoptr i64 %t2379 to ptr
  %t2381 = musttail call fastcc i64 %t2380(i64 %t2376, i64 3, i64 %t2375, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2381
}

define fastcc i64 @"scheme.base:code_629"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2387 = icmp eq i64 %argc, 0
  br i1 %t2387, label %argok609, label %arityerr608
arityerr608:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok609:
  %t2388 = call i64 @rt_trap_object()
  %t2389 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2389)
  %t2390 = and i64 %t2389, -8
  %t2391 = inttoptr i64 %t2390 to ptr
  %t2392 = load i64, ptr %t2391
  %t2393 = inttoptr i64 %t2392 to ptr
  %t2394 = musttail call fastcc i64 %t2393(i64 %t2389, i64 1, i64 %t2388, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2394
}

define fastcc i64 @"scheme.base:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2400 = icmp eq i64 %argc, 1
  br i1 %t2400, label %argok611, label %arityerr610
arityerr610:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok611:
  %t2401 = load i64, ptr @"scheme.base:*winds*"
  %t2402 = call i64 @rt_eq_p(i64 %t2401, i64 %a0)
  %t2403 = icmp ne i64 %t2402, 1
  br i1 %t2403, label %then612, label %else613
then612:
  ret i64 257
else613:
  %t2404 = load i64, ptr @"scheme.base:*winds*"
  %t2405 = call i64 @rt_null_p(i64 %t2404)
  %t2406 = icmp ne i64 %t2405, 1
  br i1 %t2406, label %then614, label %else615
then614:
  ret i64 257
else615:
  %t2407 = load i64, ptr @"scheme.base:*winds*"
  %t2408 = call i64 @rt_car(i64 %t2407)
  %t2409 = load i64, ptr @"scheme.base:*winds*"
  %t2410 = call i64 @rt_cdr(i64 %t2409)
  %t2411 = call i64 @rt_root(i64 %t2410)
  store i64 %t2411, ptr @"scheme.base:*winds*"
  %t2412 = call i64 @rt_cdr(i64 %t2408)
  call void @rt_check_callable(i64 %t2412)
  %t2413 = and i64 %t2412, -8
  %t2414 = inttoptr i64 %t2413 to ptr
  %t2415 = load i64, ptr %t2414
  %t2416 = inttoptr i64 %t2415 to ptr
  %t2417 = call fastcc i64%t2416(i64 %t2412, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2418 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2418)
  %t2419 = and i64 %t2418, -8
  %t2420 = inttoptr i64 %t2419 to ptr
  %t2421 = load i64, ptr %t2420
  %t2422 = inttoptr i64 %t2421 to ptr
  %t2423 = musttail call fastcc i64 %t2422(i64 %t2418, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2423
}

define fastcc i64 @"scheme.base:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2428 = icmp eq i64 %argc, 0
  br i1 %t2428, label %argok617, label %arityerr616
arityerr616:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok617:
  %t2429 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2429)
  %t2430 = and i64 %t2429, -8
  %t2431 = inttoptr i64 %t2430 to ptr
  %t2432 = load i64, ptr %t2431
  %t2433 = inttoptr i64 %t2432 to ptr
  %t2434 = musttail call fastcc i64 %t2433(i64 %t2429, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2434
}

define fastcc i64 @"scheme.base:code_642"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2439 = icmp sge i64 %argc, 0
  br i1 %t2439, label %argok619, label %arityerr618
arityerr618:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok619:
  %t2440 = call ptr @rt_alloc_words(i64 8)
  %t2441 = getelementptr i64, ptr %t2440, i64 0
  store i64 %a0, ptr %t2441
  %t2442 = getelementptr i64, ptr %t2440, i64 1
  store i64 %a1, ptr %t2442
  %t2443 = getelementptr i64, ptr %t2440, i64 2
  store i64 %a2, ptr %t2443
  %t2444 = getelementptr i64, ptr %t2440, i64 3
  store i64 %a3, ptr %t2444
  %t2445 = getelementptr i64, ptr %t2440, i64 4
  store i64 %a4, ptr %t2445
  %t2446 = getelementptr i64, ptr %t2440, i64 5
  store i64 %a5, ptr %t2446
  %t2447 = getelementptr i64, ptr %t2440, i64 6
  store i64 %a6, ptr %t2447
  %t2448 = getelementptr i64, ptr %t2440, i64 7
  store i64 %a7, ptr %t2448
  %t2449 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2440, ptr %overflow)
  %t2450 = load i64, ptr @"scheme.base:*winds*"
  %t2451 = call i64 @rt_cdr(i64 %t2450)
  %t2452 = call i64 @rt_root(i64 %t2451)
  store i64 %t2452, ptr @"scheme.base:*winds*"
  %t2453 = and i64 %self, -8
  %t2454 = inttoptr i64 %t2453 to ptr
  %t2455 = getelementptr i64, ptr %t2454, i64 1
  %t2456 = load i64, ptr %t2455
  call void @rt_check_callable(i64 %t2456)
  %t2457 = and i64 %t2456, -8
  %t2458 = inttoptr i64 %t2457 to ptr
  %t2459 = load i64, ptr %t2458
  %t2460 = inttoptr i64 %t2459 to ptr
  %t2461 = call fastcc i64%t2460(i64 %t2456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2462 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2462)
  %t2463 = and i64 %t2462, -8
  %t2464 = inttoptr i64 %t2463 to ptr
  %t2465 = load i64, ptr %t2464
  %t2466 = inttoptr i64 %t2465 to ptr
  %t2467 = call i64 @rt_list_length(i64 %t2449)
  %t2468 = add i64 0, %t2467
  %t2469 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2449, i64 8)
  %t2481 = getelementptr i64, ptr %t2469, i64 0
  %t2473 = load i64, ptr %t2481
  %t2482 = getelementptr i64, ptr %t2469, i64 1
  %t2474 = load i64, ptr %t2482
  %t2483 = getelementptr i64, ptr %t2469, i64 2
  %t2475 = load i64, ptr %t2483
  %t2484 = getelementptr i64, ptr %t2469, i64 3
  %t2476 = load i64, ptr %t2484
  %t2485 = getelementptr i64, ptr %t2469, i64 4
  %t2477 = load i64, ptr %t2485
  %t2486 = getelementptr i64, ptr %t2469, i64 5
  %t2478 = load i64, ptr %t2486
  %t2487 = getelementptr i64, ptr %t2469, i64 6
  %t2479 = load i64, ptr %t2487
  %t2488 = getelementptr i64, ptr %t2469, i64 7
  %t2480 = load i64, ptr %t2488
  %t2470 = icmp sgt i64 %t2468, 8
  %t2471 = getelementptr i64, ptr %t2469, i64 8
  %t2472 = select i1 %t2470, ptr %t2471, ptr null
  %t2489 = musttail call fastcc i64 %t2466(i64 %t2462, i64 %t2468, i64 %t2473, i64 %t2474, i64 %t2475, i64 %t2476, i64 %t2477, i64 %t2478, i64 %t2479, i64 %t2480, ptr %t2472)
  ret i64 %t2489
}

define fastcc i64 @"min-entry:$scheme.base$ccode_642"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2490 = load i64, ptr @"scheme.base:*winds*"
  %t2491 = call i64 @rt_cdr(i64 %t2490)
  %t2492 = call i64 @rt_root(i64 %t2491)
  store i64 %t2492, ptr @"scheme.base:*winds*"
  %t2493 = and i64 %self, -8
  %t2494 = inttoptr i64 %t2493 to ptr
  %t2495 = getelementptr i64, ptr %t2494, i64 1
  %t2496 = load i64, ptr %t2495
  call void @rt_check_callable(i64 %t2496)
  %t2497 = and i64 %t2496, -8
  %t2498 = inttoptr i64 %t2497 to ptr
  %t2499 = load i64, ptr %t2498
  %t2500 = inttoptr i64 %t2499 to ptr
  %t2501 = call fastcc i64%t2500(i64 %t2496, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2502 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2502)
  %t2503 = and i64 %t2502, -8
  %t2504 = inttoptr i64 %t2503 to ptr
  %t2505 = load i64, ptr %t2504
  %t2506 = inttoptr i64 %t2505 to ptr
  %t2507 = call i64 @rt_list_length(i64 2)
  %t2508 = add i64 0, %t2507
  %t2509 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2521 = getelementptr i64, ptr %t2509, i64 0
  %t2513 = load i64, ptr %t2521
  %t2522 = getelementptr i64, ptr %t2509, i64 1
  %t2514 = load i64, ptr %t2522
  %t2523 = getelementptr i64, ptr %t2509, i64 2
  %t2515 = load i64, ptr %t2523
  %t2524 = getelementptr i64, ptr %t2509, i64 3
  %t2516 = load i64, ptr %t2524
  %t2525 = getelementptr i64, ptr %t2509, i64 4
  %t2517 = load i64, ptr %t2525
  %t2526 = getelementptr i64, ptr %t2509, i64 5
  %t2518 = load i64, ptr %t2526
  %t2527 = getelementptr i64, ptr %t2509, i64 6
  %t2519 = load i64, ptr %t2527
  %t2528 = getelementptr i64, ptr %t2509, i64 7
  %t2520 = load i64, ptr %t2528
  %t2510 = icmp sgt i64 %t2508, 8
  %t2511 = getelementptr i64, ptr %t2509, i64 8
  %t2512 = select i1 %t2510, ptr %t2511, ptr null
  %t2529 = musttail call fastcc i64 %t2506(i64 %t2502, i64 %t2508, i64 %t2513, i64 %t2514, i64 %t2515, i64 %t2516, i64 %t2517, i64 %t2518, i64 %t2519, i64 %t2520, ptr %t2512)
  ret i64 %t2529
}

define fastcc i64 @"scheme.base:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2530 = icmp eq i64 %argc, 3
  br i1 %t2530, label %argok621, label %arityerr620
arityerr620:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok621:
  call void @rt_check_callable(i64 %a0)
  %t2531 = and i64 %a0, -8
  %t2532 = inttoptr i64 %t2531 to ptr
  %t2533 = load i64, ptr %t2532
  %t2534 = inttoptr i64 %t2533 to ptr
  %t2535 = call fastcc i64%t2534(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2536 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t2537 = load i64, ptr @"scheme.base:*winds*"
  %t2538 = call i64 @rt_cons(i64 %t2536, i64 %t2537)
  %t2539 = call i64 @rt_root(i64 %t2538)
  store i64 %t2539, ptr @"scheme.base:*winds*"
  %t2540 = call ptr @rt_alloc_words(i64 2)
  %t2541 = ptrtoint ptr %t2540 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_642" to i64), ptr %t2540
  %t2542 = getelementptr i64, ptr %t2540, i64 1
  store i64 %a2, ptr %t2542
  %t2543 = or i64 %t2541, 4
  %t2544 = load i64, ptr @"scheme.base:call-with-values"
  call void @rt_check_callable(i64 %t2544)
  %t2545 = and i64 %t2544, -8
  %t2546 = inttoptr i64 %t2545 to ptr
  %t2547 = load i64, ptr %t2546
  %t2548 = inttoptr i64 %t2547 to ptr
  %t2549 = musttail call fastcc i64 %t2548(i64 %t2544, i64 2, i64 %a1, i64 %t2543, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2549
}

define fastcc i64 @"scheme.base:code_651"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2554 = icmp sge i64 %argc, 0
  br i1 %t2554, label %argok623, label %arityerr622
arityerr622:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok623:
  %t2555 = call ptr @rt_alloc_words(i64 8)
  %t2556 = getelementptr i64, ptr %t2555, i64 0
  store i64 %a0, ptr %t2556
  %t2557 = getelementptr i64, ptr %t2555, i64 1
  store i64 %a1, ptr %t2557
  %t2558 = getelementptr i64, ptr %t2555, i64 2
  store i64 %a2, ptr %t2558
  %t2559 = getelementptr i64, ptr %t2555, i64 3
  store i64 %a3, ptr %t2559
  %t2560 = getelementptr i64, ptr %t2555, i64 4
  store i64 %a4, ptr %t2560
  %t2561 = getelementptr i64, ptr %t2555, i64 5
  store i64 %a5, ptr %t2561
  %t2562 = getelementptr i64, ptr %t2555, i64 6
  store i64 %a6, ptr %t2562
  %t2563 = getelementptr i64, ptr %t2555, i64 7
  store i64 %a7, ptr %t2563
  %t2564 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2555, ptr %overflow)
  %t2565 = and i64 %self, -8
  %t2566 = inttoptr i64 %t2565 to ptr
  %t2567 = getelementptr i64, ptr %t2566, i64 1
  %t2568 = load i64, ptr %t2567
  %t2569 = call i64 @rt_escape_live_p(i64 %t2568)
  %t2570 = icmp ne i64 %t2569, 1
  br i1 %t2570, label %then624, label %else625
then624:
  %t2571 = and i64 %self, -8
  %t2572 = inttoptr i64 %t2571 to ptr
  %t2573 = getelementptr i64, ptr %t2572, i64 2
  %t2574 = load i64, ptr %t2573
  %t2575 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2575)
  %t2576 = and i64 %t2575, -8
  %t2577 = inttoptr i64 %t2576 to ptr
  %t2578 = load i64, ptr %t2577
  %t2579 = inttoptr i64 %t2578 to ptr
  %t2580 = call fastcc i64%t2579(i64 %t2575, i64 1, i64 %t2574, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2581 = and i64 %self, -8
  %t2582 = inttoptr i64 %t2581 to ptr
  %t2583 = getelementptr i64, ptr %t2582, i64 1
  %t2584 = load i64, ptr %t2583
  %t2585 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2585)
  %t2586 = and i64 %t2585, -8
  %t2587 = inttoptr i64 %t2586 to ptr
  %t2588 = load i64, ptr %t2587
  %t2589 = inttoptr i64 %t2588 to ptr
  %t2590 = call i64 @rt_list_length(i64 %t2564)
  %t2591 = add i64 0, %t2590
  %t2592 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2564, i64 8)
  %t2604 = getelementptr i64, ptr %t2592, i64 0
  %t2596 = load i64, ptr %t2604
  %t2605 = getelementptr i64, ptr %t2592, i64 1
  %t2597 = load i64, ptr %t2605
  %t2606 = getelementptr i64, ptr %t2592, i64 2
  %t2598 = load i64, ptr %t2606
  %t2607 = getelementptr i64, ptr %t2592, i64 3
  %t2599 = load i64, ptr %t2607
  %t2608 = getelementptr i64, ptr %t2592, i64 4
  %t2600 = load i64, ptr %t2608
  %t2609 = getelementptr i64, ptr %t2592, i64 5
  %t2601 = load i64, ptr %t2609
  %t2610 = getelementptr i64, ptr %t2592, i64 6
  %t2602 = load i64, ptr %t2610
  %t2611 = getelementptr i64, ptr %t2592, i64 7
  %t2603 = load i64, ptr %t2611
  %t2593 = icmp sgt i64 %t2591, 8
  %t2594 = getelementptr i64, ptr %t2592, i64 8
  %t2595 = select i1 %t2593, ptr %t2594, ptr null
  %t2612 = call fastcc i64%t2589(i64 %t2585, i64 %t2591, i64 %t2596, i64 %t2597, i64 %t2598, i64 %t2599, i64 %t2600, i64 %t2601, i64 %t2602, i64 %t2603, ptr %t2595)
  %t2613 = call i64 @rt_escape_to(i64 %t2584, i64 %t2612)
  br label %merge626
else625:
  br label %merge626
merge626:
  %t2614 = phi i64 [ %t2613, %then624 ], [ 1, %else625 ]
  %t2615 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2616 = call i64 @rt_make_string(ptr @.str.lit.18, i64 39)
  %t2617 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2617)
  %t2618 = and i64 %t2617, -8
  %t2619 = inttoptr i64 %t2618 to ptr
  %t2620 = load i64, ptr %t2619
  %t2621 = inttoptr i64 %t2620 to ptr
  %t2622 = musttail call fastcc i64 %t2621(i64 %t2617, i64 2, i64 %t2615, i64 %t2616, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2622
}

define fastcc i64 @"min-entry:$scheme.base$ccode_651"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2623 = and i64 %self, -8
  %t2624 = inttoptr i64 %t2623 to ptr
  %t2625 = getelementptr i64, ptr %t2624, i64 1
  %t2626 = load i64, ptr %t2625
  %t2627 = call i64 @rt_escape_live_p(i64 %t2626)
  %t2628 = icmp ne i64 %t2627, 1
  br i1 %t2628, label %then627, label %else628
then627:
  %t2629 = and i64 %self, -8
  %t2630 = inttoptr i64 %t2629 to ptr
  %t2631 = getelementptr i64, ptr %t2630, i64 2
  %t2632 = load i64, ptr %t2631
  %t2633 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2633)
  %t2634 = and i64 %t2633, -8
  %t2635 = inttoptr i64 %t2634 to ptr
  %t2636 = load i64, ptr %t2635
  %t2637 = inttoptr i64 %t2636 to ptr
  %t2638 = call fastcc i64%t2637(i64 %t2633, i64 1, i64 %t2632, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2639 = and i64 %self, -8
  %t2640 = inttoptr i64 %t2639 to ptr
  %t2641 = getelementptr i64, ptr %t2640, i64 1
  %t2642 = load i64, ptr %t2641
  %t2643 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2643)
  %t2644 = and i64 %t2643, -8
  %t2645 = inttoptr i64 %t2644 to ptr
  %t2646 = load i64, ptr %t2645
  %t2647 = inttoptr i64 %t2646 to ptr
  %t2648 = call i64 @rt_list_length(i64 2)
  %t2649 = add i64 0, %t2648
  %t2650 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2662 = getelementptr i64, ptr %t2650, i64 0
  %t2654 = load i64, ptr %t2662
  %t2663 = getelementptr i64, ptr %t2650, i64 1
  %t2655 = load i64, ptr %t2663
  %t2664 = getelementptr i64, ptr %t2650, i64 2
  %t2656 = load i64, ptr %t2664
  %t2665 = getelementptr i64, ptr %t2650, i64 3
  %t2657 = load i64, ptr %t2665
  %t2666 = getelementptr i64, ptr %t2650, i64 4
  %t2658 = load i64, ptr %t2666
  %t2667 = getelementptr i64, ptr %t2650, i64 5
  %t2659 = load i64, ptr %t2667
  %t2668 = getelementptr i64, ptr %t2650, i64 6
  %t2660 = load i64, ptr %t2668
  %t2669 = getelementptr i64, ptr %t2650, i64 7
  %t2661 = load i64, ptr %t2669
  %t2651 = icmp sgt i64 %t2649, 8
  %t2652 = getelementptr i64, ptr %t2650, i64 8
  %t2653 = select i1 %t2651, ptr %t2652, ptr null
  %t2670 = call fastcc i64%t2647(i64 %t2643, i64 %t2649, i64 %t2654, i64 %t2655, i64 %t2656, i64 %t2657, i64 %t2658, i64 %t2659, i64 %t2660, i64 %t2661, ptr %t2653)
  %t2671 = call i64 @rt_escape_to(i64 %t2642, i64 %t2670)
  br label %merge629
else628:
  br label %merge629
merge629:
  %t2672 = phi i64 [ %t2671, %then627 ], [ 1, %else628 ]
  %t2673 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2674 = call i64 @rt_make_string(ptr @.str.lit.19, i64 39)
  %t2675 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2675)
  %t2676 = and i64 %t2675, -8
  %t2677 = inttoptr i64 %t2676 to ptr
  %t2678 = load i64, ptr %t2677
  %t2679 = inttoptr i64 %t2678 to ptr
  %t2680 = musttail call fastcc i64 %t2679(i64 %t2675, i64 2, i64 %t2673, i64 %t2674, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2680
}

define fastcc i64 @"scheme.base:code_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2681 = icmp eq i64 %argc, 0
  br i1 %t2681, label %argok631, label %arityerr630
arityerr630:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok631:
  %t2682 = call i64 @rt_escape_frame()
  %t2683 = and i64 %self, -8
  %t2684 = inttoptr i64 %t2683 to ptr
  %t2685 = getelementptr i64, ptr %t2684, i64 2
  %t2686 = load i64, ptr %t2685
  %t2687 = call ptr @rt_alloc_words(i64 3)
  %t2688 = ptrtoint ptr %t2687 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_651" to i64), ptr %t2687
  %t2689 = getelementptr i64, ptr %t2687, i64 1
  store i64 %t2682, ptr %t2689
  %t2690 = getelementptr i64, ptr %t2687, i64 2
  store i64 %t2686, ptr %t2690
  %t2691 = or i64 %t2688, 4
  %t2692 = and i64 %self, -8
  %t2693 = inttoptr i64 %t2692 to ptr
  %t2694 = getelementptr i64, ptr %t2693, i64 1
  %t2695 = load i64, ptr %t2694
  call void @rt_check_callable(i64 %t2695)
  %t2696 = and i64 %t2695, -8
  %t2697 = inttoptr i64 %t2696 to ptr
  %t2698 = load i64, ptr %t2697
  %t2699 = inttoptr i64 %t2698 to ptr
  %t2700 = musttail call fastcc i64 %t2699(i64 %t2695, i64 1, i64 %t2691, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2700
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2701 = icmp eq i64 %argc, 1
  br i1 %t2701, label %argok633, label %arityerr632
arityerr632:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok633:
  %t2702 = load i64, ptr @"scheme.base:*winds*"
  %t2703 = call ptr @rt_alloc_words(i64 3)
  %t2704 = ptrtoint ptr %t2703 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_649" to i64), ptr %t2703
  %t2705 = getelementptr i64, ptr %t2703, i64 1
  store i64 %a0, ptr %t2705
  %t2706 = getelementptr i64, ptr %t2703, i64 2
  store i64 %t2702, ptr %t2706
  %t2707 = or i64 %t2704, 4
  %t2708 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2707)
  %t2709 = call i64 @rt_cdr(i64 %t2708)
  ret i64 %t2709
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2714 = icmp eq i64 %argc, 1
  br i1 %t2714, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok635:
  %t2715 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2715)
  %t2716 = and i64 %t2715, -8
  %t2717 = inttoptr i64 %t2716 to ptr
  %t2718 = load i64, ptr %t2717
  %t2719 = inttoptr i64 %t2718 to ptr
  %t2720 = musttail call fastcc i64 %t2719(i64 %t2715, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2720
}

define fastcc i64 @"scheme.base:code_659"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2725 = icmp eq i64 %argc, 0
  br i1 %t2725, label %argok637, label %arityerr636
arityerr636:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok637:
  %t2726 = and i64 %self, -8
  %t2727 = inttoptr i64 %t2726 to ptr
  %t2728 = getelementptr i64, ptr %t2727, i64 1
  %t2729 = load i64, ptr %t2728
  %t2730 = and i64 %self, -8
  %t2731 = inttoptr i64 %t2730 to ptr
  %t2732 = getelementptr i64, ptr %t2731, i64 2
  %t2733 = load i64, ptr %t2732
  %t2734 = call i64 @rt_cons(i64 %t2729, i64 %t2733)
  %t2735 = call i64 @rt_root(i64 %t2734)
  store i64 %t2735, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_661"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2736 = icmp eq i64 %argc, 0
  br i1 %t2736, label %argok639, label %arityerr638
arityerr638:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok639:
  %t2737 = and i64 %self, -8
  %t2738 = inttoptr i64 %t2737 to ptr
  %t2739 = getelementptr i64, ptr %t2738, i64 1
  %t2740 = load i64, ptr %t2739
  %t2741 = call i64 @rt_root(i64 %t2740)
  store i64 %t2741, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2742 = icmp eq i64 %argc, 2
  br i1 %t2742, label %argok641, label %arityerr640
arityerr640:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok641:
  %t2743 = load i64, ptr @"scheme.base:*handlers*"
  %t2744 = call ptr @rt_alloc_words(i64 3)
  %t2745 = ptrtoint ptr %t2744 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_659" to i64), ptr %t2744
  %t2746 = getelementptr i64, ptr %t2744, i64 1
  store i64 %a0, ptr %t2746
  %t2747 = getelementptr i64, ptr %t2744, i64 2
  store i64 %t2743, ptr %t2747
  %t2748 = or i64 %t2745, 4
  %t2749 = call ptr @rt_alloc_words(i64 2)
  %t2750 = ptrtoint ptr %t2749 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_661" to i64), ptr %t2749
  %t2751 = getelementptr i64, ptr %t2749, i64 1
  store i64 %t2743, ptr %t2751
  %t2752 = or i64 %t2750, 4
  %t2753 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2753)
  %t2754 = and i64 %t2753, -8
  %t2755 = inttoptr i64 %t2754 to ptr
  %t2756 = load i64, ptr %t2755
  %t2757 = inttoptr i64 %t2756 to ptr
  %t2758 = musttail call fastcc i64 %t2757(i64 %t2753, i64 3, i64 %t2748, i64 %a1, i64 %t2752, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2758
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2763 = icmp eq i64 %argc, 1
  br i1 %t2763, label %argok643, label %arityerr642
arityerr642:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok643:
  %t2764 = load i64, ptr @"scheme.base:*handlers*"
  %t2765 = call i64 @rt_null_p(i64 %t2764)
  %t2766 = icmp ne i64 %t2765, 1
  br i1 %t2766, label %then644, label %else645
then644:
  %t2767 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2767
else645:
  %t2768 = load i64, ptr @"scheme.base:*handlers*"
  %t2769 = call i64 @rt_car(i64 %t2768)
  %t2770 = load i64, ptr @"scheme.base:*handlers*"
  %t2771 = load i64, ptr @"scheme.base:*handlers*"
  %t2772 = call i64 @rt_cdr(i64 %t2771)
  %t2773 = call i64 @rt_root(i64 %t2772)
  store i64 %t2773, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2769)
  %t2774 = and i64 %t2769, -8
  %t2775 = inttoptr i64 %t2774 to ptr
  %t2776 = load i64, ptr %t2775
  %t2777 = inttoptr i64 %t2776 to ptr
  %t2778 = call fastcc i64%t2777(i64 %t2769, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2779 = call i64 @rt_root(i64 %t2770)
  store i64 %t2779, ptr @"scheme.base:*handlers*"
  %t2780 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2780
}

define fastcc i64 @"scheme.base:code_671"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2785 = icmp eq i64 %argc, 0
  br i1 %t2785, label %argok647, label %arityerr646
arityerr646:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok647:
  %t2786 = and i64 %self, -8
  %t2787 = inttoptr i64 %t2786 to ptr
  %t2788 = getelementptr i64, ptr %t2787, i64 1
  %t2789 = load i64, ptr %t2788
  %t2790 = call i64 @rt_cdr(i64 %t2789)
  %t2791 = call i64 @rt_root(i64 %t2790)
  store i64 %t2791, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2792 = icmp eq i64 %argc, 0
  br i1 %t2792, label %argok649, label %arityerr648
arityerr648:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok649:
  %t2793 = and i64 %self, -8
  %t2794 = inttoptr i64 %t2793 to ptr
  %t2795 = getelementptr i64, ptr %t2794, i64 2
  %t2796 = load i64, ptr %t2795
  %t2797 = and i64 %self, -8
  %t2798 = inttoptr i64 %t2797 to ptr
  %t2799 = getelementptr i64, ptr %t2798, i64 1
  %t2800 = load i64, ptr %t2799
  call void @rt_check_callable(i64 %t2800)
  %t2801 = and i64 %t2800, -8
  %t2802 = inttoptr i64 %t2801 to ptr
  %t2803 = load i64, ptr %t2802
  %t2804 = inttoptr i64 %t2803 to ptr
  %t2805 = musttail call fastcc i64 %t2804(i64 %t2800, i64 1, i64 %t2796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2805
}

define fastcc i64 @"scheme.base:code_675"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2806 = icmp eq i64 %argc, 0
  br i1 %t2806, label %argok651, label %arityerr650
arityerr650:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok651:
  %t2807 = and i64 %self, -8
  %t2808 = inttoptr i64 %t2807 to ptr
  %t2809 = getelementptr i64, ptr %t2808, i64 1
  %t2810 = load i64, ptr %t2809
  %t2811 = call i64 @rt_root(i64 %t2810)
  store i64 %t2811, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2812 = icmp eq i64 %argc, 1
  br i1 %t2812, label %argok653, label %arityerr652
arityerr652:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok653:
  %t2813 = load i64, ptr @"scheme.base:*handlers*"
  %t2814 = call i64 @rt_null_p(i64 %t2813)
  %t2815 = icmp ne i64 %t2814, 1
  br i1 %t2815, label %then654, label %else655
then654:
  %t2816 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2816
else655:
  %t2817 = load i64, ptr @"scheme.base:*handlers*"
  %t2818 = call i64 @rt_car(i64 %t2817)
  %t2819 = load i64, ptr @"scheme.base:*handlers*"
  %t2820 = call ptr @rt_alloc_words(i64 2)
  %t2821 = ptrtoint ptr %t2820 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_671" to i64), ptr %t2820
  %t2822 = getelementptr i64, ptr %t2820, i64 1
  store i64 %t2819, ptr %t2822
  %t2823 = or i64 %t2821, 4
  %t2824 = call ptr @rt_alloc_words(i64 3)
  %t2825 = ptrtoint ptr %t2824 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2824
  %t2826 = getelementptr i64, ptr %t2824, i64 1
  store i64 %t2818, ptr %t2826
  %t2827 = getelementptr i64, ptr %t2824, i64 2
  store i64 %a0, ptr %t2827
  %t2828 = or i64 %t2825, 4
  %t2829 = call ptr @rt_alloc_words(i64 2)
  %t2830 = ptrtoint ptr %t2829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_675" to i64), ptr %t2829
  %t2831 = getelementptr i64, ptr %t2829, i64 1
  store i64 %t2819, ptr %t2831
  %t2832 = or i64 %t2830, 4
  %t2833 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2833)
  %t2834 = and i64 %t2833, -8
  %t2835 = inttoptr i64 %t2834 to ptr
  %t2836 = load i64, ptr %t2835
  %t2837 = inttoptr i64 %t2836 to ptr
  %t2838 = musttail call fastcc i64 %t2837(i64 %t2833, i64 3, i64 %t2823, i64 %t2828, i64 %t2832, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2838
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2843 = icmp eq i64 %argc, 0
  br i1 %t2843, label %argok657, label %arityerr656
arityerr656:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok657:
  %t2844 = call i64 @rt_cons(i64 17, i64 17)
  %t2845 = call i64 @rt_intern(ptr @.str.sym.20)
  %t2846 = call i64 @rt_set_car(i64 %t2844, i64 %t2845)
  %t2847 = call i64 @rt_cons(i64 17, i64 17)
  %t2848 = call i64 @rt_intern(ptr @.str.sym.21)
  %t2849 = call i64 @rt_set_car(i64 %t2847, i64 %t2848)
  %t2850 = call i64 @rt_cons(i64 17, i64 17)
  %t2851 = call i64 @rt_intern(ptr @.str.sym.22)
  %t2852 = call i64 @rt_set_car(i64 %t2850, i64 %t2851)
  %t2853 = call i64 @rt_cons(i64 17, i64 17)
  %t2854 = call i64 @rt_intern(ptr @.str.sym.23)
  %t2855 = call i64 @rt_set_car(i64 %t2853, i64 %t2854)
  %t2856 = call i64 @rt_cons(i64 17, i64 17)
  %t2857 = call i64 @rt_intern(ptr @.str.sym.24)
  %t2858 = call i64 @rt_set_car(i64 %t2856, i64 %t2857)
  %t2859 = call i64 @rt_cons(i64 17, i64 17)
  %t2860 = call i64 @rt_intern(ptr @.str.sym.25)
  %t2861 = call i64 @rt_set_car(i64 %t2859, i64 %t2860)
  %t2862 = call i64 @rt_cons(i64 17, i64 17)
  %t2863 = call i64 @rt_intern(ptr @.str.sym.26)
  %t2864 = call i64 @rt_set_car(i64 %t2862, i64 %t2863)
  %t2865 = call i64 @rt_cons(i64 17, i64 17)
  %t2866 = call i64 @rt_intern(ptr @.str.sym.27)
  %t2867 = call i64 @rt_set_car(i64 %t2865, i64 %t2866)
  %t2868 = call i64 @rt_cons(i64 17, i64 17)
  %t2869 = call i64 @rt_intern(ptr @.str.sym.28)
  %t2870 = call i64 @rt_set_car(i64 %t2868, i64 %t2869)
  %t2871 = call i64 @rt_cons(i64 17, i64 17)
  %t2872 = call i64 @rt_intern(ptr @.str.sym.29)
  %t2873 = call i64 @rt_set_car(i64 %t2871, i64 %t2872)
  %t2874 = call i64 @rt_cons(i64 17, i64 17)
  %t2875 = call i64 @rt_intern(ptr @.str.sym.30)
  %t2876 = call i64 @rt_set_car(i64 %t2874, i64 %t2875)
  %t2877 = call i64 @rt_cons(i64 17, i64 17)
  %t2878 = call i64 @rt_intern(ptr @.str.sym.31)
  %t2879 = call i64 @rt_set_car(i64 %t2877, i64 %t2878)
  %t2880 = call i64 @rt_set_cdr(i64 %t2877, i64 2)
  %t2881 = call i64 @rt_set_cdr(i64 %t2874, i64 %t2877)
  %t2882 = call i64 @rt_set_cdr(i64 %t2871, i64 %t2874)
  %t2883 = call i64 @rt_set_cdr(i64 %t2868, i64 %t2871)
  %t2884 = call i64 @rt_set_cdr(i64 %t2865, i64 %t2868)
  %t2885 = call i64 @rt_set_cdr(i64 %t2862, i64 %t2865)
  %t2886 = call i64 @rt_set_cdr(i64 %t2859, i64 %t2862)
  %t2887 = call i64 @rt_set_cdr(i64 %t2856, i64 %t2859)
  %t2888 = call i64 @rt_set_cdr(i64 %t2853, i64 %t2856)
  %t2889 = call i64 @rt_set_cdr(i64 %t2850, i64 %t2853)
  %t2890 = call i64 @rt_set_cdr(i64 %t2847, i64 %t2850)
  %t2891 = call i64 @rt_set_cdr(i64 %t2844, i64 %t2847)
  %t2892 = load i64, ptr @"scheme.base:list-copy"
  call void @rt_check_callable(i64 %t2892)
  %t2893 = and i64 %t2892, -8
  %t2894 = inttoptr i64 %t2893 to ptr
  %t2895 = load i64, ptr %t2894
  %t2896 = inttoptr i64 %t2895 to ptr
  %t2897 = musttail call fastcc i64 %t2896(i64 %t2892, i64 1, i64 %t2844, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2897
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2902 = icmp eq i64 %argc, 1
  br i1 %t2902, label %argok659, label %arityerr658
arityerr658:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok659:
  %t2903 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2903
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2908 = icmp eq i64 %argc, 1
  br i1 %t2908, label %argok661, label %arityerr660
arityerr660:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok661:
  %t2909 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2909
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2914 = icmp eq i64 %argc, 1
  br i1 %t2914, label %argok663, label %arityerr662
arityerr662:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok663:
  %t2915 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2915
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2920 = icmp eq i64 %argc, 1
  br i1 %t2920, label %argok665, label %arityerr664
arityerr664:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok665:
  %t2921 = call i64 @rt_error_object_p(i64 %a0)
  %t2922 = icmp ne i64 %t2921, 1
  br i1 %t2922, label %then666, label %else667
then666:
  %t2923 = call i64 @rt_error_object_kind(i64 %a0)
  %t2924 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2925 = call i64 @rt_eq_p(i64 %t2923, i64 %t2924)
  ret i64 %t2925
else667:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2930 = icmp eq i64 %argc, 1
  br i1 %t2930, label %argok669, label %arityerr668
arityerr668:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok669:
  %t2931 = call i64 @rt_error_object_p(i64 %a0)
  %t2932 = icmp ne i64 %t2931, 1
  br i1 %t2932, label %then670, label %else671
then670:
  %t2933 = call i64 @rt_error_object_kind(i64 %a0)
  %t2934 = call i64 @rt_intern(ptr @.str.sym.32)
  %t2935 = call i64 @rt_eq_p(i64 %t2933, i64 %t2934)
  ret i64 %t2935
else671:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_700"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2940 = icmp eq i64 %argc, 1
  br i1 %t2940, label %argok673, label %arityerr672
arityerr672:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok673:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2941 = icmp eq i64 %argc, 1
  br i1 %t2941, label %argok675, label %arityerr674
arityerr674:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok675:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_704"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2942 = icmp sge i64 %argc, 0
  br i1 %t2942, label %argok677, label %arityerr676
arityerr676:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok677:
  %t2943 = call ptr @rt_alloc_words(i64 8)
  %t2944 = getelementptr i64, ptr %t2943, i64 0
  store i64 %a0, ptr %t2944
  %t2945 = getelementptr i64, ptr %t2943, i64 1
  store i64 %a1, ptr %t2945
  %t2946 = getelementptr i64, ptr %t2943, i64 2
  store i64 %a2, ptr %t2946
  %t2947 = getelementptr i64, ptr %t2943, i64 3
  store i64 %a3, ptr %t2947
  %t2948 = getelementptr i64, ptr %t2943, i64 4
  store i64 %a4, ptr %t2948
  %t2949 = getelementptr i64, ptr %t2943, i64 5
  store i64 %a5, ptr %t2949
  %t2950 = getelementptr i64, ptr %t2943, i64 6
  store i64 %a6, ptr %t2950
  %t2951 = getelementptr i64, ptr %t2943, i64 7
  store i64 %a7, ptr %t2951
  %t2952 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2943, ptr %overflow)
  %t2953 = call i64 @rt_null_p(i64 %t2952)
  %t2954 = icmp ne i64 %t2953, 1
  br i1 %t2954, label %then678, label %else679
then678:
  %t2955 = and i64 %self, -8
  %t2956 = inttoptr i64 %t2955 to ptr
  %t2957 = getelementptr i64, ptr %t2956, i64 1
  %t2958 = load i64, ptr %t2957
  %t2959 = call i64 @rt_vector_ref(i64 %t2958, i64 0)
  ret i64 %t2959
else679:
  %t2960 = call i64 @rt_cdr(i64 %t2952)
  %t2961 = call i64 @rt_null_p(i64 %t2960)
  %t2962 = icmp ne i64 %t2961, 1
  br i1 %t2962, label %then680, label %else681
then680:
  %t2963 = and i64 %self, -8
  %t2964 = inttoptr i64 %t2963 to ptr
  %t2965 = getelementptr i64, ptr %t2964, i64 1
  %t2966 = load i64, ptr %t2965
  %t2967 = call i64 @rt_car(i64 %t2952)
  %t2968 = and i64 %self, -8
  %t2969 = inttoptr i64 %t2968 to ptr
  %t2970 = getelementptr i64, ptr %t2969, i64 2
  %t2971 = load i64, ptr %t2970
  call void @rt_check_callable(i64 %t2971)
  %t2972 = and i64 %t2971, -8
  %t2973 = inttoptr i64 %t2972 to ptr
  %t2974 = load i64, ptr %t2973
  %t2975 = inttoptr i64 %t2974 to ptr
  %t2976 = call fastcc i64%t2975(i64 %t2971, i64 1, i64 %t2967, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2977 = call i64 @rt_vector_set(i64 %t2966, i64 0, i64 %t2976)
  ret i64 %t2977
else681:
  %t2978 = and i64 %self, -8
  %t2979 = inttoptr i64 %t2978 to ptr
  %t2980 = getelementptr i64, ptr %t2979, i64 1
  %t2981 = load i64, ptr %t2980
  %t2982 = call i64 @rt_car(i64 %t2952)
  %t2983 = call i64 @rt_vector_set(i64 %t2981, i64 0, i64 %t2982)
  ret i64 %t2983
}

define fastcc i64 @"min-entry:$scheme.base$ccode_704"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2984 = call i64 @rt_null_p(i64 2)
  %t2985 = icmp ne i64 %t2984, 1
  br i1 %t2985, label %then682, label %else683
then682:
  %t2986 = and i64 %self, -8
  %t2987 = inttoptr i64 %t2986 to ptr
  %t2988 = getelementptr i64, ptr %t2987, i64 1
  %t2989 = load i64, ptr %t2988
  %t2990 = call i64 @rt_vector_ref(i64 %t2989, i64 0)
  ret i64 %t2990
else683:
  %t2991 = call i64 @rt_cdr(i64 2)
  %t2992 = call i64 @rt_null_p(i64 %t2991)
  %t2993 = icmp ne i64 %t2992, 1
  br i1 %t2993, label %then684, label %else685
then684:
  %t2994 = and i64 %self, -8
  %t2995 = inttoptr i64 %t2994 to ptr
  %t2996 = getelementptr i64, ptr %t2995, i64 1
  %t2997 = load i64, ptr %t2996
  %t2998 = call i64 @rt_car(i64 2)
  %t2999 = and i64 %self, -8
  %t3000 = inttoptr i64 %t2999 to ptr
  %t3001 = getelementptr i64, ptr %t3000, i64 2
  %t3002 = load i64, ptr %t3001
  call void @rt_check_callable(i64 %t3002)
  %t3003 = and i64 %t3002, -8
  %t3004 = inttoptr i64 %t3003 to ptr
  %t3005 = load i64, ptr %t3004
  %t3006 = inttoptr i64 %t3005 to ptr
  %t3007 = call fastcc i64%t3006(i64 %t3002, i64 1, i64 %t2998, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3008 = call i64 @rt_vector_set(i64 %t2997, i64 0, i64 %t3007)
  ret i64 %t3008
else685:
  %t3009 = and i64 %self, -8
  %t3010 = inttoptr i64 %t3009 to ptr
  %t3011 = getelementptr i64, ptr %t3010, i64 1
  %t3012 = load i64, ptr %t3011
  %t3013 = call i64 @rt_car(i64 2)
  %t3014 = call i64 @rt_vector_set(i64 %t3012, i64 0, i64 %t3013)
  ret i64 %t3014
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3015 = icmp sge i64 %argc, 1
  br i1 %t3015, label %argok687, label %arityerr686
arityerr686:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok687:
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
  %t3025 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3016, ptr %overflow)
  %t3026 = call i64 @rt_null_p(i64 %t3025)
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then688, label %else689
then688:
  %t3028 = call ptr @rt_alloc_words(i64 1)
  %t3029 = ptrtoint ptr %t3028 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_700" to i64), ptr %t3028
  %t3030 = or i64 %t3029, 4
  br label %merge690
else689:
  %t3031 = call i64 @rt_car(i64 %t3025)
  br label %merge690
merge690:
  %t3032 = phi i64 [ %t3030, %then688 ], [ %t3031, %else689 ]
  %t3033 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3034 = call i64 @rt_null_p(i64 %t3025)
  %t3035 = icmp ne i64 %t3034, 1
  br i1 %t3035, label %then691, label %else692
then691:
  %t3036 = call ptr @rt_alloc_words(i64 1)
  %t3037 = ptrtoint ptr %t3036 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t3036
  %t3038 = or i64 %t3037, 4
  br label %merge693
else692:
  %t3039 = call i64 @rt_car(i64 %t3025)
  br label %merge693
merge693:
  %t3040 = phi i64 [ %t3038, %then691 ], [ %t3039, %else692 ]
  call void @rt_check_callable(i64 %t3040)
  %t3041 = and i64 %t3040, -8
  %t3042 = inttoptr i64 %t3041 to ptr
  %t3043 = load i64, ptr %t3042
  %t3044 = inttoptr i64 %t3043 to ptr
  %t3045 = call fastcc i64%t3044(i64 %t3040, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3046 = call i64 @rt_vector_set(i64 %t3033, i64 0, i64 %t3045)
  %t3047 = call ptr @rt_alloc_words(i64 3)
  %t3048 = ptrtoint ptr %t3047 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_704" to i64), ptr %t3047
  %t3049 = getelementptr i64, ptr %t3047, i64 1
  store i64 %t3033, ptr %t3049
  %t3050 = getelementptr i64, ptr %t3047, i64 2
  store i64 %t3032, ptr %t3050
  %t3051 = or i64 %t3048, 4
  ret i64 %t3051
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3052 = call i64 @rt_null_p(i64 2)
  %t3053 = icmp ne i64 %t3052, 1
  br i1 %t3053, label %then694, label %else695
then694:
  %t3054 = call ptr @rt_alloc_words(i64 1)
  %t3055 = ptrtoint ptr %t3054 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_700" to i64), ptr %t3054
  %t3056 = or i64 %t3055, 4
  br label %merge696
else695:
  %t3057 = call i64 @rt_car(i64 2)
  br label %merge696
merge696:
  %t3058 = phi i64 [ %t3056, %then694 ], [ %t3057, %else695 ]
  %t3059 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3060 = call i64 @rt_null_p(i64 2)
  %t3061 = icmp ne i64 %t3060, 1
  br i1 %t3061, label %then697, label %else698
then697:
  %t3062 = call ptr @rt_alloc_words(i64 1)
  %t3063 = ptrtoint ptr %t3062 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t3062
  %t3064 = or i64 %t3063, 4
  br label %merge699
else698:
  %t3065 = call i64 @rt_car(i64 2)
  br label %merge699
merge699:
  %t3066 = phi i64 [ %t3064, %then697 ], [ %t3065, %else698 ]
  call void @rt_check_callable(i64 %t3066)
  %t3067 = and i64 %t3066, -8
  %t3068 = inttoptr i64 %t3067 to ptr
  %t3069 = load i64, ptr %t3068
  %t3070 = inttoptr i64 %t3069 to ptr
  %t3071 = call fastcc i64%t3070(i64 %t3066, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3072 = call i64 @rt_vector_set(i64 %t3059, i64 0, i64 %t3071)
  %t3073 = call ptr @rt_alloc_words(i64 3)
  %t3074 = ptrtoint ptr %t3073 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_704" to i64), ptr %t3073
  %t3075 = getelementptr i64, ptr %t3073, i64 1
  store i64 %t3059, ptr %t3075
  %t3076 = getelementptr i64, ptr %t3073, i64 2
  store i64 %t3058, ptr %t3076
  %t3077 = or i64 %t3074, 4
  ret i64 %t3077
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3082 = icmp eq i64 %argc, 1
  br i1 %t3082, label %argok701, label %arityerr700
arityerr700:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok701:
  call void @rt_check_callable(i64 %a0)
  %t3083 = and i64 %a0, -8
  %t3084 = inttoptr i64 %t3083 to ptr
  %t3085 = load i64, ptr %t3084
  %t3086 = inttoptr i64 %t3085 to ptr
  %t3087 = musttail call fastcc i64 %t3086(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3087
}

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3088 = icmp eq i64 %argc, 2
  br i1 %t3088, label %argok703, label %arityerr702
arityerr702:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok703:
  call void @rt_check_callable(i64 %a0)
  %t3089 = and i64 %a0, -8
  %t3090 = inttoptr i64 %t3089 to ptr
  %t3091 = load i64, ptr %t3090
  %t3092 = inttoptr i64 %t3091 to ptr
  %t3093 = musttail call fastcc i64 %t3092(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3093
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3094 = icmp eq i64 %argc, 0
  br i1 %t3094, label %argok705, label %arityerr704
arityerr704:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok705:
  %t3095 = call ptr @rt_alloc_words(i64 1)
  %t3096 = ptrtoint ptr %t3095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3095
  %t3097 = or i64 %t3096, 4
  %t3098 = and i64 %self, -8
  %t3099 = inttoptr i64 %t3098 to ptr
  %t3100 = getelementptr i64, ptr %t3099, i64 1
  %t3101 = load i64, ptr %t3100
  %t3102 = and i64 %self, -8
  %t3103 = inttoptr i64 %t3102 to ptr
  %t3104 = getelementptr i64, ptr %t3103, i64 2
  %t3105 = load i64, ptr %t3104
  %t3106 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3106)
  %t3107 = and i64 %t3106, -8
  %t3108 = inttoptr i64 %t3107 to ptr
  %t3109 = load i64, ptr %t3108
  %t3110 = inttoptr i64 %t3109 to ptr
  %t3111 = musttail call fastcc i64 %t3110(i64 %t3106, i64 3, i64 %t3097, i64 %t3101, i64 %t3105, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3111
}

define fastcc i64 @"scheme.base:code_724"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3112 = icmp eq i64 %argc, 2
  br i1 %t3112, label %argok707, label %arityerr706
arityerr706:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok707:
  call void @rt_check_callable(i64 %a0)
  %t3113 = and i64 %a0, -8
  %t3114 = inttoptr i64 %t3113 to ptr
  %t3115 = load i64, ptr %t3114
  %t3116 = inttoptr i64 %t3115 to ptr
  %t3117 = musttail call fastcc i64 %t3116(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3117
}

define fastcc i64 @"scheme.base:code_722"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3118 = icmp eq i64 %argc, 0
  br i1 %t3118, label %argok709, label %arityerr708
arityerr708:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok709:
  %t3119 = call ptr @rt_alloc_words(i64 1)
  %t3120 = ptrtoint ptr %t3119 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_724" to i64), ptr %t3119
  %t3121 = or i64 %t3120, 4
  %t3122 = and i64 %self, -8
  %t3123 = inttoptr i64 %t3122 to ptr
  %t3124 = getelementptr i64, ptr %t3123, i64 1
  %t3125 = load i64, ptr %t3124
  %t3126 = and i64 %self, -8
  %t3127 = inttoptr i64 %t3126 to ptr
  %t3128 = getelementptr i64, ptr %t3127, i64 2
  %t3129 = load i64, ptr %t3128
  %t3130 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3130)
  %t3131 = and i64 %t3130, -8
  %t3132 = inttoptr i64 %t3131 to ptr
  %t3133 = load i64, ptr %t3132
  %t3134 = inttoptr i64 %t3133 to ptr
  %t3135 = musttail call fastcc i64 %t3134(i64 %t3130, i64 3, i64 %t3121, i64 %t3125, i64 %t3129, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3135
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3136 = icmp eq i64 %argc, 3
  br i1 %t3136, label %argok711, label %arityerr710
arityerr710:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok711:
  %t3137 = call ptr @rt_alloc_words(i64 1)
  %t3138 = ptrtoint ptr %t3137 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3137
  %t3139 = or i64 %t3138, 4
  %t3140 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3140)
  %t3141 = and i64 %t3140, -8
  %t3142 = inttoptr i64 %t3141 to ptr
  %t3143 = load i64, ptr %t3142
  %t3144 = inttoptr i64 %t3143 to ptr
  %t3145 = call fastcc i64%t3144(i64 %t3140, i64 2, i64 %t3139, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3146 = call ptr @rt_alloc_words(i64 3)
  %t3147 = ptrtoint ptr %t3146 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3146
  %t3148 = getelementptr i64, ptr %t3146, i64 1
  store i64 %a0, ptr %t3148
  %t3149 = getelementptr i64, ptr %t3146, i64 2
  store i64 %a1, ptr %t3149
  %t3150 = or i64 %t3147, 4
  %t3151 = call ptr @rt_alloc_words(i64 3)
  %t3152 = ptrtoint ptr %t3151 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_722" to i64), ptr %t3151
  %t3153 = getelementptr i64, ptr %t3151, i64 1
  store i64 %a0, ptr %t3153
  %t3154 = getelementptr i64, ptr %t3151, i64 2
  store i64 %t3145, ptr %t3154
  %t3155 = or i64 %t3152, 4
  %t3156 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t3156)
  %t3157 = and i64 %t3156, -8
  %t3158 = inttoptr i64 %t3157 to ptr
  %t3159 = load i64, ptr %t3158
  %t3160 = inttoptr i64 %t3159 to ptr
  %t3161 = musttail call fastcc i64 %t3160(i64 %t3156, i64 3, i64 %t3150, i64 %a2, i64 %t3155, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3161
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3166 = icmp eq i64 %argc, 2
  br i1 %t3166, label %argok713, label %arityerr712
arityerr712:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok713:
  %t3167 = call i64 @rt_null_p(i64 %a0)
  %t3168 = icmp ne i64 %t3167, 1
  br i1 %t3168, label %then714, label %else715
then714:
  %t3169 = and i64 %self, -8
  %t3170 = inttoptr i64 %t3169 to ptr
  %t3171 = getelementptr i64, ptr %t3170, i64 1
  %t3172 = load i64, ptr %t3171
  ret i64 %t3172
else715:
  %t3173 = and i64 %self, -8
  %t3174 = inttoptr i64 %t3173 to ptr
  %t3175 = getelementptr i64, ptr %t3174, i64 1
  %t3176 = load i64, ptr %t3175
  %t3177 = call i64 @rt_car(i64 %a0)
  %t3178 = call i64 @rt_vector_set(i64 %t3176, i64 %a1, i64 %t3177)
  %t3179 = call i64 @rt_cdr(i64 %a0)
  %t3180 = or i64 %a1, 8
  %t3181 = and i64 %t3180, 7
  %t3182 = icmp eq i64 %t3181, 0
  br i1 %t3182, label %fixfast716, label %fixslow717
fixfast716:
  %t3183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3184 = extractvalue {i64, i1} %t3183, 0
  %t3185 = extractvalue {i64, i1} %t3183, 1
  br i1 %t3185, label %fixslow717, label %fixmerge718
fixslow717:
  %t3186 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge718
fixmerge718:
  %t3187 = phi i64 [ %t3184, %fixfast716 ], [ %t3186, %fixslow717 ]
  %t3188 = musttail call fastcc i64 @"scheme.base:code_732"(i64 %self, i64 2, i64 %t3179, i64 %t3187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3188
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3189 = icmp eq i64 %argc, 1
  br i1 %t3189, label %argok720, label %arityerr719
arityerr719:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok720:
  %t3190 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3190)
  %t3191 = and i64 %t3190, -8
  %t3192 = inttoptr i64 %t3191 to ptr
  %t3193 = load i64, ptr %t3192
  %t3194 = inttoptr i64 %t3193 to ptr
  %t3195 = call fastcc i64%t3194(i64 %t3190, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3196 = call i64 @rt_make_vector(i64 %t3195, i64 0)
  %t3197 = call ptr @rt_alloc_words(i64 3)
  %t3198 = ptrtoint ptr %t3197 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3197
  %t3199 = or i64 %t3198, 4
  %t3200 = getelementptr i64, ptr %t3197, i64 1
  store i64 %t3196, ptr %t3200
  %t3201 = getelementptr i64, ptr %t3197, i64 2
  store i64 %t3199, ptr %t3201
  %t3202 = musttail call fastcc i64 @"scheme.base:code_732"(i64 %t3199, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3202
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3207 = icmp sge i64 %argc, 0
  br i1 %t3207, label %argok722, label %arityerr721
arityerr721:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok722:
  %t3208 = call ptr @rt_alloc_words(i64 8)
  %t3209 = getelementptr i64, ptr %t3208, i64 0
  store i64 %a0, ptr %t3209
  %t3210 = getelementptr i64, ptr %t3208, i64 1
  store i64 %a1, ptr %t3210
  %t3211 = getelementptr i64, ptr %t3208, i64 2
  store i64 %a2, ptr %t3211
  %t3212 = getelementptr i64, ptr %t3208, i64 3
  store i64 %a3, ptr %t3212
  %t3213 = getelementptr i64, ptr %t3208, i64 4
  store i64 %a4, ptr %t3213
  %t3214 = getelementptr i64, ptr %t3208, i64 5
  store i64 %a5, ptr %t3214
  %t3215 = getelementptr i64, ptr %t3208, i64 6
  store i64 %a6, ptr %t3215
  %t3216 = getelementptr i64, ptr %t3208, i64 7
  store i64 %a7, ptr %t3216
  %t3217 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3208, ptr %overflow)
  %t3218 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3218)
  %t3219 = and i64 %t3218, -8
  %t3220 = inttoptr i64 %t3219 to ptr
  %t3221 = load i64, ptr %t3220
  %t3222 = inttoptr i64 %t3221 to ptr
  %t3223 = musttail call fastcc i64 %t3222(i64 %t3218, i64 1, i64 %t3217, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3223
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3224 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3224)
  %t3225 = and i64 %t3224, -8
  %t3226 = inttoptr i64 %t3225 to ptr
  %t3227 = load i64, ptr %t3226
  %t3228 = inttoptr i64 %t3227 to ptr
  %t3229 = musttail call fastcc i64 %t3228(i64 %t3224, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3229
}

define fastcc i64 @"scheme.base:code_742"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3234 = icmp eq i64 %argc, 2
  br i1 %t3234, label %argok724, label %arityerr723
arityerr723:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok724:
  %t3235 = call i64 @rt_null_p(i64 %a0)
  %t3236 = icmp ne i64 %t3235, 1
  br i1 %t3236, label %then725, label %else726
then725:
  %t3237 = and i64 %self, -8
  %t3238 = inttoptr i64 %t3237 to ptr
  %t3239 = getelementptr i64, ptr %t3238, i64 1
  %t3240 = load i64, ptr %t3239
  ret i64 %t3240
else726:
  %t3241 = and i64 %self, -8
  %t3242 = inttoptr i64 %t3241 to ptr
  %t3243 = getelementptr i64, ptr %t3242, i64 1
  %t3244 = load i64, ptr %t3243
  %t3245 = call i64 @rt_car(i64 %a0)
  %t3246 = call i64 @rt_bytevector_u8_set(i64 %t3244, i64 %a1, i64 %t3245)
  %t3247 = call i64 @rt_cdr(i64 %a0)
  %t3248 = or i64 %a1, 8
  %t3249 = and i64 %t3248, 7
  %t3250 = icmp eq i64 %t3249, 0
  br i1 %t3250, label %fixfast727, label %fixslow728
fixfast727:
  %t3251 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3252 = extractvalue {i64, i1} %t3251, 0
  %t3253 = extractvalue {i64, i1} %t3251, 1
  br i1 %t3253, label %fixslow728, label %fixmerge729
fixslow728:
  %t3254 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge729
fixmerge729:
  %t3255 = phi i64 [ %t3252, %fixfast727 ], [ %t3254, %fixslow728 ]
  %t3256 = musttail call fastcc i64 @"scheme.base:code_742"(i64 %self, i64 2, i64 %t3247, i64 %t3255, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3256
}

define fastcc i64 @"scheme.base:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3257 = icmp eq i64 %argc, 1
  br i1 %t3257, label %argok731, label %arityerr730
arityerr730:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok731:
  %t3258 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3258)
  %t3259 = and i64 %t3258, -8
  %t3260 = inttoptr i64 %t3259 to ptr
  %t3261 = load i64, ptr %t3260
  %t3262 = inttoptr i64 %t3261 to ptr
  %t3263 = call fastcc i64%t3262(i64 %t3258, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3264 = call i64 @rt_make_bytevector(i64 %t3263, i64 0)
  %t3265 = call ptr @rt_alloc_words(i64 3)
  %t3266 = ptrtoint ptr %t3265 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_742" to i64), ptr %t3265
  %t3267 = or i64 %t3266, 4
  %t3268 = getelementptr i64, ptr %t3265, i64 1
  store i64 %t3264, ptr %t3268
  %t3269 = getelementptr i64, ptr %t3265, i64 2
  store i64 %t3267, ptr %t3269
  %t3270 = musttail call fastcc i64 @"scheme.base:code_742"(i64 %t3267, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3270
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3275 = icmp sge i64 %argc, 0
  br i1 %t3275, label %argok733, label %arityerr732
arityerr732:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok733:
  %t3276 = call ptr @rt_alloc_words(i64 8)
  %t3277 = getelementptr i64, ptr %t3276, i64 0
  store i64 %a0, ptr %t3277
  %t3278 = getelementptr i64, ptr %t3276, i64 1
  store i64 %a1, ptr %t3278
  %t3279 = getelementptr i64, ptr %t3276, i64 2
  store i64 %a2, ptr %t3279
  %t3280 = getelementptr i64, ptr %t3276, i64 3
  store i64 %a3, ptr %t3280
  %t3281 = getelementptr i64, ptr %t3276, i64 4
  store i64 %a4, ptr %t3281
  %t3282 = getelementptr i64, ptr %t3276, i64 5
  store i64 %a5, ptr %t3282
  %t3283 = getelementptr i64, ptr %t3276, i64 6
  store i64 %a6, ptr %t3283
  %t3284 = getelementptr i64, ptr %t3276, i64 7
  store i64 %a7, ptr %t3284
  %t3285 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3276, ptr %overflow)
  %t3286 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3286)
  %t3287 = and i64 %t3286, -8
  %t3288 = inttoptr i64 %t3287 to ptr
  %t3289 = load i64, ptr %t3288
  %t3290 = inttoptr i64 %t3289 to ptr
  %t3291 = musttail call fastcc i64 %t3290(i64 %t3286, i64 1, i64 %t3285, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3291
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3292 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3292)
  %t3293 = and i64 %t3292, -8
  %t3294 = inttoptr i64 %t3293 to ptr
  %t3295 = load i64, ptr %t3294
  %t3296 = inttoptr i64 %t3295 to ptr
  %t3297 = musttail call fastcc i64 %t3296(i64 %t3292, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3297
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3302 = icmp eq i64 %argc, 1
  br i1 %t3302, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok735:
  %t3303 = call i64 @rt_pair_p(i64 %a0)
  %t3304 = icmp ne i64 %t3303, 1
  br i1 %t3304, label %then736, label %else737
then736:
  %t3305 = call i64 @rt_car(i64 %a0)
  ret i64 %t3305
else737:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3310 = icmp eq i64 %argc, 2
  br i1 %t3310, label %argok739, label %arityerr738
arityerr738:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok739:
  %t3311 = call i64 @rt_pair_p(i64 %a0)
  %t3312 = icmp ne i64 %t3311, 1
  br i1 %t3312, label %then740, label %else741
then740:
  %t3313 = call i64 @rt_cdr(i64 %a0)
  %t3314 = call i64 @rt_pair_p(i64 %t3313)
  br label %merge742
else741:
  br label %merge742
merge742:
  %t3315 = phi i64 [ %t3314, %then740 ], [ 1, %else741 ]
  %t3316 = icmp ne i64 %t3315, 1
  br i1 %t3316, label %then743, label %else744
then743:
  %t3317 = call i64 @rt_cdr(i64 %a0)
  %t3318 = call i64 @rt_car(i64 %t3317)
  ret i64 %t3318
else744:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3323 = icmp eq i64 %argc, 4
  br i1 %t3323, label %argok746, label %arityerr745
arityerr745:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok746:
  %t3324 = or i64 0, %a1
  %t3325 = and i64 %t3324, 7
  %t3326 = icmp eq i64 %t3325, 0
  br i1 %t3326, label %fixfast747, label %fixslow748
fixfast747:
  %t3327 = icmp slt i64 0, %a1
  %t3328 = select i1 %t3327, i64 257, i64 1
  br label %fixmerge749
fixslow748:
  %t3329 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge749
fixmerge749:
  %t3330 = phi i64 [ %t3328, %fixfast747 ], [ %t3329, %fixslow748 ]
  %t3331 = icmp ne i64 %t3330, 1
  br i1 %t3331, label %then750, label %else751
then750:
  br label %merge752
else751:
  %t3332 = or i64 0, %a1
  %t3333 = and i64 %t3332, 7
  %t3334 = icmp eq i64 %t3333, 0
  br i1 %t3334, label %fixfast753, label %fixslow754
fixfast753:
  %t3335 = icmp eq i64 0, %a1
  %t3336 = select i1 %t3335, i64 257, i64 1
  br label %fixmerge755
fixslow754:
  %t3337 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge755
fixmerge755:
  %t3338 = phi i64 [ %t3336, %fixfast753 ], [ %t3337, %fixslow754 ]
  br label %merge752
merge752:
  %t3339 = phi i64 [ 257, %then750 ], [ %t3338, %fixmerge755 ]
  %t3340 = icmp ne i64 %t3339, 1
  br i1 %t3340, label %then756, label %else757
then756:
  %t3341 = or i64 %a1, %a2
  %t3342 = and i64 %t3341, 7
  %t3343 = icmp eq i64 %t3342, 0
  br i1 %t3343, label %fixfast759, label %fixslow760
fixfast759:
  %t3344 = icmp slt i64 %a1, %a2
  %t3345 = select i1 %t3344, i64 257, i64 1
  br label %fixmerge761
fixslow760:
  %t3346 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge761
fixmerge761:
  %t3347 = phi i64 [ %t3345, %fixfast759 ], [ %t3346, %fixslow760 ]
  %t3348 = icmp ne i64 %t3347, 1
  br i1 %t3348, label %then762, label %else763
then762:
  br label %merge764
else763:
  %t3349 = or i64 %a1, %a2
  %t3350 = and i64 %t3349, 7
  %t3351 = icmp eq i64 %t3350, 0
  br i1 %t3351, label %fixfast765, label %fixslow766
fixfast765:
  %t3352 = icmp eq i64 %a1, %a2
  %t3353 = select i1 %t3352, i64 257, i64 1
  br label %fixmerge767
fixslow766:
  %t3354 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge767
fixmerge767:
  %t3355 = phi i64 [ %t3353, %fixfast765 ], [ %t3354, %fixslow766 ]
  br label %merge764
merge764:
  %t3356 = phi i64 [ 257, %then762 ], [ %t3355, %fixmerge767 ]
  %t3357 = icmp ne i64 %t3356, 1
  br i1 %t3357, label %then768, label %else769
then768:
  %t3358 = or i64 %a2, %a3
  %t3359 = and i64 %t3358, 7
  %t3360 = icmp eq i64 %t3359, 0
  br i1 %t3360, label %fixfast771, label %fixslow772
fixfast771:
  %t3361 = icmp slt i64 %a2, %a3
  %t3362 = select i1 %t3361, i64 257, i64 1
  br label %fixmerge773
fixslow772:
  %t3363 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge773
fixmerge773:
  %t3364 = phi i64 [ %t3362, %fixfast771 ], [ %t3363, %fixslow772 ]
  %t3365 = icmp ne i64 %t3364, 1
  br i1 %t3365, label %then774, label %else775
then774:
  br label %merge776
else775:
  %t3366 = or i64 %a2, %a3
  %t3367 = and i64 %t3366, 7
  %t3368 = icmp eq i64 %t3367, 0
  br i1 %t3368, label %fixfast777, label %fixslow778
fixfast777:
  %t3369 = icmp eq i64 %a2, %a3
  %t3370 = select i1 %t3369, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t3371 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge779
fixmerge779:
  %t3372 = phi i64 [ %t3370, %fixfast777 ], [ %t3371, %fixslow778 ]
  br label %merge776
merge776:
  %t3373 = phi i64 [ 257, %then774 ], [ %t3372, %fixmerge779 ]
  br label %merge770
else769:
  br label %merge770
merge770:
  %t3374 = phi i64 [ %t3373, %merge776 ], [ 1, %else769 ]
  br label %merge758
else757:
  br label %merge758
merge758:
  %t3375 = phi i64 [ %t3374, %merge770 ], [ 1, %else757 ]
  %t3376 = icmp ne i64 %t3375, 1
  br i1 %t3376, label %then780, label %else781
then780:
  ret i64 257
else781:
  %t3377 = call i64 @rt_make_string(ptr @.str.lit.33, i64 19)
  %t3378 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3378)
  %t3379 = and i64 %t3378, -8
  %t3380 = inttoptr i64 %t3379 to ptr
  %t3381 = load i64, ptr %t3380
  %t3382 = inttoptr i64 %t3381 to ptr
  %t3383 = musttail call fastcc i64 %t3382(i64 %t3378, i64 5, i64 %t3377, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3383
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3388 = icmp eq i64 %argc, 2
  br i1 %t3388, label %argok783, label %arityerr782
arityerr782:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok783:
  %t3389 = call i64 @rt_null_p(i64 %a1)
  %t3390 = icmp ne i64 %t3389, 1
  br i1 %t3390, label %then784, label %else785
then784:
  ret i64 1
else785:
  %t3391 = call i64 @rt_car(i64 %a1)
  %t3392 = call i64 @rt_car(i64 %t3391)
  %t3393 = call i64 @rt_eqv_p(i64 %a0, i64 %t3392)
  %t3394 = icmp ne i64 %t3393, 1
  br i1 %t3394, label %then786, label %else787
then786:
  %t3395 = call i64 @rt_car(i64 %a1)
  ret i64 %t3395
else787:
  %t3396 = call i64 @rt_cdr(i64 %a1)
  %t3397 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3397)
  %t3398 = and i64 %t3397, -8
  %t3399 = inttoptr i64 %t3398 to ptr
  %t3400 = load i64, ptr %t3399
  %t3401 = inttoptr i64 %t3400 to ptr
  %t3402 = musttail call fastcc i64 %t3401(i64 %t3397, i64 2, i64 %a0, i64 %t3396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3402
}

define fastcc i64 @"scheme.base:code_774"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3407 = icmp eq i64 %argc, 2
  br i1 %t3407, label %argok789, label %arityerr788
arityerr788:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok789:
  %t3408 = call i64 @rt_pair_p(i64 %a1)
  %t3409 = icmp ne i64 %t3408, 1
  br i1 %t3409, label %then790, label %else791
then790:
  %t3410 = call i64 @rt_car(i64 %a1)
  %t3411 = call i64 @rt_cdr(i64 %a1)
  %t3412 = call i64 @rt_cons(i64 %t3410, i64 %t3411)
  %t3413 = call i64 @rt_set_cdr(i64 %a0, i64 %t3412)
  %t3414 = call i64 @rt_cdr(i64 %a1)
  %t3415 = musttail call fastcc i64 @"scheme.base:code_774"(i64 %self, i64 2, i64 %t3412, i64 %t3414, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3415
else791:
  %t3416 = and i64 %self, -8
  %t3417 = inttoptr i64 %t3416 to ptr
  %t3418 = getelementptr i64, ptr %t3417, i64 2
  %t3419 = load i64, ptr %t3418
  ret i64 %t3419
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3420 = icmp eq i64 %argc, 1
  br i1 %t3420, label %argok793, label %arityerr792
arityerr792:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok793:
  %t3421 = call i64 @rt_pair_p(i64 %a0)
  %t3422 = icmp ne i64 %t3421, 1
  br i1 %t3422, label %then794, label %else795
then794:
  %t3423 = call i64 @rt_car(i64 %a0)
  %t3424 = call i64 @rt_cdr(i64 %a0)
  %t3425 = call i64 @rt_cons(i64 %t3423, i64 %t3424)
  %t3426 = call ptr @rt_alloc_words(i64 3)
  %t3427 = ptrtoint ptr %t3426 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_774" to i64), ptr %t3426
  %t3428 = or i64 %t3427, 4
  %t3429 = getelementptr i64, ptr %t3426, i64 1
  store i64 %t3428, ptr %t3429
  %t3430 = getelementptr i64, ptr %t3426, i64 2
  store i64 %t3425, ptr %t3430
  %t3431 = call i64 @rt_cdr(i64 %a0)
  %t3432 = musttail call fastcc i64 @"scheme.base:code_774"(i64 %t3428, i64 2, i64 %t3425, i64 %t3431, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3432
else795:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3437 = icmp sge i64 %argc, 2
  br i1 %t3437, label %argok797, label %arityerr796
arityerr796:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok797:
  %t3438 = call ptr @rt_alloc_words(i64 8)
  %t3439 = getelementptr i64, ptr %t3438, i64 0
  store i64 %a0, ptr %t3439
  %t3440 = getelementptr i64, ptr %t3438, i64 1
  store i64 %a1, ptr %t3440
  %t3441 = getelementptr i64, ptr %t3438, i64 2
  store i64 %a2, ptr %t3441
  %t3442 = getelementptr i64, ptr %t3438, i64 3
  store i64 %a3, ptr %t3442
  %t3443 = getelementptr i64, ptr %t3438, i64 4
  store i64 %a4, ptr %t3443
  %t3444 = getelementptr i64, ptr %t3438, i64 5
  store i64 %a5, ptr %t3444
  %t3445 = getelementptr i64, ptr %t3438, i64 6
  store i64 %a6, ptr %t3445
  %t3446 = getelementptr i64, ptr %t3438, i64 7
  store i64 %a7, ptr %t3446
  %t3447 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3438, ptr %overflow)
  %t3448 = call i64 @rt_cons(i64 %a1, i64 %t3447)
  %t3449 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3449)
  %t3450 = and i64 %t3449, -8
  %t3451 = inttoptr i64 %t3450 to ptr
  %t3452 = load i64, ptr %t3451
  %t3453 = inttoptr i64 %t3452 to ptr
  %t3454 = musttail call fastcc i64 %t3453(i64 %t3449, i64 2, i64 %a0, i64 %t3448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3454
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3455 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3456 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3456)
  %t3457 = and i64 %t3456, -8
  %t3458 = inttoptr i64 %t3457 to ptr
  %t3459 = load i64, ptr %t3458
  %t3460 = inttoptr i64 %t3459 to ptr
  %t3461 = musttail call fastcc i64 %t3460(i64 %t3456, i64 2, i64 %a0, i64 %t3455, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3461
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3466 = icmp sge i64 %argc, 2
  br i1 %t3466, label %argok799, label %arityerr798
arityerr798:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok799:
  %t3467 = call ptr @rt_alloc_words(i64 8)
  %t3468 = getelementptr i64, ptr %t3467, i64 0
  store i64 %a0, ptr %t3468
  %t3469 = getelementptr i64, ptr %t3467, i64 1
  store i64 %a1, ptr %t3469
  %t3470 = getelementptr i64, ptr %t3467, i64 2
  store i64 %a2, ptr %t3470
  %t3471 = getelementptr i64, ptr %t3467, i64 3
  store i64 %a3, ptr %t3471
  %t3472 = getelementptr i64, ptr %t3467, i64 4
  store i64 %a4, ptr %t3472
  %t3473 = getelementptr i64, ptr %t3467, i64 5
  store i64 %a5, ptr %t3473
  %t3474 = getelementptr i64, ptr %t3467, i64 6
  store i64 %a6, ptr %t3474
  %t3475 = getelementptr i64, ptr %t3467, i64 7
  store i64 %a7, ptr %t3475
  %t3476 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3467, ptr %overflow)
  %t3477 = call i64 @rt_cons(i64 %a1, i64 %t3476)
  %t3478 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3478)
  %t3479 = and i64 %t3478, -8
  %t3480 = inttoptr i64 %t3479 to ptr
  %t3481 = load i64, ptr %t3480
  %t3482 = inttoptr i64 %t3481 to ptr
  %t3483 = musttail call fastcc i64 %t3482(i64 %t3478, i64 2, i64 %a0, i64 %t3477, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3483
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3484 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3485 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3485)
  %t3486 = and i64 %t3485, -8
  %t3487 = inttoptr i64 %t3486 to ptr
  %t3488 = load i64, ptr %t3487
  %t3489 = inttoptr i64 %t3488 to ptr
  %t3490 = musttail call fastcc i64 %t3489(i64 %t3485, i64 2, i64 %a0, i64 %t3484, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3490
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3495 = icmp eq i64 %argc, 2
  br i1 %t3495, label %argok801, label %arityerr800
arityerr800:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok801:
  %t3496 = call i64 @rt_null_p(i64 %a1)
  %t3497 = icmp ne i64 %t3496, 1
  br i1 %t3497, label %then802, label %else803
then802:
  ret i64 257
else803:
  %t3498 = call i64 @rt_car(i64 %a1)
  %t3499 = call i64 @rt_eqv_p(i64 %a0, i64 %t3498)
  %t3500 = icmp ne i64 %t3499, 1
  br i1 %t3500, label %then804, label %else805
then804:
  %t3501 = call i64 @rt_car(i64 %a1)
  %t3502 = call i64 @rt_cdr(i64 %a1)
  %t3503 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3503)
  %t3504 = and i64 %t3503, -8
  %t3505 = inttoptr i64 %t3504 to ptr
  %t3506 = load i64, ptr %t3505
  %t3507 = inttoptr i64 %t3506 to ptr
  %t3508 = musttail call fastcc i64 %t3507(i64 %t3503, i64 2, i64 %t3501, i64 %t3502, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3508
else805:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_810"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3513 = icmp eq i64 %argc, 1
  br i1 %t3513, label %argok807, label %arityerr806
arityerr806:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok807:
  %t3514 = and i64 %self, -8
  %t3515 = inttoptr i64 %t3514 to ptr
  %t3516 = getelementptr i64, ptr %t3515, i64 1
  %t3517 = load i64, ptr %t3516
  %t3518 = or i64 %a0, %t3517
  %t3519 = and i64 %t3518, 7
  %t3520 = icmp eq i64 %t3519, 0
  br i1 %t3520, label %fixfast808, label %fixslow809
fixfast808:
  %t3521 = icmp eq i64 %a0, %t3517
  %t3522 = select i1 %t3521, i64 257, i64 1
  br label %fixmerge810
fixslow809:
  %t3523 = call i64 @rt_num_eq(i64 %a0, i64 %t3517)
  br label %fixmerge810
fixmerge810:
  %t3524 = phi i64 [ %t3522, %fixfast808 ], [ %t3523, %fixslow809 ]
  %t3525 = icmp ne i64 %t3524, 1
  br i1 %t3525, label %then811, label %else812
then811:
  %t3526 = and i64 %self, -8
  %t3527 = inttoptr i64 %t3526 to ptr
  %t3528 = getelementptr i64, ptr %t3527, i64 2
  %t3529 = load i64, ptr %t3528
  %t3530 = or i64 %a0, %t3529
  %t3531 = and i64 %t3530, 7
  %t3532 = icmp eq i64 %t3531, 0
  br i1 %t3532, label %fixfast814, label %fixslow815
fixfast814:
  %t3533 = icmp eq i64 %a0, %t3529
  %t3534 = select i1 %t3533, i64 257, i64 1
  br label %fixmerge816
fixslow815:
  %t3535 = call i64 @rt_num_eq(i64 %a0, i64 %t3529)
  br label %fixmerge816
fixmerge816:
  %t3536 = phi i64 [ %t3534, %fixfast814 ], [ %t3535, %fixslow815 ]
  br label %merge813
else812:
  br label %merge813
merge813:
  %t3537 = phi i64 [ %t3536, %fixmerge816 ], [ 1, %else812 ]
  %t3538 = icmp ne i64 %t3537, 1
  br i1 %t3538, label %then817, label %else818
then817:
  ret i64 0
else818:
  %t3539 = and i64 %self, -8
  %t3540 = inttoptr i64 %t3539 to ptr
  %t3541 = getelementptr i64, ptr %t3540, i64 1
  %t3542 = load i64, ptr %t3541
  %t3543 = or i64 %a0, %t3542
  %t3544 = and i64 %t3543, 7
  %t3545 = icmp eq i64 %t3544, 0
  br i1 %t3545, label %fixfast819, label %fixslow820
fixfast819:
  %t3546 = icmp eq i64 %a0, %t3542
  %t3547 = select i1 %t3546, i64 257, i64 1
  br label %fixmerge821
fixslow820:
  %t3548 = call i64 @rt_num_eq(i64 %a0, i64 %t3542)
  br label %fixmerge821
fixmerge821:
  %t3549 = phi i64 [ %t3547, %fixfast819 ], [ %t3548, %fixslow820 ]
  %t3550 = icmp ne i64 %t3549, 1
  br i1 %t3550, label %then822, label %else823
then822:
  ret i64 -8
else823:
  %t3551 = and i64 %self, -8
  %t3552 = inttoptr i64 %t3551 to ptr
  %t3553 = getelementptr i64, ptr %t3552, i64 2
  %t3554 = load i64, ptr %t3553
  %t3555 = or i64 %a0, %t3554
  %t3556 = and i64 %t3555, 7
  %t3557 = icmp eq i64 %t3556, 0
  br i1 %t3557, label %fixfast824, label %fixslow825
fixfast824:
  %t3558 = icmp eq i64 %a0, %t3554
  %t3559 = select i1 %t3558, i64 257, i64 1
  br label %fixmerge826
fixslow825:
  %t3560 = call i64 @rt_num_eq(i64 %a0, i64 %t3554)
  br label %fixmerge826
fixmerge826:
  %t3561 = phi i64 [ %t3559, %fixfast824 ], [ %t3560, %fixslow825 ]
  %t3562 = icmp ne i64 %t3561, 1
  br i1 %t3562, label %then827, label %else828
then827:
  ret i64 8
else828:
  %t3563 = and i64 %self, -8
  %t3564 = inttoptr i64 %t3563 to ptr
  %t3565 = getelementptr i64, ptr %t3564, i64 3
  %t3566 = load i64, ptr %t3565
  %t3567 = call i64 @rt_string_ref(i64 %t3566, i64 %a0)
  %t3568 = call i64 @rt_char_to_integer(i64 %t3567)
  %t3569 = and i64 %self, -8
  %t3570 = inttoptr i64 %t3569 to ptr
  %t3571 = getelementptr i64, ptr %t3570, i64 4
  %t3572 = load i64, ptr %t3571
  %t3573 = call i64 @rt_string_ref(i64 %t3572, i64 %a0)
  %t3574 = call i64 @rt_char_to_integer(i64 %t3573)
  %t3575 = or i64 %t3568, %t3574
  %t3576 = and i64 %t3575, 7
  %t3577 = icmp eq i64 %t3576, 0
  br i1 %t3577, label %fixfast829, label %fixslow830
fixfast829:
  %t3578 = icmp slt i64 %t3568, %t3574
  %t3579 = select i1 %t3578, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t3580 = call i64 @rt_lt(i64 %t3568, i64 %t3574)
  br label %fixmerge831
fixmerge831:
  %t3581 = phi i64 [ %t3579, %fixfast829 ], [ %t3580, %fixslow830 ]
  %t3582 = icmp ne i64 %t3581, 1
  br i1 %t3582, label %then832, label %else833
then832:
  ret i64 -8
else833:
  %t3583 = or i64 %t3574, %t3568
  %t3584 = and i64 %t3583, 7
  %t3585 = icmp eq i64 %t3584, 0
  br i1 %t3585, label %fixfast834, label %fixslow835
fixfast834:
  %t3586 = icmp slt i64 %t3574, %t3568
  %t3587 = select i1 %t3586, i64 257, i64 1
  br label %fixmerge836
fixslow835:
  %t3588 = call i64 @rt_lt(i64 %t3574, i64 %t3568)
  br label %fixmerge836
fixmerge836:
  %t3589 = phi i64 [ %t3587, %fixfast834 ], [ %t3588, %fixslow835 ]
  %t3590 = icmp ne i64 %t3589, 1
  br i1 %t3590, label %then837, label %else838
then837:
  ret i64 8
else838:
  %t3591 = or i64 %a0, 8
  %t3592 = and i64 %t3591, 7
  %t3593 = icmp eq i64 %t3592, 0
  br i1 %t3593, label %fixfast839, label %fixslow840
fixfast839:
  %t3594 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3595 = extractvalue {i64, i1} %t3594, 0
  %t3596 = extractvalue {i64, i1} %t3594, 1
  br i1 %t3596, label %fixslow840, label %fixmerge841
fixslow840:
  %t3597 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge841
fixmerge841:
  %t3598 = phi i64 [ %t3595, %fixfast839 ], [ %t3597, %fixslow840 ]
  %t3599 = musttail call fastcc i64 @"scheme.base:code_810"(i64 %self, i64 1, i64 %t3598, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3599
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3600 = icmp eq i64 %argc, 2
  br i1 %t3600, label %argok843, label %arityerr842
arityerr842:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok843:
  %t3601 = call i64 @rt_string_length(i64 %a0)
  %t3602 = call i64 @rt_string_length(i64 %a1)
  %t3603 = call ptr @rt_alloc_words(i64 6)
  %t3604 = ptrtoint ptr %t3603 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_810" to i64), ptr %t3603
  %t3605 = or i64 %t3604, 4
  %t3606 = getelementptr i64, ptr %t3603, i64 1
  store i64 %t3601, ptr %t3606
  %t3607 = getelementptr i64, ptr %t3603, i64 2
  store i64 %t3602, ptr %t3607
  %t3608 = getelementptr i64, ptr %t3603, i64 3
  store i64 %a0, ptr %t3608
  %t3609 = getelementptr i64, ptr %t3603, i64 4
  store i64 %a1, ptr %t3609
  %t3610 = getelementptr i64, ptr %t3603, i64 5
  store i64 %t3605, ptr %t3610
  %t3611 = musttail call fastcc i64 @"scheme.base:code_810"(i64 %t3605, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3611
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3616 = icmp eq i64 %argc, 3
  br i1 %t3616, label %argok845, label %arityerr844
arityerr844:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok845:
  %t3617 = call i64 @rt_null_p(i64 %a2)
  %t3618 = icmp ne i64 %t3617, 1
  br i1 %t3618, label %then846, label %else847
then846:
  ret i64 257
else847:
  %t3619 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3620 = and i64 %a0, -8
  %t3621 = inttoptr i64 %t3620 to ptr
  %t3622 = load i64, ptr %t3621
  %t3623 = inttoptr i64 %t3622 to ptr
  %t3624 = call fastcc i64%t3623(i64 %a0, i64 2, i64 %a1, i64 %t3619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3625 = icmp ne i64 %t3624, 1
  br i1 %t3625, label %then848, label %else849
then848:
  %t3626 = call i64 @rt_car(i64 %a2)
  %t3627 = call i64 @rt_cdr(i64 %a2)
  %t3628 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3628)
  %t3629 = and i64 %t3628, -8
  %t3630 = inttoptr i64 %t3629 to ptr
  %t3631 = load i64, ptr %t3630
  %t3632 = inttoptr i64 %t3631 to ptr
  %t3633 = musttail call fastcc i64 %t3632(i64 %t3628, i64 3, i64 %a0, i64 %t3626, i64 %t3627, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3633
else849:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_824"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3638 = icmp eq i64 %argc, 2
  br i1 %t3638, label %argok851, label %arityerr850
arityerr850:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok851:
  %t3639 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3639)
  %t3640 = and i64 %t3639, -8
  %t3641 = inttoptr i64 %t3640 to ptr
  %t3642 = load i64, ptr %t3641
  %t3643 = inttoptr i64 %t3642 to ptr
  %t3644 = call fastcc i64%t3643(i64 %t3639, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3645 = or i64 %t3644, 0
  %t3646 = and i64 %t3645, 7
  %t3647 = icmp eq i64 %t3646, 0
  br i1 %t3647, label %fixfast852, label %fixslow853
fixfast852:
  %t3648 = icmp slt i64 %t3644, 0
  %t3649 = select i1 %t3648, i64 257, i64 1
  br label %fixmerge854
fixslow853:
  %t3650 = call i64 @rt_lt(i64 %t3644, i64 0)
  br label %fixmerge854
fixmerge854:
  %t3651 = phi i64 [ %t3649, %fixfast852 ], [ %t3650, %fixslow853 ]
  ret i64 %t3651
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3652 = icmp sge i64 %argc, 2
  br i1 %t3652, label %argok856, label %arityerr855
arityerr855:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok856:
  %t3653 = call ptr @rt_alloc_words(i64 8)
  %t3654 = getelementptr i64, ptr %t3653, i64 0
  store i64 %a0, ptr %t3654
  %t3655 = getelementptr i64, ptr %t3653, i64 1
  store i64 %a1, ptr %t3655
  %t3656 = getelementptr i64, ptr %t3653, i64 2
  store i64 %a2, ptr %t3656
  %t3657 = getelementptr i64, ptr %t3653, i64 3
  store i64 %a3, ptr %t3657
  %t3658 = getelementptr i64, ptr %t3653, i64 4
  store i64 %a4, ptr %t3658
  %t3659 = getelementptr i64, ptr %t3653, i64 5
  store i64 %a5, ptr %t3659
  %t3660 = getelementptr i64, ptr %t3653, i64 6
  store i64 %a6, ptr %t3660
  %t3661 = getelementptr i64, ptr %t3653, i64 7
  store i64 %a7, ptr %t3661
  %t3662 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3653, ptr %overflow)
  %t3663 = call ptr @rt_alloc_words(i64 1)
  %t3664 = ptrtoint ptr %t3663 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_824" to i64), ptr %t3663
  %t3665 = or i64 %t3664, 4
  %t3666 = call i64 @rt_cons(i64 %a1, i64 %t3662)
  %t3667 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3667)
  %t3668 = and i64 %t3667, -8
  %t3669 = inttoptr i64 %t3668 to ptr
  %t3670 = load i64, ptr %t3669
  %t3671 = inttoptr i64 %t3670 to ptr
  %t3672 = musttail call fastcc i64 %t3671(i64 %t3667, i64 3, i64 %t3665, i64 %a0, i64 %t3666, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3672
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3673 = call ptr @rt_alloc_words(i64 1)
  %t3674 = ptrtoint ptr %t3673 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_824" to i64), ptr %t3673
  %t3675 = or i64 %t3674, 4
  %t3676 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3677 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3677)
  %t3678 = and i64 %t3677, -8
  %t3679 = inttoptr i64 %t3678 to ptr
  %t3680 = load i64, ptr %t3679
  %t3681 = inttoptr i64 %t3680 to ptr
  %t3682 = musttail call fastcc i64 %t3681(i64 %t3677, i64 3, i64 %t3675, i64 %a0, i64 %t3676, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3682
}

define fastcc i64 @"scheme.base:code_834"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3687 = icmp eq i64 %argc, 2
  br i1 %t3687, label %argok858, label %arityerr857
arityerr857:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok858:
  %t3688 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3688)
  %t3689 = and i64 %t3688, -8
  %t3690 = inttoptr i64 %t3689 to ptr
  %t3691 = load i64, ptr %t3690
  %t3692 = inttoptr i64 %t3691 to ptr
  %t3693 = call fastcc i64%t3692(i64 %t3688, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3694 = or i64 0, %t3693
  %t3695 = and i64 %t3694, 7
  %t3696 = icmp eq i64 %t3695, 0
  br i1 %t3696, label %fixfast859, label %fixslow860
fixfast859:
  %t3697 = icmp slt i64 0, %t3693
  %t3698 = select i1 %t3697, i64 257, i64 1
  br label %fixmerge861
fixslow860:
  %t3699 = call i64 @rt_lt(i64 0, i64 %t3693)
  br label %fixmerge861
fixmerge861:
  %t3700 = phi i64 [ %t3698, %fixfast859 ], [ %t3699, %fixslow860 ]
  ret i64 %t3700
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3701 = icmp sge i64 %argc, 2
  br i1 %t3701, label %argok863, label %arityerr862
arityerr862:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok863:
  %t3702 = call ptr @rt_alloc_words(i64 8)
  %t3703 = getelementptr i64, ptr %t3702, i64 0
  store i64 %a0, ptr %t3703
  %t3704 = getelementptr i64, ptr %t3702, i64 1
  store i64 %a1, ptr %t3704
  %t3705 = getelementptr i64, ptr %t3702, i64 2
  store i64 %a2, ptr %t3705
  %t3706 = getelementptr i64, ptr %t3702, i64 3
  store i64 %a3, ptr %t3706
  %t3707 = getelementptr i64, ptr %t3702, i64 4
  store i64 %a4, ptr %t3707
  %t3708 = getelementptr i64, ptr %t3702, i64 5
  store i64 %a5, ptr %t3708
  %t3709 = getelementptr i64, ptr %t3702, i64 6
  store i64 %a6, ptr %t3709
  %t3710 = getelementptr i64, ptr %t3702, i64 7
  store i64 %a7, ptr %t3710
  %t3711 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3702, ptr %overflow)
  %t3712 = call ptr @rt_alloc_words(i64 1)
  %t3713 = ptrtoint ptr %t3712 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_834" to i64), ptr %t3712
  %t3714 = or i64 %t3713, 4
  %t3715 = call i64 @rt_cons(i64 %a1, i64 %t3711)
  %t3716 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3716)
  %t3717 = and i64 %t3716, -8
  %t3718 = inttoptr i64 %t3717 to ptr
  %t3719 = load i64, ptr %t3718
  %t3720 = inttoptr i64 %t3719 to ptr
  %t3721 = musttail call fastcc i64 %t3720(i64 %t3716, i64 3, i64 %t3714, i64 %a0, i64 %t3715, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3721
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3722 = call ptr @rt_alloc_words(i64 1)
  %t3723 = ptrtoint ptr %t3722 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_834" to i64), ptr %t3722
  %t3724 = or i64 %t3723, 4
  %t3725 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3726 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3726)
  %t3727 = and i64 %t3726, -8
  %t3728 = inttoptr i64 %t3727 to ptr
  %t3729 = load i64, ptr %t3728
  %t3730 = inttoptr i64 %t3729 to ptr
  %t3731 = musttail call fastcc i64 %t3730(i64 %t3726, i64 3, i64 %t3724, i64 %a0, i64 %t3725, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3731
}

define fastcc i64 @"scheme.base:code_844"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3736 = icmp eq i64 %argc, 2
  br i1 %t3736, label %argok865, label %arityerr864
arityerr864:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok865:
  %t3737 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3737)
  %t3738 = and i64 %t3737, -8
  %t3739 = inttoptr i64 %t3738 to ptr
  %t3740 = load i64, ptr %t3739
  %t3741 = inttoptr i64 %t3740 to ptr
  %t3742 = call fastcc i64%t3741(i64 %t3737, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3743 = or i64 0, %t3742
  %t3744 = and i64 %t3743, 7
  %t3745 = icmp eq i64 %t3744, 0
  br i1 %t3745, label %fixfast866, label %fixslow867
fixfast866:
  %t3746 = icmp slt i64 0, %t3742
  %t3747 = select i1 %t3746, i64 257, i64 1
  br label %fixmerge868
fixslow867:
  %t3748 = call i64 @rt_lt(i64 0, i64 %t3742)
  br label %fixmerge868
fixmerge868:
  %t3749 = phi i64 [ %t3747, %fixfast866 ], [ %t3748, %fixslow867 ]
  %t3750 = call i64 @rt_not(i64 %t3749)
  ret i64 %t3750
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3751 = icmp sge i64 %argc, 2
  br i1 %t3751, label %argok870, label %arityerr869
arityerr869:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok870:
  %t3752 = call ptr @rt_alloc_words(i64 8)
  %t3753 = getelementptr i64, ptr %t3752, i64 0
  store i64 %a0, ptr %t3753
  %t3754 = getelementptr i64, ptr %t3752, i64 1
  store i64 %a1, ptr %t3754
  %t3755 = getelementptr i64, ptr %t3752, i64 2
  store i64 %a2, ptr %t3755
  %t3756 = getelementptr i64, ptr %t3752, i64 3
  store i64 %a3, ptr %t3756
  %t3757 = getelementptr i64, ptr %t3752, i64 4
  store i64 %a4, ptr %t3757
  %t3758 = getelementptr i64, ptr %t3752, i64 5
  store i64 %a5, ptr %t3758
  %t3759 = getelementptr i64, ptr %t3752, i64 6
  store i64 %a6, ptr %t3759
  %t3760 = getelementptr i64, ptr %t3752, i64 7
  store i64 %a7, ptr %t3760
  %t3761 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3752, ptr %overflow)
  %t3762 = call ptr @rt_alloc_words(i64 1)
  %t3763 = ptrtoint ptr %t3762 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_844" to i64), ptr %t3762
  %t3764 = or i64 %t3763, 4
  %t3765 = call i64 @rt_cons(i64 %a1, i64 %t3761)
  %t3766 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3766)
  %t3767 = and i64 %t3766, -8
  %t3768 = inttoptr i64 %t3767 to ptr
  %t3769 = load i64, ptr %t3768
  %t3770 = inttoptr i64 %t3769 to ptr
  %t3771 = musttail call fastcc i64 %t3770(i64 %t3766, i64 3, i64 %t3764, i64 %a0, i64 %t3765, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3771
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3772 = call ptr @rt_alloc_words(i64 1)
  %t3773 = ptrtoint ptr %t3772 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_844" to i64), ptr %t3772
  %t3774 = or i64 %t3773, 4
  %t3775 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3776 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3776)
  %t3777 = and i64 %t3776, -8
  %t3778 = inttoptr i64 %t3777 to ptr
  %t3779 = load i64, ptr %t3778
  %t3780 = inttoptr i64 %t3779 to ptr
  %t3781 = musttail call fastcc i64 %t3780(i64 %t3776, i64 3, i64 %t3774, i64 %a0, i64 %t3775, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3781
}

define fastcc i64 @"scheme.base:code_854"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3786 = icmp eq i64 %argc, 2
  br i1 %t3786, label %argok872, label %arityerr871
arityerr871:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok872:
  %t3787 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3787)
  %t3788 = and i64 %t3787, -8
  %t3789 = inttoptr i64 %t3788 to ptr
  %t3790 = load i64, ptr %t3789
  %t3791 = inttoptr i64 %t3790 to ptr
  %t3792 = call fastcc i64%t3791(i64 %t3787, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3793 = or i64 %t3792, 0
  %t3794 = and i64 %t3793, 7
  %t3795 = icmp eq i64 %t3794, 0
  br i1 %t3795, label %fixfast873, label %fixslow874
fixfast873:
  %t3796 = icmp slt i64 %t3792, 0
  %t3797 = select i1 %t3796, i64 257, i64 1
  br label %fixmerge875
fixslow874:
  %t3798 = call i64 @rt_lt(i64 %t3792, i64 0)
  br label %fixmerge875
fixmerge875:
  %t3799 = phi i64 [ %t3797, %fixfast873 ], [ %t3798, %fixslow874 ]
  %t3800 = call i64 @rt_not(i64 %t3799)
  ret i64 %t3800
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3801 = icmp sge i64 %argc, 2
  br i1 %t3801, label %argok877, label %arityerr876
arityerr876:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok877:
  %t3802 = call ptr @rt_alloc_words(i64 8)
  %t3803 = getelementptr i64, ptr %t3802, i64 0
  store i64 %a0, ptr %t3803
  %t3804 = getelementptr i64, ptr %t3802, i64 1
  store i64 %a1, ptr %t3804
  %t3805 = getelementptr i64, ptr %t3802, i64 2
  store i64 %a2, ptr %t3805
  %t3806 = getelementptr i64, ptr %t3802, i64 3
  store i64 %a3, ptr %t3806
  %t3807 = getelementptr i64, ptr %t3802, i64 4
  store i64 %a4, ptr %t3807
  %t3808 = getelementptr i64, ptr %t3802, i64 5
  store i64 %a5, ptr %t3808
  %t3809 = getelementptr i64, ptr %t3802, i64 6
  store i64 %a6, ptr %t3809
  %t3810 = getelementptr i64, ptr %t3802, i64 7
  store i64 %a7, ptr %t3810
  %t3811 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3802, ptr %overflow)
  %t3812 = call ptr @rt_alloc_words(i64 1)
  %t3813 = ptrtoint ptr %t3812 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_854" to i64), ptr %t3812
  %t3814 = or i64 %t3813, 4
  %t3815 = call i64 @rt_cons(i64 %a1, i64 %t3811)
  %t3816 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3816)
  %t3817 = and i64 %t3816, -8
  %t3818 = inttoptr i64 %t3817 to ptr
  %t3819 = load i64, ptr %t3818
  %t3820 = inttoptr i64 %t3819 to ptr
  %t3821 = musttail call fastcc i64 %t3820(i64 %t3816, i64 3, i64 %t3814, i64 %a0, i64 %t3815, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3821
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3822 = call ptr @rt_alloc_words(i64 1)
  %t3823 = ptrtoint ptr %t3822 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_854" to i64), ptr %t3822
  %t3824 = or i64 %t3823, 4
  %t3825 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3826 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3826)
  %t3827 = and i64 %t3826, -8
  %t3828 = inttoptr i64 %t3827 to ptr
  %t3829 = load i64, ptr %t3828
  %t3830 = inttoptr i64 %t3829 to ptr
  %t3831 = musttail call fastcc i64 %t3830(i64 %t3826, i64 3, i64 %t3824, i64 %a0, i64 %t3825, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3831
}

define fastcc i64 @"scheme.base:code_867"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3836 = icmp eq i64 %argc, 2
  br i1 %t3836, label %argok879, label %arityerr878
arityerr878:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok879:
  %t3837 = and i64 %self, -8
  %t3838 = inttoptr i64 %t3837 to ptr
  %t3839 = getelementptr i64, ptr %t3838, i64 1
  %t3840 = load i64, ptr %t3839
  %t3841 = or i64 %a0, %t3840
  %t3842 = and i64 %t3841, 7
  %t3843 = icmp eq i64 %t3842, 0
  br i1 %t3843, label %fixfast880, label %fixslow881
fixfast880:
  %t3844 = icmp slt i64 %a0, %t3840
  %t3845 = select i1 %t3844, i64 257, i64 1
  br label %fixmerge882
fixslow881:
  %t3846 = call i64 @rt_lt(i64 %a0, i64 %t3840)
  br label %fixmerge882
fixmerge882:
  %t3847 = phi i64 [ %t3845, %fixfast880 ], [ %t3846, %fixslow881 ]
  %t3848 = icmp ne i64 %t3847, 1
  br i1 %t3848, label %then883, label %else884
then883:
  ret i64 %a1
else884:
  %t3849 = or i64 %a0, 8
  %t3850 = and i64 %t3849, 7
  %t3851 = icmp eq i64 %t3850, 0
  br i1 %t3851, label %fixfast885, label %fixslow886
fixfast885:
  %t3852 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3853 = extractvalue {i64, i1} %t3852, 0
  %t3854 = extractvalue {i64, i1} %t3852, 1
  br i1 %t3854, label %fixslow886, label %fixmerge887
fixslow886:
  %t3855 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge887
fixmerge887:
  %t3856 = phi i64 [ %t3853, %fixfast885 ], [ %t3855, %fixslow886 ]
  %t3857 = and i64 %self, -8
  %t3858 = inttoptr i64 %t3857 to ptr
  %t3859 = getelementptr i64, ptr %t3858, i64 3
  %t3860 = load i64, ptr %t3859
  %t3861 = call i64 @rt_vector_ref(i64 %t3860, i64 %a0)
  %t3862 = call i64 @rt_cons(i64 %t3861, i64 %a1)
  %t3863 = musttail call fastcc i64 @"scheme.base:code_867"(i64 %self, i64 2, i64 %t3856, i64 %t3862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3863
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3864 = icmp sge i64 %argc, 1
  br i1 %t3864, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok889:
  %t3865 = call ptr @rt_alloc_words(i64 8)
  %t3866 = getelementptr i64, ptr %t3865, i64 0
  store i64 %a0, ptr %t3866
  %t3867 = getelementptr i64, ptr %t3865, i64 1
  store i64 %a1, ptr %t3867
  %t3868 = getelementptr i64, ptr %t3865, i64 2
  store i64 %a2, ptr %t3868
  %t3869 = getelementptr i64, ptr %t3865, i64 3
  store i64 %a3, ptr %t3869
  %t3870 = getelementptr i64, ptr %t3865, i64 4
  store i64 %a4, ptr %t3870
  %t3871 = getelementptr i64, ptr %t3865, i64 5
  store i64 %a5, ptr %t3871
  %t3872 = getelementptr i64, ptr %t3865, i64 6
  store i64 %a6, ptr %t3872
  %t3873 = getelementptr i64, ptr %t3865, i64 7
  store i64 %a7, ptr %t3873
  %t3874 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3865, ptr %overflow)
  %t3875 = call i64 @rt_vector_length(i64 %a0)
  %t3876 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3876)
  %t3877 = and i64 %t3876, -8
  %t3878 = inttoptr i64 %t3877 to ptr
  %t3879 = load i64, ptr %t3878
  %t3880 = inttoptr i64 %t3879 to ptr
  %t3881 = call fastcc i64%t3880(i64 %t3876, i64 1, i64 %t3874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3882 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3882)
  %t3883 = and i64 %t3882, -8
  %t3884 = inttoptr i64 %t3883 to ptr
  %t3885 = load i64, ptr %t3884
  %t3886 = inttoptr i64 %t3885 to ptr
  %t3887 = call fastcc i64%t3886(i64 %t3882, i64 2, i64 %t3874, i64 %t3875, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3888 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3889 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3889)
  %t3890 = and i64 %t3889, -8
  %t3891 = inttoptr i64 %t3890 to ptr
  %t3892 = load i64, ptr %t3891
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = call fastcc i64%t3893(i64 %t3889, i64 4, i64 %t3888, i64 %t3881, i64 %t3887, i64 %t3875, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3895 = call ptr @rt_alloc_words(i64 4)
  %t3896 = ptrtoint ptr %t3895 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_867" to i64), ptr %t3895
  %t3897 = or i64 %t3896, 4
  %t3898 = getelementptr i64, ptr %t3895, i64 1
  store i64 %t3881, ptr %t3898
  %t3899 = getelementptr i64, ptr %t3895, i64 2
  store i64 %t3897, ptr %t3899
  %t3900 = getelementptr i64, ptr %t3895, i64 3
  store i64 %a0, ptr %t3900
  %t3901 = or i64 %t3887, 8
  %t3902 = and i64 %t3901, 7
  %t3903 = icmp eq i64 %t3902, 0
  br i1 %t3903, label %fixfast890, label %fixslow891
fixfast890:
  %t3904 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3887, i64 8)
  %t3905 = extractvalue {i64, i1} %t3904, 0
  %t3906 = extractvalue {i64, i1} %t3904, 1
  br i1 %t3906, label %fixslow891, label %fixmerge892
fixslow891:
  %t3907 = call i64 @rt_sub(i64 %t3887, i64 8)
  br label %fixmerge892
fixmerge892:
  %t3908 = phi i64 [ %t3905, %fixfast890 ], [ %t3907, %fixslow891 ]
  %t3909 = musttail call fastcc i64 @"scheme.base:code_867"(i64 %t3897, i64 2, i64 %t3908, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3909
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3910 = call i64 @rt_vector_length(i64 %a0)
  %t3911 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3911)
  %t3912 = and i64 %t3911, -8
  %t3913 = inttoptr i64 %t3912 to ptr
  %t3914 = load i64, ptr %t3913
  %t3915 = inttoptr i64 %t3914 to ptr
  %t3916 = call fastcc i64%t3915(i64 %t3911, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3917 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3917)
  %t3918 = and i64 %t3917, -8
  %t3919 = inttoptr i64 %t3918 to ptr
  %t3920 = load i64, ptr %t3919
  %t3921 = inttoptr i64 %t3920 to ptr
  %t3922 = call fastcc i64%t3921(i64 %t3917, i64 2, i64 2, i64 %t3910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3923 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3924 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3924)
  %t3925 = and i64 %t3924, -8
  %t3926 = inttoptr i64 %t3925 to ptr
  %t3927 = load i64, ptr %t3926
  %t3928 = inttoptr i64 %t3927 to ptr
  %t3929 = call fastcc i64%t3928(i64 %t3924, i64 4, i64 %t3923, i64 %t3916, i64 %t3922, i64 %t3910, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3930 = call ptr @rt_alloc_words(i64 4)
  %t3931 = ptrtoint ptr %t3930 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_867" to i64), ptr %t3930
  %t3932 = or i64 %t3931, 4
  %t3933 = getelementptr i64, ptr %t3930, i64 1
  store i64 %t3916, ptr %t3933
  %t3934 = getelementptr i64, ptr %t3930, i64 2
  store i64 %t3932, ptr %t3934
  %t3935 = getelementptr i64, ptr %t3930, i64 3
  store i64 %a0, ptr %t3935
  %t3936 = or i64 %t3922, 8
  %t3937 = and i64 %t3936, 7
  %t3938 = icmp eq i64 %t3937, 0
  br i1 %t3938, label %fixfast893, label %fixslow894
fixfast893:
  %t3939 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3922, i64 8)
  %t3940 = extractvalue {i64, i1} %t3939, 0
  %t3941 = extractvalue {i64, i1} %t3939, 1
  br i1 %t3941, label %fixslow894, label %fixmerge895
fixslow894:
  %t3942 = call i64 @rt_sub(i64 %t3922, i64 8)
  br label %fixmerge895
fixmerge895:
  %t3943 = phi i64 [ %t3940, %fixfast893 ], [ %t3942, %fixslow894 ]
  %t3944 = musttail call fastcc i64 @"scheme.base:code_867"(i64 %t3932, i64 2, i64 %t3943, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3944
}

define fastcc i64 @"scheme.base:code_880"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3949 = icmp eq i64 %argc, 1
  br i1 %t3949, label %argok897, label %arityerr896
arityerr896:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok897:
  %t3950 = and i64 %self, -8
  %t3951 = inttoptr i64 %t3950 to ptr
  %t3952 = getelementptr i64, ptr %t3951, i64 1
  %t3953 = load i64, ptr %t3952
  %t3954 = or i64 %a0, %t3953
  %t3955 = and i64 %t3954, 7
  %t3956 = icmp eq i64 %t3955, 0
  br i1 %t3956, label %fixfast898, label %fixslow899
fixfast898:
  %t3957 = icmp eq i64 %a0, %t3953
  %t3958 = select i1 %t3957, i64 257, i64 1
  br label %fixmerge900
fixslow899:
  %t3959 = call i64 @rt_num_eq(i64 %a0, i64 %t3953)
  br label %fixmerge900
fixmerge900:
  %t3960 = phi i64 [ %t3958, %fixfast898 ], [ %t3959, %fixslow899 ]
  %t3961 = icmp ne i64 %t3960, 1
  br i1 %t3961, label %then901, label %else902
then901:
  %t3962 = and i64 %self, -8
  %t3963 = inttoptr i64 %t3962 to ptr
  %t3964 = getelementptr i64, ptr %t3963, i64 2
  %t3965 = load i64, ptr %t3964
  ret i64 %t3965
else902:
  %t3966 = and i64 %self, -8
  %t3967 = inttoptr i64 %t3966 to ptr
  %t3968 = getelementptr i64, ptr %t3967, i64 2
  %t3969 = load i64, ptr %t3968
  %t3970 = and i64 %self, -8
  %t3971 = inttoptr i64 %t3970 to ptr
  %t3972 = getelementptr i64, ptr %t3971, i64 3
  %t3973 = load i64, ptr %t3972
  %t3974 = or i64 %a0, %t3973
  %t3975 = and i64 %t3974, 7
  %t3976 = icmp eq i64 %t3975, 0
  br i1 %t3976, label %fixfast903, label %fixslow904
fixfast903:
  %t3977 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3973)
  %t3978 = extractvalue {i64, i1} %t3977, 0
  %t3979 = extractvalue {i64, i1} %t3977, 1
  br i1 %t3979, label %fixslow904, label %fixmerge905
fixslow904:
  %t3980 = call i64 @rt_sub(i64 %a0, i64 %t3973)
  br label %fixmerge905
fixmerge905:
  %t3981 = phi i64 [ %t3978, %fixfast903 ], [ %t3980, %fixslow904 ]
  %t3982 = and i64 %self, -8
  %t3983 = inttoptr i64 %t3982 to ptr
  %t3984 = getelementptr i64, ptr %t3983, i64 4
  %t3985 = load i64, ptr %t3984
  %t3986 = call i64 @rt_vector_ref(i64 %t3985, i64 %a0)
  %t3987 = call i64 @rt_vector_set(i64 %t3969, i64 %t3981, i64 %t3986)
  %t3988 = or i64 %a0, 8
  %t3989 = and i64 %t3988, 7
  %t3990 = icmp eq i64 %t3989, 0
  br i1 %t3990, label %fixfast906, label %fixslow907
fixfast906:
  %t3991 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3992 = extractvalue {i64, i1} %t3991, 0
  %t3993 = extractvalue {i64, i1} %t3991, 1
  br i1 %t3993, label %fixslow907, label %fixmerge908
fixslow907:
  %t3994 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge908
fixmerge908:
  %t3995 = phi i64 [ %t3992, %fixfast906 ], [ %t3994, %fixslow907 ]
  %t3996 = musttail call fastcc i64 @"scheme.base:code_880"(i64 %self, i64 1, i64 %t3995, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3996
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3997 = icmp sge i64 %argc, 1
  br i1 %t3997, label %argok910, label %arityerr909
arityerr909:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok910:
  %t3998 = call ptr @rt_alloc_words(i64 8)
  %t3999 = getelementptr i64, ptr %t3998, i64 0
  store i64 %a0, ptr %t3999
  %t4000 = getelementptr i64, ptr %t3998, i64 1
  store i64 %a1, ptr %t4000
  %t4001 = getelementptr i64, ptr %t3998, i64 2
  store i64 %a2, ptr %t4001
  %t4002 = getelementptr i64, ptr %t3998, i64 3
  store i64 %a3, ptr %t4002
  %t4003 = getelementptr i64, ptr %t3998, i64 4
  store i64 %a4, ptr %t4003
  %t4004 = getelementptr i64, ptr %t3998, i64 5
  store i64 %a5, ptr %t4004
  %t4005 = getelementptr i64, ptr %t3998, i64 6
  store i64 %a6, ptr %t4005
  %t4006 = getelementptr i64, ptr %t3998, i64 7
  store i64 %a7, ptr %t4006
  %t4007 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3998, ptr %overflow)
  %t4008 = call i64 @rt_vector_length(i64 %a0)
  %t4009 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4009)
  %t4010 = and i64 %t4009, -8
  %t4011 = inttoptr i64 %t4010 to ptr
  %t4012 = load i64, ptr %t4011
  %t4013 = inttoptr i64 %t4012 to ptr
  %t4014 = call fastcc i64%t4013(i64 %t4009, i64 1, i64 %t4007, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4015 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4015)
  %t4016 = and i64 %t4015, -8
  %t4017 = inttoptr i64 %t4016 to ptr
  %t4018 = load i64, ptr %t4017
  %t4019 = inttoptr i64 %t4018 to ptr
  %t4020 = call fastcc i64%t4019(i64 %t4015, i64 2, i64 %t4007, i64 %t4008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4021 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4022 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4022)
  %t4023 = and i64 %t4022, -8
  %t4024 = inttoptr i64 %t4023 to ptr
  %t4025 = load i64, ptr %t4024
  %t4026 = inttoptr i64 %t4025 to ptr
  %t4027 = call fastcc i64%t4026(i64 %t4022, i64 4, i64 %t4021, i64 %t4014, i64 %t4020, i64 %t4008, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4028 = or i64 %t4020, %t4014
  %t4029 = and i64 %t4028, 7
  %t4030 = icmp eq i64 %t4029, 0
  br i1 %t4030, label %fixfast911, label %fixslow912
fixfast911:
  %t4031 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4020, i64 %t4014)
  %t4032 = extractvalue {i64, i1} %t4031, 0
  %t4033 = extractvalue {i64, i1} %t4031, 1
  br i1 %t4033, label %fixslow912, label %fixmerge913
fixslow912:
  %t4034 = call i64 @rt_sub(i64 %t4020, i64 %t4014)
  br label %fixmerge913
fixmerge913:
  %t4035 = phi i64 [ %t4032, %fixfast911 ], [ %t4034, %fixslow912 ]
  %t4036 = call i64 @rt_make_vector(i64 %t4035, i64 0)
  %t4037 = call ptr @rt_alloc_words(i64 6)
  %t4038 = ptrtoint ptr %t4037 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_880" to i64), ptr %t4037
  %t4039 = or i64 %t4038, 4
  %t4040 = getelementptr i64, ptr %t4037, i64 1
  store i64 %t4020, ptr %t4040
  %t4041 = getelementptr i64, ptr %t4037, i64 2
  store i64 %t4036, ptr %t4041
  %t4042 = getelementptr i64, ptr %t4037, i64 3
  store i64 %t4014, ptr %t4042
  %t4043 = getelementptr i64, ptr %t4037, i64 4
  store i64 %a0, ptr %t4043
  %t4044 = getelementptr i64, ptr %t4037, i64 5
  store i64 %t4039, ptr %t4044
  %t4045 = musttail call fastcc i64 @"scheme.base:code_880"(i64 %t4039, i64 1, i64 %t4014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4045
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4046 = call i64 @rt_vector_length(i64 %a0)
  %t4047 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4047)
  %t4048 = and i64 %t4047, -8
  %t4049 = inttoptr i64 %t4048 to ptr
  %t4050 = load i64, ptr %t4049
  %t4051 = inttoptr i64 %t4050 to ptr
  %t4052 = call fastcc i64%t4051(i64 %t4047, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4053 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4053)
  %t4054 = and i64 %t4053, -8
  %t4055 = inttoptr i64 %t4054 to ptr
  %t4056 = load i64, ptr %t4055
  %t4057 = inttoptr i64 %t4056 to ptr
  %t4058 = call fastcc i64%t4057(i64 %t4053, i64 2, i64 2, i64 %t4046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4059 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4060 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4060)
  %t4061 = and i64 %t4060, -8
  %t4062 = inttoptr i64 %t4061 to ptr
  %t4063 = load i64, ptr %t4062
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = call fastcc i64%t4064(i64 %t4060, i64 4, i64 %t4059, i64 %t4052, i64 %t4058, i64 %t4046, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4066 = or i64 %t4058, %t4052
  %t4067 = and i64 %t4066, 7
  %t4068 = icmp eq i64 %t4067, 0
  br i1 %t4068, label %fixfast914, label %fixslow915
fixfast914:
  %t4069 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4058, i64 %t4052)
  %t4070 = extractvalue {i64, i1} %t4069, 0
  %t4071 = extractvalue {i64, i1} %t4069, 1
  br i1 %t4071, label %fixslow915, label %fixmerge916
fixslow915:
  %t4072 = call i64 @rt_sub(i64 %t4058, i64 %t4052)
  br label %fixmerge916
fixmerge916:
  %t4073 = phi i64 [ %t4070, %fixfast914 ], [ %t4072, %fixslow915 ]
  %t4074 = call i64 @rt_make_vector(i64 %t4073, i64 0)
  %t4075 = call ptr @rt_alloc_words(i64 6)
  %t4076 = ptrtoint ptr %t4075 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_880" to i64), ptr %t4075
  %t4077 = or i64 %t4076, 4
  %t4078 = getelementptr i64, ptr %t4075, i64 1
  store i64 %t4058, ptr %t4078
  %t4079 = getelementptr i64, ptr %t4075, i64 2
  store i64 %t4074, ptr %t4079
  %t4080 = getelementptr i64, ptr %t4075, i64 3
  store i64 %t4052, ptr %t4080
  %t4081 = getelementptr i64, ptr %t4075, i64 4
  store i64 %a0, ptr %t4081
  %t4082 = getelementptr i64, ptr %t4075, i64 5
  store i64 %t4077, ptr %t4082
  %t4083 = musttail call fastcc i64 @"scheme.base:code_880"(i64 %t4077, i64 1, i64 %t4052, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4083
}

define fastcc i64 @"scheme.base:code_896"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4088 = icmp eq i64 %argc, 1
  br i1 %t4088, label %argok918, label %arityerr917
arityerr917:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok918:
  %t4089 = and i64 %self, -8
  %t4090 = inttoptr i64 %t4089 to ptr
  %t4091 = getelementptr i64, ptr %t4090, i64 1
  %t4092 = load i64, ptr %t4091
  %t4093 = or i64 %a0, %t4092
  %t4094 = and i64 %t4093, 7
  %t4095 = icmp eq i64 %t4094, 0
  br i1 %t4095, label %fixfast919, label %fixslow920
fixfast919:
  %t4096 = icmp eq i64 %a0, %t4092
  %t4097 = select i1 %t4096, i64 257, i64 1
  br label %fixmerge921
fixslow920:
  %t4098 = call i64 @rt_num_eq(i64 %a0, i64 %t4092)
  br label %fixmerge921
fixmerge921:
  %t4099 = phi i64 [ %t4097, %fixfast919 ], [ %t4098, %fixslow920 ]
  %t4100 = icmp ne i64 %t4099, 1
  br i1 %t4100, label %then922, label %else923
then922:
  %t4101 = and i64 %self, -8
  %t4102 = inttoptr i64 %t4101 to ptr
  %t4103 = getelementptr i64, ptr %t4102, i64 3
  %t4104 = load i64, ptr %t4103
  %t4105 = call i64 @rt_cdr(i64 %t4104)
  %t4106 = and i64 %self, -8
  %t4107 = inttoptr i64 %t4106 to ptr
  %t4108 = getelementptr i64, ptr %t4107, i64 4
  %t4109 = load i64, ptr %t4108
  %t4110 = and i64 %self, -8
  %t4111 = inttoptr i64 %t4110 to ptr
  %t4112 = getelementptr i64, ptr %t4111, i64 1
  %t4113 = load i64, ptr %t4112
  %t4114 = or i64 %t4109, %t4113
  %t4115 = and i64 %t4114, 7
  %t4116 = icmp eq i64 %t4115, 0
  br i1 %t4116, label %fixfast924, label %fixslow925
fixfast924:
  %t4117 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4109, i64 %t4113)
  %t4118 = extractvalue {i64, i1} %t4117, 0
  %t4119 = extractvalue {i64, i1} %t4117, 1
  br i1 %t4119, label %fixslow925, label %fixmerge926
fixslow925:
  %t4120 = call i64 @rt_add(i64 %t4109, i64 %t4113)
  br label %fixmerge926
fixmerge926:
  %t4121 = phi i64 [ %t4118, %fixfast924 ], [ %t4120, %fixslow925 ]
  %t4122 = and i64 %self, -8
  %t4123 = inttoptr i64 %t4122 to ptr
  %t4124 = getelementptr i64, ptr %t4123, i64 2
  %t4125 = load i64, ptr %t4124
  %t4126 = musttail call fastcc i64 @"scheme.base:code_894"(i64 %t4125, i64 2, i64 %t4105, i64 %t4121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4126
else923:
  %t4127 = and i64 %self, -8
  %t4128 = inttoptr i64 %t4127 to ptr
  %t4129 = getelementptr i64, ptr %t4128, i64 5
  %t4130 = load i64, ptr %t4129
  %t4131 = and i64 %self, -8
  %t4132 = inttoptr i64 %t4131 to ptr
  %t4133 = getelementptr i64, ptr %t4132, i64 4
  %t4134 = load i64, ptr %t4133
  %t4135 = or i64 %t4134, %a0
  %t4136 = and i64 %t4135, 7
  %t4137 = icmp eq i64 %t4136, 0
  br i1 %t4137, label %fixfast927, label %fixslow928
fixfast927:
  %t4138 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4134, i64 %a0)
  %t4139 = extractvalue {i64, i1} %t4138, 0
  %t4140 = extractvalue {i64, i1} %t4138, 1
  br i1 %t4140, label %fixslow928, label %fixmerge929
fixslow928:
  %t4141 = call i64 @rt_add(i64 %t4134, i64 %a0)
  br label %fixmerge929
fixmerge929:
  %t4142 = phi i64 [ %t4139, %fixfast927 ], [ %t4141, %fixslow928 ]
  %t4143 = and i64 %self, -8
  %t4144 = inttoptr i64 %t4143 to ptr
  %t4145 = getelementptr i64, ptr %t4144, i64 6
  %t4146 = load i64, ptr %t4145
  %t4147 = call i64 @rt_vector_ref(i64 %t4146, i64 %a0)
  %t4148 = call i64 @rt_vector_set(i64 %t4130, i64 %t4142, i64 %t4147)
  %t4149 = or i64 %a0, 8
  %t4150 = and i64 %t4149, 7
  %t4151 = icmp eq i64 %t4150, 0
  br i1 %t4151, label %fixfast930, label %fixslow931
fixfast930:
  %t4152 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4153 = extractvalue {i64, i1} %t4152, 0
  %t4154 = extractvalue {i64, i1} %t4152, 1
  br i1 %t4154, label %fixslow931, label %fixmerge932
fixslow931:
  %t4155 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge932
fixmerge932:
  %t4156 = phi i64 [ %t4153, %fixfast930 ], [ %t4155, %fixslow931 ]
  %t4157 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %self, i64 1, i64 %t4156, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4157
}

define fastcc i64 @"scheme.base:code_894"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4158 = icmp eq i64 %argc, 2
  br i1 %t4158, label %argok934, label %arityerr933
arityerr933:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok934:
  %t4159 = call i64 @rt_null_p(i64 %a0)
  %t4160 = icmp ne i64 %t4159, 1
  br i1 %t4160, label %then935, label %else936
then935:
  %t4161 = and i64 %self, -8
  %t4162 = inttoptr i64 %t4161 to ptr
  %t4163 = getelementptr i64, ptr %t4162, i64 1
  %t4164 = load i64, ptr %t4163
  ret i64 %t4164
else936:
  %t4165 = call i64 @rt_car(i64 %a0)
  %t4166 = call i64 @rt_vector_length(i64 %t4165)
  %t4167 = call ptr @rt_alloc_words(i64 8)
  %t4168 = ptrtoint ptr %t4167 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_896" to i64), ptr %t4167
  %t4169 = or i64 %t4168, 4
  %t4170 = getelementptr i64, ptr %t4167, i64 1
  store i64 %t4166, ptr %t4170
  %t4171 = and i64 %self, -8
  %t4172 = inttoptr i64 %t4171 to ptr
  %t4173 = getelementptr i64, ptr %t4172, i64 2
  %t4174 = load i64, ptr %t4173
  %t4175 = getelementptr i64, ptr %t4167, i64 2
  store i64 %t4174, ptr %t4175
  %t4176 = getelementptr i64, ptr %t4167, i64 3
  store i64 %a0, ptr %t4176
  %t4177 = getelementptr i64, ptr %t4167, i64 4
  store i64 %a1, ptr %t4177
  %t4178 = and i64 %self, -8
  %t4179 = inttoptr i64 %t4178 to ptr
  %t4180 = getelementptr i64, ptr %t4179, i64 1
  %t4181 = load i64, ptr %t4180
  %t4182 = getelementptr i64, ptr %t4167, i64 5
  store i64 %t4181, ptr %t4182
  %t4183 = getelementptr i64, ptr %t4167, i64 6
  store i64 %t4165, ptr %t4183
  %t4184 = getelementptr i64, ptr %t4167, i64 7
  store i64 %t4169, ptr %t4184
  %t4185 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %t4169, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4185
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4186 = icmp sge i64 %argc, 0
  br i1 %t4186, label %argok938, label %arityerr937
arityerr937:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok938:
  %t4187 = call ptr @rt_alloc_words(i64 8)
  %t4188 = getelementptr i64, ptr %t4187, i64 0
  store i64 %a0, ptr %t4188
  %t4189 = getelementptr i64, ptr %t4187, i64 1
  store i64 %a1, ptr %t4189
  %t4190 = getelementptr i64, ptr %t4187, i64 2
  store i64 %a2, ptr %t4190
  %t4191 = getelementptr i64, ptr %t4187, i64 3
  store i64 %a3, ptr %t4191
  %t4192 = getelementptr i64, ptr %t4187, i64 4
  store i64 %a4, ptr %t4192
  %t4193 = getelementptr i64, ptr %t4187, i64 5
  store i64 %a5, ptr %t4193
  %t4194 = getelementptr i64, ptr %t4187, i64 6
  store i64 %a6, ptr %t4194
  %t4195 = getelementptr i64, ptr %t4187, i64 7
  store i64 %a7, ptr %t4195
  %t4196 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t4187, ptr %overflow)
  %t4197 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4197)
  %t4198 = and i64 %t4197, -8
  %t4199 = inttoptr i64 %t4198 to ptr
  %t4200 = load i64, ptr %t4199
  %t4201 = inttoptr i64 %t4200 to ptr
  %t4202 = call fastcc i64%t4201(i64 %t4197, i64 1, i64 %t4196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4203 = call i64 @rt_make_vector(i64 %t4202, i64 0)
  %t4204 = call ptr @rt_alloc_words(i64 3)
  %t4205 = ptrtoint ptr %t4204 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_894" to i64), ptr %t4204
  %t4206 = or i64 %t4205, 4
  %t4207 = getelementptr i64, ptr %t4204, i64 1
  store i64 %t4203, ptr %t4207
  %t4208 = getelementptr i64, ptr %t4204, i64 2
  store i64 %t4206, ptr %t4208
  %t4209 = musttail call fastcc i64 @"scheme.base:code_894"(i64 %t4206, i64 2, i64 %t4196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4209
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4210 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4210)
  %t4211 = and i64 %t4210, -8
  %t4212 = inttoptr i64 %t4211 to ptr
  %t4213 = load i64, ptr %t4212
  %t4214 = inttoptr i64 %t4213 to ptr
  %t4215 = call fastcc i64%t4214(i64 %t4210, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4216 = call i64 @rt_make_vector(i64 %t4215, i64 0)
  %t4217 = call ptr @rt_alloc_words(i64 3)
  %t4218 = ptrtoint ptr %t4217 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_894" to i64), ptr %t4217
  %t4219 = or i64 %t4218, 4
  %t4220 = getelementptr i64, ptr %t4217, i64 1
  store i64 %t4216, ptr %t4220
  %t4221 = getelementptr i64, ptr %t4217, i64 2
  store i64 %t4219, ptr %t4221
  %t4222 = musttail call fastcc i64 @"scheme.base:code_894"(i64 %t4219, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4222
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4227 = icmp eq i64 %argc, 1
  br i1 %t4227, label %argok940, label %arityerr939
arityerr939:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok940:
  %t4228 = call i64 @rt_null_p(i64 %a0)
  %t4229 = icmp ne i64 %t4228, 1
  br i1 %t4229, label %then941, label %else942
then941:
  ret i64 0
else942:
  %t4230 = call i64 @rt_car(i64 %a0)
  %t4231 = call i64 @rt_vector_length(i64 %t4230)
  %t4232 = call i64 @rt_cdr(i64 %a0)
  %t4233 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4233)
  %t4234 = and i64 %t4233, -8
  %t4235 = inttoptr i64 %t4234 to ptr
  %t4236 = load i64, ptr %t4235
  %t4237 = inttoptr i64 %t4236 to ptr
  %t4238 = call fastcc i64%t4237(i64 %t4233, i64 1, i64 %t4232, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4239 = or i64 %t4231, %t4238
  %t4240 = and i64 %t4239, 7
  %t4241 = icmp eq i64 %t4240, 0
  br i1 %t4241, label %fixfast943, label %fixslow944
fixfast943:
  %t4242 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4231, i64 %t4238)
  %t4243 = extractvalue {i64, i1} %t4242, 0
  %t4244 = extractvalue {i64, i1} %t4242, 1
  br i1 %t4244, label %fixslow944, label %fixmerge945
fixslow944:
  %t4245 = call i64 @rt_add(i64 %t4231, i64 %t4238)
  br label %fixmerge945
fixmerge945:
  %t4246 = phi i64 [ %t4243, %fixfast943 ], [ %t4245, %fixslow944 ]
  ret i64 %t4246
}

define fastcc i64 @"scheme.base:code_911"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4251 = icmp eq i64 %argc, 1
  br i1 %t4251, label %argok947, label %arityerr946
arityerr946:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok947:
  %t4252 = and i64 %self, -8
  %t4253 = inttoptr i64 %t4252 to ptr
  %t4254 = getelementptr i64, ptr %t4253, i64 1
  %t4255 = load i64, ptr %t4254
  %t4256 = or i64 %a0, %t4255
  %t4257 = and i64 %t4256, 7
  %t4258 = icmp eq i64 %t4257, 0
  br i1 %t4258, label %fixfast948, label %fixslow949
fixfast948:
  %t4259 = icmp eq i64 %a0, %t4255
  %t4260 = select i1 %t4259, i64 257, i64 1
  br label %fixmerge950
fixslow949:
  %t4261 = call i64 @rt_num_eq(i64 %a0, i64 %t4255)
  br label %fixmerge950
fixmerge950:
  %t4262 = phi i64 [ %t4260, %fixfast948 ], [ %t4261, %fixslow949 ]
  %t4263 = icmp ne i64 %t4262, 1
  br i1 %t4263, label %then951, label %else952
then951:
  %t4264 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4264)
  %t4265 = and i64 %t4264, -8
  %t4266 = inttoptr i64 %t4265 to ptr
  %t4267 = load i64, ptr %t4266
  %t4268 = inttoptr i64 %t4267 to ptr
  %t4269 = musttail call fastcc i64 %t4268(i64 %t4264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4269
else952:
  %t4270 = and i64 %self, -8
  %t4271 = inttoptr i64 %t4270 to ptr
  %t4272 = getelementptr i64, ptr %t4271, i64 2
  %t4273 = load i64, ptr %t4272
  %t4274 = and i64 %self, -8
  %t4275 = inttoptr i64 %t4274 to ptr
  %t4276 = getelementptr i64, ptr %t4275, i64 3
  %t4277 = load i64, ptr %t4276
  %t4278 = call i64 @rt_vector_set(i64 %t4273, i64 %a0, i64 %t4277)
  %t4279 = or i64 %a0, 8
  %t4280 = and i64 %t4279, 7
  %t4281 = icmp eq i64 %t4280, 0
  br i1 %t4281, label %fixfast953, label %fixslow954
fixfast953:
  %t4282 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4283 = extractvalue {i64, i1} %t4282, 0
  %t4284 = extractvalue {i64, i1} %t4282, 1
  br i1 %t4284, label %fixslow954, label %fixmerge955
fixslow954:
  %t4285 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge955
fixmerge955:
  %t4286 = phi i64 [ %t4283, %fixfast953 ], [ %t4285, %fixslow954 ]
  %t4287 = musttail call fastcc i64 @"scheme.base:code_911"(i64 %self, i64 1, i64 %t4286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4287
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4288 = icmp sge i64 %argc, 2
  br i1 %t4288, label %argok957, label %arityerr956
arityerr956:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok957:
  %t4289 = call ptr @rt_alloc_words(i64 8)
  %t4290 = getelementptr i64, ptr %t4289, i64 0
  store i64 %a0, ptr %t4290
  %t4291 = getelementptr i64, ptr %t4289, i64 1
  store i64 %a1, ptr %t4291
  %t4292 = getelementptr i64, ptr %t4289, i64 2
  store i64 %a2, ptr %t4292
  %t4293 = getelementptr i64, ptr %t4289, i64 3
  store i64 %a3, ptr %t4293
  %t4294 = getelementptr i64, ptr %t4289, i64 4
  store i64 %a4, ptr %t4294
  %t4295 = getelementptr i64, ptr %t4289, i64 5
  store i64 %a5, ptr %t4295
  %t4296 = getelementptr i64, ptr %t4289, i64 6
  store i64 %a6, ptr %t4296
  %t4297 = getelementptr i64, ptr %t4289, i64 7
  store i64 %a7, ptr %t4297
  %t4298 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4289, ptr %overflow)
  %t4299 = call i64 @rt_vector_length(i64 %a0)
  %t4300 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4300)
  %t4301 = and i64 %t4300, -8
  %t4302 = inttoptr i64 %t4301 to ptr
  %t4303 = load i64, ptr %t4302
  %t4304 = inttoptr i64 %t4303 to ptr
  %t4305 = call fastcc i64%t4304(i64 %t4300, i64 1, i64 %t4298, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4306 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4306)
  %t4307 = and i64 %t4306, -8
  %t4308 = inttoptr i64 %t4307 to ptr
  %t4309 = load i64, ptr %t4308
  %t4310 = inttoptr i64 %t4309 to ptr
  %t4311 = call fastcc i64%t4310(i64 %t4306, i64 2, i64 %t4298, i64 %t4299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4312 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4313 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4313)
  %t4314 = and i64 %t4313, -8
  %t4315 = inttoptr i64 %t4314 to ptr
  %t4316 = load i64, ptr %t4315
  %t4317 = inttoptr i64 %t4316 to ptr
  %t4318 = call fastcc i64%t4317(i64 %t4313, i64 4, i64 %t4312, i64 %t4305, i64 %t4311, i64 %t4299, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4319 = call ptr @rt_alloc_words(i64 5)
  %t4320 = ptrtoint ptr %t4319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_911" to i64), ptr %t4319
  %t4321 = or i64 %t4320, 4
  %t4322 = getelementptr i64, ptr %t4319, i64 1
  store i64 %t4311, ptr %t4322
  %t4323 = getelementptr i64, ptr %t4319, i64 2
  store i64 %a0, ptr %t4323
  %t4324 = getelementptr i64, ptr %t4319, i64 3
  store i64 %a1, ptr %t4324
  %t4325 = getelementptr i64, ptr %t4319, i64 4
  store i64 %t4321, ptr %t4325
  %t4326 = musttail call fastcc i64 @"scheme.base:code_911"(i64 %t4321, i64 1, i64 %t4305, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4326
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4327 = call i64 @rt_vector_length(i64 %a0)
  %t4328 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4328)
  %t4329 = and i64 %t4328, -8
  %t4330 = inttoptr i64 %t4329 to ptr
  %t4331 = load i64, ptr %t4330
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = call fastcc i64%t4332(i64 %t4328, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4334 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4334)
  %t4335 = and i64 %t4334, -8
  %t4336 = inttoptr i64 %t4335 to ptr
  %t4337 = load i64, ptr %t4336
  %t4338 = inttoptr i64 %t4337 to ptr
  %t4339 = call fastcc i64%t4338(i64 %t4334, i64 2, i64 2, i64 %t4327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4340 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4341 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4341)
  %t4342 = and i64 %t4341, -8
  %t4343 = inttoptr i64 %t4342 to ptr
  %t4344 = load i64, ptr %t4343
  %t4345 = inttoptr i64 %t4344 to ptr
  %t4346 = call fastcc i64%t4345(i64 %t4341, i64 4, i64 %t4340, i64 %t4333, i64 %t4339, i64 %t4327, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4347 = call ptr @rt_alloc_words(i64 5)
  %t4348 = ptrtoint ptr %t4347 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_911" to i64), ptr %t4347
  %t4349 = or i64 %t4348, 4
  %t4350 = getelementptr i64, ptr %t4347, i64 1
  store i64 %t4339, ptr %t4350
  %t4351 = getelementptr i64, ptr %t4347, i64 2
  store i64 %a0, ptr %t4351
  %t4352 = getelementptr i64, ptr %t4347, i64 3
  store i64 %a1, ptr %t4352
  %t4353 = getelementptr i64, ptr %t4347, i64 4
  store i64 %t4349, ptr %t4353
  %t4354 = musttail call fastcc i64 @"scheme.base:code_911"(i64 %t4349, i64 1, i64 %t4333, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4354
}

define fastcc i64 @"scheme.base:code_931"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4359 = icmp eq i64 %argc, 1
  br i1 %t4359, label %argok959, label %arityerr958
arityerr958:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok959:
  %t4360 = or i64 %a0, 0
  %t4361 = and i64 %t4360, 7
  %t4362 = icmp eq i64 %t4361, 0
  br i1 %t4362, label %fixfast960, label %fixslow961
fixfast960:
  %t4363 = icmp slt i64 %a0, 0
  %t4364 = select i1 %t4363, i64 257, i64 1
  br label %fixmerge962
fixslow961:
  %t4365 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge962
fixmerge962:
  %t4366 = phi i64 [ %t4364, %fixfast960 ], [ %t4365, %fixslow961 ]
  %t4367 = icmp ne i64 %t4366, 1
  br i1 %t4367, label %then963, label %else964
then963:
  %t4368 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4368)
  %t4369 = and i64 %t4368, -8
  %t4370 = inttoptr i64 %t4369 to ptr
  %t4371 = load i64, ptr %t4370
  %t4372 = inttoptr i64 %t4371 to ptr
  %t4373 = musttail call fastcc i64 %t4372(i64 %t4368, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4373
else964:
  %t4374 = and i64 %self, -8
  %t4375 = inttoptr i64 %t4374 to ptr
  %t4376 = getelementptr i64, ptr %t4375, i64 1
  %t4377 = load i64, ptr %t4376
  %t4378 = and i64 %self, -8
  %t4379 = inttoptr i64 %t4378 to ptr
  %t4380 = getelementptr i64, ptr %t4379, i64 2
  %t4381 = load i64, ptr %t4380
  %t4382 = or i64 %t4381, %a0
  %t4383 = and i64 %t4382, 7
  %t4384 = icmp eq i64 %t4383, 0
  br i1 %t4384, label %fixfast965, label %fixslow966
fixfast965:
  %t4385 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4381, i64 %a0)
  %t4386 = extractvalue {i64, i1} %t4385, 0
  %t4387 = extractvalue {i64, i1} %t4385, 1
  br i1 %t4387, label %fixslow966, label %fixmerge967
fixslow966:
  %t4388 = call i64 @rt_add(i64 %t4381, i64 %a0)
  br label %fixmerge967
fixmerge967:
  %t4389 = phi i64 [ %t4386, %fixfast965 ], [ %t4388, %fixslow966 ]
  %t4390 = and i64 %self, -8
  %t4391 = inttoptr i64 %t4390 to ptr
  %t4392 = getelementptr i64, ptr %t4391, i64 3
  %t4393 = load i64, ptr %t4392
  %t4394 = and i64 %self, -8
  %t4395 = inttoptr i64 %t4394 to ptr
  %t4396 = getelementptr i64, ptr %t4395, i64 4
  %t4397 = load i64, ptr %t4396
  %t4398 = or i64 %t4397, %a0
  %t4399 = and i64 %t4398, 7
  %t4400 = icmp eq i64 %t4399, 0
  br i1 %t4400, label %fixfast968, label %fixslow969
fixfast968:
  %t4401 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4397, i64 %a0)
  %t4402 = extractvalue {i64, i1} %t4401, 0
  %t4403 = extractvalue {i64, i1} %t4401, 1
  br i1 %t4403, label %fixslow969, label %fixmerge970
fixslow969:
  %t4404 = call i64 @rt_add(i64 %t4397, i64 %a0)
  br label %fixmerge970
fixmerge970:
  %t4405 = phi i64 [ %t4402, %fixfast968 ], [ %t4404, %fixslow969 ]
  %t4406 = call i64 @rt_vector_ref(i64 %t4393, i64 %t4405)
  %t4407 = call i64 @rt_vector_set(i64 %t4377, i64 %t4389, i64 %t4406)
  %t4408 = or i64 %a0, 8
  %t4409 = and i64 %t4408, 7
  %t4410 = icmp eq i64 %t4409, 0
  br i1 %t4410, label %fixfast971, label %fixslow972
fixfast971:
  %t4411 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4412 = extractvalue {i64, i1} %t4411, 0
  %t4413 = extractvalue {i64, i1} %t4411, 1
  br i1 %t4413, label %fixslow972, label %fixmerge973
fixslow972:
  %t4414 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge973
fixmerge973:
  %t4415 = phi i64 [ %t4412, %fixfast971 ], [ %t4414, %fixslow972 ]
  %t4416 = musttail call fastcc i64 @"scheme.base:code_931"(i64 %self, i64 1, i64 %t4415, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4416
}

define fastcc i64 @"scheme.base:code_933"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4417 = icmp eq i64 %argc, 1
  br i1 %t4417, label %argok975, label %arityerr974
arityerr974:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok975:
  %t4418 = and i64 %self, -8
  %t4419 = inttoptr i64 %t4418 to ptr
  %t4420 = getelementptr i64, ptr %t4419, i64 1
  %t4421 = load i64, ptr %t4420
  %t4422 = and i64 %self, -8
  %t4423 = inttoptr i64 %t4422 to ptr
  %t4424 = getelementptr i64, ptr %t4423, i64 2
  %t4425 = load i64, ptr %t4424
  %t4426 = or i64 %t4421, %t4425
  %t4427 = and i64 %t4426, 7
  %t4428 = icmp eq i64 %t4427, 0
  br i1 %t4428, label %fixfast976, label %fixslow977
fixfast976:
  %t4429 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4421, i64 %t4425)
  %t4430 = extractvalue {i64, i1} %t4429, 0
  %t4431 = extractvalue {i64, i1} %t4429, 1
  br i1 %t4431, label %fixslow977, label %fixmerge978
fixslow977:
  %t4432 = call i64 @rt_sub(i64 %t4421, i64 %t4425)
  br label %fixmerge978
fixmerge978:
  %t4433 = phi i64 [ %t4430, %fixfast976 ], [ %t4432, %fixslow977 ]
  %t4434 = or i64 %a0, %t4433
  %t4435 = and i64 %t4434, 7
  %t4436 = icmp eq i64 %t4435, 0
  br i1 %t4436, label %fixfast979, label %fixslow980
fixfast979:
  %t4437 = icmp eq i64 %a0, %t4433
  %t4438 = select i1 %t4437, i64 257, i64 1
  br label %fixmerge981
fixslow980:
  %t4439 = call i64 @rt_num_eq(i64 %a0, i64 %t4433)
  br label %fixmerge981
fixmerge981:
  %t4440 = phi i64 [ %t4438, %fixfast979 ], [ %t4439, %fixslow980 ]
  %t4441 = icmp ne i64 %t4440, 1
  br i1 %t4441, label %then982, label %else983
then982:
  %t4442 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4442)
  %t4443 = and i64 %t4442, -8
  %t4444 = inttoptr i64 %t4443 to ptr
  %t4445 = load i64, ptr %t4444
  %t4446 = inttoptr i64 %t4445 to ptr
  %t4447 = musttail call fastcc i64 %t4446(i64 %t4442, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4447
else983:
  %t4448 = and i64 %self, -8
  %t4449 = inttoptr i64 %t4448 to ptr
  %t4450 = getelementptr i64, ptr %t4449, i64 3
  %t4451 = load i64, ptr %t4450
  %t4452 = and i64 %self, -8
  %t4453 = inttoptr i64 %t4452 to ptr
  %t4454 = getelementptr i64, ptr %t4453, i64 4
  %t4455 = load i64, ptr %t4454
  %t4456 = or i64 %t4455, %a0
  %t4457 = and i64 %t4456, 7
  %t4458 = icmp eq i64 %t4457, 0
  br i1 %t4458, label %fixfast984, label %fixslow985
fixfast984:
  %t4459 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4455, i64 %a0)
  %t4460 = extractvalue {i64, i1} %t4459, 0
  %t4461 = extractvalue {i64, i1} %t4459, 1
  br i1 %t4461, label %fixslow985, label %fixmerge986
fixslow985:
  %t4462 = call i64 @rt_add(i64 %t4455, i64 %a0)
  br label %fixmerge986
fixmerge986:
  %t4463 = phi i64 [ %t4460, %fixfast984 ], [ %t4462, %fixslow985 ]
  %t4464 = and i64 %self, -8
  %t4465 = inttoptr i64 %t4464 to ptr
  %t4466 = getelementptr i64, ptr %t4465, i64 5
  %t4467 = load i64, ptr %t4466
  %t4468 = and i64 %self, -8
  %t4469 = inttoptr i64 %t4468 to ptr
  %t4470 = getelementptr i64, ptr %t4469, i64 2
  %t4471 = load i64, ptr %t4470
  %t4472 = or i64 %t4471, %a0
  %t4473 = and i64 %t4472, 7
  %t4474 = icmp eq i64 %t4473, 0
  br i1 %t4474, label %fixfast987, label %fixslow988
fixfast987:
  %t4475 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4471, i64 %a0)
  %t4476 = extractvalue {i64, i1} %t4475, 0
  %t4477 = extractvalue {i64, i1} %t4475, 1
  br i1 %t4477, label %fixslow988, label %fixmerge989
fixslow988:
  %t4478 = call i64 @rt_add(i64 %t4471, i64 %a0)
  br label %fixmerge989
fixmerge989:
  %t4479 = phi i64 [ %t4476, %fixfast987 ], [ %t4478, %fixslow988 ]
  %t4480 = call i64 @rt_vector_ref(i64 %t4467, i64 %t4479)
  %t4481 = call i64 @rt_vector_set(i64 %t4451, i64 %t4463, i64 %t4480)
  %t4482 = or i64 %a0, 8
  %t4483 = and i64 %t4482, 7
  %t4484 = icmp eq i64 %t4483, 0
  br i1 %t4484, label %fixfast990, label %fixslow991
fixfast990:
  %t4485 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4486 = extractvalue {i64, i1} %t4485, 0
  %t4487 = extractvalue {i64, i1} %t4485, 1
  br i1 %t4487, label %fixslow991, label %fixmerge992
fixslow991:
  %t4488 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge992
fixmerge992:
  %t4489 = phi i64 [ %t4486, %fixfast990 ], [ %t4488, %fixslow991 ]
  %t4490 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %self, i64 1, i64 %t4489, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4490
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4491 = icmp sge i64 %argc, 3
  br i1 %t4491, label %argok994, label %arityerr993
arityerr993:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok994:
  %t4492 = call ptr @rt_alloc_words(i64 8)
  %t4493 = getelementptr i64, ptr %t4492, i64 0
  store i64 %a0, ptr %t4493
  %t4494 = getelementptr i64, ptr %t4492, i64 1
  store i64 %a1, ptr %t4494
  %t4495 = getelementptr i64, ptr %t4492, i64 2
  store i64 %a2, ptr %t4495
  %t4496 = getelementptr i64, ptr %t4492, i64 3
  store i64 %a3, ptr %t4496
  %t4497 = getelementptr i64, ptr %t4492, i64 4
  store i64 %a4, ptr %t4497
  %t4498 = getelementptr i64, ptr %t4492, i64 5
  store i64 %a5, ptr %t4498
  %t4499 = getelementptr i64, ptr %t4492, i64 6
  store i64 %a6, ptr %t4499
  %t4500 = getelementptr i64, ptr %t4492, i64 7
  store i64 %a7, ptr %t4500
  %t4501 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4492, ptr %overflow)
  %t4502 = call i64 @rt_vector_length(i64 %a2)
  %t4503 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4503)
  %t4504 = and i64 %t4503, -8
  %t4505 = inttoptr i64 %t4504 to ptr
  %t4506 = load i64, ptr %t4505
  %t4507 = inttoptr i64 %t4506 to ptr
  %t4508 = call fastcc i64%t4507(i64 %t4503, i64 1, i64 %t4501, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4509 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4509)
  %t4510 = and i64 %t4509, -8
  %t4511 = inttoptr i64 %t4510 to ptr
  %t4512 = load i64, ptr %t4511
  %t4513 = inttoptr i64 %t4512 to ptr
  %t4514 = call fastcc i64%t4513(i64 %t4509, i64 2, i64 %t4501, i64 %t4502, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4515 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4516 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4516)
  %t4517 = and i64 %t4516, -8
  %t4518 = inttoptr i64 %t4517 to ptr
  %t4519 = load i64, ptr %t4518
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = call fastcc i64%t4520(i64 %t4516, i64 4, i64 %t4515, i64 %t4508, i64 %t4514, i64 %t4502, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4522 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4523 = or i64 %t4514, %t4508
  %t4524 = and i64 %t4523, 7
  %t4525 = icmp eq i64 %t4524, 0
  br i1 %t4525, label %fixfast995, label %fixslow996
fixfast995:
  %t4526 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4514, i64 %t4508)
  %t4527 = extractvalue {i64, i1} %t4526, 0
  %t4528 = extractvalue {i64, i1} %t4526, 1
  br i1 %t4528, label %fixslow996, label %fixmerge997
fixslow996:
  %t4529 = call i64 @rt_sub(i64 %t4514, i64 %t4508)
  br label %fixmerge997
fixmerge997:
  %t4530 = phi i64 [ %t4527, %fixfast995 ], [ %t4529, %fixslow996 ]
  %t4531 = or i64 %a1, %t4530
  %t4532 = and i64 %t4531, 7
  %t4533 = icmp eq i64 %t4532, 0
  br i1 %t4533, label %fixfast998, label %fixslow999
fixfast998:
  %t4534 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4530)
  %t4535 = extractvalue {i64, i1} %t4534, 0
  %t4536 = extractvalue {i64, i1} %t4534, 1
  br i1 %t4536, label %fixslow999, label %fixmerge1000
fixslow999:
  %t4537 = call i64 @rt_add(i64 %a1, i64 %t4530)
  br label %fixmerge1000
fixmerge1000:
  %t4538 = phi i64 [ %t4535, %fixfast998 ], [ %t4537, %fixslow999 ]
  %t4539 = call i64 @rt_vector_length(i64 %a0)
  %t4540 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4540)
  %t4541 = and i64 %t4540, -8
  %t4542 = inttoptr i64 %t4541 to ptr
  %t4543 = load i64, ptr %t4542
  %t4544 = inttoptr i64 %t4543 to ptr
  %t4545 = call fastcc i64%t4544(i64 %t4540, i64 4, i64 %t4522, i64 %a1, i64 %t4538, i64 %t4539, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4546 = or i64 %t4508, %a1
  %t4547 = and i64 %t4546, 7
  %t4548 = icmp eq i64 %t4547, 0
  br i1 %t4548, label %fixfast1001, label %fixslow1002
fixfast1001:
  %t4549 = icmp slt i64 %t4508, %a1
  %t4550 = select i1 %t4549, i64 257, i64 1
  br label %fixmerge1003
fixslow1002:
  %t4551 = call i64 @rt_lt(i64 %t4508, i64 %a1)
  br label %fixmerge1003
fixmerge1003:
  %t4552 = phi i64 [ %t4550, %fixfast1001 ], [ %t4551, %fixslow1002 ]
  %t4553 = icmp ne i64 %t4552, 1
  br i1 %t4553, label %then1004, label %else1005
then1004:
  %t4554 = call ptr @rt_alloc_words(i64 6)
  %t4555 = ptrtoint ptr %t4554 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_931" to i64), ptr %t4554
  %t4556 = or i64 %t4555, 4
  %t4557 = getelementptr i64, ptr %t4554, i64 1
  store i64 %a0, ptr %t4557
  %t4558 = getelementptr i64, ptr %t4554, i64 2
  store i64 %a1, ptr %t4558
  %t4559 = getelementptr i64, ptr %t4554, i64 3
  store i64 %a2, ptr %t4559
  %t4560 = getelementptr i64, ptr %t4554, i64 4
  store i64 %t4508, ptr %t4560
  %t4561 = getelementptr i64, ptr %t4554, i64 5
  store i64 %t4556, ptr %t4561
  %t4562 = or i64 %t4514, %t4508
  %t4563 = and i64 %t4562, 7
  %t4564 = icmp eq i64 %t4563, 0
  br i1 %t4564, label %fixfast1006, label %fixslow1007
fixfast1006:
  %t4565 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4514, i64 %t4508)
  %t4566 = extractvalue {i64, i1} %t4565, 0
  %t4567 = extractvalue {i64, i1} %t4565, 1
  br i1 %t4567, label %fixslow1007, label %fixmerge1008
fixslow1007:
  %t4568 = call i64 @rt_sub(i64 %t4514, i64 %t4508)
  br label %fixmerge1008
fixmerge1008:
  %t4569 = phi i64 [ %t4566, %fixfast1006 ], [ %t4568, %fixslow1007 ]
  %t4570 = or i64 %t4569, 8
  %t4571 = and i64 %t4570, 7
  %t4572 = icmp eq i64 %t4571, 0
  br i1 %t4572, label %fixfast1009, label %fixslow1010
fixfast1009:
  %t4573 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4569, i64 8)
  %t4574 = extractvalue {i64, i1} %t4573, 0
  %t4575 = extractvalue {i64, i1} %t4573, 1
  br i1 %t4575, label %fixslow1010, label %fixmerge1011
fixslow1010:
  %t4576 = call i64 @rt_sub(i64 %t4569, i64 8)
  br label %fixmerge1011
fixmerge1011:
  %t4577 = phi i64 [ %t4574, %fixfast1009 ], [ %t4576, %fixslow1010 ]
  %t4578 = musttail call fastcc i64 @"scheme.base:code_931"(i64 %t4556, i64 1, i64 %t4577, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4578
else1005:
  %t4579 = call ptr @rt_alloc_words(i64 7)
  %t4580 = ptrtoint ptr %t4579 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4579
  %t4581 = or i64 %t4580, 4
  %t4582 = getelementptr i64, ptr %t4579, i64 1
  store i64 %t4514, ptr %t4582
  %t4583 = getelementptr i64, ptr %t4579, i64 2
  store i64 %t4508, ptr %t4583
  %t4584 = getelementptr i64, ptr %t4579, i64 3
  store i64 %a0, ptr %t4584
  %t4585 = getelementptr i64, ptr %t4579, i64 4
  store i64 %a1, ptr %t4585
  %t4586 = getelementptr i64, ptr %t4579, i64 5
  store i64 %a2, ptr %t4586
  %t4587 = getelementptr i64, ptr %t4579, i64 6
  store i64 %t4581, ptr %t4587
  %t4588 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4581, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4588
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4589 = call i64 @rt_vector_length(i64 %a2)
  %t4590 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4590)
  %t4591 = and i64 %t4590, -8
  %t4592 = inttoptr i64 %t4591 to ptr
  %t4593 = load i64, ptr %t4592
  %t4594 = inttoptr i64 %t4593 to ptr
  %t4595 = call fastcc i64%t4594(i64 %t4590, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4596 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4596)
  %t4597 = and i64 %t4596, -8
  %t4598 = inttoptr i64 %t4597 to ptr
  %t4599 = load i64, ptr %t4598
  %t4600 = inttoptr i64 %t4599 to ptr
  %t4601 = call fastcc i64%t4600(i64 %t4596, i64 2, i64 2, i64 %t4589, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4602 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4603 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4603)
  %t4604 = and i64 %t4603, -8
  %t4605 = inttoptr i64 %t4604 to ptr
  %t4606 = load i64, ptr %t4605
  %t4607 = inttoptr i64 %t4606 to ptr
  %t4608 = call fastcc i64%t4607(i64 %t4603, i64 4, i64 %t4602, i64 %t4595, i64 %t4601, i64 %t4589, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4609 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4610 = or i64 %t4601, %t4595
  %t4611 = and i64 %t4610, 7
  %t4612 = icmp eq i64 %t4611, 0
  br i1 %t4612, label %fixfast1012, label %fixslow1013
fixfast1012:
  %t4613 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4601, i64 %t4595)
  %t4614 = extractvalue {i64, i1} %t4613, 0
  %t4615 = extractvalue {i64, i1} %t4613, 1
  br i1 %t4615, label %fixslow1013, label %fixmerge1014
fixslow1013:
  %t4616 = call i64 @rt_sub(i64 %t4601, i64 %t4595)
  br label %fixmerge1014
fixmerge1014:
  %t4617 = phi i64 [ %t4614, %fixfast1012 ], [ %t4616, %fixslow1013 ]
  %t4618 = or i64 %a1, %t4617
  %t4619 = and i64 %t4618, 7
  %t4620 = icmp eq i64 %t4619, 0
  br i1 %t4620, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t4621 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4617)
  %t4622 = extractvalue {i64, i1} %t4621, 0
  %t4623 = extractvalue {i64, i1} %t4621, 1
  br i1 %t4623, label %fixslow1016, label %fixmerge1017
fixslow1016:
  %t4624 = call i64 @rt_add(i64 %a1, i64 %t4617)
  br label %fixmerge1017
fixmerge1017:
  %t4625 = phi i64 [ %t4622, %fixfast1015 ], [ %t4624, %fixslow1016 ]
  %t4626 = call i64 @rt_vector_length(i64 %a0)
  %t4627 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4627)
  %t4628 = and i64 %t4627, -8
  %t4629 = inttoptr i64 %t4628 to ptr
  %t4630 = load i64, ptr %t4629
  %t4631 = inttoptr i64 %t4630 to ptr
  %t4632 = call fastcc i64%t4631(i64 %t4627, i64 4, i64 %t4609, i64 %a1, i64 %t4625, i64 %t4626, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4633 = or i64 %t4595, %a1
  %t4634 = and i64 %t4633, 7
  %t4635 = icmp eq i64 %t4634, 0
  br i1 %t4635, label %fixfast1018, label %fixslow1019
fixfast1018:
  %t4636 = icmp slt i64 %t4595, %a1
  %t4637 = select i1 %t4636, i64 257, i64 1
  br label %fixmerge1020
fixslow1019:
  %t4638 = call i64 @rt_lt(i64 %t4595, i64 %a1)
  br label %fixmerge1020
fixmerge1020:
  %t4639 = phi i64 [ %t4637, %fixfast1018 ], [ %t4638, %fixslow1019 ]
  %t4640 = icmp ne i64 %t4639, 1
  br i1 %t4640, label %then1021, label %else1022
then1021:
  %t4641 = call ptr @rt_alloc_words(i64 6)
  %t4642 = ptrtoint ptr %t4641 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_931" to i64), ptr %t4641
  %t4643 = or i64 %t4642, 4
  %t4644 = getelementptr i64, ptr %t4641, i64 1
  store i64 %a0, ptr %t4644
  %t4645 = getelementptr i64, ptr %t4641, i64 2
  store i64 %a1, ptr %t4645
  %t4646 = getelementptr i64, ptr %t4641, i64 3
  store i64 %a2, ptr %t4646
  %t4647 = getelementptr i64, ptr %t4641, i64 4
  store i64 %t4595, ptr %t4647
  %t4648 = getelementptr i64, ptr %t4641, i64 5
  store i64 %t4643, ptr %t4648
  %t4649 = or i64 %t4601, %t4595
  %t4650 = and i64 %t4649, 7
  %t4651 = icmp eq i64 %t4650, 0
  br i1 %t4651, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t4652 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4601, i64 %t4595)
  %t4653 = extractvalue {i64, i1} %t4652, 0
  %t4654 = extractvalue {i64, i1} %t4652, 1
  br i1 %t4654, label %fixslow1024, label %fixmerge1025
fixslow1024:
  %t4655 = call i64 @rt_sub(i64 %t4601, i64 %t4595)
  br label %fixmerge1025
fixmerge1025:
  %t4656 = phi i64 [ %t4653, %fixfast1023 ], [ %t4655, %fixslow1024 ]
  %t4657 = or i64 %t4656, 8
  %t4658 = and i64 %t4657, 7
  %t4659 = icmp eq i64 %t4658, 0
  br i1 %t4659, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t4660 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4656, i64 8)
  %t4661 = extractvalue {i64, i1} %t4660, 0
  %t4662 = extractvalue {i64, i1} %t4660, 1
  br i1 %t4662, label %fixslow1027, label %fixmerge1028
fixslow1027:
  %t4663 = call i64 @rt_sub(i64 %t4656, i64 8)
  br label %fixmerge1028
fixmerge1028:
  %t4664 = phi i64 [ %t4661, %fixfast1026 ], [ %t4663, %fixslow1027 ]
  %t4665 = musttail call fastcc i64 @"scheme.base:code_931"(i64 %t4643, i64 1, i64 %t4664, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4665
else1022:
  %t4666 = call ptr @rt_alloc_words(i64 7)
  %t4667 = ptrtoint ptr %t4666 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4666
  %t4668 = or i64 %t4667, 4
  %t4669 = getelementptr i64, ptr %t4666, i64 1
  store i64 %t4601, ptr %t4669
  %t4670 = getelementptr i64, ptr %t4666, i64 2
  store i64 %t4595, ptr %t4670
  %t4671 = getelementptr i64, ptr %t4666, i64 3
  store i64 %a0, ptr %t4671
  %t4672 = getelementptr i64, ptr %t4666, i64 4
  store i64 %a1, ptr %t4672
  %t4673 = getelementptr i64, ptr %t4666, i64 5
  store i64 %a2, ptr %t4673
  %t4674 = getelementptr i64, ptr %t4666, i64 6
  store i64 %t4668, ptr %t4674
  %t4675 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4668, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4675
}

define fastcc i64 @"scheme.base:code_952"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4680 = icmp eq i64 %argc, 1
  br i1 %t4680, label %argok1030, label %arityerr1029
arityerr1029:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1030:
  %t4681 = and i64 %self, -8
  %t4682 = inttoptr i64 %t4681 to ptr
  %t4683 = getelementptr i64, ptr %t4682, i64 1
  %t4684 = load i64, ptr %t4683
  %t4685 = or i64 %a0, %t4684
  %t4686 = and i64 %t4685, 7
  %t4687 = icmp eq i64 %t4686, 0
  br i1 %t4687, label %fixfast1031, label %fixslow1032
fixfast1031:
  %t4688 = icmp eq i64 %a0, %t4684
  %t4689 = select i1 %t4688, i64 257, i64 1
  br label %fixmerge1033
fixslow1032:
  %t4690 = call i64 @rt_num_eq(i64 %a0, i64 %t4684)
  br label %fixmerge1033
fixmerge1033:
  %t4691 = phi i64 [ %t4689, %fixfast1031 ], [ %t4690, %fixslow1032 ]
  %t4692 = icmp ne i64 %t4691, 1
  br i1 %t4692, label %then1034, label %else1035
then1034:
  %t4693 = and i64 %self, -8
  %t4694 = inttoptr i64 %t4693 to ptr
  %t4695 = getelementptr i64, ptr %t4694, i64 2
  %t4696 = load i64, ptr %t4695
  ret i64 %t4696
else1035:
  %t4697 = and i64 %self, -8
  %t4698 = inttoptr i64 %t4697 to ptr
  %t4699 = getelementptr i64, ptr %t4698, i64 2
  %t4700 = load i64, ptr %t4699
  %t4701 = and i64 %self, -8
  %t4702 = inttoptr i64 %t4701 to ptr
  %t4703 = getelementptr i64, ptr %t4702, i64 4
  %t4704 = load i64, ptr %t4703
  %t4705 = call i64 @rt_vector_ref(i64 %t4704, i64 %a0)
  %t4706 = and i64 %self, -8
  %t4707 = inttoptr i64 %t4706 to ptr
  %t4708 = getelementptr i64, ptr %t4707, i64 3
  %t4709 = load i64, ptr %t4708
  call void @rt_check_callable(i64 %t4709)
  %t4710 = and i64 %t4709, -8
  %t4711 = inttoptr i64 %t4710 to ptr
  %t4712 = load i64, ptr %t4711
  %t4713 = inttoptr i64 %t4712 to ptr
  %t4714 = call fastcc i64%t4713(i64 %t4709, i64 1, i64 %t4705, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4715 = call i64 @rt_vector_set(i64 %t4700, i64 %a0, i64 %t4714)
  %t4716 = or i64 %a0, 8
  %t4717 = and i64 %t4716, 7
  %t4718 = icmp eq i64 %t4717, 0
  br i1 %t4718, label %fixfast1036, label %fixslow1037
fixfast1036:
  %t4719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4720 = extractvalue {i64, i1} %t4719, 0
  %t4721 = extractvalue {i64, i1} %t4719, 1
  br i1 %t4721, label %fixslow1037, label %fixmerge1038
fixslow1037:
  %t4722 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1038
fixmerge1038:
  %t4723 = phi i64 [ %t4720, %fixfast1036 ], [ %t4722, %fixslow1037 ]
  %t4724 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %self, i64 1, i64 %t4723, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4724
}

define fastcc i64 @"scheme.base:code_954"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4725 = icmp eq i64 %argc, 1
  br i1 %t4725, label %argok1040, label %arityerr1039
arityerr1039:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1040:
  %t4726 = and i64 %self, -8
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = getelementptr i64, ptr %t4727, i64 1
  %t4729 = load i64, ptr %t4728
  %t4730 = or i64 %a0, %t4729
  %t4731 = and i64 %t4730, 7
  %t4732 = icmp eq i64 %t4731, 0
  br i1 %t4732, label %fixfast1041, label %fixslow1042
fixfast1041:
  %t4733 = icmp eq i64 %a0, %t4729
  %t4734 = select i1 %t4733, i64 257, i64 1
  br label %fixmerge1043
fixslow1042:
  %t4735 = call i64 @rt_num_eq(i64 %a0, i64 %t4729)
  br label %fixmerge1043
fixmerge1043:
  %t4736 = phi i64 [ %t4734, %fixfast1041 ], [ %t4735, %fixslow1042 ]
  %t4737 = icmp ne i64 %t4736, 1
  br i1 %t4737, label %then1044, label %else1045
then1044:
  %t4738 = and i64 %self, -8
  %t4739 = inttoptr i64 %t4738 to ptr
  %t4740 = getelementptr i64, ptr %t4739, i64 2
  %t4741 = load i64, ptr %t4740
  ret i64 %t4741
else1045:
  %t4742 = and i64 %self, -8
  %t4743 = inttoptr i64 %t4742 to ptr
  %t4744 = getelementptr i64, ptr %t4743, i64 2
  %t4745 = load i64, ptr %t4744
  %t4746 = and i64 %self, -8
  %t4747 = inttoptr i64 %t4746 to ptr
  %t4748 = getelementptr i64, ptr %t4747, i64 4
  %t4749 = load i64, ptr %t4748
  %t4750 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4750)
  %t4751 = and i64 %t4750, -8
  %t4752 = inttoptr i64 %t4751 to ptr
  %t4753 = load i64, ptr %t4752
  %t4754 = inttoptr i64 %t4753 to ptr
  %t4755 = call fastcc i64%t4754(i64 %t4750, i64 2, i64 %t4749, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4756 = and i64 %self, -8
  %t4757 = inttoptr i64 %t4756 to ptr
  %t4758 = getelementptr i64, ptr %t4757, i64 3
  %t4759 = load i64, ptr %t4758
  call void @rt_check_callable(i64 %t4759)
  %t4760 = and i64 %t4759, -8
  %t4761 = inttoptr i64 %t4760 to ptr
  %t4762 = load i64, ptr %t4761
  %t4763 = inttoptr i64 %t4762 to ptr
  %t4764 = call i64 @rt_list_length(i64 %t4755)
  %t4765 = add i64 0, %t4764
  %t4766 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4755, i64 8)
  %t4778 = getelementptr i64, ptr %t4766, i64 0
  %t4770 = load i64, ptr %t4778
  %t4779 = getelementptr i64, ptr %t4766, i64 1
  %t4771 = load i64, ptr %t4779
  %t4780 = getelementptr i64, ptr %t4766, i64 2
  %t4772 = load i64, ptr %t4780
  %t4781 = getelementptr i64, ptr %t4766, i64 3
  %t4773 = load i64, ptr %t4781
  %t4782 = getelementptr i64, ptr %t4766, i64 4
  %t4774 = load i64, ptr %t4782
  %t4783 = getelementptr i64, ptr %t4766, i64 5
  %t4775 = load i64, ptr %t4783
  %t4784 = getelementptr i64, ptr %t4766, i64 6
  %t4776 = load i64, ptr %t4784
  %t4785 = getelementptr i64, ptr %t4766, i64 7
  %t4777 = load i64, ptr %t4785
  %t4767 = icmp sgt i64 %t4765, 8
  %t4768 = getelementptr i64, ptr %t4766, i64 8
  %t4769 = select i1 %t4767, ptr %t4768, ptr null
  %t4786 = call fastcc i64%t4763(i64 %t4759, i64 %t4765, i64 %t4770, i64 %t4771, i64 %t4772, i64 %t4773, i64 %t4774, i64 %t4775, i64 %t4776, i64 %t4777, ptr %t4769)
  %t4787 = call i64 @rt_vector_set(i64 %t4745, i64 %a0, i64 %t4786)
  %t4788 = or i64 %a0, 8
  %t4789 = and i64 %t4788, 7
  %t4790 = icmp eq i64 %t4789, 0
  br i1 %t4790, label %fixfast1046, label %fixslow1047
fixfast1046:
  %t4791 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4792 = extractvalue {i64, i1} %t4791, 0
  %t4793 = extractvalue {i64, i1} %t4791, 1
  br i1 %t4793, label %fixslow1047, label %fixmerge1048
fixslow1047:
  %t4794 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1048
fixmerge1048:
  %t4795 = phi i64 [ %t4792, %fixfast1046 ], [ %t4794, %fixslow1047 ]
  %t4796 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %self, i64 1, i64 %t4795, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4796
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4797 = icmp sge i64 %argc, 2
  br i1 %t4797, label %argok1050, label %arityerr1049
arityerr1049:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1050:
  %t4798 = call ptr @rt_alloc_words(i64 8)
  %t4799 = getelementptr i64, ptr %t4798, i64 0
  store i64 %a0, ptr %t4799
  %t4800 = getelementptr i64, ptr %t4798, i64 1
  store i64 %a1, ptr %t4800
  %t4801 = getelementptr i64, ptr %t4798, i64 2
  store i64 %a2, ptr %t4801
  %t4802 = getelementptr i64, ptr %t4798, i64 3
  store i64 %a3, ptr %t4802
  %t4803 = getelementptr i64, ptr %t4798, i64 4
  store i64 %a4, ptr %t4803
  %t4804 = getelementptr i64, ptr %t4798, i64 5
  store i64 %a5, ptr %t4804
  %t4805 = getelementptr i64, ptr %t4798, i64 6
  store i64 %a6, ptr %t4805
  %t4806 = getelementptr i64, ptr %t4798, i64 7
  store i64 %a7, ptr %t4806
  %t4807 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4798, ptr %overflow)
  %t4808 = call i64 @rt_null_p(i64 %t4807)
  %t4809 = icmp ne i64 %t4808, 1
  br i1 %t4809, label %then1051, label %else1052
then1051:
  %t4810 = call i64 @rt_vector_length(i64 %a1)
  %t4811 = call i64 @rt_make_vector(i64 %t4810, i64 0)
  %t4812 = call ptr @rt_alloc_words(i64 6)
  %t4813 = ptrtoint ptr %t4812 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4812
  %t4814 = or i64 %t4813, 4
  %t4815 = getelementptr i64, ptr %t4812, i64 1
  store i64 %t4810, ptr %t4815
  %t4816 = getelementptr i64, ptr %t4812, i64 2
  store i64 %t4811, ptr %t4816
  %t4817 = getelementptr i64, ptr %t4812, i64 3
  store i64 %a0, ptr %t4817
  %t4818 = getelementptr i64, ptr %t4812, i64 4
  store i64 %a1, ptr %t4818
  %t4819 = getelementptr i64, ptr %t4812, i64 5
  store i64 %t4814, ptr %t4819
  %t4820 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4814, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4820
else1052:
  %t4821 = call i64 @rt_cons(i64 %a1, i64 %t4807)
  %t4822 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4822)
  %t4823 = and i64 %t4822, -8
  %t4824 = inttoptr i64 %t4823 to ptr
  %t4825 = load i64, ptr %t4824
  %t4826 = inttoptr i64 %t4825 to ptr
  %t4827 = call fastcc i64%t4826(i64 %t4822, i64 1, i64 %t4821, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4828 = call i64 @rt_make_vector(i64 %t4827, i64 0)
  %t4829 = call ptr @rt_alloc_words(i64 6)
  %t4830 = ptrtoint ptr %t4829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4829
  %t4831 = or i64 %t4830, 4
  %t4832 = getelementptr i64, ptr %t4829, i64 1
  store i64 %t4827, ptr %t4832
  %t4833 = getelementptr i64, ptr %t4829, i64 2
  store i64 %t4828, ptr %t4833
  %t4834 = getelementptr i64, ptr %t4829, i64 3
  store i64 %a0, ptr %t4834
  %t4835 = getelementptr i64, ptr %t4829, i64 4
  store i64 %t4821, ptr %t4835
  %t4836 = getelementptr i64, ptr %t4829, i64 5
  store i64 %t4831, ptr %t4836
  %t4837 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4831, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4837
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4838 = call i64 @rt_null_p(i64 2)
  %t4839 = icmp ne i64 %t4838, 1
  br i1 %t4839, label %then1053, label %else1054
then1053:
  %t4840 = call i64 @rt_vector_length(i64 %a1)
  %t4841 = call i64 @rt_make_vector(i64 %t4840, i64 0)
  %t4842 = call ptr @rt_alloc_words(i64 6)
  %t4843 = ptrtoint ptr %t4842 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4842
  %t4844 = or i64 %t4843, 4
  %t4845 = getelementptr i64, ptr %t4842, i64 1
  store i64 %t4840, ptr %t4845
  %t4846 = getelementptr i64, ptr %t4842, i64 2
  store i64 %t4841, ptr %t4846
  %t4847 = getelementptr i64, ptr %t4842, i64 3
  store i64 %a0, ptr %t4847
  %t4848 = getelementptr i64, ptr %t4842, i64 4
  store i64 %a1, ptr %t4848
  %t4849 = getelementptr i64, ptr %t4842, i64 5
  store i64 %t4844, ptr %t4849
  %t4850 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4844, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4850
else1054:
  %t4851 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4852 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4852)
  %t4853 = and i64 %t4852, -8
  %t4854 = inttoptr i64 %t4853 to ptr
  %t4855 = load i64, ptr %t4854
  %t4856 = inttoptr i64 %t4855 to ptr
  %t4857 = call fastcc i64%t4856(i64 %t4852, i64 1, i64 %t4851, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4858 = call i64 @rt_make_vector(i64 %t4857, i64 0)
  %t4859 = call ptr @rt_alloc_words(i64 6)
  %t4860 = ptrtoint ptr %t4859 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4859
  %t4861 = or i64 %t4860, 4
  %t4862 = getelementptr i64, ptr %t4859, i64 1
  store i64 %t4857, ptr %t4862
  %t4863 = getelementptr i64, ptr %t4859, i64 2
  store i64 %t4858, ptr %t4863
  %t4864 = getelementptr i64, ptr %t4859, i64 3
  store i64 %a0, ptr %t4864
  %t4865 = getelementptr i64, ptr %t4859, i64 4
  store i64 %t4851, ptr %t4865
  %t4866 = getelementptr i64, ptr %t4859, i64 5
  store i64 %t4861, ptr %t4866
  %t4867 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4861, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4867
}

define fastcc i64 @"scheme.base:code_971"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4872 = icmp eq i64 %argc, 1
  br i1 %t4872, label %argok1056, label %arityerr1055
arityerr1055:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1056:
  %t4873 = and i64 %self, -8
  %t4874 = inttoptr i64 %t4873 to ptr
  %t4875 = getelementptr i64, ptr %t4874, i64 1
  %t4876 = load i64, ptr %t4875
  %t4877 = or i64 %a0, %t4876
  %t4878 = and i64 %t4877, 7
  %t4879 = icmp eq i64 %t4878, 0
  br i1 %t4879, label %fixfast1057, label %fixslow1058
fixfast1057:
  %t4880 = icmp eq i64 %a0, %t4876
  %t4881 = select i1 %t4880, i64 257, i64 1
  br label %fixmerge1059
fixslow1058:
  %t4882 = call i64 @rt_num_eq(i64 %a0, i64 %t4876)
  br label %fixmerge1059
fixmerge1059:
  %t4883 = phi i64 [ %t4881, %fixfast1057 ], [ %t4882, %fixslow1058 ]
  %t4884 = icmp ne i64 %t4883, 1
  br i1 %t4884, label %then1060, label %else1061
then1060:
  %t4885 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4885)
  %t4886 = and i64 %t4885, -8
  %t4887 = inttoptr i64 %t4886 to ptr
  %t4888 = load i64, ptr %t4887
  %t4889 = inttoptr i64 %t4888 to ptr
  %t4890 = musttail call fastcc i64 %t4889(i64 %t4885, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4890
else1061:
  %t4891 = and i64 %self, -8
  %t4892 = inttoptr i64 %t4891 to ptr
  %t4893 = getelementptr i64, ptr %t4892, i64 3
  %t4894 = load i64, ptr %t4893
  %t4895 = call i64 @rt_vector_ref(i64 %t4894, i64 %a0)
  %t4896 = and i64 %self, -8
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = getelementptr i64, ptr %t4897, i64 2
  %t4899 = load i64, ptr %t4898
  call void @rt_check_callable(i64 %t4899)
  %t4900 = and i64 %t4899, -8
  %t4901 = inttoptr i64 %t4900 to ptr
  %t4902 = load i64, ptr %t4901
  %t4903 = inttoptr i64 %t4902 to ptr
  %t4904 = call fastcc i64%t4903(i64 %t4899, i64 1, i64 %t4895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4905 = or i64 %a0, 8
  %t4906 = and i64 %t4905, 7
  %t4907 = icmp eq i64 %t4906, 0
  br i1 %t4907, label %fixfast1062, label %fixslow1063
fixfast1062:
  %t4908 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4909 = extractvalue {i64, i1} %t4908, 0
  %t4910 = extractvalue {i64, i1} %t4908, 1
  br i1 %t4910, label %fixslow1063, label %fixmerge1064
fixslow1063:
  %t4911 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1064
fixmerge1064:
  %t4912 = phi i64 [ %t4909, %fixfast1062 ], [ %t4911, %fixslow1063 ]
  %t4913 = musttail call fastcc i64 @"scheme.base:code_971"(i64 %self, i64 1, i64 %t4912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4913
}

define fastcc i64 @"scheme.base:code_973"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4914 = icmp eq i64 %argc, 1
  br i1 %t4914, label %argok1066, label %arityerr1065
arityerr1065:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1066:
  %t4915 = and i64 %self, -8
  %t4916 = inttoptr i64 %t4915 to ptr
  %t4917 = getelementptr i64, ptr %t4916, i64 1
  %t4918 = load i64, ptr %t4917
  %t4919 = or i64 %a0, %t4918
  %t4920 = and i64 %t4919, 7
  %t4921 = icmp eq i64 %t4920, 0
  br i1 %t4921, label %fixfast1067, label %fixslow1068
fixfast1067:
  %t4922 = icmp eq i64 %a0, %t4918
  %t4923 = select i1 %t4922, i64 257, i64 1
  br label %fixmerge1069
fixslow1068:
  %t4924 = call i64 @rt_num_eq(i64 %a0, i64 %t4918)
  br label %fixmerge1069
fixmerge1069:
  %t4925 = phi i64 [ %t4923, %fixfast1067 ], [ %t4924, %fixslow1068 ]
  %t4926 = icmp ne i64 %t4925, 1
  br i1 %t4926, label %then1070, label %else1071
then1070:
  %t4927 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4927)
  %t4928 = and i64 %t4927, -8
  %t4929 = inttoptr i64 %t4928 to ptr
  %t4930 = load i64, ptr %t4929
  %t4931 = inttoptr i64 %t4930 to ptr
  %t4932 = musttail call fastcc i64 %t4931(i64 %t4927, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4932
else1071:
  %t4933 = and i64 %self, -8
  %t4934 = inttoptr i64 %t4933 to ptr
  %t4935 = getelementptr i64, ptr %t4934, i64 3
  %t4936 = load i64, ptr %t4935
  %t4937 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4937)
  %t4938 = and i64 %t4937, -8
  %t4939 = inttoptr i64 %t4938 to ptr
  %t4940 = load i64, ptr %t4939
  %t4941 = inttoptr i64 %t4940 to ptr
  %t4942 = call fastcc i64%t4941(i64 %t4937, i64 2, i64 %t4936, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4943 = and i64 %self, -8
  %t4944 = inttoptr i64 %t4943 to ptr
  %t4945 = getelementptr i64, ptr %t4944, i64 2
  %t4946 = load i64, ptr %t4945
  call void @rt_check_callable(i64 %t4946)
  %t4947 = and i64 %t4946, -8
  %t4948 = inttoptr i64 %t4947 to ptr
  %t4949 = load i64, ptr %t4948
  %t4950 = inttoptr i64 %t4949 to ptr
  %t4951 = call i64 @rt_list_length(i64 %t4942)
  %t4952 = add i64 0, %t4951
  %t4953 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4942, i64 8)
  %t4965 = getelementptr i64, ptr %t4953, i64 0
  %t4957 = load i64, ptr %t4965
  %t4966 = getelementptr i64, ptr %t4953, i64 1
  %t4958 = load i64, ptr %t4966
  %t4967 = getelementptr i64, ptr %t4953, i64 2
  %t4959 = load i64, ptr %t4967
  %t4968 = getelementptr i64, ptr %t4953, i64 3
  %t4960 = load i64, ptr %t4968
  %t4969 = getelementptr i64, ptr %t4953, i64 4
  %t4961 = load i64, ptr %t4969
  %t4970 = getelementptr i64, ptr %t4953, i64 5
  %t4962 = load i64, ptr %t4970
  %t4971 = getelementptr i64, ptr %t4953, i64 6
  %t4963 = load i64, ptr %t4971
  %t4972 = getelementptr i64, ptr %t4953, i64 7
  %t4964 = load i64, ptr %t4972
  %t4954 = icmp sgt i64 %t4952, 8
  %t4955 = getelementptr i64, ptr %t4953, i64 8
  %t4956 = select i1 %t4954, ptr %t4955, ptr null
  %t4973 = call fastcc i64%t4950(i64 %t4946, i64 %t4952, i64 %t4957, i64 %t4958, i64 %t4959, i64 %t4960, i64 %t4961, i64 %t4962, i64 %t4963, i64 %t4964, ptr %t4956)
  %t4974 = or i64 %a0, 8
  %t4975 = and i64 %t4974, 7
  %t4976 = icmp eq i64 %t4975, 0
  br i1 %t4976, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t4977 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4978 = extractvalue {i64, i1} %t4977, 0
  %t4979 = extractvalue {i64, i1} %t4977, 1
  br i1 %t4979, label %fixslow1073, label %fixmerge1074
fixslow1073:
  %t4980 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1074
fixmerge1074:
  %t4981 = phi i64 [ %t4978, %fixfast1072 ], [ %t4980, %fixslow1073 ]
  %t4982 = musttail call fastcc i64 @"scheme.base:code_973"(i64 %self, i64 1, i64 %t4981, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4982
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4983 = icmp sge i64 %argc, 2
  br i1 %t4983, label %argok1076, label %arityerr1075
arityerr1075:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1076:
  %t4984 = call ptr @rt_alloc_words(i64 8)
  %t4985 = getelementptr i64, ptr %t4984, i64 0
  store i64 %a0, ptr %t4985
  %t4986 = getelementptr i64, ptr %t4984, i64 1
  store i64 %a1, ptr %t4986
  %t4987 = getelementptr i64, ptr %t4984, i64 2
  store i64 %a2, ptr %t4987
  %t4988 = getelementptr i64, ptr %t4984, i64 3
  store i64 %a3, ptr %t4988
  %t4989 = getelementptr i64, ptr %t4984, i64 4
  store i64 %a4, ptr %t4989
  %t4990 = getelementptr i64, ptr %t4984, i64 5
  store i64 %a5, ptr %t4990
  %t4991 = getelementptr i64, ptr %t4984, i64 6
  store i64 %a6, ptr %t4991
  %t4992 = getelementptr i64, ptr %t4984, i64 7
  store i64 %a7, ptr %t4992
  %t4993 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4984, ptr %overflow)
  %t4994 = call i64 @rt_null_p(i64 %t4993)
  %t4995 = icmp ne i64 %t4994, 1
  br i1 %t4995, label %then1077, label %else1078
then1077:
  %t4996 = call i64 @rt_vector_length(i64 %a1)
  %t4997 = call ptr @rt_alloc_words(i64 5)
  %t4998 = ptrtoint ptr %t4997 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_971" to i64), ptr %t4997
  %t4999 = or i64 %t4998, 4
  %t5000 = getelementptr i64, ptr %t4997, i64 1
  store i64 %t4996, ptr %t5000
  %t5001 = getelementptr i64, ptr %t4997, i64 2
  store i64 %a0, ptr %t5001
  %t5002 = getelementptr i64, ptr %t4997, i64 3
  store i64 %a1, ptr %t5002
  %t5003 = getelementptr i64, ptr %t4997, i64 4
  store i64 %t4999, ptr %t5003
  %t5004 = musttail call fastcc i64 @"scheme.base:code_971"(i64 %t4999, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5004
else1078:
  %t5005 = call i64 @rt_cons(i64 %a1, i64 %t4993)
  %t5006 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5006)
  %t5007 = and i64 %t5006, -8
  %t5008 = inttoptr i64 %t5007 to ptr
  %t5009 = load i64, ptr %t5008
  %t5010 = inttoptr i64 %t5009 to ptr
  %t5011 = call fastcc i64%t5010(i64 %t5006, i64 1, i64 %t5005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5012 = call ptr @rt_alloc_words(i64 5)
  %t5013 = ptrtoint ptr %t5012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_973" to i64), ptr %t5012
  %t5014 = or i64 %t5013, 4
  %t5015 = getelementptr i64, ptr %t5012, i64 1
  store i64 %t5011, ptr %t5015
  %t5016 = getelementptr i64, ptr %t5012, i64 2
  store i64 %a0, ptr %t5016
  %t5017 = getelementptr i64, ptr %t5012, i64 3
  store i64 %t5005, ptr %t5017
  %t5018 = getelementptr i64, ptr %t5012, i64 4
  store i64 %t5014, ptr %t5018
  %t5019 = musttail call fastcc i64 @"scheme.base:code_973"(i64 %t5014, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5019
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5020 = call i64 @rt_null_p(i64 2)
  %t5021 = icmp ne i64 %t5020, 1
  br i1 %t5021, label %then1079, label %else1080
then1079:
  %t5022 = call i64 @rt_vector_length(i64 %a1)
  %t5023 = call ptr @rt_alloc_words(i64 5)
  %t5024 = ptrtoint ptr %t5023 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_971" to i64), ptr %t5023
  %t5025 = or i64 %t5024, 4
  %t5026 = getelementptr i64, ptr %t5023, i64 1
  store i64 %t5022, ptr %t5026
  %t5027 = getelementptr i64, ptr %t5023, i64 2
  store i64 %a0, ptr %t5027
  %t5028 = getelementptr i64, ptr %t5023, i64 3
  store i64 %a1, ptr %t5028
  %t5029 = getelementptr i64, ptr %t5023, i64 4
  store i64 %t5025, ptr %t5029
  %t5030 = musttail call fastcc i64 @"scheme.base:code_971"(i64 %t5025, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5030
else1080:
  %t5031 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5032 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5032)
  %t5033 = and i64 %t5032, -8
  %t5034 = inttoptr i64 %t5033 to ptr
  %t5035 = load i64, ptr %t5034
  %t5036 = inttoptr i64 %t5035 to ptr
  %t5037 = call fastcc i64%t5036(i64 %t5032, i64 1, i64 %t5031, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5038 = call ptr @rt_alloc_words(i64 5)
  %t5039 = ptrtoint ptr %t5038 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_973" to i64), ptr %t5038
  %t5040 = or i64 %t5039, 4
  %t5041 = getelementptr i64, ptr %t5038, i64 1
  store i64 %t5037, ptr %t5041
  %t5042 = getelementptr i64, ptr %t5038, i64 2
  store i64 %a0, ptr %t5042
  %t5043 = getelementptr i64, ptr %t5038, i64 3
  store i64 %t5031, ptr %t5043
  %t5044 = getelementptr i64, ptr %t5038, i64 4
  store i64 %t5040, ptr %t5044
  %t5045 = musttail call fastcc i64 @"scheme.base:code_973"(i64 %t5040, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5045
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5050 = icmp eq i64 %argc, 1
  br i1 %t5050, label %argok1082, label %arityerr1081
arityerr1081:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1082:
  %t5051 = call i64 @rt_cdr(i64 %a0)
  %t5052 = call i64 @rt_null_p(i64 %t5051)
  %t5053 = icmp ne i64 %t5052, 1
  br i1 %t5053, label %then1083, label %else1084
then1083:
  %t5054 = call i64 @rt_car(i64 %a0)
  %t5055 = call i64 @rt_vector_length(i64 %t5054)
  ret i64 %t5055
else1084:
  %t5056 = call i64 @rt_car(i64 %a0)
  %t5057 = call i64 @rt_vector_length(i64 %t5056)
  %t5058 = call i64 @rt_cdr(i64 %a0)
  %t5059 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5059)
  %t5060 = and i64 %t5059, -8
  %t5061 = inttoptr i64 %t5060 to ptr
  %t5062 = load i64, ptr %t5061
  %t5063 = inttoptr i64 %t5062 to ptr
  %t5064 = call fastcc i64%t5063(i64 %t5059, i64 1, i64 %t5058, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5065 = or i64 %t5057, %t5064
  %t5066 = and i64 %t5065, 7
  %t5067 = icmp eq i64 %t5066, 0
  br i1 %t5067, label %fixfast1085, label %fixslow1086
fixfast1085:
  %t5068 = icmp slt i64 %t5057, %t5064
  %t5069 = select i1 %t5068, i64 257, i64 1
  br label %fixmerge1087
fixslow1086:
  %t5070 = call i64 @rt_lt(i64 %t5057, i64 %t5064)
  br label %fixmerge1087
fixmerge1087:
  %t5071 = phi i64 [ %t5069, %fixfast1085 ], [ %t5070, %fixslow1086 ]
  %t5072 = icmp ne i64 %t5071, 1
  br i1 %t5072, label %then1088, label %else1089
then1088:
  ret i64 %t5057
else1089:
  ret i64 %t5064
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5077 = icmp eq i64 %argc, 2
  br i1 %t5077, label %argok1091, label %arityerr1090
arityerr1090:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1091:
  %t5078 = call i64 @rt_null_p(i64 %a0)
  %t5079 = icmp ne i64 %t5078, 1
  br i1 %t5079, label %then1092, label %else1093
then1092:
  ret i64 2
else1093:
  %t5080 = call i64 @rt_car(i64 %a0)
  %t5081 = call i64 @rt_vector_ref(i64 %t5080, i64 %a1)
  %t5082 = call i64 @rt_cdr(i64 %a0)
  %t5083 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5083)
  %t5084 = and i64 %t5083, -8
  %t5085 = inttoptr i64 %t5084 to ptr
  %t5086 = load i64, ptr %t5085
  %t5087 = inttoptr i64 %t5086 to ptr
  %t5088 = call fastcc i64%t5087(i64 %t5083, i64 2, i64 %t5082, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5089 = call i64 @rt_cons(i64 %t5081, i64 %t5088)
  ret i64 %t5089
}

define fastcc i64 @"scheme.base:code_995"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5094 = icmp eq i64 %argc, 1
  br i1 %t5094, label %argok1095, label %arityerr1094
arityerr1094:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1095:
  %t5095 = and i64 %self, -8
  %t5096 = inttoptr i64 %t5095 to ptr
  %t5097 = getelementptr i64, ptr %t5096, i64 1
  %t5098 = load i64, ptr %t5097
  %t5099 = or i64 %a0, %t5098
  %t5100 = and i64 %t5099, 7
  %t5101 = icmp eq i64 %t5100, 0
  br i1 %t5101, label %fixfast1096, label %fixslow1097
fixfast1096:
  %t5102 = icmp eq i64 %a0, %t5098
  %t5103 = select i1 %t5102, i64 257, i64 1
  br label %fixmerge1098
fixslow1097:
  %t5104 = call i64 @rt_num_eq(i64 %a0, i64 %t5098)
  br label %fixmerge1098
fixmerge1098:
  %t5105 = phi i64 [ %t5103, %fixfast1096 ], [ %t5104, %fixslow1097 ]
  %t5106 = icmp ne i64 %t5105, 1
  br i1 %t5106, label %then1099, label %else1100
then1099:
  %t5107 = and i64 %self, -8
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = getelementptr i64, ptr %t5108, i64 2
  %t5110 = load i64, ptr %t5109
  ret i64 %t5110
else1100:
  %t5111 = and i64 %self, -8
  %t5112 = inttoptr i64 %t5111 to ptr
  %t5113 = getelementptr i64, ptr %t5112, i64 2
  %t5114 = load i64, ptr %t5113
  %t5115 = and i64 %self, -8
  %t5116 = inttoptr i64 %t5115 to ptr
  %t5117 = getelementptr i64, ptr %t5116, i64 3
  %t5118 = load i64, ptr %t5117
  %t5119 = or i64 %a0, %t5118
  %t5120 = and i64 %t5119, 7
  %t5121 = icmp eq i64 %t5120, 0
  br i1 %t5121, label %fixfast1101, label %fixslow1102
fixfast1101:
  %t5122 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5118)
  %t5123 = extractvalue {i64, i1} %t5122, 0
  %t5124 = extractvalue {i64, i1} %t5122, 1
  br i1 %t5124, label %fixslow1102, label %fixmerge1103
fixslow1102:
  %t5125 = call i64 @rt_sub(i64 %a0, i64 %t5118)
  br label %fixmerge1103
fixmerge1103:
  %t5126 = phi i64 [ %t5123, %fixfast1101 ], [ %t5125, %fixslow1102 ]
  %t5127 = and i64 %self, -8
  %t5128 = inttoptr i64 %t5127 to ptr
  %t5129 = getelementptr i64, ptr %t5128, i64 4
  %t5130 = load i64, ptr %t5129
  %t5131 = call i64 @rt_string_ref(i64 %t5130, i64 %a0)
  %t5132 = call i64 @rt_vector_set(i64 %t5114, i64 %t5126, i64 %t5131)
  %t5133 = or i64 %a0, 8
  %t5134 = and i64 %t5133, 7
  %t5135 = icmp eq i64 %t5134, 0
  br i1 %t5135, label %fixfast1104, label %fixslow1105
fixfast1104:
  %t5136 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5137 = extractvalue {i64, i1} %t5136, 0
  %t5138 = extractvalue {i64, i1} %t5136, 1
  br i1 %t5138, label %fixslow1105, label %fixmerge1106
fixslow1105:
  %t5139 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1106
fixmerge1106:
  %t5140 = phi i64 [ %t5137, %fixfast1104 ], [ %t5139, %fixslow1105 ]
  %t5141 = musttail call fastcc i64 @"scheme.base:code_995"(i64 %self, i64 1, i64 %t5140, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5141
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5142 = icmp sge i64 %argc, 1
  br i1 %t5142, label %argok1108, label %arityerr1107
arityerr1107:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1108:
  %t5143 = call ptr @rt_alloc_words(i64 8)
  %t5144 = getelementptr i64, ptr %t5143, i64 0
  store i64 %a0, ptr %t5144
  %t5145 = getelementptr i64, ptr %t5143, i64 1
  store i64 %a1, ptr %t5145
  %t5146 = getelementptr i64, ptr %t5143, i64 2
  store i64 %a2, ptr %t5146
  %t5147 = getelementptr i64, ptr %t5143, i64 3
  store i64 %a3, ptr %t5147
  %t5148 = getelementptr i64, ptr %t5143, i64 4
  store i64 %a4, ptr %t5148
  %t5149 = getelementptr i64, ptr %t5143, i64 5
  store i64 %a5, ptr %t5149
  %t5150 = getelementptr i64, ptr %t5143, i64 6
  store i64 %a6, ptr %t5150
  %t5151 = getelementptr i64, ptr %t5143, i64 7
  store i64 %a7, ptr %t5151
  %t5152 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5143, ptr %overflow)
  %t5153 = call i64 @rt_string_length(i64 %a0)
  %t5154 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5154)
  %t5155 = and i64 %t5154, -8
  %t5156 = inttoptr i64 %t5155 to ptr
  %t5157 = load i64, ptr %t5156
  %t5158 = inttoptr i64 %t5157 to ptr
  %t5159 = call fastcc i64%t5158(i64 %t5154, i64 1, i64 %t5152, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5160 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5160)
  %t5161 = and i64 %t5160, -8
  %t5162 = inttoptr i64 %t5161 to ptr
  %t5163 = load i64, ptr %t5162
  %t5164 = inttoptr i64 %t5163 to ptr
  %t5165 = call fastcc i64%t5164(i64 %t5160, i64 2, i64 %t5152, i64 %t5153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5166 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5167 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5167)
  %t5168 = and i64 %t5167, -8
  %t5169 = inttoptr i64 %t5168 to ptr
  %t5170 = load i64, ptr %t5169
  %t5171 = inttoptr i64 %t5170 to ptr
  %t5172 = call fastcc i64%t5171(i64 %t5167, i64 4, i64 %t5166, i64 %t5159, i64 %t5165, i64 %t5153, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5173 = or i64 %t5165, %t5159
  %t5174 = and i64 %t5173, 7
  %t5175 = icmp eq i64 %t5174, 0
  br i1 %t5175, label %fixfast1109, label %fixslow1110
fixfast1109:
  %t5176 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5165, i64 %t5159)
  %t5177 = extractvalue {i64, i1} %t5176, 0
  %t5178 = extractvalue {i64, i1} %t5176, 1
  br i1 %t5178, label %fixslow1110, label %fixmerge1111
fixslow1110:
  %t5179 = call i64 @rt_sub(i64 %t5165, i64 %t5159)
  br label %fixmerge1111
fixmerge1111:
  %t5180 = phi i64 [ %t5177, %fixfast1109 ], [ %t5179, %fixslow1110 ]
  %t5181 = call i64 @rt_make_vector(i64 %t5180, i64 0)
  %t5182 = call ptr @rt_alloc_words(i64 6)
  %t5183 = ptrtoint ptr %t5182 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_995" to i64), ptr %t5182
  %t5184 = or i64 %t5183, 4
  %t5185 = getelementptr i64, ptr %t5182, i64 1
  store i64 %t5165, ptr %t5185
  %t5186 = getelementptr i64, ptr %t5182, i64 2
  store i64 %t5181, ptr %t5186
  %t5187 = getelementptr i64, ptr %t5182, i64 3
  store i64 %t5159, ptr %t5187
  %t5188 = getelementptr i64, ptr %t5182, i64 4
  store i64 %a0, ptr %t5188
  %t5189 = getelementptr i64, ptr %t5182, i64 5
  store i64 %t5184, ptr %t5189
  %t5190 = musttail call fastcc i64 @"scheme.base:code_995"(i64 %t5184, i64 1, i64 %t5159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5190
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5191 = call i64 @rt_string_length(i64 %a0)
  %t5192 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5192)
  %t5193 = and i64 %t5192, -8
  %t5194 = inttoptr i64 %t5193 to ptr
  %t5195 = load i64, ptr %t5194
  %t5196 = inttoptr i64 %t5195 to ptr
  %t5197 = call fastcc i64%t5196(i64 %t5192, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5198 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5198)
  %t5199 = and i64 %t5198, -8
  %t5200 = inttoptr i64 %t5199 to ptr
  %t5201 = load i64, ptr %t5200
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = call fastcc i64%t5202(i64 %t5198, i64 2, i64 2, i64 %t5191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5204 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5205 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5205)
  %t5206 = and i64 %t5205, -8
  %t5207 = inttoptr i64 %t5206 to ptr
  %t5208 = load i64, ptr %t5207
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = call fastcc i64%t5209(i64 %t5205, i64 4, i64 %t5204, i64 %t5197, i64 %t5203, i64 %t5191, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5211 = or i64 %t5203, %t5197
  %t5212 = and i64 %t5211, 7
  %t5213 = icmp eq i64 %t5212, 0
  br i1 %t5213, label %fixfast1112, label %fixslow1113
fixfast1112:
  %t5214 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5203, i64 %t5197)
  %t5215 = extractvalue {i64, i1} %t5214, 0
  %t5216 = extractvalue {i64, i1} %t5214, 1
  br i1 %t5216, label %fixslow1113, label %fixmerge1114
fixslow1113:
  %t5217 = call i64 @rt_sub(i64 %t5203, i64 %t5197)
  br label %fixmerge1114
fixmerge1114:
  %t5218 = phi i64 [ %t5215, %fixfast1112 ], [ %t5217, %fixslow1113 ]
  %t5219 = call i64 @rt_make_vector(i64 %t5218, i64 0)
  %t5220 = call ptr @rt_alloc_words(i64 6)
  %t5221 = ptrtoint ptr %t5220 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_995" to i64), ptr %t5220
  %t5222 = or i64 %t5221, 4
  %t5223 = getelementptr i64, ptr %t5220, i64 1
  store i64 %t5203, ptr %t5223
  %t5224 = getelementptr i64, ptr %t5220, i64 2
  store i64 %t5219, ptr %t5224
  %t5225 = getelementptr i64, ptr %t5220, i64 3
  store i64 %t5197, ptr %t5225
  %t5226 = getelementptr i64, ptr %t5220, i64 4
  store i64 %a0, ptr %t5226
  %t5227 = getelementptr i64, ptr %t5220, i64 5
  store i64 %t5222, ptr %t5227
  %t5228 = musttail call fastcc i64 @"scheme.base:code_995"(i64 %t5222, i64 1, i64 %t5197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5228
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5233 = icmp sge i64 %argc, 1
  br i1 %t5233, label %argok1116, label %arityerr1115
arityerr1115:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1116:
  %t5234 = call ptr @rt_alloc_words(i64 8)
  %t5235 = getelementptr i64, ptr %t5234, i64 0
  store i64 %a0, ptr %t5235
  %t5236 = getelementptr i64, ptr %t5234, i64 1
  store i64 %a1, ptr %t5236
  %t5237 = getelementptr i64, ptr %t5234, i64 2
  store i64 %a2, ptr %t5237
  %t5238 = getelementptr i64, ptr %t5234, i64 3
  store i64 %a3, ptr %t5238
  %t5239 = getelementptr i64, ptr %t5234, i64 4
  store i64 %a4, ptr %t5239
  %t5240 = getelementptr i64, ptr %t5234, i64 5
  store i64 %a5, ptr %t5240
  %t5241 = getelementptr i64, ptr %t5234, i64 6
  store i64 %a6, ptr %t5241
  %t5242 = getelementptr i64, ptr %t5234, i64 7
  store i64 %a7, ptr %t5242
  %t5243 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5234, ptr %overflow)
  %t5244 = call i64 @rt_vector_length(i64 %a0)
  %t5245 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5245)
  %t5246 = and i64 %t5245, -8
  %t5247 = inttoptr i64 %t5246 to ptr
  %t5248 = load i64, ptr %t5247
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = call fastcc i64%t5249(i64 %t5245, i64 1, i64 %t5243, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5251 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5251)
  %t5252 = and i64 %t5251, -8
  %t5253 = inttoptr i64 %t5252 to ptr
  %t5254 = load i64, ptr %t5253
  %t5255 = inttoptr i64 %t5254 to ptr
  %t5256 = call fastcc i64%t5255(i64 %t5251, i64 2, i64 %t5243, i64 %t5244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5257 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5258 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5258)
  %t5259 = and i64 %t5258, -8
  %t5260 = inttoptr i64 %t5259 to ptr
  %t5261 = load i64, ptr %t5260
  %t5262 = inttoptr i64 %t5261 to ptr
  %t5263 = call fastcc i64%t5262(i64 %t5258, i64 4, i64 %t5257, i64 %t5250, i64 %t5256, i64 %t5244, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5264 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5264)
  %t5265 = and i64 %t5264, -8
  %t5266 = inttoptr i64 %t5265 to ptr
  %t5267 = load i64, ptr %t5266
  %t5268 = inttoptr i64 %t5267 to ptr
  %t5269 = call fastcc i64%t5268(i64 %t5264, i64 3, i64 %a0, i64 %t5250, i64 %t5256, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5270 = call i64 @rt_list_to_string(i64 %t5269)
  ret i64 %t5270
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5271 = call i64 @rt_vector_length(i64 %a0)
  %t5272 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5272)
  %t5273 = and i64 %t5272, -8
  %t5274 = inttoptr i64 %t5273 to ptr
  %t5275 = load i64, ptr %t5274
  %t5276 = inttoptr i64 %t5275 to ptr
  %t5277 = call fastcc i64%t5276(i64 %t5272, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5278 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5278)
  %t5279 = and i64 %t5278, -8
  %t5280 = inttoptr i64 %t5279 to ptr
  %t5281 = load i64, ptr %t5280
  %t5282 = inttoptr i64 %t5281 to ptr
  %t5283 = call fastcc i64%t5282(i64 %t5278, i64 2, i64 2, i64 %t5271, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5284 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5285 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5285)
  %t5286 = and i64 %t5285, -8
  %t5287 = inttoptr i64 %t5286 to ptr
  %t5288 = load i64, ptr %t5287
  %t5289 = inttoptr i64 %t5288 to ptr
  %t5290 = call fastcc i64%t5289(i64 %t5285, i64 4, i64 %t5284, i64 %t5277, i64 %t5283, i64 %t5271, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5291 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5291)
  %t5292 = and i64 %t5291, -8
  %t5293 = inttoptr i64 %t5292 to ptr
  %t5294 = load i64, ptr %t5293
  %t5295 = inttoptr i64 %t5294 to ptr
  %t5296 = call fastcc i64%t5295(i64 %t5291, i64 3, i64 %a0, i64 %t5277, i64 %t5283, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5297 = call i64 @rt_list_to_string(i64 %t5296)
  ret i64 %t5297
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5302 = icmp sge i64 %argc, 2
  br i1 %t5302, label %argok1118, label %arityerr1117
arityerr1117:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1118:
  %t5303 = call ptr @rt_alloc_words(i64 8)
  %t5304 = getelementptr i64, ptr %t5303, i64 0
  store i64 %a0, ptr %t5304
  %t5305 = getelementptr i64, ptr %t5303, i64 1
  store i64 %a1, ptr %t5305
  %t5306 = getelementptr i64, ptr %t5303, i64 2
  store i64 %a2, ptr %t5306
  %t5307 = getelementptr i64, ptr %t5303, i64 3
  store i64 %a3, ptr %t5307
  %t5308 = getelementptr i64, ptr %t5303, i64 4
  store i64 %a4, ptr %t5308
  %t5309 = getelementptr i64, ptr %t5303, i64 5
  store i64 %a5, ptr %t5309
  %t5310 = getelementptr i64, ptr %t5303, i64 6
  store i64 %a6, ptr %t5310
  %t5311 = getelementptr i64, ptr %t5303, i64 7
  store i64 %a7, ptr %t5311
  %t5312 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5303, ptr %overflow)
  %t5313 = call i64 @rt_null_p(i64 %t5312)
  %t5314 = icmp ne i64 %t5313, 1
  br i1 %t5314, label %then1119, label %else1120
then1119:
  %t5315 = load i64, ptr @"scheme.base:string->list"
  call void @rt_check_callable(i64 %t5315)
  %t5316 = and i64 %t5315, -8
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = load i64, ptr %t5317
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = call fastcc i64%t5319(i64 %t5315, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5321 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5321)
  %t5322 = and i64 %t5321, -8
  %t5323 = inttoptr i64 %t5322 to ptr
  %t5324 = load i64, ptr %t5323
  %t5325 = inttoptr i64 %t5324 to ptr
  %t5326 = call fastcc i64%t5325(i64 %t5321, i64 2, i64 %a0, i64 %t5320, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5327 = call i64 @rt_list_to_string(i64 %t5326)
  ret i64 %t5327
else1120:
  %t5328 = call i64 @rt_cons(i64 %a1, i64 %t5312)
  %t5329 = load i64, ptr @"scheme.base:str-mapn"
  call void @rt_check_callable(i64 %t5329)
  %t5330 = and i64 %t5329, -8
  %t5331 = inttoptr i64 %t5330 to ptr
  %t5332 = load i64, ptr %t5331
  %t5333 = inttoptr i64 %t5332 to ptr
  %t5334 = call fastcc i64%t5333(i64 %t5329, i64 2, i64 %a0, i64 %t5328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5335 = call i64 @rt_list_to_string(i64 %t5334)
  ret i64 %t5335
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5336 = call i64 @rt_null_p(i64 2)
  %t5337 = icmp ne i64 %t5336, 1
  br i1 %t5337, label %then1121, label %else1122
then1121:
  %t5338 = load i64, ptr @"scheme.base:string->list"
  call void @rt_check_callable(i64 %t5338)
  %t5339 = and i64 %t5338, -8
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = load i64, ptr %t5340
  %t5342 = inttoptr i64 %t5341 to ptr
  %t5343 = call fastcc i64%t5342(i64 %t5338, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5344 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5344)
  %t5345 = and i64 %t5344, -8
  %t5346 = inttoptr i64 %t5345 to ptr
  %t5347 = load i64, ptr %t5346
  %t5348 = inttoptr i64 %t5347 to ptr
  %t5349 = call fastcc i64%t5348(i64 %t5344, i64 2, i64 %a0, i64 %t5343, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5350 = call i64 @rt_list_to_string(i64 %t5349)
  ret i64 %t5350
else1122:
  %t5351 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5352 = load i64, ptr @"scheme.base:str-mapn"
  call void @rt_check_callable(i64 %t5352)
  %t5353 = and i64 %t5352, -8
  %t5354 = inttoptr i64 %t5353 to ptr
  %t5355 = load i64, ptr %t5354
  %t5356 = inttoptr i64 %t5355 to ptr
  %t5357 = call fastcc i64%t5356(i64 %t5352, i64 2, i64 %a0, i64 %t5351, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5358 = call i64 @rt_list_to_string(i64 %t5357)
  ret i64 %t5358
}

define fastcc i64 @"scheme.base:code:str-map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5363 = icmp eq i64 %argc, 2
  br i1 %t5363, label %argok1124, label %arityerr1123
arityerr1123:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1124:
  %t5364 = call i64 @rt_null_p(i64 %a1)
  %t5365 = icmp ne i64 %t5364, 1
  br i1 %t5365, label %then1125, label %else1126
then1125:
  ret i64 2
else1126:
  %t5366 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t5367 = and i64 %a0, -8
  %t5368 = inttoptr i64 %t5367 to ptr
  %t5369 = load i64, ptr %t5368
  %t5370 = inttoptr i64 %t5369 to ptr
  %t5371 = call fastcc i64%t5370(i64 %a0, i64 1, i64 %t5366, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5372 = call i64 @rt_cdr(i64 %a1)
  %t5373 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5373)
  %t5374 = and i64 %t5373, -8
  %t5375 = inttoptr i64 %t5374 to ptr
  %t5376 = load i64, ptr %t5375
  %t5377 = inttoptr i64 %t5376 to ptr
  %t5378 = call fastcc i64%t5377(i64 %t5373, i64 2, i64 %a0, i64 %t5372, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5379 = call i64 @rt_cons(i64 %t5371, i64 %t5378)
  ret i64 %t5379
}

define fastcc i64 @"scheme.base:code_1018"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5384 = icmp eq i64 %argc, 1
  br i1 %t5384, label %argok1128, label %arityerr1127
arityerr1127:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1128:
  %t5385 = and i64 %self, -8
  %t5386 = inttoptr i64 %t5385 to ptr
  %t5387 = getelementptr i64, ptr %t5386, i64 1
  %t5388 = load i64, ptr %t5387
  %t5389 = or i64 %a0, %t5388
  %t5390 = and i64 %t5389, 7
  %t5391 = icmp eq i64 %t5390, 0
  br i1 %t5391, label %fixfast1129, label %fixslow1130
fixfast1129:
  %t5392 = icmp eq i64 %a0, %t5388
  %t5393 = select i1 %t5392, i64 257, i64 1
  br label %fixmerge1131
fixslow1130:
  %t5394 = call i64 @rt_num_eq(i64 %a0, i64 %t5388)
  br label %fixmerge1131
fixmerge1131:
  %t5395 = phi i64 [ %t5393, %fixfast1129 ], [ %t5394, %fixslow1130 ]
  %t5396 = icmp ne i64 %t5395, 1
  br i1 %t5396, label %then1132, label %else1133
then1132:
  ret i64 2
else1133:
  %t5397 = and i64 %self, -8
  %t5398 = inttoptr i64 %t5397 to ptr
  %t5399 = getelementptr i64, ptr %t5398, i64 3
  %t5400 = load i64, ptr %t5399
  %t5401 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5401)
  %t5402 = and i64 %t5401, -8
  %t5403 = inttoptr i64 %t5402 to ptr
  %t5404 = load i64, ptr %t5403
  %t5405 = inttoptr i64 %t5404 to ptr
  %t5406 = call fastcc i64%t5405(i64 %t5401, i64 2, i64 %t5400, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5407 = and i64 %self, -8
  %t5408 = inttoptr i64 %t5407 to ptr
  %t5409 = getelementptr i64, ptr %t5408, i64 2
  %t5410 = load i64, ptr %t5409
  call void @rt_check_callable(i64 %t5410)
  %t5411 = and i64 %t5410, -8
  %t5412 = inttoptr i64 %t5411 to ptr
  %t5413 = load i64, ptr %t5412
  %t5414 = inttoptr i64 %t5413 to ptr
  %t5415 = call i64 @rt_list_length(i64 %t5406)
  %t5416 = add i64 0, %t5415
  %t5417 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5406, i64 8)
  %t5429 = getelementptr i64, ptr %t5417, i64 0
  %t5421 = load i64, ptr %t5429
  %t5430 = getelementptr i64, ptr %t5417, i64 1
  %t5422 = load i64, ptr %t5430
  %t5431 = getelementptr i64, ptr %t5417, i64 2
  %t5423 = load i64, ptr %t5431
  %t5432 = getelementptr i64, ptr %t5417, i64 3
  %t5424 = load i64, ptr %t5432
  %t5433 = getelementptr i64, ptr %t5417, i64 4
  %t5425 = load i64, ptr %t5433
  %t5434 = getelementptr i64, ptr %t5417, i64 5
  %t5426 = load i64, ptr %t5434
  %t5435 = getelementptr i64, ptr %t5417, i64 6
  %t5427 = load i64, ptr %t5435
  %t5436 = getelementptr i64, ptr %t5417, i64 7
  %t5428 = load i64, ptr %t5436
  %t5418 = icmp sgt i64 %t5416, 8
  %t5419 = getelementptr i64, ptr %t5417, i64 8
  %t5420 = select i1 %t5418, ptr %t5419, ptr null
  %t5437 = call fastcc i64%t5414(i64 %t5410, i64 %t5416, i64 %t5421, i64 %t5422, i64 %t5423, i64 %t5424, i64 %t5425, i64 %t5426, i64 %t5427, i64 %t5428, ptr %t5420)
  %t5438 = or i64 %a0, 8
  %t5439 = and i64 %t5438, 7
  %t5440 = icmp eq i64 %t5439, 0
  br i1 %t5440, label %fixfast1134, label %fixslow1135
fixfast1134:
  %t5441 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5442 = extractvalue {i64, i1} %t5441, 0
  %t5443 = extractvalue {i64, i1} %t5441, 1
  br i1 %t5443, label %fixslow1135, label %fixmerge1136
fixslow1135:
  %t5444 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1136
fixmerge1136:
  %t5445 = phi i64 [ %t5442, %fixfast1134 ], [ %t5444, %fixslow1135 ]
  %t5446 = call fastcc i64 @"scheme.base:code_1018"(i64 %self, i64 1, i64 %t5445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5447 = call i64 @rt_cons(i64 %t5437, i64 %t5446)
  ret i64 %t5447
}

define fastcc i64 @"scheme.base:code:str-mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5448 = icmp eq i64 %argc, 2
  br i1 %t5448, label %argok1138, label %arityerr1137
arityerr1137:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1138:
  %t5449 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5449)
  %t5450 = and i64 %t5449, -8
  %t5451 = inttoptr i64 %t5450 to ptr
  %t5452 = load i64, ptr %t5451
  %t5453 = inttoptr i64 %t5452 to ptr
  %t5454 = call fastcc i64%t5453(i64 %t5449, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5455 = call ptr @rt_alloc_words(i64 5)
  %t5456 = ptrtoint ptr %t5455 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1018" to i64), ptr %t5455
  %t5457 = or i64 %t5456, 4
  %t5458 = getelementptr i64, ptr %t5455, i64 1
  store i64 %t5454, ptr %t5458
  %t5459 = getelementptr i64, ptr %t5455, i64 2
  store i64 %a0, ptr %t5459
  %t5460 = getelementptr i64, ptr %t5455, i64 3
  store i64 %a1, ptr %t5460
  %t5461 = getelementptr i64, ptr %t5455, i64 4
  store i64 %t5457, ptr %t5461
  %t5462 = musttail call fastcc i64 @"scheme.base:code_1018"(i64 %t5457, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5462
}

define fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5467 = icmp eq i64 %argc, 1
  br i1 %t5467, label %argok1140, label %arityerr1139
arityerr1139:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1140:
  %t5468 = and i64 %self, -8
  %t5469 = inttoptr i64 %t5468 to ptr
  %t5470 = getelementptr i64, ptr %t5469, i64 1
  %t5471 = load i64, ptr %t5470
  %t5472 = or i64 %a0, %t5471
  %t5473 = and i64 %t5472, 7
  %t5474 = icmp eq i64 %t5473, 0
  br i1 %t5474, label %fixfast1141, label %fixslow1142
fixfast1141:
  %t5475 = icmp eq i64 %a0, %t5471
  %t5476 = select i1 %t5475, i64 257, i64 1
  br label %fixmerge1143
fixslow1142:
  %t5477 = call i64 @rt_num_eq(i64 %a0, i64 %t5471)
  br label %fixmerge1143
fixmerge1143:
  %t5478 = phi i64 [ %t5476, %fixfast1141 ], [ %t5477, %fixslow1142 ]
  %t5479 = icmp ne i64 %t5478, 1
  br i1 %t5479, label %then1144, label %else1145
then1144:
  %t5480 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5480)
  %t5481 = and i64 %t5480, -8
  %t5482 = inttoptr i64 %t5481 to ptr
  %t5483 = load i64, ptr %t5482
  %t5484 = inttoptr i64 %t5483 to ptr
  %t5485 = musttail call fastcc i64 %t5484(i64 %t5480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5485
else1145:
  %t5486 = and i64 %self, -8
  %t5487 = inttoptr i64 %t5486 to ptr
  %t5488 = getelementptr i64, ptr %t5487, i64 3
  %t5489 = load i64, ptr %t5488
  %t5490 = call i64 @rt_string_ref(i64 %t5489, i64 %a0)
  %t5491 = and i64 %self, -8
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = getelementptr i64, ptr %t5492, i64 2
  %t5494 = load i64, ptr %t5493
  call void @rt_check_callable(i64 %t5494)
  %t5495 = and i64 %t5494, -8
  %t5496 = inttoptr i64 %t5495 to ptr
  %t5497 = load i64, ptr %t5496
  %t5498 = inttoptr i64 %t5497 to ptr
  %t5499 = call fastcc i64%t5498(i64 %t5494, i64 1, i64 %t5490, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5500 = or i64 %a0, 8
  %t5501 = and i64 %t5500, 7
  %t5502 = icmp eq i64 %t5501, 0
  br i1 %t5502, label %fixfast1146, label %fixslow1147
fixfast1146:
  %t5503 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5504 = extractvalue {i64, i1} %t5503, 0
  %t5505 = extractvalue {i64, i1} %t5503, 1
  br i1 %t5505, label %fixslow1147, label %fixmerge1148
fixslow1147:
  %t5506 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1148
fixmerge1148:
  %t5507 = phi i64 [ %t5504, %fixfast1146 ], [ %t5506, %fixslow1147 ]
  %t5508 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 1, i64 %t5507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5508
}

define fastcc i64 @"scheme.base:code_1037"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5509 = icmp eq i64 %argc, 1
  br i1 %t5509, label %argok1150, label %arityerr1149
arityerr1149:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1150:
  %t5510 = and i64 %self, -8
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = getelementptr i64, ptr %t5511, i64 1
  %t5513 = load i64, ptr %t5512
  %t5514 = or i64 %a0, %t5513
  %t5515 = and i64 %t5514, 7
  %t5516 = icmp eq i64 %t5515, 0
  br i1 %t5516, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t5517 = icmp eq i64 %a0, %t5513
  %t5518 = select i1 %t5517, i64 257, i64 1
  br label %fixmerge1153
fixslow1152:
  %t5519 = call i64 @rt_num_eq(i64 %a0, i64 %t5513)
  br label %fixmerge1153
fixmerge1153:
  %t5520 = phi i64 [ %t5518, %fixfast1151 ], [ %t5519, %fixslow1152 ]
  %t5521 = icmp ne i64 %t5520, 1
  br i1 %t5521, label %then1154, label %else1155
then1154:
  %t5522 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5522)
  %t5523 = and i64 %t5522, -8
  %t5524 = inttoptr i64 %t5523 to ptr
  %t5525 = load i64, ptr %t5524
  %t5526 = inttoptr i64 %t5525 to ptr
  %t5527 = musttail call fastcc i64 %t5526(i64 %t5522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5527
else1155:
  %t5528 = and i64 %self, -8
  %t5529 = inttoptr i64 %t5528 to ptr
  %t5530 = getelementptr i64, ptr %t5529, i64 3
  %t5531 = load i64, ptr %t5530
  %t5532 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5532)
  %t5533 = and i64 %t5532, -8
  %t5534 = inttoptr i64 %t5533 to ptr
  %t5535 = load i64, ptr %t5534
  %t5536 = inttoptr i64 %t5535 to ptr
  %t5537 = call fastcc i64%t5536(i64 %t5532, i64 2, i64 %t5531, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5538 = and i64 %self, -8
  %t5539 = inttoptr i64 %t5538 to ptr
  %t5540 = getelementptr i64, ptr %t5539, i64 2
  %t5541 = load i64, ptr %t5540
  call void @rt_check_callable(i64 %t5541)
  %t5542 = and i64 %t5541, -8
  %t5543 = inttoptr i64 %t5542 to ptr
  %t5544 = load i64, ptr %t5543
  %t5545 = inttoptr i64 %t5544 to ptr
  %t5546 = call i64 @rt_list_length(i64 %t5537)
  %t5547 = add i64 0, %t5546
  %t5548 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5537, i64 8)
  %t5560 = getelementptr i64, ptr %t5548, i64 0
  %t5552 = load i64, ptr %t5560
  %t5561 = getelementptr i64, ptr %t5548, i64 1
  %t5553 = load i64, ptr %t5561
  %t5562 = getelementptr i64, ptr %t5548, i64 2
  %t5554 = load i64, ptr %t5562
  %t5563 = getelementptr i64, ptr %t5548, i64 3
  %t5555 = load i64, ptr %t5563
  %t5564 = getelementptr i64, ptr %t5548, i64 4
  %t5556 = load i64, ptr %t5564
  %t5565 = getelementptr i64, ptr %t5548, i64 5
  %t5557 = load i64, ptr %t5565
  %t5566 = getelementptr i64, ptr %t5548, i64 6
  %t5558 = load i64, ptr %t5566
  %t5567 = getelementptr i64, ptr %t5548, i64 7
  %t5559 = load i64, ptr %t5567
  %t5549 = icmp sgt i64 %t5547, 8
  %t5550 = getelementptr i64, ptr %t5548, i64 8
  %t5551 = select i1 %t5549, ptr %t5550, ptr null
  %t5568 = call fastcc i64%t5545(i64 %t5541, i64 %t5547, i64 %t5552, i64 %t5553, i64 %t5554, i64 %t5555, i64 %t5556, i64 %t5557, i64 %t5558, i64 %t5559, ptr %t5551)
  %t5569 = or i64 %a0, 8
  %t5570 = and i64 %t5569, 7
  %t5571 = icmp eq i64 %t5570, 0
  br i1 %t5571, label %fixfast1156, label %fixslow1157
fixfast1156:
  %t5572 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5573 = extractvalue {i64, i1} %t5572, 0
  %t5574 = extractvalue {i64, i1} %t5572, 1
  br i1 %t5574, label %fixslow1157, label %fixmerge1158
fixslow1157:
  %t5575 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1158
fixmerge1158:
  %t5576 = phi i64 [ %t5573, %fixfast1156 ], [ %t5575, %fixslow1157 ]
  %t5577 = musttail call fastcc i64 @"scheme.base:code_1037"(i64 %self, i64 1, i64 %t5576, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5577
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5578 = icmp sge i64 %argc, 2
  br i1 %t5578, label %argok1160, label %arityerr1159
arityerr1159:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1160:
  %t5579 = call ptr @rt_alloc_words(i64 8)
  %t5580 = getelementptr i64, ptr %t5579, i64 0
  store i64 %a0, ptr %t5580
  %t5581 = getelementptr i64, ptr %t5579, i64 1
  store i64 %a1, ptr %t5581
  %t5582 = getelementptr i64, ptr %t5579, i64 2
  store i64 %a2, ptr %t5582
  %t5583 = getelementptr i64, ptr %t5579, i64 3
  store i64 %a3, ptr %t5583
  %t5584 = getelementptr i64, ptr %t5579, i64 4
  store i64 %a4, ptr %t5584
  %t5585 = getelementptr i64, ptr %t5579, i64 5
  store i64 %a5, ptr %t5585
  %t5586 = getelementptr i64, ptr %t5579, i64 6
  store i64 %a6, ptr %t5586
  %t5587 = getelementptr i64, ptr %t5579, i64 7
  store i64 %a7, ptr %t5587
  %t5588 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5579, ptr %overflow)
  %t5589 = call i64 @rt_null_p(i64 %t5588)
  %t5590 = icmp ne i64 %t5589, 1
  br i1 %t5590, label %then1161, label %else1162
then1161:
  %t5591 = call i64 @rt_string_length(i64 %a1)
  %t5592 = call ptr @rt_alloc_words(i64 5)
  %t5593 = ptrtoint ptr %t5592 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1035" to i64), ptr %t5592
  %t5594 = or i64 %t5593, 4
  %t5595 = getelementptr i64, ptr %t5592, i64 1
  store i64 %t5591, ptr %t5595
  %t5596 = getelementptr i64, ptr %t5592, i64 2
  store i64 %a0, ptr %t5596
  %t5597 = getelementptr i64, ptr %t5592, i64 3
  store i64 %a1, ptr %t5597
  %t5598 = getelementptr i64, ptr %t5592, i64 4
  store i64 %t5594, ptr %t5598
  %t5599 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %t5594, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5599
else1162:
  %t5600 = call i64 @rt_cons(i64 %a1, i64 %t5588)
  %t5601 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5601)
  %t5602 = and i64 %t5601, -8
  %t5603 = inttoptr i64 %t5602 to ptr
  %t5604 = load i64, ptr %t5603
  %t5605 = inttoptr i64 %t5604 to ptr
  %t5606 = call fastcc i64%t5605(i64 %t5601, i64 1, i64 %t5600, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5607 = call ptr @rt_alloc_words(i64 5)
  %t5608 = ptrtoint ptr %t5607 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1037" to i64), ptr %t5607
  %t5609 = or i64 %t5608, 4
  %t5610 = getelementptr i64, ptr %t5607, i64 1
  store i64 %t5606, ptr %t5610
  %t5611 = getelementptr i64, ptr %t5607, i64 2
  store i64 %a0, ptr %t5611
  %t5612 = getelementptr i64, ptr %t5607, i64 3
  store i64 %t5600, ptr %t5612
  %t5613 = getelementptr i64, ptr %t5607, i64 4
  store i64 %t5609, ptr %t5613
  %t5614 = musttail call fastcc i64 @"scheme.base:code_1037"(i64 %t5609, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5614
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5615 = call i64 @rt_null_p(i64 2)
  %t5616 = icmp ne i64 %t5615, 1
  br i1 %t5616, label %then1163, label %else1164
then1163:
  %t5617 = call i64 @rt_string_length(i64 %a1)
  %t5618 = call ptr @rt_alloc_words(i64 5)
  %t5619 = ptrtoint ptr %t5618 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1035" to i64), ptr %t5618
  %t5620 = or i64 %t5619, 4
  %t5621 = getelementptr i64, ptr %t5618, i64 1
  store i64 %t5617, ptr %t5621
  %t5622 = getelementptr i64, ptr %t5618, i64 2
  store i64 %a0, ptr %t5622
  %t5623 = getelementptr i64, ptr %t5618, i64 3
  store i64 %a1, ptr %t5623
  %t5624 = getelementptr i64, ptr %t5618, i64 4
  store i64 %t5620, ptr %t5624
  %t5625 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %t5620, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5625
else1164:
  %t5626 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5627 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5627)
  %t5628 = and i64 %t5627, -8
  %t5629 = inttoptr i64 %t5628 to ptr
  %t5630 = load i64, ptr %t5629
  %t5631 = inttoptr i64 %t5630 to ptr
  %t5632 = call fastcc i64%t5631(i64 %t5627, i64 1, i64 %t5626, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5633 = call ptr @rt_alloc_words(i64 5)
  %t5634 = ptrtoint ptr %t5633 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1037" to i64), ptr %t5633
  %t5635 = or i64 %t5634, 4
  %t5636 = getelementptr i64, ptr %t5633, i64 1
  store i64 %t5632, ptr %t5636
  %t5637 = getelementptr i64, ptr %t5633, i64 2
  store i64 %a0, ptr %t5637
  %t5638 = getelementptr i64, ptr %t5633, i64 3
  store i64 %t5626, ptr %t5638
  %t5639 = getelementptr i64, ptr %t5633, i64 4
  store i64 %t5635, ptr %t5639
  %t5640 = musttail call fastcc i64 @"scheme.base:code_1037"(i64 %t5635, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5640
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5645 = icmp eq i64 %argc, 1
  br i1 %t5645, label %argok1166, label %arityerr1165
arityerr1165:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1166:
  %t5646 = call i64 @rt_cdr(i64 %a0)
  %t5647 = call i64 @rt_null_p(i64 %t5646)
  %t5648 = icmp ne i64 %t5647, 1
  br i1 %t5648, label %then1167, label %else1168
then1167:
  %t5649 = call i64 @rt_car(i64 %a0)
  %t5650 = call i64 @rt_string_length(i64 %t5649)
  ret i64 %t5650
else1168:
  %t5651 = call i64 @rt_car(i64 %a0)
  %t5652 = call i64 @rt_string_length(i64 %t5651)
  %t5653 = call i64 @rt_cdr(i64 %a0)
  %t5654 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5654)
  %t5655 = and i64 %t5654, -8
  %t5656 = inttoptr i64 %t5655 to ptr
  %t5657 = load i64, ptr %t5656
  %t5658 = inttoptr i64 %t5657 to ptr
  %t5659 = call fastcc i64%t5658(i64 %t5654, i64 1, i64 %t5653, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5660 = or i64 %t5652, %t5659
  %t5661 = and i64 %t5660, 7
  %t5662 = icmp eq i64 %t5661, 0
  br i1 %t5662, label %fixfast1169, label %fixslow1170
fixfast1169:
  %t5663 = icmp slt i64 %t5652, %t5659
  %t5664 = select i1 %t5663, i64 257, i64 1
  br label %fixmerge1171
fixslow1170:
  %t5665 = call i64 @rt_lt(i64 %t5652, i64 %t5659)
  br label %fixmerge1171
fixmerge1171:
  %t5666 = phi i64 [ %t5664, %fixfast1169 ], [ %t5665, %fixslow1170 ]
  %t5667 = icmp ne i64 %t5666, 1
  br i1 %t5667, label %then1172, label %else1173
then1172:
  ret i64 %t5652
else1173:
  ret i64 %t5659
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5672 = icmp eq i64 %argc, 2
  br i1 %t5672, label %argok1175, label %arityerr1174
arityerr1174:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1175:
  %t5673 = call i64 @rt_null_p(i64 %a0)
  %t5674 = icmp ne i64 %t5673, 1
  br i1 %t5674, label %then1176, label %else1177
then1176:
  ret i64 2
else1177:
  %t5675 = call i64 @rt_car(i64 %a0)
  %t5676 = call i64 @rt_string_ref(i64 %t5675, i64 %a1)
  %t5677 = call i64 @rt_cdr(i64 %a0)
  %t5678 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5678)
  %t5679 = and i64 %t5678, -8
  %t5680 = inttoptr i64 %t5679 to ptr
  %t5681 = load i64, ptr %t5680
  %t5682 = inttoptr i64 %t5681 to ptr
  %t5683 = call fastcc i64%t5682(i64 %t5678, i64 2, i64 %t5677, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5684 = call i64 @rt_cons(i64 %t5676, i64 %t5683)
  ret i64 %t5684
}

define fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5689 = icmp eq i64 %argc, 1
  br i1 %t5689, label %argok1179, label %arityerr1178
arityerr1178:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1179:
  %t5690 = and i64 %self, -8
  %t5691 = inttoptr i64 %t5690 to ptr
  %t5692 = getelementptr i64, ptr %t5691, i64 1
  %t5693 = load i64, ptr %t5692
  %t5694 = or i64 %a0, %t5693
  %t5695 = and i64 %t5694, 7
  %t5696 = icmp eq i64 %t5695, 0
  br i1 %t5696, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t5697 = icmp eq i64 %a0, %t5693
  %t5698 = select i1 %t5697, i64 257, i64 1
  br label %fixmerge1182
fixslow1181:
  %t5699 = call i64 @rt_num_eq(i64 %a0, i64 %t5693)
  br label %fixmerge1182
fixmerge1182:
  %t5700 = phi i64 [ %t5698, %fixfast1180 ], [ %t5699, %fixslow1181 ]
  %t5701 = icmp ne i64 %t5700, 1
  br i1 %t5701, label %then1183, label %else1184
then1183:
  %t5702 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5702)
  %t5703 = and i64 %t5702, -8
  %t5704 = inttoptr i64 %t5703 to ptr
  %t5705 = load i64, ptr %t5704
  %t5706 = inttoptr i64 %t5705 to ptr
  %t5707 = musttail call fastcc i64 %t5706(i64 %t5702, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5707
else1184:
  %t5708 = and i64 %self, -8
  %t5709 = inttoptr i64 %t5708 to ptr
  %t5710 = getelementptr i64, ptr %t5709, i64 2
  %t5711 = load i64, ptr %t5710
  %t5712 = and i64 %self, -8
  %t5713 = inttoptr i64 %t5712 to ptr
  %t5714 = getelementptr i64, ptr %t5713, i64 3
  %t5715 = load i64, ptr %t5714
  %t5716 = call i64 @rt_string_set(i64 %t5711, i64 %a0, i64 %t5715)
  %t5717 = or i64 %a0, 8
  %t5718 = and i64 %t5717, 7
  %t5719 = icmp eq i64 %t5718, 0
  br i1 %t5719, label %fixfast1185, label %fixslow1186
fixfast1185:
  %t5720 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5721 = extractvalue {i64, i1} %t5720, 0
  %t5722 = extractvalue {i64, i1} %t5720, 1
  br i1 %t5722, label %fixslow1186, label %fixmerge1187
fixslow1186:
  %t5723 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1187
fixmerge1187:
  %t5724 = phi i64 [ %t5721, %fixfast1185 ], [ %t5723, %fixslow1186 ]
  %t5725 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 1, i64 %t5724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5725
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5726 = icmp sge i64 %argc, 2
  br i1 %t5726, label %argok1189, label %arityerr1188
arityerr1188:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1189:
  %t5727 = call ptr @rt_alloc_words(i64 8)
  %t5728 = getelementptr i64, ptr %t5727, i64 0
  store i64 %a0, ptr %t5728
  %t5729 = getelementptr i64, ptr %t5727, i64 1
  store i64 %a1, ptr %t5729
  %t5730 = getelementptr i64, ptr %t5727, i64 2
  store i64 %a2, ptr %t5730
  %t5731 = getelementptr i64, ptr %t5727, i64 3
  store i64 %a3, ptr %t5731
  %t5732 = getelementptr i64, ptr %t5727, i64 4
  store i64 %a4, ptr %t5732
  %t5733 = getelementptr i64, ptr %t5727, i64 5
  store i64 %a5, ptr %t5733
  %t5734 = getelementptr i64, ptr %t5727, i64 6
  store i64 %a6, ptr %t5734
  %t5735 = getelementptr i64, ptr %t5727, i64 7
  store i64 %a7, ptr %t5735
  %t5736 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5727, ptr %overflow)
  %t5737 = call i64 @rt_string_length(i64 %a0)
  %t5738 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5738)
  %t5739 = and i64 %t5738, -8
  %t5740 = inttoptr i64 %t5739 to ptr
  %t5741 = load i64, ptr %t5740
  %t5742 = inttoptr i64 %t5741 to ptr
  %t5743 = call fastcc i64%t5742(i64 %t5738, i64 1, i64 %t5736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5744 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5744)
  %t5745 = and i64 %t5744, -8
  %t5746 = inttoptr i64 %t5745 to ptr
  %t5747 = load i64, ptr %t5746
  %t5748 = inttoptr i64 %t5747 to ptr
  %t5749 = call fastcc i64%t5748(i64 %t5744, i64 2, i64 %t5736, i64 %t5737, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5750 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5751 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5751)
  %t5752 = and i64 %t5751, -8
  %t5753 = inttoptr i64 %t5752 to ptr
  %t5754 = load i64, ptr %t5753
  %t5755 = inttoptr i64 %t5754 to ptr
  %t5756 = call fastcc i64%t5755(i64 %t5751, i64 4, i64 %t5750, i64 %t5743, i64 %t5749, i64 %t5737, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5757 = call ptr @rt_alloc_words(i64 5)
  %t5758 = ptrtoint ptr %t5757 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t5757
  %t5759 = or i64 %t5758, 4
  %t5760 = getelementptr i64, ptr %t5757, i64 1
  store i64 %t5749, ptr %t5760
  %t5761 = getelementptr i64, ptr %t5757, i64 2
  store i64 %a0, ptr %t5761
  %t5762 = getelementptr i64, ptr %t5757, i64 3
  store i64 %a1, ptr %t5762
  %t5763 = getelementptr i64, ptr %t5757, i64 4
  store i64 %t5759, ptr %t5763
  %t5764 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5759, i64 1, i64 %t5743, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5764
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5765 = call i64 @rt_string_length(i64 %a0)
  %t5766 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5766)
  %t5767 = and i64 %t5766, -8
  %t5768 = inttoptr i64 %t5767 to ptr
  %t5769 = load i64, ptr %t5768
  %t5770 = inttoptr i64 %t5769 to ptr
  %t5771 = call fastcc i64%t5770(i64 %t5766, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5772 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5772)
  %t5773 = and i64 %t5772, -8
  %t5774 = inttoptr i64 %t5773 to ptr
  %t5775 = load i64, ptr %t5774
  %t5776 = inttoptr i64 %t5775 to ptr
  %t5777 = call fastcc i64%t5776(i64 %t5772, i64 2, i64 2, i64 %t5765, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5778 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5779 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5779)
  %t5780 = and i64 %t5779, -8
  %t5781 = inttoptr i64 %t5780 to ptr
  %t5782 = load i64, ptr %t5781
  %t5783 = inttoptr i64 %t5782 to ptr
  %t5784 = call fastcc i64%t5783(i64 %t5779, i64 4, i64 %t5778, i64 %t5771, i64 %t5777, i64 %t5765, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5785 = call ptr @rt_alloc_words(i64 5)
  %t5786 = ptrtoint ptr %t5785 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t5785
  %t5787 = or i64 %t5786, 4
  %t5788 = getelementptr i64, ptr %t5785, i64 1
  store i64 %t5777, ptr %t5788
  %t5789 = getelementptr i64, ptr %t5785, i64 2
  store i64 %a0, ptr %t5789
  %t5790 = getelementptr i64, ptr %t5785, i64 3
  store i64 %a1, ptr %t5790
  %t5791 = getelementptr i64, ptr %t5785, i64 4
  store i64 %t5787, ptr %t5791
  %t5792 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5787, i64 1, i64 %t5771, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5792
}

define fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5797 = icmp eq i64 %argc, 1
  br i1 %t5797, label %argok1191, label %arityerr1190
arityerr1190:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1191:
  %t5798 = or i64 %a0, 0
  %t5799 = and i64 %t5798, 7
  %t5800 = icmp eq i64 %t5799, 0
  br i1 %t5800, label %fixfast1192, label %fixslow1193
fixfast1192:
  %t5801 = icmp slt i64 %a0, 0
  %t5802 = select i1 %t5801, i64 257, i64 1
  br label %fixmerge1194
fixslow1193:
  %t5803 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1194
fixmerge1194:
  %t5804 = phi i64 [ %t5802, %fixfast1192 ], [ %t5803, %fixslow1193 ]
  %t5805 = icmp ne i64 %t5804, 1
  br i1 %t5805, label %then1195, label %else1196
then1195:
  %t5806 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5806)
  %t5807 = and i64 %t5806, -8
  %t5808 = inttoptr i64 %t5807 to ptr
  %t5809 = load i64, ptr %t5808
  %t5810 = inttoptr i64 %t5809 to ptr
  %t5811 = musttail call fastcc i64 %t5810(i64 %t5806, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5811
else1196:
  %t5812 = and i64 %self, -8
  %t5813 = inttoptr i64 %t5812 to ptr
  %t5814 = getelementptr i64, ptr %t5813, i64 1
  %t5815 = load i64, ptr %t5814
  %t5816 = and i64 %self, -8
  %t5817 = inttoptr i64 %t5816 to ptr
  %t5818 = getelementptr i64, ptr %t5817, i64 2
  %t5819 = load i64, ptr %t5818
  %t5820 = or i64 %t5819, %a0
  %t5821 = and i64 %t5820, 7
  %t5822 = icmp eq i64 %t5821, 0
  br i1 %t5822, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t5823 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5819, i64 %a0)
  %t5824 = extractvalue {i64, i1} %t5823, 0
  %t5825 = extractvalue {i64, i1} %t5823, 1
  br i1 %t5825, label %fixslow1198, label %fixmerge1199
fixslow1198:
  %t5826 = call i64 @rt_add(i64 %t5819, i64 %a0)
  br label %fixmerge1199
fixmerge1199:
  %t5827 = phi i64 [ %t5824, %fixfast1197 ], [ %t5826, %fixslow1198 ]
  %t5828 = and i64 %self, -8
  %t5829 = inttoptr i64 %t5828 to ptr
  %t5830 = getelementptr i64, ptr %t5829, i64 3
  %t5831 = load i64, ptr %t5830
  %t5832 = and i64 %self, -8
  %t5833 = inttoptr i64 %t5832 to ptr
  %t5834 = getelementptr i64, ptr %t5833, i64 4
  %t5835 = load i64, ptr %t5834
  %t5836 = or i64 %t5835, %a0
  %t5837 = and i64 %t5836, 7
  %t5838 = icmp eq i64 %t5837, 0
  br i1 %t5838, label %fixfast1200, label %fixslow1201
fixfast1200:
  %t5839 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5835, i64 %a0)
  %t5840 = extractvalue {i64, i1} %t5839, 0
  %t5841 = extractvalue {i64, i1} %t5839, 1
  br i1 %t5841, label %fixslow1201, label %fixmerge1202
fixslow1201:
  %t5842 = call i64 @rt_add(i64 %t5835, i64 %a0)
  br label %fixmerge1202
fixmerge1202:
  %t5843 = phi i64 [ %t5840, %fixfast1200 ], [ %t5842, %fixslow1201 ]
  %t5844 = call i64 @rt_string_ref(i64 %t5831, i64 %t5843)
  %t5845 = call i64 @rt_string_set(i64 %t5815, i64 %t5827, i64 %t5844)
  %t5846 = or i64 %a0, 8
  %t5847 = and i64 %t5846, 7
  %t5848 = icmp eq i64 %t5847, 0
  br i1 %t5848, label %fixfast1203, label %fixslow1204
fixfast1203:
  %t5849 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5850 = extractvalue {i64, i1} %t5849, 0
  %t5851 = extractvalue {i64, i1} %t5849, 1
  br i1 %t5851, label %fixslow1204, label %fixmerge1205
fixslow1204:
  %t5852 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1205
fixmerge1205:
  %t5853 = phi i64 [ %t5850, %fixfast1203 ], [ %t5852, %fixslow1204 ]
  %t5854 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 1, i64 %t5853, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5854
}

define fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5855 = icmp eq i64 %argc, 1
  br i1 %t5855, label %argok1207, label %arityerr1206
arityerr1206:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1207:
  %t5856 = and i64 %self, -8
  %t5857 = inttoptr i64 %t5856 to ptr
  %t5858 = getelementptr i64, ptr %t5857, i64 1
  %t5859 = load i64, ptr %t5858
  %t5860 = and i64 %self, -8
  %t5861 = inttoptr i64 %t5860 to ptr
  %t5862 = getelementptr i64, ptr %t5861, i64 2
  %t5863 = load i64, ptr %t5862
  %t5864 = or i64 %t5859, %t5863
  %t5865 = and i64 %t5864, 7
  %t5866 = icmp eq i64 %t5865, 0
  br i1 %t5866, label %fixfast1208, label %fixslow1209
fixfast1208:
  %t5867 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5859, i64 %t5863)
  %t5868 = extractvalue {i64, i1} %t5867, 0
  %t5869 = extractvalue {i64, i1} %t5867, 1
  br i1 %t5869, label %fixslow1209, label %fixmerge1210
fixslow1209:
  %t5870 = call i64 @rt_sub(i64 %t5859, i64 %t5863)
  br label %fixmerge1210
fixmerge1210:
  %t5871 = phi i64 [ %t5868, %fixfast1208 ], [ %t5870, %fixslow1209 ]
  %t5872 = or i64 %a0, %t5871
  %t5873 = and i64 %t5872, 7
  %t5874 = icmp eq i64 %t5873, 0
  br i1 %t5874, label %fixfast1211, label %fixslow1212
fixfast1211:
  %t5875 = icmp eq i64 %a0, %t5871
  %t5876 = select i1 %t5875, i64 257, i64 1
  br label %fixmerge1213
fixslow1212:
  %t5877 = call i64 @rt_num_eq(i64 %a0, i64 %t5871)
  br label %fixmerge1213
fixmerge1213:
  %t5878 = phi i64 [ %t5876, %fixfast1211 ], [ %t5877, %fixslow1212 ]
  %t5879 = icmp ne i64 %t5878, 1
  br i1 %t5879, label %then1214, label %else1215
then1214:
  %t5880 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5880)
  %t5881 = and i64 %t5880, -8
  %t5882 = inttoptr i64 %t5881 to ptr
  %t5883 = load i64, ptr %t5882
  %t5884 = inttoptr i64 %t5883 to ptr
  %t5885 = musttail call fastcc i64 %t5884(i64 %t5880, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5885
else1215:
  %t5886 = and i64 %self, -8
  %t5887 = inttoptr i64 %t5886 to ptr
  %t5888 = getelementptr i64, ptr %t5887, i64 3
  %t5889 = load i64, ptr %t5888
  %t5890 = and i64 %self, -8
  %t5891 = inttoptr i64 %t5890 to ptr
  %t5892 = getelementptr i64, ptr %t5891, i64 4
  %t5893 = load i64, ptr %t5892
  %t5894 = or i64 %t5893, %a0
  %t5895 = and i64 %t5894, 7
  %t5896 = icmp eq i64 %t5895, 0
  br i1 %t5896, label %fixfast1216, label %fixslow1217
fixfast1216:
  %t5897 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5893, i64 %a0)
  %t5898 = extractvalue {i64, i1} %t5897, 0
  %t5899 = extractvalue {i64, i1} %t5897, 1
  br i1 %t5899, label %fixslow1217, label %fixmerge1218
fixslow1217:
  %t5900 = call i64 @rt_add(i64 %t5893, i64 %a0)
  br label %fixmerge1218
fixmerge1218:
  %t5901 = phi i64 [ %t5898, %fixfast1216 ], [ %t5900, %fixslow1217 ]
  %t5902 = and i64 %self, -8
  %t5903 = inttoptr i64 %t5902 to ptr
  %t5904 = getelementptr i64, ptr %t5903, i64 5
  %t5905 = load i64, ptr %t5904
  %t5906 = and i64 %self, -8
  %t5907 = inttoptr i64 %t5906 to ptr
  %t5908 = getelementptr i64, ptr %t5907, i64 2
  %t5909 = load i64, ptr %t5908
  %t5910 = or i64 %t5909, %a0
  %t5911 = and i64 %t5910, 7
  %t5912 = icmp eq i64 %t5911, 0
  br i1 %t5912, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t5913 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5909, i64 %a0)
  %t5914 = extractvalue {i64, i1} %t5913, 0
  %t5915 = extractvalue {i64, i1} %t5913, 1
  br i1 %t5915, label %fixslow1220, label %fixmerge1221
fixslow1220:
  %t5916 = call i64 @rt_add(i64 %t5909, i64 %a0)
  br label %fixmerge1221
fixmerge1221:
  %t5917 = phi i64 [ %t5914, %fixfast1219 ], [ %t5916, %fixslow1220 ]
  %t5918 = call i64 @rt_string_ref(i64 %t5905, i64 %t5917)
  %t5919 = call i64 @rt_string_set(i64 %t5889, i64 %t5901, i64 %t5918)
  %t5920 = or i64 %a0, 8
  %t5921 = and i64 %t5920, 7
  %t5922 = icmp eq i64 %t5921, 0
  br i1 %t5922, label %fixfast1222, label %fixslow1223
fixfast1222:
  %t5923 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5924 = extractvalue {i64, i1} %t5923, 0
  %t5925 = extractvalue {i64, i1} %t5923, 1
  br i1 %t5925, label %fixslow1223, label %fixmerge1224
fixslow1223:
  %t5926 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1224
fixmerge1224:
  %t5927 = phi i64 [ %t5924, %fixfast1222 ], [ %t5926, %fixslow1223 ]
  %t5928 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 1, i64 %t5927, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5928
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5929 = icmp sge i64 %argc, 3
  br i1 %t5929, label %argok1226, label %arityerr1225
arityerr1225:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1226:
  %t5930 = call ptr @rt_alloc_words(i64 8)
  %t5931 = getelementptr i64, ptr %t5930, i64 0
  store i64 %a0, ptr %t5931
  %t5932 = getelementptr i64, ptr %t5930, i64 1
  store i64 %a1, ptr %t5932
  %t5933 = getelementptr i64, ptr %t5930, i64 2
  store i64 %a2, ptr %t5933
  %t5934 = getelementptr i64, ptr %t5930, i64 3
  store i64 %a3, ptr %t5934
  %t5935 = getelementptr i64, ptr %t5930, i64 4
  store i64 %a4, ptr %t5935
  %t5936 = getelementptr i64, ptr %t5930, i64 5
  store i64 %a5, ptr %t5936
  %t5937 = getelementptr i64, ptr %t5930, i64 6
  store i64 %a6, ptr %t5937
  %t5938 = getelementptr i64, ptr %t5930, i64 7
  store i64 %a7, ptr %t5938
  %t5939 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t5930, ptr %overflow)
  %t5940 = call i64 @rt_string_length(i64 %a2)
  %t5941 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5941)
  %t5942 = and i64 %t5941, -8
  %t5943 = inttoptr i64 %t5942 to ptr
  %t5944 = load i64, ptr %t5943
  %t5945 = inttoptr i64 %t5944 to ptr
  %t5946 = call fastcc i64%t5945(i64 %t5941, i64 1, i64 %t5939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5947 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5947)
  %t5948 = and i64 %t5947, -8
  %t5949 = inttoptr i64 %t5948 to ptr
  %t5950 = load i64, ptr %t5949
  %t5951 = inttoptr i64 %t5950 to ptr
  %t5952 = call fastcc i64%t5951(i64 %t5947, i64 2, i64 %t5939, i64 %t5940, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5953 = call i64 @rt_intern(ptr @.str.sym.41)
  %t5954 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5954)
  %t5955 = and i64 %t5954, -8
  %t5956 = inttoptr i64 %t5955 to ptr
  %t5957 = load i64, ptr %t5956
  %t5958 = inttoptr i64 %t5957 to ptr
  %t5959 = call fastcc i64%t5958(i64 %t5954, i64 4, i64 %t5953, i64 %t5946, i64 %t5952, i64 %t5940, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5960 = call i64 @rt_intern(ptr @.str.sym.41)
  %t5961 = or i64 %t5952, %t5946
  %t5962 = and i64 %t5961, 7
  %t5963 = icmp eq i64 %t5962, 0
  br i1 %t5963, label %fixfast1227, label %fixslow1228
fixfast1227:
  %t5964 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5952, i64 %t5946)
  %t5965 = extractvalue {i64, i1} %t5964, 0
  %t5966 = extractvalue {i64, i1} %t5964, 1
  br i1 %t5966, label %fixslow1228, label %fixmerge1229
fixslow1228:
  %t5967 = call i64 @rt_sub(i64 %t5952, i64 %t5946)
  br label %fixmerge1229
fixmerge1229:
  %t5968 = phi i64 [ %t5965, %fixfast1227 ], [ %t5967, %fixslow1228 ]
  %t5969 = or i64 %a1, %t5968
  %t5970 = and i64 %t5969, 7
  %t5971 = icmp eq i64 %t5970, 0
  br i1 %t5971, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t5972 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5968)
  %t5973 = extractvalue {i64, i1} %t5972, 0
  %t5974 = extractvalue {i64, i1} %t5972, 1
  br i1 %t5974, label %fixslow1231, label %fixmerge1232
fixslow1231:
  %t5975 = call i64 @rt_add(i64 %a1, i64 %t5968)
  br label %fixmerge1232
fixmerge1232:
  %t5976 = phi i64 [ %t5973, %fixfast1230 ], [ %t5975, %fixslow1231 ]
  %t5977 = call i64 @rt_string_length(i64 %a0)
  %t5978 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5978)
  %t5979 = and i64 %t5978, -8
  %t5980 = inttoptr i64 %t5979 to ptr
  %t5981 = load i64, ptr %t5980
  %t5982 = inttoptr i64 %t5981 to ptr
  %t5983 = call fastcc i64%t5982(i64 %t5978, i64 4, i64 %t5960, i64 %a1, i64 %t5976, i64 %t5977, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5984 = or i64 %t5946, %a1
  %t5985 = and i64 %t5984, 7
  %t5986 = icmp eq i64 %t5985, 0
  br i1 %t5986, label %fixfast1233, label %fixslow1234
fixfast1233:
  %t5987 = icmp slt i64 %t5946, %a1
  %t5988 = select i1 %t5987, i64 257, i64 1
  br label %fixmerge1235
fixslow1234:
  %t5989 = call i64 @rt_lt(i64 %t5946, i64 %a1)
  br label %fixmerge1235
fixmerge1235:
  %t5990 = phi i64 [ %t5988, %fixfast1233 ], [ %t5989, %fixslow1234 ]
  %t5991 = icmp ne i64 %t5990, 1
  br i1 %t5991, label %then1236, label %else1237
then1236:
  %t5992 = call ptr @rt_alloc_words(i64 6)
  %t5993 = ptrtoint ptr %t5992 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5992
  %t5994 = or i64 %t5993, 4
  %t5995 = getelementptr i64, ptr %t5992, i64 1
  store i64 %a0, ptr %t5995
  %t5996 = getelementptr i64, ptr %t5992, i64 2
  store i64 %a1, ptr %t5996
  %t5997 = getelementptr i64, ptr %t5992, i64 3
  store i64 %a2, ptr %t5997
  %t5998 = getelementptr i64, ptr %t5992, i64 4
  store i64 %t5946, ptr %t5998
  %t5999 = getelementptr i64, ptr %t5992, i64 5
  store i64 %t5994, ptr %t5999
  %t6000 = or i64 %t5952, %t5946
  %t6001 = and i64 %t6000, 7
  %t6002 = icmp eq i64 %t6001, 0
  br i1 %t6002, label %fixfast1238, label %fixslow1239
fixfast1238:
  %t6003 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5952, i64 %t5946)
  %t6004 = extractvalue {i64, i1} %t6003, 0
  %t6005 = extractvalue {i64, i1} %t6003, 1
  br i1 %t6005, label %fixslow1239, label %fixmerge1240
fixslow1239:
  %t6006 = call i64 @rt_sub(i64 %t5952, i64 %t5946)
  br label %fixmerge1240
fixmerge1240:
  %t6007 = phi i64 [ %t6004, %fixfast1238 ], [ %t6006, %fixslow1239 ]
  %t6008 = or i64 %t6007, 8
  %t6009 = and i64 %t6008, 7
  %t6010 = icmp eq i64 %t6009, 0
  br i1 %t6010, label %fixfast1241, label %fixslow1242
fixfast1241:
  %t6011 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6007, i64 8)
  %t6012 = extractvalue {i64, i1} %t6011, 0
  %t6013 = extractvalue {i64, i1} %t6011, 1
  br i1 %t6013, label %fixslow1242, label %fixmerge1243
fixslow1242:
  %t6014 = call i64 @rt_sub(i64 %t6007, i64 8)
  br label %fixmerge1243
fixmerge1243:
  %t6015 = phi i64 [ %t6012, %fixfast1241 ], [ %t6014, %fixslow1242 ]
  %t6016 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5994, i64 1, i64 %t6015, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6016
else1237:
  %t6017 = call ptr @rt_alloc_words(i64 7)
  %t6018 = ptrtoint ptr %t6017 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t6017
  %t6019 = or i64 %t6018, 4
  %t6020 = getelementptr i64, ptr %t6017, i64 1
  store i64 %t5952, ptr %t6020
  %t6021 = getelementptr i64, ptr %t6017, i64 2
  store i64 %t5946, ptr %t6021
  %t6022 = getelementptr i64, ptr %t6017, i64 3
  store i64 %a0, ptr %t6022
  %t6023 = getelementptr i64, ptr %t6017, i64 4
  store i64 %a1, ptr %t6023
  %t6024 = getelementptr i64, ptr %t6017, i64 5
  store i64 %a2, ptr %t6024
  %t6025 = getelementptr i64, ptr %t6017, i64 6
  store i64 %t6019, ptr %t6025
  %t6026 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t6019, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6026
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6027 = call i64 @rt_string_length(i64 %a2)
  %t6028 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6028)
  %t6029 = and i64 %t6028, -8
  %t6030 = inttoptr i64 %t6029 to ptr
  %t6031 = load i64, ptr %t6030
  %t6032 = inttoptr i64 %t6031 to ptr
  %t6033 = call fastcc i64%t6032(i64 %t6028, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6034 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6034)
  %t6035 = and i64 %t6034, -8
  %t6036 = inttoptr i64 %t6035 to ptr
  %t6037 = load i64, ptr %t6036
  %t6038 = inttoptr i64 %t6037 to ptr
  %t6039 = call fastcc i64%t6038(i64 %t6034, i64 2, i64 2, i64 %t6027, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6040 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6041 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6041)
  %t6042 = and i64 %t6041, -8
  %t6043 = inttoptr i64 %t6042 to ptr
  %t6044 = load i64, ptr %t6043
  %t6045 = inttoptr i64 %t6044 to ptr
  %t6046 = call fastcc i64%t6045(i64 %t6041, i64 4, i64 %t6040, i64 %t6033, i64 %t6039, i64 %t6027, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6047 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6048 = or i64 %t6039, %t6033
  %t6049 = and i64 %t6048, 7
  %t6050 = icmp eq i64 %t6049, 0
  br i1 %t6050, label %fixfast1244, label %fixslow1245
fixfast1244:
  %t6051 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6039, i64 %t6033)
  %t6052 = extractvalue {i64, i1} %t6051, 0
  %t6053 = extractvalue {i64, i1} %t6051, 1
  br i1 %t6053, label %fixslow1245, label %fixmerge1246
fixslow1245:
  %t6054 = call i64 @rt_sub(i64 %t6039, i64 %t6033)
  br label %fixmerge1246
fixmerge1246:
  %t6055 = phi i64 [ %t6052, %fixfast1244 ], [ %t6054, %fixslow1245 ]
  %t6056 = or i64 %a1, %t6055
  %t6057 = and i64 %t6056, 7
  %t6058 = icmp eq i64 %t6057, 0
  br i1 %t6058, label %fixfast1247, label %fixslow1248
fixfast1247:
  %t6059 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6055)
  %t6060 = extractvalue {i64, i1} %t6059, 0
  %t6061 = extractvalue {i64, i1} %t6059, 1
  br i1 %t6061, label %fixslow1248, label %fixmerge1249
fixslow1248:
  %t6062 = call i64 @rt_add(i64 %a1, i64 %t6055)
  br label %fixmerge1249
fixmerge1249:
  %t6063 = phi i64 [ %t6060, %fixfast1247 ], [ %t6062, %fixslow1248 ]
  %t6064 = call i64 @rt_string_length(i64 %a0)
  %t6065 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6065)
  %t6066 = and i64 %t6065, -8
  %t6067 = inttoptr i64 %t6066 to ptr
  %t6068 = load i64, ptr %t6067
  %t6069 = inttoptr i64 %t6068 to ptr
  %t6070 = call fastcc i64%t6069(i64 %t6065, i64 4, i64 %t6047, i64 %a1, i64 %t6063, i64 %t6064, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6071 = or i64 %t6033, %a1
  %t6072 = and i64 %t6071, 7
  %t6073 = icmp eq i64 %t6072, 0
  br i1 %t6073, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t6074 = icmp slt i64 %t6033, %a1
  %t6075 = select i1 %t6074, i64 257, i64 1
  br label %fixmerge1252
fixslow1251:
  %t6076 = call i64 @rt_lt(i64 %t6033, i64 %a1)
  br label %fixmerge1252
fixmerge1252:
  %t6077 = phi i64 [ %t6075, %fixfast1250 ], [ %t6076, %fixslow1251 ]
  %t6078 = icmp ne i64 %t6077, 1
  br i1 %t6078, label %then1253, label %else1254
then1253:
  %t6079 = call ptr @rt_alloc_words(i64 6)
  %t6080 = ptrtoint ptr %t6079 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t6079
  %t6081 = or i64 %t6080, 4
  %t6082 = getelementptr i64, ptr %t6079, i64 1
  store i64 %a0, ptr %t6082
  %t6083 = getelementptr i64, ptr %t6079, i64 2
  store i64 %a1, ptr %t6083
  %t6084 = getelementptr i64, ptr %t6079, i64 3
  store i64 %a2, ptr %t6084
  %t6085 = getelementptr i64, ptr %t6079, i64 4
  store i64 %t6033, ptr %t6085
  %t6086 = getelementptr i64, ptr %t6079, i64 5
  store i64 %t6081, ptr %t6086
  %t6087 = or i64 %t6039, %t6033
  %t6088 = and i64 %t6087, 7
  %t6089 = icmp eq i64 %t6088, 0
  br i1 %t6089, label %fixfast1255, label %fixslow1256
fixfast1255:
  %t6090 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6039, i64 %t6033)
  %t6091 = extractvalue {i64, i1} %t6090, 0
  %t6092 = extractvalue {i64, i1} %t6090, 1
  br i1 %t6092, label %fixslow1256, label %fixmerge1257
fixslow1256:
  %t6093 = call i64 @rt_sub(i64 %t6039, i64 %t6033)
  br label %fixmerge1257
fixmerge1257:
  %t6094 = phi i64 [ %t6091, %fixfast1255 ], [ %t6093, %fixslow1256 ]
  %t6095 = or i64 %t6094, 8
  %t6096 = and i64 %t6095, 7
  %t6097 = icmp eq i64 %t6096, 0
  br i1 %t6097, label %fixfast1258, label %fixslow1259
fixfast1258:
  %t6098 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6094, i64 8)
  %t6099 = extractvalue {i64, i1} %t6098, 0
  %t6100 = extractvalue {i64, i1} %t6098, 1
  br i1 %t6100, label %fixslow1259, label %fixmerge1260
fixslow1259:
  %t6101 = call i64 @rt_sub(i64 %t6094, i64 8)
  br label %fixmerge1260
fixmerge1260:
  %t6102 = phi i64 [ %t6099, %fixfast1258 ], [ %t6101, %fixslow1259 ]
  %t6103 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t6081, i64 1, i64 %t6102, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6103
else1254:
  %t6104 = call ptr @rt_alloc_words(i64 7)
  %t6105 = ptrtoint ptr %t6104 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t6104
  %t6106 = or i64 %t6105, 4
  %t6107 = getelementptr i64, ptr %t6104, i64 1
  store i64 %t6039, ptr %t6107
  %t6108 = getelementptr i64, ptr %t6104, i64 2
  store i64 %t6033, ptr %t6108
  %t6109 = getelementptr i64, ptr %t6104, i64 3
  store i64 %a0, ptr %t6109
  %t6110 = getelementptr i64, ptr %t6104, i64 4
  store i64 %a1, ptr %t6110
  %t6111 = getelementptr i64, ptr %t6104, i64 5
  store i64 %a2, ptr %t6111
  %t6112 = getelementptr i64, ptr %t6104, i64 6
  store i64 %t6106, ptr %t6112
  %t6113 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t6106, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6113
}

define fastcc i64 @"scheme.base:code_1094"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6118 = icmp eq i64 %argc, 1
  br i1 %t6118, label %argok1262, label %arityerr1261
arityerr1261:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1262:
  %t6119 = and i64 %self, -8
  %t6120 = inttoptr i64 %t6119 to ptr
  %t6121 = getelementptr i64, ptr %t6120, i64 1
  %t6122 = load i64, ptr %t6121
  %t6123 = or i64 %a0, %t6122
  %t6124 = and i64 %t6123, 7
  %t6125 = icmp eq i64 %t6124, 0
  br i1 %t6125, label %fixfast1263, label %fixslow1264
fixfast1263:
  %t6126 = icmp eq i64 %a0, %t6122
  %t6127 = select i1 %t6126, i64 257, i64 1
  br label %fixmerge1265
fixslow1264:
  %t6128 = call i64 @rt_num_eq(i64 %a0, i64 %t6122)
  br label %fixmerge1265
fixmerge1265:
  %t6129 = phi i64 [ %t6127, %fixfast1263 ], [ %t6128, %fixslow1264 ]
  %t6130 = icmp ne i64 %t6129, 1
  br i1 %t6130, label %then1266, label %else1267
then1266:
  %t6131 = and i64 %self, -8
  %t6132 = inttoptr i64 %t6131 to ptr
  %t6133 = getelementptr i64, ptr %t6132, i64 2
  %t6134 = load i64, ptr %t6133
  ret i64 %t6134
else1267:
  %t6135 = and i64 %self, -8
  %t6136 = inttoptr i64 %t6135 to ptr
  %t6137 = getelementptr i64, ptr %t6136, i64 2
  %t6138 = load i64, ptr %t6137
  %t6139 = and i64 %self, -8
  %t6140 = inttoptr i64 %t6139 to ptr
  %t6141 = getelementptr i64, ptr %t6140, i64 3
  %t6142 = load i64, ptr %t6141
  %t6143 = or i64 %a0, %t6142
  %t6144 = and i64 %t6143, 7
  %t6145 = icmp eq i64 %t6144, 0
  br i1 %t6145, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t6146 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6142)
  %t6147 = extractvalue {i64, i1} %t6146, 0
  %t6148 = extractvalue {i64, i1} %t6146, 1
  br i1 %t6148, label %fixslow1269, label %fixmerge1270
fixslow1269:
  %t6149 = call i64 @rt_sub(i64 %a0, i64 %t6142)
  br label %fixmerge1270
fixmerge1270:
  %t6150 = phi i64 [ %t6147, %fixfast1268 ], [ %t6149, %fixslow1269 ]
  %t6151 = and i64 %self, -8
  %t6152 = inttoptr i64 %t6151 to ptr
  %t6153 = getelementptr i64, ptr %t6152, i64 4
  %t6154 = load i64, ptr %t6153
  %t6155 = call i64 @rt_bytevector_u8_ref(i64 %t6154, i64 %a0)
  %t6156 = call i64 @rt_bytevector_u8_set(i64 %t6138, i64 %t6150, i64 %t6155)
  %t6157 = or i64 %a0, 8
  %t6158 = and i64 %t6157, 7
  %t6159 = icmp eq i64 %t6158, 0
  br i1 %t6159, label %fixfast1271, label %fixslow1272
fixfast1271:
  %t6160 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6161 = extractvalue {i64, i1} %t6160, 0
  %t6162 = extractvalue {i64, i1} %t6160, 1
  br i1 %t6162, label %fixslow1272, label %fixmerge1273
fixslow1272:
  %t6163 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1273
fixmerge1273:
  %t6164 = phi i64 [ %t6161, %fixfast1271 ], [ %t6163, %fixslow1272 ]
  %t6165 = musttail call fastcc i64 @"scheme.base:code_1094"(i64 %self, i64 1, i64 %t6164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6165
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6166 = icmp sge i64 %argc, 1
  br i1 %t6166, label %argok1275, label %arityerr1274
arityerr1274:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1275:
  %t6167 = call ptr @rt_alloc_words(i64 8)
  %t6168 = getelementptr i64, ptr %t6167, i64 0
  store i64 %a0, ptr %t6168
  %t6169 = getelementptr i64, ptr %t6167, i64 1
  store i64 %a1, ptr %t6169
  %t6170 = getelementptr i64, ptr %t6167, i64 2
  store i64 %a2, ptr %t6170
  %t6171 = getelementptr i64, ptr %t6167, i64 3
  store i64 %a3, ptr %t6171
  %t6172 = getelementptr i64, ptr %t6167, i64 4
  store i64 %a4, ptr %t6172
  %t6173 = getelementptr i64, ptr %t6167, i64 5
  store i64 %a5, ptr %t6173
  %t6174 = getelementptr i64, ptr %t6167, i64 6
  store i64 %a6, ptr %t6174
  %t6175 = getelementptr i64, ptr %t6167, i64 7
  store i64 %a7, ptr %t6175
  %t6176 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6167, ptr %overflow)
  %t6177 = call i64 @rt_bytevector_length(i64 %a0)
  %t6178 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6178)
  %t6179 = and i64 %t6178, -8
  %t6180 = inttoptr i64 %t6179 to ptr
  %t6181 = load i64, ptr %t6180
  %t6182 = inttoptr i64 %t6181 to ptr
  %t6183 = call fastcc i64%t6182(i64 %t6178, i64 1, i64 %t6176, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6184 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6184)
  %t6185 = and i64 %t6184, -8
  %t6186 = inttoptr i64 %t6185 to ptr
  %t6187 = load i64, ptr %t6186
  %t6188 = inttoptr i64 %t6187 to ptr
  %t6189 = call fastcc i64%t6188(i64 %t6184, i64 2, i64 %t6176, i64 %t6177, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6190 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6191 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6191)
  %t6192 = and i64 %t6191, -8
  %t6193 = inttoptr i64 %t6192 to ptr
  %t6194 = load i64, ptr %t6193
  %t6195 = inttoptr i64 %t6194 to ptr
  %t6196 = call fastcc i64%t6195(i64 %t6191, i64 4, i64 %t6190, i64 %t6183, i64 %t6189, i64 %t6177, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6197 = or i64 %t6189, %t6183
  %t6198 = and i64 %t6197, 7
  %t6199 = icmp eq i64 %t6198, 0
  br i1 %t6199, label %fixfast1276, label %fixslow1277
fixfast1276:
  %t6200 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6189, i64 %t6183)
  %t6201 = extractvalue {i64, i1} %t6200, 0
  %t6202 = extractvalue {i64, i1} %t6200, 1
  br i1 %t6202, label %fixslow1277, label %fixmerge1278
fixslow1277:
  %t6203 = call i64 @rt_sub(i64 %t6189, i64 %t6183)
  br label %fixmerge1278
fixmerge1278:
  %t6204 = phi i64 [ %t6201, %fixfast1276 ], [ %t6203, %fixslow1277 ]
  %t6205 = call i64 @rt_make_bytevector(i64 %t6204, i64 0)
  %t6206 = call ptr @rt_alloc_words(i64 6)
  %t6207 = ptrtoint ptr %t6206 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1094" to i64), ptr %t6206
  %t6208 = or i64 %t6207, 4
  %t6209 = getelementptr i64, ptr %t6206, i64 1
  store i64 %t6189, ptr %t6209
  %t6210 = getelementptr i64, ptr %t6206, i64 2
  store i64 %t6205, ptr %t6210
  %t6211 = getelementptr i64, ptr %t6206, i64 3
  store i64 %t6183, ptr %t6211
  %t6212 = getelementptr i64, ptr %t6206, i64 4
  store i64 %a0, ptr %t6212
  %t6213 = getelementptr i64, ptr %t6206, i64 5
  store i64 %t6208, ptr %t6213
  %t6214 = musttail call fastcc i64 @"scheme.base:code_1094"(i64 %t6208, i64 1, i64 %t6183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6214
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6215 = call i64 @rt_bytevector_length(i64 %a0)
  %t6216 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6216)
  %t6217 = and i64 %t6216, -8
  %t6218 = inttoptr i64 %t6217 to ptr
  %t6219 = load i64, ptr %t6218
  %t6220 = inttoptr i64 %t6219 to ptr
  %t6221 = call fastcc i64%t6220(i64 %t6216, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6222 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6222)
  %t6223 = and i64 %t6222, -8
  %t6224 = inttoptr i64 %t6223 to ptr
  %t6225 = load i64, ptr %t6224
  %t6226 = inttoptr i64 %t6225 to ptr
  %t6227 = call fastcc i64%t6226(i64 %t6222, i64 2, i64 2, i64 %t6215, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6228 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6229 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6229)
  %t6230 = and i64 %t6229, -8
  %t6231 = inttoptr i64 %t6230 to ptr
  %t6232 = load i64, ptr %t6231
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = call fastcc i64%t6233(i64 %t6229, i64 4, i64 %t6228, i64 %t6221, i64 %t6227, i64 %t6215, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6235 = or i64 %t6227, %t6221
  %t6236 = and i64 %t6235, 7
  %t6237 = icmp eq i64 %t6236, 0
  br i1 %t6237, label %fixfast1279, label %fixslow1280
fixfast1279:
  %t6238 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6227, i64 %t6221)
  %t6239 = extractvalue {i64, i1} %t6238, 0
  %t6240 = extractvalue {i64, i1} %t6238, 1
  br i1 %t6240, label %fixslow1280, label %fixmerge1281
fixslow1280:
  %t6241 = call i64 @rt_sub(i64 %t6227, i64 %t6221)
  br label %fixmerge1281
fixmerge1281:
  %t6242 = phi i64 [ %t6239, %fixfast1279 ], [ %t6241, %fixslow1280 ]
  %t6243 = call i64 @rt_make_bytevector(i64 %t6242, i64 0)
  %t6244 = call ptr @rt_alloc_words(i64 6)
  %t6245 = ptrtoint ptr %t6244 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1094" to i64), ptr %t6244
  %t6246 = or i64 %t6245, 4
  %t6247 = getelementptr i64, ptr %t6244, i64 1
  store i64 %t6227, ptr %t6247
  %t6248 = getelementptr i64, ptr %t6244, i64 2
  store i64 %t6243, ptr %t6248
  %t6249 = getelementptr i64, ptr %t6244, i64 3
  store i64 %t6221, ptr %t6249
  %t6250 = getelementptr i64, ptr %t6244, i64 4
  store i64 %a0, ptr %t6250
  %t6251 = getelementptr i64, ptr %t6244, i64 5
  store i64 %t6246, ptr %t6251
  %t6252 = musttail call fastcc i64 @"scheme.base:code_1094"(i64 %t6246, i64 1, i64 %t6221, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6252
}

define fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6257 = icmp eq i64 %argc, 1
  br i1 %t6257, label %argok1283, label %arityerr1282
arityerr1282:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1283:
  %t6258 = or i64 %a0, 0
  %t6259 = and i64 %t6258, 7
  %t6260 = icmp eq i64 %t6259, 0
  br i1 %t6260, label %fixfast1284, label %fixslow1285
fixfast1284:
  %t6261 = icmp slt i64 %a0, 0
  %t6262 = select i1 %t6261, i64 257, i64 1
  br label %fixmerge1286
fixslow1285:
  %t6263 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1286
fixmerge1286:
  %t6264 = phi i64 [ %t6262, %fixfast1284 ], [ %t6263, %fixslow1285 ]
  %t6265 = icmp ne i64 %t6264, 1
  br i1 %t6265, label %then1287, label %else1288
then1287:
  %t6266 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6266)
  %t6267 = and i64 %t6266, -8
  %t6268 = inttoptr i64 %t6267 to ptr
  %t6269 = load i64, ptr %t6268
  %t6270 = inttoptr i64 %t6269 to ptr
  %t6271 = musttail call fastcc i64 %t6270(i64 %t6266, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6271
else1288:
  %t6272 = and i64 %self, -8
  %t6273 = inttoptr i64 %t6272 to ptr
  %t6274 = getelementptr i64, ptr %t6273, i64 1
  %t6275 = load i64, ptr %t6274
  %t6276 = and i64 %self, -8
  %t6277 = inttoptr i64 %t6276 to ptr
  %t6278 = getelementptr i64, ptr %t6277, i64 2
  %t6279 = load i64, ptr %t6278
  %t6280 = or i64 %t6279, %a0
  %t6281 = and i64 %t6280, 7
  %t6282 = icmp eq i64 %t6281, 0
  br i1 %t6282, label %fixfast1289, label %fixslow1290
fixfast1289:
  %t6283 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6279, i64 %a0)
  %t6284 = extractvalue {i64, i1} %t6283, 0
  %t6285 = extractvalue {i64, i1} %t6283, 1
  br i1 %t6285, label %fixslow1290, label %fixmerge1291
fixslow1290:
  %t6286 = call i64 @rt_add(i64 %t6279, i64 %a0)
  br label %fixmerge1291
fixmerge1291:
  %t6287 = phi i64 [ %t6284, %fixfast1289 ], [ %t6286, %fixslow1290 ]
  %t6288 = and i64 %self, -8
  %t6289 = inttoptr i64 %t6288 to ptr
  %t6290 = getelementptr i64, ptr %t6289, i64 3
  %t6291 = load i64, ptr %t6290
  %t6292 = and i64 %self, -8
  %t6293 = inttoptr i64 %t6292 to ptr
  %t6294 = getelementptr i64, ptr %t6293, i64 4
  %t6295 = load i64, ptr %t6294
  %t6296 = or i64 %t6295, %a0
  %t6297 = and i64 %t6296, 7
  %t6298 = icmp eq i64 %t6297, 0
  br i1 %t6298, label %fixfast1292, label %fixslow1293
fixfast1292:
  %t6299 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6295, i64 %a0)
  %t6300 = extractvalue {i64, i1} %t6299, 0
  %t6301 = extractvalue {i64, i1} %t6299, 1
  br i1 %t6301, label %fixslow1293, label %fixmerge1294
fixslow1293:
  %t6302 = call i64 @rt_add(i64 %t6295, i64 %a0)
  br label %fixmerge1294
fixmerge1294:
  %t6303 = phi i64 [ %t6300, %fixfast1292 ], [ %t6302, %fixslow1293 ]
  %t6304 = call i64 @rt_bytevector_u8_ref(i64 %t6291, i64 %t6303)
  %t6305 = call i64 @rt_bytevector_u8_set(i64 %t6275, i64 %t6287, i64 %t6304)
  %t6306 = or i64 %a0, 8
  %t6307 = and i64 %t6306, 7
  %t6308 = icmp eq i64 %t6307, 0
  br i1 %t6308, label %fixfast1295, label %fixslow1296
fixfast1295:
  %t6309 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6310 = extractvalue {i64, i1} %t6309, 0
  %t6311 = extractvalue {i64, i1} %t6309, 1
  br i1 %t6311, label %fixslow1296, label %fixmerge1297
fixslow1296:
  %t6312 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1297
fixmerge1297:
  %t6313 = phi i64 [ %t6310, %fixfast1295 ], [ %t6312, %fixslow1296 ]
  %t6314 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 1, i64 %t6313, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6314
}

define fastcc i64 @"scheme.base:code_1116"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6315 = icmp eq i64 %argc, 1
  br i1 %t6315, label %argok1299, label %arityerr1298
arityerr1298:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1299:
  %t6316 = and i64 %self, -8
  %t6317 = inttoptr i64 %t6316 to ptr
  %t6318 = getelementptr i64, ptr %t6317, i64 1
  %t6319 = load i64, ptr %t6318
  %t6320 = and i64 %self, -8
  %t6321 = inttoptr i64 %t6320 to ptr
  %t6322 = getelementptr i64, ptr %t6321, i64 2
  %t6323 = load i64, ptr %t6322
  %t6324 = or i64 %t6319, %t6323
  %t6325 = and i64 %t6324, 7
  %t6326 = icmp eq i64 %t6325, 0
  br i1 %t6326, label %fixfast1300, label %fixslow1301
fixfast1300:
  %t6327 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6319, i64 %t6323)
  %t6328 = extractvalue {i64, i1} %t6327, 0
  %t6329 = extractvalue {i64, i1} %t6327, 1
  br i1 %t6329, label %fixslow1301, label %fixmerge1302
fixslow1301:
  %t6330 = call i64 @rt_sub(i64 %t6319, i64 %t6323)
  br label %fixmerge1302
fixmerge1302:
  %t6331 = phi i64 [ %t6328, %fixfast1300 ], [ %t6330, %fixslow1301 ]
  %t6332 = or i64 %a0, %t6331
  %t6333 = and i64 %t6332, 7
  %t6334 = icmp eq i64 %t6333, 0
  br i1 %t6334, label %fixfast1303, label %fixslow1304
fixfast1303:
  %t6335 = icmp eq i64 %a0, %t6331
  %t6336 = select i1 %t6335, i64 257, i64 1
  br label %fixmerge1305
fixslow1304:
  %t6337 = call i64 @rt_num_eq(i64 %a0, i64 %t6331)
  br label %fixmerge1305
fixmerge1305:
  %t6338 = phi i64 [ %t6336, %fixfast1303 ], [ %t6337, %fixslow1304 ]
  %t6339 = icmp ne i64 %t6338, 1
  br i1 %t6339, label %then1306, label %else1307
then1306:
  %t6340 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6340)
  %t6341 = and i64 %t6340, -8
  %t6342 = inttoptr i64 %t6341 to ptr
  %t6343 = load i64, ptr %t6342
  %t6344 = inttoptr i64 %t6343 to ptr
  %t6345 = musttail call fastcc i64 %t6344(i64 %t6340, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6345
else1307:
  %t6346 = and i64 %self, -8
  %t6347 = inttoptr i64 %t6346 to ptr
  %t6348 = getelementptr i64, ptr %t6347, i64 3
  %t6349 = load i64, ptr %t6348
  %t6350 = and i64 %self, -8
  %t6351 = inttoptr i64 %t6350 to ptr
  %t6352 = getelementptr i64, ptr %t6351, i64 4
  %t6353 = load i64, ptr %t6352
  %t6354 = or i64 %t6353, %a0
  %t6355 = and i64 %t6354, 7
  %t6356 = icmp eq i64 %t6355, 0
  br i1 %t6356, label %fixfast1308, label %fixslow1309
fixfast1308:
  %t6357 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6353, i64 %a0)
  %t6358 = extractvalue {i64, i1} %t6357, 0
  %t6359 = extractvalue {i64, i1} %t6357, 1
  br i1 %t6359, label %fixslow1309, label %fixmerge1310
fixslow1309:
  %t6360 = call i64 @rt_add(i64 %t6353, i64 %a0)
  br label %fixmerge1310
fixmerge1310:
  %t6361 = phi i64 [ %t6358, %fixfast1308 ], [ %t6360, %fixslow1309 ]
  %t6362 = and i64 %self, -8
  %t6363 = inttoptr i64 %t6362 to ptr
  %t6364 = getelementptr i64, ptr %t6363, i64 5
  %t6365 = load i64, ptr %t6364
  %t6366 = and i64 %self, -8
  %t6367 = inttoptr i64 %t6366 to ptr
  %t6368 = getelementptr i64, ptr %t6367, i64 2
  %t6369 = load i64, ptr %t6368
  %t6370 = or i64 %t6369, %a0
  %t6371 = and i64 %t6370, 7
  %t6372 = icmp eq i64 %t6371, 0
  br i1 %t6372, label %fixfast1311, label %fixslow1312
fixfast1311:
  %t6373 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6369, i64 %a0)
  %t6374 = extractvalue {i64, i1} %t6373, 0
  %t6375 = extractvalue {i64, i1} %t6373, 1
  br i1 %t6375, label %fixslow1312, label %fixmerge1313
fixslow1312:
  %t6376 = call i64 @rt_add(i64 %t6369, i64 %a0)
  br label %fixmerge1313
fixmerge1313:
  %t6377 = phi i64 [ %t6374, %fixfast1311 ], [ %t6376, %fixslow1312 ]
  %t6378 = call i64 @rt_bytevector_u8_ref(i64 %t6365, i64 %t6377)
  %t6379 = call i64 @rt_bytevector_u8_set(i64 %t6349, i64 %t6361, i64 %t6378)
  %t6380 = or i64 %a0, 8
  %t6381 = and i64 %t6380, 7
  %t6382 = icmp eq i64 %t6381, 0
  br i1 %t6382, label %fixfast1314, label %fixslow1315
fixfast1314:
  %t6383 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6384 = extractvalue {i64, i1} %t6383, 0
  %t6385 = extractvalue {i64, i1} %t6383, 1
  br i1 %t6385, label %fixslow1315, label %fixmerge1316
fixslow1315:
  %t6386 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1316
fixmerge1316:
  %t6387 = phi i64 [ %t6384, %fixfast1314 ], [ %t6386, %fixslow1315 ]
  %t6388 = musttail call fastcc i64 @"scheme.base:code_1116"(i64 %self, i64 1, i64 %t6387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6388
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6389 = icmp sge i64 %argc, 3
  br i1 %t6389, label %argok1318, label %arityerr1317
arityerr1317:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1318:
  %t6390 = call ptr @rt_alloc_words(i64 8)
  %t6391 = getelementptr i64, ptr %t6390, i64 0
  store i64 %a0, ptr %t6391
  %t6392 = getelementptr i64, ptr %t6390, i64 1
  store i64 %a1, ptr %t6392
  %t6393 = getelementptr i64, ptr %t6390, i64 2
  store i64 %a2, ptr %t6393
  %t6394 = getelementptr i64, ptr %t6390, i64 3
  store i64 %a3, ptr %t6394
  %t6395 = getelementptr i64, ptr %t6390, i64 4
  store i64 %a4, ptr %t6395
  %t6396 = getelementptr i64, ptr %t6390, i64 5
  store i64 %a5, ptr %t6396
  %t6397 = getelementptr i64, ptr %t6390, i64 6
  store i64 %a6, ptr %t6397
  %t6398 = getelementptr i64, ptr %t6390, i64 7
  store i64 %a7, ptr %t6398
  %t6399 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6390, ptr %overflow)
  %t6400 = call i64 @rt_bytevector_length(i64 %a2)
  %t6401 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6401)
  %t6402 = and i64 %t6401, -8
  %t6403 = inttoptr i64 %t6402 to ptr
  %t6404 = load i64, ptr %t6403
  %t6405 = inttoptr i64 %t6404 to ptr
  %t6406 = call fastcc i64%t6405(i64 %t6401, i64 1, i64 %t6399, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6407 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6407)
  %t6408 = and i64 %t6407, -8
  %t6409 = inttoptr i64 %t6408 to ptr
  %t6410 = load i64, ptr %t6409
  %t6411 = inttoptr i64 %t6410 to ptr
  %t6412 = call fastcc i64%t6411(i64 %t6407, i64 2, i64 %t6399, i64 %t6400, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6413 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6414 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6414)
  %t6415 = and i64 %t6414, -8
  %t6416 = inttoptr i64 %t6415 to ptr
  %t6417 = load i64, ptr %t6416
  %t6418 = inttoptr i64 %t6417 to ptr
  %t6419 = call fastcc i64%t6418(i64 %t6414, i64 4, i64 %t6413, i64 %t6406, i64 %t6412, i64 %t6400, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6420 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6421 = or i64 %t6412, %t6406
  %t6422 = and i64 %t6421, 7
  %t6423 = icmp eq i64 %t6422, 0
  br i1 %t6423, label %fixfast1319, label %fixslow1320
fixfast1319:
  %t6424 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6412, i64 %t6406)
  %t6425 = extractvalue {i64, i1} %t6424, 0
  %t6426 = extractvalue {i64, i1} %t6424, 1
  br i1 %t6426, label %fixslow1320, label %fixmerge1321
fixslow1320:
  %t6427 = call i64 @rt_sub(i64 %t6412, i64 %t6406)
  br label %fixmerge1321
fixmerge1321:
  %t6428 = phi i64 [ %t6425, %fixfast1319 ], [ %t6427, %fixslow1320 ]
  %t6429 = or i64 %a1, %t6428
  %t6430 = and i64 %t6429, 7
  %t6431 = icmp eq i64 %t6430, 0
  br i1 %t6431, label %fixfast1322, label %fixslow1323
fixfast1322:
  %t6432 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6428)
  %t6433 = extractvalue {i64, i1} %t6432, 0
  %t6434 = extractvalue {i64, i1} %t6432, 1
  br i1 %t6434, label %fixslow1323, label %fixmerge1324
fixslow1323:
  %t6435 = call i64 @rt_add(i64 %a1, i64 %t6428)
  br label %fixmerge1324
fixmerge1324:
  %t6436 = phi i64 [ %t6433, %fixfast1322 ], [ %t6435, %fixslow1323 ]
  %t6437 = call i64 @rt_bytevector_length(i64 %a0)
  %t6438 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6438)
  %t6439 = and i64 %t6438, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = load i64, ptr %t6440
  %t6442 = inttoptr i64 %t6441 to ptr
  %t6443 = call fastcc i64%t6442(i64 %t6438, i64 4, i64 %t6420, i64 %a1, i64 %t6436, i64 %t6437, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6444 = or i64 %t6406, %a1
  %t6445 = and i64 %t6444, 7
  %t6446 = icmp eq i64 %t6445, 0
  br i1 %t6446, label %fixfast1325, label %fixslow1326
fixfast1325:
  %t6447 = icmp slt i64 %t6406, %a1
  %t6448 = select i1 %t6447, i64 257, i64 1
  br label %fixmerge1327
fixslow1326:
  %t6449 = call i64 @rt_lt(i64 %t6406, i64 %a1)
  br label %fixmerge1327
fixmerge1327:
  %t6450 = phi i64 [ %t6448, %fixfast1325 ], [ %t6449, %fixslow1326 ]
  %t6451 = icmp ne i64 %t6450, 1
  br i1 %t6451, label %then1328, label %else1329
then1328:
  %t6452 = call ptr @rt_alloc_words(i64 6)
  %t6453 = ptrtoint ptr %t6452 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6452
  %t6454 = or i64 %t6453, 4
  %t6455 = getelementptr i64, ptr %t6452, i64 1
  store i64 %a0, ptr %t6455
  %t6456 = getelementptr i64, ptr %t6452, i64 2
  store i64 %a1, ptr %t6456
  %t6457 = getelementptr i64, ptr %t6452, i64 3
  store i64 %a2, ptr %t6457
  %t6458 = getelementptr i64, ptr %t6452, i64 4
  store i64 %t6406, ptr %t6458
  %t6459 = getelementptr i64, ptr %t6452, i64 5
  store i64 %t6454, ptr %t6459
  %t6460 = or i64 %t6412, %t6406
  %t6461 = and i64 %t6460, 7
  %t6462 = icmp eq i64 %t6461, 0
  br i1 %t6462, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t6463 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6412, i64 %t6406)
  %t6464 = extractvalue {i64, i1} %t6463, 0
  %t6465 = extractvalue {i64, i1} %t6463, 1
  br i1 %t6465, label %fixslow1331, label %fixmerge1332
fixslow1331:
  %t6466 = call i64 @rt_sub(i64 %t6412, i64 %t6406)
  br label %fixmerge1332
fixmerge1332:
  %t6467 = phi i64 [ %t6464, %fixfast1330 ], [ %t6466, %fixslow1331 ]
  %t6468 = or i64 %t6467, 8
  %t6469 = and i64 %t6468, 7
  %t6470 = icmp eq i64 %t6469, 0
  br i1 %t6470, label %fixfast1333, label %fixslow1334
fixfast1333:
  %t6471 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6467, i64 8)
  %t6472 = extractvalue {i64, i1} %t6471, 0
  %t6473 = extractvalue {i64, i1} %t6471, 1
  br i1 %t6473, label %fixslow1334, label %fixmerge1335
fixslow1334:
  %t6474 = call i64 @rt_sub(i64 %t6467, i64 8)
  br label %fixmerge1335
fixmerge1335:
  %t6475 = phi i64 [ %t6472, %fixfast1333 ], [ %t6474, %fixslow1334 ]
  %t6476 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6454, i64 1, i64 %t6475, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6476
else1329:
  %t6477 = call ptr @rt_alloc_words(i64 7)
  %t6478 = ptrtoint ptr %t6477 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1116" to i64), ptr %t6477
  %t6479 = or i64 %t6478, 4
  %t6480 = getelementptr i64, ptr %t6477, i64 1
  store i64 %t6412, ptr %t6480
  %t6481 = getelementptr i64, ptr %t6477, i64 2
  store i64 %t6406, ptr %t6481
  %t6482 = getelementptr i64, ptr %t6477, i64 3
  store i64 %a0, ptr %t6482
  %t6483 = getelementptr i64, ptr %t6477, i64 4
  store i64 %a1, ptr %t6483
  %t6484 = getelementptr i64, ptr %t6477, i64 5
  store i64 %a2, ptr %t6484
  %t6485 = getelementptr i64, ptr %t6477, i64 6
  store i64 %t6479, ptr %t6485
  %t6486 = musttail call fastcc i64 @"scheme.base:code_1116"(i64 %t6479, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6486
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6487 = call i64 @rt_bytevector_length(i64 %a2)
  %t6488 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6488)
  %t6489 = and i64 %t6488, -8
  %t6490 = inttoptr i64 %t6489 to ptr
  %t6491 = load i64, ptr %t6490
  %t6492 = inttoptr i64 %t6491 to ptr
  %t6493 = call fastcc i64%t6492(i64 %t6488, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6494 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6494)
  %t6495 = and i64 %t6494, -8
  %t6496 = inttoptr i64 %t6495 to ptr
  %t6497 = load i64, ptr %t6496
  %t6498 = inttoptr i64 %t6497 to ptr
  %t6499 = call fastcc i64%t6498(i64 %t6494, i64 2, i64 2, i64 %t6487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6500 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6501 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6501)
  %t6502 = and i64 %t6501, -8
  %t6503 = inttoptr i64 %t6502 to ptr
  %t6504 = load i64, ptr %t6503
  %t6505 = inttoptr i64 %t6504 to ptr
  %t6506 = call fastcc i64%t6505(i64 %t6501, i64 4, i64 %t6500, i64 %t6493, i64 %t6499, i64 %t6487, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6507 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6508 = or i64 %t6499, %t6493
  %t6509 = and i64 %t6508, 7
  %t6510 = icmp eq i64 %t6509, 0
  br i1 %t6510, label %fixfast1336, label %fixslow1337
fixfast1336:
  %t6511 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6499, i64 %t6493)
  %t6512 = extractvalue {i64, i1} %t6511, 0
  %t6513 = extractvalue {i64, i1} %t6511, 1
  br i1 %t6513, label %fixslow1337, label %fixmerge1338
fixslow1337:
  %t6514 = call i64 @rt_sub(i64 %t6499, i64 %t6493)
  br label %fixmerge1338
fixmerge1338:
  %t6515 = phi i64 [ %t6512, %fixfast1336 ], [ %t6514, %fixslow1337 ]
  %t6516 = or i64 %a1, %t6515
  %t6517 = and i64 %t6516, 7
  %t6518 = icmp eq i64 %t6517, 0
  br i1 %t6518, label %fixfast1339, label %fixslow1340
fixfast1339:
  %t6519 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6515)
  %t6520 = extractvalue {i64, i1} %t6519, 0
  %t6521 = extractvalue {i64, i1} %t6519, 1
  br i1 %t6521, label %fixslow1340, label %fixmerge1341
fixslow1340:
  %t6522 = call i64 @rt_add(i64 %a1, i64 %t6515)
  br label %fixmerge1341
fixmerge1341:
  %t6523 = phi i64 [ %t6520, %fixfast1339 ], [ %t6522, %fixslow1340 ]
  %t6524 = call i64 @rt_bytevector_length(i64 %a0)
  %t6525 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6525)
  %t6526 = and i64 %t6525, -8
  %t6527 = inttoptr i64 %t6526 to ptr
  %t6528 = load i64, ptr %t6527
  %t6529 = inttoptr i64 %t6528 to ptr
  %t6530 = call fastcc i64%t6529(i64 %t6525, i64 4, i64 %t6507, i64 %a1, i64 %t6523, i64 %t6524, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6531 = or i64 %t6493, %a1
  %t6532 = and i64 %t6531, 7
  %t6533 = icmp eq i64 %t6532, 0
  br i1 %t6533, label %fixfast1342, label %fixslow1343
fixfast1342:
  %t6534 = icmp slt i64 %t6493, %a1
  %t6535 = select i1 %t6534, i64 257, i64 1
  br label %fixmerge1344
fixslow1343:
  %t6536 = call i64 @rt_lt(i64 %t6493, i64 %a1)
  br label %fixmerge1344
fixmerge1344:
  %t6537 = phi i64 [ %t6535, %fixfast1342 ], [ %t6536, %fixslow1343 ]
  %t6538 = icmp ne i64 %t6537, 1
  br i1 %t6538, label %then1345, label %else1346
then1345:
  %t6539 = call ptr @rt_alloc_words(i64 6)
  %t6540 = ptrtoint ptr %t6539 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6539
  %t6541 = or i64 %t6540, 4
  %t6542 = getelementptr i64, ptr %t6539, i64 1
  store i64 %a0, ptr %t6542
  %t6543 = getelementptr i64, ptr %t6539, i64 2
  store i64 %a1, ptr %t6543
  %t6544 = getelementptr i64, ptr %t6539, i64 3
  store i64 %a2, ptr %t6544
  %t6545 = getelementptr i64, ptr %t6539, i64 4
  store i64 %t6493, ptr %t6545
  %t6546 = getelementptr i64, ptr %t6539, i64 5
  store i64 %t6541, ptr %t6546
  %t6547 = or i64 %t6499, %t6493
  %t6548 = and i64 %t6547, 7
  %t6549 = icmp eq i64 %t6548, 0
  br i1 %t6549, label %fixfast1347, label %fixslow1348
fixfast1347:
  %t6550 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6499, i64 %t6493)
  %t6551 = extractvalue {i64, i1} %t6550, 0
  %t6552 = extractvalue {i64, i1} %t6550, 1
  br i1 %t6552, label %fixslow1348, label %fixmerge1349
fixslow1348:
  %t6553 = call i64 @rt_sub(i64 %t6499, i64 %t6493)
  br label %fixmerge1349
fixmerge1349:
  %t6554 = phi i64 [ %t6551, %fixfast1347 ], [ %t6553, %fixslow1348 ]
  %t6555 = or i64 %t6554, 8
  %t6556 = and i64 %t6555, 7
  %t6557 = icmp eq i64 %t6556, 0
  br i1 %t6557, label %fixfast1350, label %fixslow1351
fixfast1350:
  %t6558 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6554, i64 8)
  %t6559 = extractvalue {i64, i1} %t6558, 0
  %t6560 = extractvalue {i64, i1} %t6558, 1
  br i1 %t6560, label %fixslow1351, label %fixmerge1352
fixslow1351:
  %t6561 = call i64 @rt_sub(i64 %t6554, i64 8)
  br label %fixmerge1352
fixmerge1352:
  %t6562 = phi i64 [ %t6559, %fixfast1350 ], [ %t6561, %fixslow1351 ]
  %t6563 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6541, i64 1, i64 %t6562, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6563
else1346:
  %t6564 = call ptr @rt_alloc_words(i64 7)
  %t6565 = ptrtoint ptr %t6564 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1116" to i64), ptr %t6564
  %t6566 = or i64 %t6565, 4
  %t6567 = getelementptr i64, ptr %t6564, i64 1
  store i64 %t6499, ptr %t6567
  %t6568 = getelementptr i64, ptr %t6564, i64 2
  store i64 %t6493, ptr %t6568
  %t6569 = getelementptr i64, ptr %t6564, i64 3
  store i64 %a0, ptr %t6569
  %t6570 = getelementptr i64, ptr %t6564, i64 4
  store i64 %a1, ptr %t6570
  %t6571 = getelementptr i64, ptr %t6564, i64 5
  store i64 %a2, ptr %t6571
  %t6572 = getelementptr i64, ptr %t6564, i64 6
  store i64 %t6566, ptr %t6572
  %t6573 = musttail call fastcc i64 @"scheme.base:code_1116"(i64 %t6566, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6573
}

define fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6578 = icmp eq i64 %argc, 1
  br i1 %t6578, label %argok1354, label %arityerr1353
arityerr1353:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1354:
  %t6579 = and i64 %self, -8
  %t6580 = inttoptr i64 %t6579 to ptr
  %t6581 = getelementptr i64, ptr %t6580, i64 1
  %t6582 = load i64, ptr %t6581
  %t6583 = or i64 %a0, %t6582
  %t6584 = and i64 %t6583, 7
  %t6585 = icmp eq i64 %t6584, 0
  br i1 %t6585, label %fixfast1355, label %fixslow1356
fixfast1355:
  %t6586 = icmp eq i64 %a0, %t6582
  %t6587 = select i1 %t6586, i64 257, i64 1
  br label %fixmerge1357
fixslow1356:
  %t6588 = call i64 @rt_num_eq(i64 %a0, i64 %t6582)
  br label %fixmerge1357
fixmerge1357:
  %t6589 = phi i64 [ %t6587, %fixfast1355 ], [ %t6588, %fixslow1356 ]
  %t6590 = icmp ne i64 %t6589, 1
  br i1 %t6590, label %then1358, label %else1359
then1358:
  %t6591 = and i64 %self, -8
  %t6592 = inttoptr i64 %t6591 to ptr
  %t6593 = getelementptr i64, ptr %t6592, i64 3
  %t6594 = load i64, ptr %t6593
  %t6595 = call i64 @rt_cdr(i64 %t6594)
  %t6596 = and i64 %self, -8
  %t6597 = inttoptr i64 %t6596 to ptr
  %t6598 = getelementptr i64, ptr %t6597, i64 4
  %t6599 = load i64, ptr %t6598
  %t6600 = and i64 %self, -8
  %t6601 = inttoptr i64 %t6600 to ptr
  %t6602 = getelementptr i64, ptr %t6601, i64 1
  %t6603 = load i64, ptr %t6602
  %t6604 = or i64 %t6599, %t6603
  %t6605 = and i64 %t6604, 7
  %t6606 = icmp eq i64 %t6605, 0
  br i1 %t6606, label %fixfast1360, label %fixslow1361
fixfast1360:
  %t6607 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6599, i64 %t6603)
  %t6608 = extractvalue {i64, i1} %t6607, 0
  %t6609 = extractvalue {i64, i1} %t6607, 1
  br i1 %t6609, label %fixslow1361, label %fixmerge1362
fixslow1361:
  %t6610 = call i64 @rt_add(i64 %t6599, i64 %t6603)
  br label %fixmerge1362
fixmerge1362:
  %t6611 = phi i64 [ %t6608, %fixfast1360 ], [ %t6610, %fixslow1361 ]
  %t6612 = and i64 %self, -8
  %t6613 = inttoptr i64 %t6612 to ptr
  %t6614 = getelementptr i64, ptr %t6613, i64 2
  %t6615 = load i64, ptr %t6614
  %t6616 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6615, i64 2, i64 %t6595, i64 %t6611, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6616
else1359:
  %t6617 = and i64 %self, -8
  %t6618 = inttoptr i64 %t6617 to ptr
  %t6619 = getelementptr i64, ptr %t6618, i64 5
  %t6620 = load i64, ptr %t6619
  %t6621 = and i64 %self, -8
  %t6622 = inttoptr i64 %t6621 to ptr
  %t6623 = getelementptr i64, ptr %t6622, i64 4
  %t6624 = load i64, ptr %t6623
  %t6625 = or i64 %t6624, %a0
  %t6626 = and i64 %t6625, 7
  %t6627 = icmp eq i64 %t6626, 0
  br i1 %t6627, label %fixfast1363, label %fixslow1364
fixfast1363:
  %t6628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6624, i64 %a0)
  %t6629 = extractvalue {i64, i1} %t6628, 0
  %t6630 = extractvalue {i64, i1} %t6628, 1
  br i1 %t6630, label %fixslow1364, label %fixmerge1365
fixslow1364:
  %t6631 = call i64 @rt_add(i64 %t6624, i64 %a0)
  br label %fixmerge1365
fixmerge1365:
  %t6632 = phi i64 [ %t6629, %fixfast1363 ], [ %t6631, %fixslow1364 ]
  %t6633 = and i64 %self, -8
  %t6634 = inttoptr i64 %t6633 to ptr
  %t6635 = getelementptr i64, ptr %t6634, i64 6
  %t6636 = load i64, ptr %t6635
  %t6637 = call i64 @rt_bytevector_u8_ref(i64 %t6636, i64 %a0)
  %t6638 = call i64 @rt_bytevector_u8_set(i64 %t6620, i64 %t6632, i64 %t6637)
  %t6639 = or i64 %a0, 8
  %t6640 = and i64 %t6639, 7
  %t6641 = icmp eq i64 %t6640, 0
  br i1 %t6641, label %fixfast1366, label %fixslow1367
fixfast1366:
  %t6642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6643 = extractvalue {i64, i1} %t6642, 0
  %t6644 = extractvalue {i64, i1} %t6642, 1
  br i1 %t6644, label %fixslow1367, label %fixmerge1368
fixslow1367:
  %t6645 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1368
fixmerge1368:
  %t6646 = phi i64 [ %t6643, %fixfast1366 ], [ %t6645, %fixslow1367 ]
  %t6647 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 1, i64 %t6646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6647
}

define fastcc i64 @"scheme.base:code_1130"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6648 = icmp eq i64 %argc, 2
  br i1 %t6648, label %argok1370, label %arityerr1369
arityerr1369:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1370:
  %t6649 = call i64 @rt_null_p(i64 %a0)
  %t6650 = icmp ne i64 %t6649, 1
  br i1 %t6650, label %then1371, label %else1372
then1371:
  %t6651 = and i64 %self, -8
  %t6652 = inttoptr i64 %t6651 to ptr
  %t6653 = getelementptr i64, ptr %t6652, i64 1
  %t6654 = load i64, ptr %t6653
  ret i64 %t6654
else1372:
  %t6655 = call i64 @rt_car(i64 %a0)
  %t6656 = call i64 @rt_bytevector_length(i64 %t6655)
  %t6657 = call ptr @rt_alloc_words(i64 8)
  %t6658 = ptrtoint ptr %t6657 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1132" to i64), ptr %t6657
  %t6659 = or i64 %t6658, 4
  %t6660 = getelementptr i64, ptr %t6657, i64 1
  store i64 %t6656, ptr %t6660
  %t6661 = and i64 %self, -8
  %t6662 = inttoptr i64 %t6661 to ptr
  %t6663 = getelementptr i64, ptr %t6662, i64 2
  %t6664 = load i64, ptr %t6663
  %t6665 = getelementptr i64, ptr %t6657, i64 2
  store i64 %t6664, ptr %t6665
  %t6666 = getelementptr i64, ptr %t6657, i64 3
  store i64 %a0, ptr %t6666
  %t6667 = getelementptr i64, ptr %t6657, i64 4
  store i64 %a1, ptr %t6667
  %t6668 = and i64 %self, -8
  %t6669 = inttoptr i64 %t6668 to ptr
  %t6670 = getelementptr i64, ptr %t6669, i64 1
  %t6671 = load i64, ptr %t6670
  %t6672 = getelementptr i64, ptr %t6657, i64 5
  store i64 %t6671, ptr %t6672
  %t6673 = getelementptr i64, ptr %t6657, i64 6
  store i64 %t6655, ptr %t6673
  %t6674 = getelementptr i64, ptr %t6657, i64 7
  store i64 %t6659, ptr %t6674
  %t6675 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %t6659, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6675
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6676 = icmp sge i64 %argc, 0
  br i1 %t6676, label %argok1374, label %arityerr1373
arityerr1373:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1374:
  %t6677 = call ptr @rt_alloc_words(i64 8)
  %t6678 = getelementptr i64, ptr %t6677, i64 0
  store i64 %a0, ptr %t6678
  %t6679 = getelementptr i64, ptr %t6677, i64 1
  store i64 %a1, ptr %t6679
  %t6680 = getelementptr i64, ptr %t6677, i64 2
  store i64 %a2, ptr %t6680
  %t6681 = getelementptr i64, ptr %t6677, i64 3
  store i64 %a3, ptr %t6681
  %t6682 = getelementptr i64, ptr %t6677, i64 4
  store i64 %a4, ptr %t6682
  %t6683 = getelementptr i64, ptr %t6677, i64 5
  store i64 %a5, ptr %t6683
  %t6684 = getelementptr i64, ptr %t6677, i64 6
  store i64 %a6, ptr %t6684
  %t6685 = getelementptr i64, ptr %t6677, i64 7
  store i64 %a7, ptr %t6685
  %t6686 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6677, ptr %overflow)
  %t6687 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6687)
  %t6688 = and i64 %t6687, -8
  %t6689 = inttoptr i64 %t6688 to ptr
  %t6690 = load i64, ptr %t6689
  %t6691 = inttoptr i64 %t6690 to ptr
  %t6692 = call fastcc i64%t6691(i64 %t6687, i64 1, i64 %t6686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6693 = call i64 @rt_make_bytevector(i64 %t6692, i64 0)
  %t6694 = call ptr @rt_alloc_words(i64 3)
  %t6695 = ptrtoint ptr %t6694 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6694
  %t6696 = or i64 %t6695, 4
  %t6697 = getelementptr i64, ptr %t6694, i64 1
  store i64 %t6693, ptr %t6697
  %t6698 = getelementptr i64, ptr %t6694, i64 2
  store i64 %t6696, ptr %t6698
  %t6699 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6696, i64 2, i64 %t6686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6699
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6700 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6700)
  %t6701 = and i64 %t6700, -8
  %t6702 = inttoptr i64 %t6701 to ptr
  %t6703 = load i64, ptr %t6702
  %t6704 = inttoptr i64 %t6703 to ptr
  %t6705 = call fastcc i64%t6704(i64 %t6700, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6706 = call i64 @rt_make_bytevector(i64 %t6705, i64 0)
  %t6707 = call ptr @rt_alloc_words(i64 3)
  %t6708 = ptrtoint ptr %t6707 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6707
  %t6709 = or i64 %t6708, 4
  %t6710 = getelementptr i64, ptr %t6707, i64 1
  store i64 %t6706, ptr %t6710
  %t6711 = getelementptr i64, ptr %t6707, i64 2
  store i64 %t6709, ptr %t6711
  %t6712 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6709, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6712
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6717 = icmp eq i64 %argc, 1
  br i1 %t6717, label %argok1376, label %arityerr1375
arityerr1375:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1376:
  %t6718 = call i64 @rt_null_p(i64 %a0)
  %t6719 = icmp ne i64 %t6718, 1
  br i1 %t6719, label %then1377, label %else1378
then1377:
  ret i64 0
else1378:
  %t6720 = call i64 @rt_car(i64 %a0)
  %t6721 = call i64 @rt_bytevector_length(i64 %t6720)
  %t6722 = call i64 @rt_cdr(i64 %a0)
  %t6723 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6723)
  %t6724 = and i64 %t6723, -8
  %t6725 = inttoptr i64 %t6724 to ptr
  %t6726 = load i64, ptr %t6725
  %t6727 = inttoptr i64 %t6726 to ptr
  %t6728 = call fastcc i64%t6727(i64 %t6723, i64 1, i64 %t6722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6729 = or i64 %t6721, %t6728
  %t6730 = and i64 %t6729, 7
  %t6731 = icmp eq i64 %t6730, 0
  br i1 %t6731, label %fixfast1379, label %fixslow1380
fixfast1379:
  %t6732 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6721, i64 %t6728)
  %t6733 = extractvalue {i64, i1} %t6732, 0
  %t6734 = extractvalue {i64, i1} %t6732, 1
  br i1 %t6734, label %fixslow1380, label %fixmerge1381
fixslow1380:
  %t6735 = call i64 @rt_add(i64 %t6721, i64 %t6728)
  br label %fixmerge1381
fixmerge1381:
  %t6736 = phi i64 [ %t6733, %fixfast1379 ], [ %t6735, %fixslow1380 ]
  ret i64 %t6736
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6742 = icmp eq i64 %argc, 2
  br i1 %t6742, label %argok1383, label %arityerr1382
arityerr1382:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1383:
  %t6743 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6743)
  %t6744 = and i64 %t6743, -8
  %t6745 = inttoptr i64 %t6744 to ptr
  %t6746 = load i64, ptr %t6745
  %t6747 = inttoptr i64 %t6746 to ptr
  %t6748 = call fastcc i64%t6747(i64 %t6743, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6749 = or i64 %a0, %t6748
  %t6750 = and i64 %t6749, 7
  %t6751 = icmp eq i64 %t6750, 0
  br i1 %t6751, label %fixfast1384, label %fixslow1385
fixfast1384:
  %t6752 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6748)
  %t6753 = extractvalue {i64, i1} %t6752, 0
  %t6754 = extractvalue {i64, i1} %t6752, 1
  br i1 %t6754, label %fixslow1385, label %fixmerge1386
fixslow1385:
  %t6755 = call i64 @rt_sub(i64 %a0, i64 %t6748)
  br label %fixmerge1386
fixmerge1386:
  %t6756 = phi i64 [ %t6753, %fixfast1384 ], [ %t6755, %fixslow1385 ]
  %t6757 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6757)
  %t6758 = and i64 %t6757, -8
  %t6759 = inttoptr i64 %t6758 to ptr
  %t6760 = load i64, ptr %t6759
  %t6761 = inttoptr i64 %t6760 to ptr
  %t6762 = call fastcc i64%t6761(i64 %t6757, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6763 = or i64 %a0, %t6762
  %t6764 = and i64 %t6763, 7
  %t6765 = icmp eq i64 %t6764, 0
  br i1 %t6765, label %fixfast1387, label %fixslow1388
fixfast1387:
  %t6766 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6762)
  %t6767 = extractvalue {i64, i1} %t6766, 0
  %t6768 = extractvalue {i64, i1} %t6766, 1
  br i1 %t6768, label %fixslow1388, label %fixmerge1389
fixslow1388:
  %t6769 = call i64 @rt_add(i64 %a0, i64 %t6762)
  br label %fixmerge1389
fixmerge1389:
  %t6770 = phi i64 [ %t6767, %fixfast1387 ], [ %t6769, %fixslow1388 ]
  %t6771 = call i64 @rt_exact_p(i64 %a0)
  %t6772 = icmp ne i64 %t6771, 1
  br i1 %t6772, label %then1390, label %else1391
then1390:
  %t6773 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1392
else1391:
  br label %merge1392
merge1392:
  %t6774 = phi i64 [ %t6773, %then1390 ], [ 1, %else1391 ]
  %t6775 = icmp ne i64 %t6774, 1
  br i1 %t6775, label %then1393, label %else1394
then1393:
  %t6776 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6776)
  %t6777 = and i64 %t6776, -8
  %t6778 = inttoptr i64 %t6777 to ptr
  %t6779 = load i64, ptr %t6778
  %t6780 = inttoptr i64 %t6779 to ptr
  %t6781 = musttail call fastcc i64 %t6780(i64 %t6776, i64 2, i64 %t6756, i64 %t6770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6781
else1394:
  %t6782 = call i64 @rt_exact_to_inexact(i64 %t6756)
  %t6783 = call i64 @rt_exact_to_inexact(i64 %t6770)
  %t6784 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6784)
  %t6785 = and i64 %t6784, -8
  %t6786 = inttoptr i64 %t6785 to ptr
  %t6787 = load i64, ptr %t6786
  %t6788 = inttoptr i64 %t6787 to ptr
  %t6789 = musttail call fastcc i64 %t6788(i64 %t6784, i64 2, i64 %t6782, i64 %t6783, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6789
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6794 = icmp eq i64 %argc, 2
  br i1 %t6794, label %argok1396, label %arityerr1395
arityerr1395:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1396:
  %t6795 = or i64 %a0, 0
  %t6796 = and i64 %t6795, 7
  %t6797 = icmp eq i64 %t6796, 0
  br i1 %t6797, label %fixfast1397, label %fixslow1398
fixfast1397:
  %t6798 = icmp slt i64 %a0, 0
  %t6799 = select i1 %t6798, i64 257, i64 1
  br label %fixmerge1399
fixslow1398:
  %t6800 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1399
fixmerge1399:
  %t6801 = phi i64 [ %t6799, %fixfast1397 ], [ %t6800, %fixslow1398 ]
  %t6802 = icmp ne i64 %t6801, 1
  br i1 %t6802, label %then1400, label %else1401
then1400:
  br label %merge1402
else1401:
  %t6803 = or i64 %a0, 0
  %t6804 = and i64 %t6803, 7
  %t6805 = icmp eq i64 %t6804, 0
  br i1 %t6805, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t6806 = icmp eq i64 %a0, 0
  %t6807 = select i1 %t6806, i64 257, i64 1
  br label %fixmerge1405
fixslow1404:
  %t6808 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1405
fixmerge1405:
  %t6809 = phi i64 [ %t6807, %fixfast1403 ], [ %t6808, %fixslow1404 ]
  br label %merge1402
merge1402:
  %t6810 = phi i64 [ 257, %then1400 ], [ %t6809, %fixmerge1405 ]
  %t6811 = icmp ne i64 %t6810, 1
  br i1 %t6811, label %then1406, label %else1407
then1406:
  %t6812 = or i64 0, %a1
  %t6813 = and i64 %t6812, 7
  %t6814 = icmp eq i64 %t6813, 0
  br i1 %t6814, label %fixfast1409, label %fixslow1410
fixfast1409:
  %t6815 = icmp slt i64 0, %a1
  %t6816 = select i1 %t6815, i64 257, i64 1
  br label %fixmerge1411
fixslow1410:
  %t6817 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1411
fixmerge1411:
  %t6818 = phi i64 [ %t6816, %fixfast1409 ], [ %t6817, %fixslow1410 ]
  %t6819 = icmp ne i64 %t6818, 1
  br i1 %t6819, label %then1412, label %else1413
then1412:
  br label %merge1414
else1413:
  %t6820 = or i64 0, %a1
  %t6821 = and i64 %t6820, 7
  %t6822 = icmp eq i64 %t6821, 0
  br i1 %t6822, label %fixfast1415, label %fixslow1416
fixfast1415:
  %t6823 = icmp eq i64 0, %a1
  %t6824 = select i1 %t6823, i64 257, i64 1
  br label %fixmerge1417
fixslow1416:
  %t6825 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1417
fixmerge1417:
  %t6826 = phi i64 [ %t6824, %fixfast1415 ], [ %t6825, %fixslow1416 ]
  br label %merge1414
merge1414:
  %t6827 = phi i64 [ 257, %then1412 ], [ %t6826, %fixmerge1417 ]
  br label %merge1408
else1407:
  br label %merge1408
merge1408:
  %t6828 = phi i64 [ %t6827, %merge1414 ], [ 1, %else1407 ]
  %t6829 = icmp ne i64 %t6828, 1
  br i1 %t6829, label %then1418, label %else1419
then1418:
  ret i64 0
else1419:
  %t6830 = or i64 0, %a0
  %t6831 = and i64 %t6830, 7
  %t6832 = icmp eq i64 %t6831, 0
  br i1 %t6832, label %fixfast1420, label %fixslow1421
fixfast1420:
  %t6833 = icmp slt i64 0, %a0
  %t6834 = select i1 %t6833, i64 257, i64 1
  br label %fixmerge1422
fixslow1421:
  %t6835 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1422
fixmerge1422:
  %t6836 = phi i64 [ %t6834, %fixfast1420 ], [ %t6835, %fixslow1421 ]
  %t6837 = icmp ne i64 %t6836, 1
  br i1 %t6837, label %then1423, label %else1424
then1423:
  %t6838 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6838)
  %t6839 = and i64 %t6838, -8
  %t6840 = inttoptr i64 %t6839 to ptr
  %t6841 = load i64, ptr %t6840
  %t6842 = inttoptr i64 %t6841 to ptr
  %t6843 = call fastcc i64%t6842(i64 %t6838, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6844 = or i64 %t6843, %a1
  %t6845 = and i64 %t6844, 7
  %t6846 = icmp eq i64 %t6845, 0
  br i1 %t6846, label %fixfast1425, label %fixslow1426
fixfast1425:
  %t6847 = icmp slt i64 %t6843, %a1
  %t6848 = select i1 %t6847, i64 257, i64 1
  br label %fixmerge1427
fixslow1426:
  %t6849 = call i64 @rt_lt(i64 %t6843, i64 %a1)
  br label %fixmerge1427
fixmerge1427:
  %t6850 = phi i64 [ %t6848, %fixfast1425 ], [ %t6849, %fixslow1426 ]
  %t6851 = icmp ne i64 %t6850, 1
  br i1 %t6851, label %then1428, label %else1429
then1428:
  br label %merge1430
else1429:
  %t6852 = or i64 %t6843, %a1
  %t6853 = and i64 %t6852, 7
  %t6854 = icmp eq i64 %t6853, 0
  br i1 %t6854, label %fixfast1431, label %fixslow1432
fixfast1431:
  %t6855 = icmp eq i64 %t6843, %a1
  %t6856 = select i1 %t6855, i64 257, i64 1
  br label %fixmerge1433
fixslow1432:
  %t6857 = call i64 @rt_num_eq(i64 %t6843, i64 %a1)
  br label %fixmerge1433
fixmerge1433:
  %t6858 = phi i64 [ %t6856, %fixfast1431 ], [ %t6857, %fixslow1432 ]
  br label %merge1430
merge1430:
  %t6859 = phi i64 [ 257, %then1428 ], [ %t6858, %fixmerge1433 ]
  %t6860 = icmp ne i64 %t6859, 1
  br i1 %t6860, label %then1434, label %else1435
then1434:
  %t6861 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6861)
  %t6862 = and i64 %t6861, -8
  %t6863 = inttoptr i64 %t6862 to ptr
  %t6864 = load i64, ptr %t6863
  %t6865 = inttoptr i64 %t6864 to ptr
  %t6866 = musttail call fastcc i64 %t6865(i64 %t6861, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6866
else1435:
  %t6867 = call i64 @rt_make_string(ptr @.str.lit.44, i64 69)
  %t6868 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6868)
  %t6869 = and i64 %t6868, -8
  %t6870 = inttoptr i64 %t6869 to ptr
  %t6871 = load i64, ptr %t6870
  %t6872 = inttoptr i64 %t6871 to ptr
  %t6873 = musttail call fastcc i64 %t6872(i64 %t6868, i64 3, i64 %t6867, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6873
else1424:
  %t6874 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6874)
  %t6875 = and i64 %t6874, -8
  %t6876 = inttoptr i64 %t6875 to ptr
  %t6877 = load i64, ptr %t6876
  %t6878 = inttoptr i64 %t6877 to ptr
  %t6879 = call fastcc i64%t6878(i64 %t6874, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6880 = or i64 %a0, %t6879
  %t6881 = and i64 %t6880, 7
  %t6882 = icmp eq i64 %t6881, 0
  br i1 %t6882, label %fixfast1436, label %fixslow1437
fixfast1436:
  %t6883 = icmp slt i64 %a0, %t6879
  %t6884 = select i1 %t6883, i64 257, i64 1
  br label %fixmerge1438
fixslow1437:
  %t6885 = call i64 @rt_lt(i64 %a0, i64 %t6879)
  br label %fixmerge1438
fixmerge1438:
  %t6886 = phi i64 [ %t6884, %fixfast1436 ], [ %t6885, %fixslow1437 ]
  %t6887 = icmp ne i64 %t6886, 1
  br i1 %t6887, label %then1439, label %else1440
then1439:
  br label %merge1441
else1440:
  %t6888 = or i64 %a0, %t6879
  %t6889 = and i64 %t6888, 7
  %t6890 = icmp eq i64 %t6889, 0
  br i1 %t6890, label %fixfast1442, label %fixslow1443
fixfast1442:
  %t6891 = icmp eq i64 %a0, %t6879
  %t6892 = select i1 %t6891, i64 257, i64 1
  br label %fixmerge1444
fixslow1443:
  %t6893 = call i64 @rt_num_eq(i64 %a0, i64 %t6879)
  br label %fixmerge1444
fixmerge1444:
  %t6894 = phi i64 [ %t6892, %fixfast1442 ], [ %t6893, %fixslow1443 ]
  br label %merge1441
merge1441:
  %t6895 = phi i64 [ 257, %then1439 ], [ %t6894, %fixmerge1444 ]
  %t6896 = icmp ne i64 %t6895, 1
  br i1 %t6896, label %then1445, label %else1446
then1445:
  %t6897 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6897)
  %t6898 = and i64 %t6897, -8
  %t6899 = inttoptr i64 %t6898 to ptr
  %t6900 = load i64, ptr %t6899
  %t6901 = inttoptr i64 %t6900 to ptr
  %t6902 = musttail call fastcc i64 %t6901(i64 %t6897, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6902
else1446:
  %t6903 = call i64 @rt_make_string(ptr @.str.lit.45, i64 69)
  %t6904 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6904)
  %t6905 = and i64 %t6904, -8
  %t6906 = inttoptr i64 %t6905 to ptr
  %t6907 = load i64, ptr %t6906
  %t6908 = inttoptr i64 %t6907 to ptr
  %t6909 = musttail call fastcc i64 %t6908(i64 %t6904, i64 3, i64 %t6903, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6909
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6914 = icmp eq i64 %argc, 1
  br i1 %t6914, label %argok1448, label %arityerr1447
arityerr1447:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1448:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6919 = icmp eq i64 %argc, 1
  br i1 %t6919, label %argok1450, label %arityerr1449
arityerr1449:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1450:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6924 = icmp eq i64 %argc, 1
  br i1 %t6924, label %argok1452, label %arityerr1451
arityerr1451:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1452:
  %t6925 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6926 = or i64 %t6925, %a0
  %t6927 = and i64 %t6926, 7
  %t6928 = icmp eq i64 %t6927, 0
  br i1 %t6928, label %fixfast1453, label %fixslow1454
fixfast1453:
  %t6929 = icmp slt i64 %t6925, %a0
  %t6930 = select i1 %t6929, i64 257, i64 1
  br label %fixmerge1455
fixslow1454:
  %t6931 = call i64 @rt_lt(i64 %t6925, i64 %a0)
  br label %fixmerge1455
fixmerge1455:
  %t6932 = phi i64 [ %t6930, %fixfast1453 ], [ %t6931, %fixslow1454 ]
  %t6933 = icmp ne i64 %t6932, 1
  br i1 %t6933, label %then1456, label %else1457
then1456:
  %t6934 = call i64 @rt_make_string(ptr @.str.lit.46, i64 59)
  %t6935 = and i64 %self, -8
  %t6936 = inttoptr i64 %t6935 to ptr
  %t6937 = getelementptr i64, ptr %t6936, i64 1
  %t6938 = load i64, ptr %t6937
  %t6939 = and i64 %self, -8
  %t6940 = inttoptr i64 %t6939 to ptr
  %t6941 = getelementptr i64, ptr %t6940, i64 2
  %t6942 = load i64, ptr %t6941
  %t6943 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6943)
  %t6944 = and i64 %t6943, -8
  %t6945 = inttoptr i64 %t6944 to ptr
  %t6946 = load i64, ptr %t6945
  %t6947 = inttoptr i64 %t6946 to ptr
  %t6948 = musttail call fastcc i64 %t6947(i64 %t6943, i64 3, i64 %t6934, i64 %t6938, i64 %t6942, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6948
else1457:
  %t6949 = and i64 %self, -8
  %t6950 = inttoptr i64 %t6949 to ptr
  %t6951 = getelementptr i64, ptr %t6950, i64 1
  %t6952 = load i64, ptr %t6951
  %t6953 = or i64 %t6952, %a0
  %t6954 = and i64 %t6953, 7
  %t6955 = icmp eq i64 %t6954, 0
  br i1 %t6955, label %fixfast1458, label %fixslow1459
fixfast1458:
  %t6956 = ashr i64 %t6952, 3
  %t6957 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6956, i64 %a0)
  %t6958 = extractvalue {i64, i1} %t6957, 0
  %t6959 = extractvalue {i64, i1} %t6957, 1
  br i1 %t6959, label %fixslow1459, label %fixmerge1460
fixslow1459:
  %t6960 = call i64 @rt_mul(i64 %t6952, i64 %a0)
  br label %fixmerge1460
fixmerge1460:
  %t6961 = phi i64 [ %t6958, %fixfast1458 ], [ %t6960, %fixslow1459 ]
  %t6962 = and i64 %self, -8
  %t6963 = inttoptr i64 %t6962 to ptr
  %t6964 = getelementptr i64, ptr %t6963, i64 2
  %t6965 = load i64, ptr %t6964
  %t6966 = or i64 %t6965, %a0
  %t6967 = and i64 %t6966, 7
  %t6968 = icmp eq i64 %t6967, 0
  br i1 %t6968, label %fixfast1461, label %fixslow1462
fixfast1461:
  %t6969 = ashr i64 %t6965, 3
  %t6970 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6969, i64 %a0)
  %t6971 = extractvalue {i64, i1} %t6970, 0
  %t6972 = extractvalue {i64, i1} %t6970, 1
  br i1 %t6972, label %fixslow1462, label %fixmerge1463
fixslow1462:
  %t6973 = call i64 @rt_mul(i64 %t6965, i64 %a0)
  br label %fixmerge1463
fixmerge1463:
  %t6974 = phi i64 [ %t6971, %fixfast1461 ], [ %t6973, %fixslow1462 ]
  %t6975 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6975)
  %t6976 = and i64 %t6975, -8
  %t6977 = inttoptr i64 %t6976 to ptr
  %t6978 = load i64, ptr %t6977
  %t6979 = inttoptr i64 %t6978 to ptr
  %t6980 = call fastcc i64%t6979(i64 %t6975, i64 2, i64 %t6961, i64 %t6974, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6981 = icmp ne i64 %t6980, 1
  br i1 %t6981, label %then1464, label %else1465
then1464:
  %t6982 = call i64 @rt_exact_to_inexact(i64 %t6980)
  %t6983 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6984 = call i64 @rt_div(i64 %t6982, i64 %t6983)
  ret i64 %t6984
else1465:
  %t6985 = or i64 %a0, 8
  %t6986 = and i64 %t6985, 7
  %t6987 = icmp eq i64 %t6986, 0
  br i1 %t6987, label %fixfast1466, label %fixslow1467
fixfast1466:
  %t6988 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6989 = extractvalue {i64, i1} %t6988, 0
  %t6990 = extractvalue {i64, i1} %t6988, 1
  br i1 %t6990, label %fixslow1467, label %fixmerge1468
fixslow1467:
  %t6991 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1468
fixmerge1468:
  %t6992 = phi i64 [ %t6989, %fixfast1466 ], [ %t6991, %fixslow1467 ]
  %t6993 = musttail call fastcc i64 @"scheme.base:code_1170"(i64 %self, i64 1, i64 %t6992, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6993
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6994 = icmp eq i64 %argc, 2
  br i1 %t6994, label %argok1470, label %arityerr1469
arityerr1469:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1470:
  %t6995 = call i64 @rt_flonum_lit(ptr @.flo.lit.47)
  %t6996 = or i64 %a0, %t6995
  %t6997 = and i64 %t6996, 7
  %t6998 = icmp eq i64 %t6997, 0
  br i1 %t6998, label %fixfast1471, label %fixslow1472
fixfast1471:
  %t6999 = icmp slt i64 %a0, %t6995
  %t7000 = select i1 %t6999, i64 257, i64 1
  br label %fixmerge1473
fixslow1472:
  %t7001 = call i64 @rt_lt(i64 %a0, i64 %t6995)
  br label %fixmerge1473
fixmerge1473:
  %t7002 = phi i64 [ %t7000, %fixfast1471 ], [ %t7001, %fixslow1472 ]
  %t7003 = icmp ne i64 %t7002, 1
  br i1 %t7003, label %then1474, label %else1475
then1474:
  br label %merge1476
else1475:
  %t7004 = or i64 %a0, %t6995
  %t7005 = and i64 %t7004, 7
  %t7006 = icmp eq i64 %t7005, 0
  br i1 %t7006, label %fixfast1477, label %fixslow1478
fixfast1477:
  %t7007 = icmp eq i64 %a0, %t6995
  %t7008 = select i1 %t7007, i64 257, i64 1
  br label %fixmerge1479
fixslow1478:
  %t7009 = call i64 @rt_num_eq(i64 %a0, i64 %t6995)
  br label %fixmerge1479
fixmerge1479:
  %t7010 = phi i64 [ %t7008, %fixfast1477 ], [ %t7009, %fixslow1478 ]
  br label %merge1476
merge1476:
  %t7011 = phi i64 [ 257, %then1474 ], [ %t7010, %fixmerge1479 ]
  %t7012 = icmp ne i64 %t7011, 1
  br i1 %t7012, label %then1480, label %else1481
then1480:
  %t7013 = call i64 @rt_flonum_lit(ptr @.flo.lit.48)
  %t7014 = or i64 %t7013, %a1
  %t7015 = and i64 %t7014, 7
  %t7016 = icmp eq i64 %t7015, 0
  br i1 %t7016, label %fixfast1483, label %fixslow1484
fixfast1483:
  %t7017 = icmp slt i64 %t7013, %a1
  %t7018 = select i1 %t7017, i64 257, i64 1
  br label %fixmerge1485
fixslow1484:
  %t7019 = call i64 @rt_lt(i64 %t7013, i64 %a1)
  br label %fixmerge1485
fixmerge1485:
  %t7020 = phi i64 [ %t7018, %fixfast1483 ], [ %t7019, %fixslow1484 ]
  %t7021 = icmp ne i64 %t7020, 1
  br i1 %t7021, label %then1486, label %else1487
then1486:
  br label %merge1488
else1487:
  %t7022 = or i64 %t7013, %a1
  %t7023 = and i64 %t7022, 7
  %t7024 = icmp eq i64 %t7023, 0
  br i1 %t7024, label %fixfast1489, label %fixslow1490
fixfast1489:
  %t7025 = icmp eq i64 %t7013, %a1
  %t7026 = select i1 %t7025, i64 257, i64 1
  br label %fixmerge1491
fixslow1490:
  %t7027 = call i64 @rt_num_eq(i64 %t7013, i64 %a1)
  br label %fixmerge1491
fixmerge1491:
  %t7028 = phi i64 [ %t7026, %fixfast1489 ], [ %t7027, %fixslow1490 ]
  br label %merge1488
merge1488:
  %t7029 = phi i64 [ 257, %then1486 ], [ %t7028, %fixmerge1491 ]
  br label %merge1482
else1481:
  br label %merge1482
merge1482:
  %t7030 = phi i64 [ %t7029, %merge1488 ], [ 1, %else1481 ]
  %t7031 = icmp ne i64 %t7030, 1
  br i1 %t7031, label %then1492, label %else1493
then1492:
  %t7032 = call i64 @rt_flonum_lit(ptr @.flo.lit.49)
  ret i64 %t7032
else1493:
  %t7033 = call ptr @rt_alloc_words(i64 4)
  %t7034 = ptrtoint ptr %t7033 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1170" to i64), ptr %t7033
  %t7035 = or i64 %t7034, 4
  %t7036 = getelementptr i64, ptr %t7033, i64 1
  store i64 %a0, ptr %t7036
  %t7037 = getelementptr i64, ptr %t7033, i64 2
  store i64 %a1, ptr %t7037
  %t7038 = getelementptr i64, ptr %t7033, i64 3
  store i64 %t7035, ptr %t7038
  %t7039 = musttail call fastcc i64 @"scheme.base:code_1170"(i64 %t7035, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7039
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7044 = icmp eq i64 %argc, 2
  br i1 %t7044, label %argok1495, label %arityerr1494
arityerr1494:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1495:
  %t7045 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7045)
  %t7046 = and i64 %t7045, -8
  %t7047 = inttoptr i64 %t7046 to ptr
  %t7048 = load i64, ptr %t7047
  %t7049 = inttoptr i64 %t7048 to ptr
  %t7050 = call fastcc i64%t7049(i64 %t7045, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7051 = call i64 @rt_exact_to_inexact(i64 %t7050)
  %t7052 = or i64 %t7051, %a1
  %t7053 = and i64 %t7052, 7
  %t7054 = icmp eq i64 %t7053, 0
  br i1 %t7054, label %fixfast1496, label %fixslow1497
fixfast1496:
  %t7055 = icmp slt i64 %t7051, %a1
  %t7056 = select i1 %t7055, i64 257, i64 1
  br label %fixmerge1498
fixslow1497:
  %t7057 = call i64 @rt_lt(i64 %t7051, i64 %a1)
  br label %fixmerge1498
fixmerge1498:
  %t7058 = phi i64 [ %t7056, %fixfast1496 ], [ %t7057, %fixslow1497 ]
  %t7059 = icmp ne i64 %t7058, 1
  br i1 %t7059, label %then1499, label %else1500
then1499:
  br label %merge1501
else1500:
  %t7060 = or i64 %t7051, %a1
  %t7061 = and i64 %t7060, 7
  %t7062 = icmp eq i64 %t7061, 0
  br i1 %t7062, label %fixfast1502, label %fixslow1503
fixfast1502:
  %t7063 = icmp eq i64 %t7051, %a1
  %t7064 = select i1 %t7063, i64 257, i64 1
  br label %fixmerge1504
fixslow1503:
  %t7065 = call i64 @rt_num_eq(i64 %t7051, i64 %a1)
  br label %fixmerge1504
fixmerge1504:
  %t7066 = phi i64 [ %t7064, %fixfast1502 ], [ %t7065, %fixslow1503 ]
  br label %merge1501
merge1501:
  %t7067 = phi i64 [ 257, %then1499 ], [ %t7066, %fixmerge1504 ]
  %t7068 = icmp ne i64 %t7067, 1
  br i1 %t7068, label %then1505, label %else1506
then1505:
  ret i64 %t7050
else1506:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7073 = icmp eq i64 %argc, 1
  br i1 %t7073, label %argok1508, label %arityerr1507
arityerr1507:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1508:
  %t7074 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7074)
  %t7075 = and i64 %t7074, -8
  %t7076 = inttoptr i64 %t7075 to ptr
  %t7077 = load i64, ptr %t7076
  %t7078 = inttoptr i64 %t7077 to ptr
  %t7079 = call fastcc i64%t7078(i64 %t7074, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7080 = call i64 @rt_inexact_to_exact(i64 %t7079)
  %t7081 = call i64 @rt_exact_to_inexact(i64 %t7080)
  %t7082 = or i64 %t7081, %a0
  %t7083 = and i64 %t7082, 7
  %t7084 = icmp eq i64 %t7083, 0
  br i1 %t7084, label %fixfast1509, label %fixslow1510
fixfast1509:
  %t7085 = icmp slt i64 %t7081, %a0
  %t7086 = select i1 %t7085, i64 257, i64 1
  br label %fixmerge1511
fixslow1510:
  %t7087 = call i64 @rt_lt(i64 %t7081, i64 %a0)
  br label %fixmerge1511
fixmerge1511:
  %t7088 = phi i64 [ %t7086, %fixfast1509 ], [ %t7087, %fixslow1510 ]
  %t7089 = icmp ne i64 %t7088, 1
  br i1 %t7089, label %then1512, label %else1513
then1512:
  %t7090 = or i64 %t7080, 8
  %t7091 = and i64 %t7090, 7
  %t7092 = icmp eq i64 %t7091, 0
  br i1 %t7092, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t7093 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7080, i64 8)
  %t7094 = extractvalue {i64, i1} %t7093, 0
  %t7095 = extractvalue {i64, i1} %t7093, 1
  br i1 %t7095, label %fixslow1515, label %fixmerge1516
fixslow1515:
  %t7096 = call i64 @rt_add(i64 %t7080, i64 8)
  br label %fixmerge1516
fixmerge1516:
  %t7097 = phi i64 [ %t7094, %fixfast1514 ], [ %t7096, %fixslow1515 ]
  ret i64 %t7097
else1513:
  ret i64 %t7080
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7102 = icmp sge i64 %argc, 0
  br i1 %t7102, label %argok1518, label %arityerr1517
arityerr1517:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1518:
  %t7103 = call ptr @rt_alloc_words(i64 8)
  %t7104 = getelementptr i64, ptr %t7103, i64 0
  store i64 %a0, ptr %t7104
  %t7105 = getelementptr i64, ptr %t7103, i64 1
  store i64 %a1, ptr %t7105
  %t7106 = getelementptr i64, ptr %t7103, i64 2
  store i64 %a2, ptr %t7106
  %t7107 = getelementptr i64, ptr %t7103, i64 3
  store i64 %a3, ptr %t7107
  %t7108 = getelementptr i64, ptr %t7103, i64 4
  store i64 %a4, ptr %t7108
  %t7109 = getelementptr i64, ptr %t7103, i64 5
  store i64 %a5, ptr %t7109
  %t7110 = getelementptr i64, ptr %t7103, i64 6
  store i64 %a6, ptr %t7110
  %t7111 = getelementptr i64, ptr %t7103, i64 7
  store i64 %a7, ptr %t7111
  %t7112 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7103, ptr %overflow)
  %t7113 = call i64 @rt_pair_p(i64 %t7112)
  %t7114 = icmp ne i64 %t7113, 1
  br i1 %t7114, label %then1519, label %else1520
then1519:
  %t7115 = call i64 @rt_cdr(i64 %t7112)
  %t7116 = call i64 @rt_null_p(i64 %t7115)
  br label %merge1521
else1520:
  br label %merge1521
merge1521:
  %t7117 = phi i64 [ %t7116, %then1519 ], [ 1, %else1520 ]
  %t7118 = icmp ne i64 %t7117, 1
  br i1 %t7118, label %then1522, label %else1523
then1522:
  %t7119 = call i64 @rt_car(i64 %t7112)
  ret i64 %t7119
else1523:
  %t7120 = call i64 @rt_list_to_mv(i64 %t7112)
  ret i64 %t7120
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7121 = call i64 @rt_pair_p(i64 2)
  %t7122 = icmp ne i64 %t7121, 1
  br i1 %t7122, label %then1524, label %else1525
then1524:
  %t7123 = call i64 @rt_cdr(i64 2)
  %t7124 = call i64 @rt_null_p(i64 %t7123)
  br label %merge1526
else1525:
  br label %merge1526
merge1526:
  %t7125 = phi i64 [ %t7124, %then1524 ], [ 1, %else1525 ]
  %t7126 = icmp ne i64 %t7125, 1
  br i1 %t7126, label %then1527, label %else1528
then1527:
  %t7127 = call i64 @rt_car(i64 2)
  ret i64 %t7127
else1528:
  %t7128 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7128
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7133 = icmp eq i64 %argc, 2
  br i1 %t7133, label %argok1530, label %arityerr1529
arityerr1529:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1530:
  call void @rt_check_callable(i64 %a0)
  %t7134 = and i64 %a0, -8
  %t7135 = inttoptr i64 %t7134 to ptr
  %t7136 = load i64, ptr %t7135
  %t7137 = inttoptr i64 %t7136 to ptr
  %t7138 = call fastcc i64%t7137(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7139 = call i64 @rt_mv_p(i64 %t7138)
  %t7140 = icmp ne i64 %t7139, 1
  br i1 %t7140, label %then1531, label %else1532
then1531:
  %t7141 = call i64 @rt_mv_to_list(i64 %t7138)
  call void @rt_check_callable(i64 %a1)
  %t7142 = and i64 %a1, -8
  %t7143 = inttoptr i64 %t7142 to ptr
  %t7144 = load i64, ptr %t7143
  %t7145 = inttoptr i64 %t7144 to ptr
  %t7146 = call i64 @rt_list_length(i64 %t7141)
  %t7147 = add i64 0, %t7146
  %t7148 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7141, i64 8)
  %t7160 = getelementptr i64, ptr %t7148, i64 0
  %t7152 = load i64, ptr %t7160
  %t7161 = getelementptr i64, ptr %t7148, i64 1
  %t7153 = load i64, ptr %t7161
  %t7162 = getelementptr i64, ptr %t7148, i64 2
  %t7154 = load i64, ptr %t7162
  %t7163 = getelementptr i64, ptr %t7148, i64 3
  %t7155 = load i64, ptr %t7163
  %t7164 = getelementptr i64, ptr %t7148, i64 4
  %t7156 = load i64, ptr %t7164
  %t7165 = getelementptr i64, ptr %t7148, i64 5
  %t7157 = load i64, ptr %t7165
  %t7166 = getelementptr i64, ptr %t7148, i64 6
  %t7158 = load i64, ptr %t7166
  %t7167 = getelementptr i64, ptr %t7148, i64 7
  %t7159 = load i64, ptr %t7167
  %t7149 = icmp sgt i64 %t7147, 8
  %t7150 = getelementptr i64, ptr %t7148, i64 8
  %t7151 = select i1 %t7149, ptr %t7150, ptr null
  %t7168 = musttail call fastcc i64 %t7145(i64 %a1, i64 %t7147, i64 %t7152, i64 %t7153, i64 %t7154, i64 %t7155, i64 %t7156, i64 %t7157, i64 %t7158, i64 %t7159, ptr %t7151)
  ret i64 %t7168
else1532:
  call void @rt_check_callable(i64 %a1)
  %t7169 = and i64 %a1, -8
  %t7170 = inttoptr i64 %t7169 to ptr
  %t7171 = load i64, ptr %t7170
  %t7172 = inttoptr i64 %t7171 to ptr
  %t7173 = musttail call fastcc i64 %t7172(i64 %a1, i64 1, i64 %t7138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7173
}

define fastcc i64 @"scheme.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7180 = icmp eq i64 %argc, 0
  br i1 %t7180, label %argok1534, label %arityerr1533
arityerr1533:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1534:
  %t7181 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7182 = call i64 @rt_make_vector(i64 %t7181, i64 2)
  %t7183 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7183)
  %t7184 = and i64 %t7183, -8
  %t7185 = inttoptr i64 %t7184 to ptr
  %t7186 = load i64, ptr %t7185
  %t7187 = inttoptr i64 %t7186 to ptr
  %t7188 = call fastcc i64%t7187(i64 %t7183, i64 3, i64 0, i64 %t7182, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7189 = call i64 @rt_make_hash_table(i64 %t7188)
  ret i64 %t7189
}

define fastcc i64 @"scheme.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7194 = icmp eq i64 %argc, 0
  br i1 %t7194, label %argok1536, label %arityerr1535
arityerr1535:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1536:
  %t7195 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7196 = call i64 @rt_make_vector(i64 %t7195, i64 2)
  %t7197 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7197)
  %t7198 = and i64 %t7197, -8
  %t7199 = inttoptr i64 %t7198 to ptr
  %t7200 = load i64, ptr %t7199
  %t7201 = inttoptr i64 %t7200 to ptr
  %t7202 = call fastcc i64%t7201(i64 %t7197, i64 3, i64 0, i64 %t7196, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7203 = call i64 @rt_make_hash_table(i64 %t7202)
  ret i64 %t7203
}

define fastcc i64 @"scheme.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7208 = icmp eq i64 %argc, 1
  br i1 %t7208, label %argok1538, label %arityerr1537
arityerr1537:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1538:
  %t7209 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t7209
}

define fastcc i64 @"scheme.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7214 = icmp eq i64 %argc, 1
  br i1 %t7214, label %argok1540, label %arityerr1539
arityerr1539:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1540:
  %t7215 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7216 = call i64 @rt_vector_ref(i64 %t7215, i64 0)
  ret i64 %t7216
}

define fastcc i64 @"scheme.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7221 = icmp eq i64 %argc, 1
  br i1 %t7221, label %argok1542, label %arityerr1541
arityerr1541:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1542:
  %t7222 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7223 = call i64 @rt_vector_ref(i64 %t7222, i64 8)
  ret i64 %t7223
}

define fastcc i64 @"scheme.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7228 = icmp eq i64 %argc, 1
  br i1 %t7228, label %argok1544, label %arityerr1543
arityerr1543:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1544:
  %t7229 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7230 = call i64 @rt_vector_ref(i64 %t7229, i64 16)
  ret i64 %t7230
}

define fastcc i64 @"scheme.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7235 = icmp eq i64 %argc, 2
  br i1 %t7235, label %argok1546, label %arityerr1545
arityerr1545:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1546:
  %t7236 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7237 = call i64 @rt_vector_set(i64 %t7236, i64 0, i64 %a1)
  ret i64 %t7237
}

define fastcc i64 @"scheme.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7242 = icmp eq i64 %argc, 2
  br i1 %t7242, label %argok1548, label %arityerr1547
arityerr1547:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1548:
  %t7243 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7244 = call i64 @rt_vector_set(i64 %t7243, i64 8, i64 %a1)
  ret i64 %t7244
}

define fastcc i64 @"scheme.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7249 = icmp eq i64 %argc, 2
  br i1 %t7249, label %argok1550, label %arityerr1549
arityerr1549:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1550:
  %t7250 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7250)
  %t7251 = and i64 %t7250, -8
  %t7252 = inttoptr i64 %t7251 to ptr
  %t7253 = load i64, ptr %t7252
  %t7254 = inttoptr i64 %t7253 to ptr
  %t7255 = call fastcc i64%t7254(i64 %t7250, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7256 = icmp ne i64 %t7255, 1
  br i1 %t7256, label %then1551, label %else1552
then1551:
  %t7257 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t7257
else1552:
  %t7258 = call i64 @rt_hash(i64 %a1)
  ret i64 %t7258
}

define fastcc i64 @"scheme.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7263 = icmp eq i64 %argc, 3
  br i1 %t7263, label %argok1554, label %arityerr1553
arityerr1553:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1554:
  %t7264 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7264)
  %t7265 = and i64 %t7264, -8
  %t7266 = inttoptr i64 %t7265 to ptr
  %t7267 = load i64, ptr %t7266
  %t7268 = inttoptr i64 %t7267 to ptr
  %t7269 = call fastcc i64%t7268(i64 %t7264, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7270 = icmp ne i64 %t7269, 1
  br i1 %t7270, label %then1555, label %else1556
then1555:
  %t7271 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t7271
else1556:
  %t7272 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t7272
}

define fastcc i64 @"scheme.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7277 = icmp eq i64 %argc, 3
  br i1 %t7277, label %argok1558, label %arityerr1557
arityerr1557:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1558:
  %t7278 = load i64, ptr @"scheme.base:%ht-hash"
  call void @rt_check_callable(i64 %t7278)
  %t7279 = and i64 %t7278, -8
  %t7280 = inttoptr i64 %t7279 to ptr
  %t7281 = load i64, ptr %t7280
  %t7282 = inttoptr i64 %t7281 to ptr
  %t7283 = call fastcc i64%t7282(i64 %t7278, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7284 = call i64 @rt_remainder(i64 %t7283, i64 %a2)
  ret i64 %t7284
}

define fastcc i64 @"scheme.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7289 = icmp eq i64 %argc, 3
  br i1 %t7289, label %argok1560, label %arityerr1559
arityerr1559:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1560:
  %t7290 = call i64 @rt_null_p(i64 %a2)
  %t7291 = icmp ne i64 %t7290, 1
  br i1 %t7291, label %then1561, label %else1562
then1561:
  ret i64 1
else1562:
  %t7292 = call i64 @rt_car(i64 %a2)
  %t7293 = call i64 @rt_car(i64 %t7292)
  %t7294 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7294)
  %t7295 = and i64 %t7294, -8
  %t7296 = inttoptr i64 %t7295 to ptr
  %t7297 = load i64, ptr %t7296
  %t7298 = inttoptr i64 %t7297 to ptr
  %t7299 = call fastcc i64%t7298(i64 %t7294, i64 3, i64 %a0, i64 %a1, i64 %t7293, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7300 = icmp ne i64 %t7299, 1
  br i1 %t7300, label %then1563, label %else1564
then1563:
  %t7301 = call i64 @rt_car(i64 %a2)
  ret i64 %t7301
else1564:
  %t7302 = call i64 @rt_cdr(i64 %a2)
  %t7303 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7303)
  %t7304 = and i64 %t7303, -8
  %t7305 = inttoptr i64 %t7304 to ptr
  %t7306 = load i64, ptr %t7305
  %t7307 = inttoptr i64 %t7306 to ptr
  %t7308 = musttail call fastcc i64 %t7307(i64 %t7303, i64 3, i64 %a0, i64 %a1, i64 %t7302, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7308
}

define fastcc i64 @"scheme.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7313 = icmp eq i64 %argc, 3
  br i1 %t7313, label %argok1566, label %arityerr1565
arityerr1565:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1566:
  %t7314 = call i64 @rt_null_p(i64 %a2)
  %t7315 = icmp ne i64 %t7314, 1
  br i1 %t7315, label %then1567, label %else1568
then1567:
  ret i64 2
else1568:
  %t7316 = call i64 @rt_car(i64 %a2)
  %t7317 = call i64 @rt_car(i64 %t7316)
  %t7318 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7318)
  %t7319 = and i64 %t7318, -8
  %t7320 = inttoptr i64 %t7319 to ptr
  %t7321 = load i64, ptr %t7320
  %t7322 = inttoptr i64 %t7321 to ptr
  %t7323 = call fastcc i64%t7322(i64 %t7318, i64 3, i64 %a0, i64 %a1, i64 %t7317, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7324 = icmp ne i64 %t7323, 1
  br i1 %t7324, label %then1569, label %else1570
then1569:
  %t7325 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t7325
else1570:
  %t7326 = call i64 @rt_car(i64 %a2)
  %t7327 = call i64 @rt_cdr(i64 %a2)
  %t7328 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7328)
  %t7329 = and i64 %t7328, -8
  %t7330 = inttoptr i64 %t7329 to ptr
  %t7331 = load i64, ptr %t7330
  %t7332 = inttoptr i64 %t7331 to ptr
  %t7333 = call fastcc i64%t7332(i64 %t7328, i64 3, i64 %a0, i64 %a1, i64 %t7327, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7334 = call i64 @rt_cons(i64 %t7326, i64 %t7333)
  ret i64 %t7334
}

define fastcc i64 @"scheme.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7339 = icmp eq i64 %argc, 3
  br i1 %t7339, label %argok1572, label %arityerr1571
arityerr1571:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1572:
  %t7340 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7340)
  %t7341 = and i64 %t7340, -8
  %t7342 = inttoptr i64 %t7341 to ptr
  %t7343 = load i64, ptr %t7342
  %t7344 = inttoptr i64 %t7343 to ptr
  %t7345 = call fastcc i64%t7344(i64 %t7340, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7346 = call i64 @rt_vector_length(i64 %t7345)
  %t7347 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7347)
  %t7348 = and i64 %t7347, -8
  %t7349 = inttoptr i64 %t7348 to ptr
  %t7350 = load i64, ptr %t7349
  %t7351 = inttoptr i64 %t7350 to ptr
  %t7352 = call fastcc i64%t7351(i64 %t7347, i64 3, i64 %a0, i64 %a1, i64 %t7346, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7353 = call i64 @rt_vector_ref(i64 %t7345, i64 %t7352)
  %t7354 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7354)
  %t7355 = and i64 %t7354, -8
  %t7356 = inttoptr i64 %t7355 to ptr
  %t7357 = load i64, ptr %t7356
  %t7358 = inttoptr i64 %t7357 to ptr
  %t7359 = call fastcc i64%t7358(i64 %t7354, i64 3, i64 %a0, i64 %a1, i64 %t7353, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7360 = icmp ne i64 %t7359, 1
  br i1 %t7360, label %then1573, label %else1574
then1573:
  %t7361 = call i64 @rt_cdr(i64 %t7359)
  ret i64 %t7361
else1574:
  ret i64 %a2
}

define fastcc i64 @"scheme.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7366 = icmp eq i64 %argc, 2
  br i1 %t7366, label %argok1576, label %arityerr1575
arityerr1575:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1576:
  %t7367 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7367)
  %t7368 = and i64 %t7367, -8
  %t7369 = inttoptr i64 %t7368 to ptr
  %t7370 = load i64, ptr %t7369
  %t7371 = inttoptr i64 %t7370 to ptr
  %t7372 = call fastcc i64%t7371(i64 %t7367, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7373 = call i64 @rt_vector_length(i64 %t7372)
  %t7374 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7374)
  %t7375 = and i64 %t7374, -8
  %t7376 = inttoptr i64 %t7375 to ptr
  %t7377 = load i64, ptr %t7376
  %t7378 = inttoptr i64 %t7377 to ptr
  %t7379 = call fastcc i64%t7378(i64 %t7374, i64 3, i64 %a0, i64 %a1, i64 %t7373, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7380 = call i64 @rt_vector_ref(i64 %t7372, i64 %t7379)
  %t7381 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7381)
  %t7382 = and i64 %t7381, -8
  %t7383 = inttoptr i64 %t7382 to ptr
  %t7384 = load i64, ptr %t7383
  %t7385 = inttoptr i64 %t7384 to ptr
  %t7386 = call fastcc i64%t7385(i64 %t7381, i64 3, i64 %a0, i64 %a1, i64 %t7380, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7387 = icmp ne i64 %t7386, 1
  br i1 %t7387, label %then1577, label %else1578
then1577:
  ret i64 257
else1578:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7392 = icmp eq i64 %argc, 2
  br i1 %t7392, label %argok1580, label %arityerr1579
arityerr1579:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1580:
  %t7393 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7393)
  %t7394 = and i64 %t7393, -8
  %t7395 = inttoptr i64 %t7394 to ptr
  %t7396 = load i64, ptr %t7395
  %t7397 = inttoptr i64 %t7396 to ptr
  %t7398 = call fastcc i64%t7397(i64 %t7393, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7399 = call i64 @rt_vector_length(i64 %t7398)
  %t7400 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7400)
  %t7401 = and i64 %t7400, -8
  %t7402 = inttoptr i64 %t7401 to ptr
  %t7403 = load i64, ptr %t7402
  %t7404 = inttoptr i64 %t7403 to ptr
  %t7405 = call fastcc i64%t7404(i64 %t7400, i64 3, i64 %a0, i64 %a1, i64 %t7399, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7406 = call i64 @rt_vector_ref(i64 %t7398, i64 %t7405)
  %t7407 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7407)
  %t7408 = and i64 %t7407, -8
  %t7409 = inttoptr i64 %t7408 to ptr
  %t7410 = load i64, ptr %t7409
  %t7411 = inttoptr i64 %t7410 to ptr
  %t7412 = call fastcc i64%t7411(i64 %t7407, i64 3, i64 %a0, i64 %a1, i64 %t7406, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7413 = icmp ne i64 %t7412, 1
  br i1 %t7413, label %then1581, label %else1582
then1581:
  %t7414 = call i64 @rt_cdr(i64 %t7412)
  ret i64 %t7414
else1582:
  %t7415 = call i64 @rt_make_string(ptr @.str.lit.50, i64 29)
  %t7416 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7416)
  %t7417 = and i64 %t7416, -8
  %t7418 = inttoptr i64 %t7417 to ptr
  %t7419 = load i64, ptr %t7418
  %t7420 = inttoptr i64 %t7419 to ptr
  %t7421 = musttail call fastcc i64 %t7420(i64 %t7416, i64 2, i64 %t7415, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7421
}

define fastcc i64 @"scheme.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7426 = icmp eq i64 %argc, 3
  br i1 %t7426, label %argok1584, label %arityerr1583
arityerr1583:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1584:
  %t7427 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7427)
  %t7428 = and i64 %t7427, -8
  %t7429 = inttoptr i64 %t7428 to ptr
  %t7430 = load i64, ptr %t7429
  %t7431 = inttoptr i64 %t7430 to ptr
  %t7432 = call fastcc i64%t7431(i64 %t7427, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7433 = call i64 @rt_vector_length(i64 %t7432)
  %t7434 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7434)
  %t7435 = and i64 %t7434, -8
  %t7436 = inttoptr i64 %t7435 to ptr
  %t7437 = load i64, ptr %t7436
  %t7438 = inttoptr i64 %t7437 to ptr
  %t7439 = call fastcc i64%t7438(i64 %t7434, i64 3, i64 %a0, i64 %a1, i64 %t7433, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7440 = call i64 @rt_vector_ref(i64 %t7432, i64 %t7439)
  %t7441 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7441)
  %t7442 = and i64 %t7441, -8
  %t7443 = inttoptr i64 %t7442 to ptr
  %t7444 = load i64, ptr %t7443
  %t7445 = inttoptr i64 %t7444 to ptr
  %t7446 = call fastcc i64%t7445(i64 %t7441, i64 3, i64 %a0, i64 %a1, i64 %t7440, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7447 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t7448 = icmp ne i64 %t7446, 1
  br i1 %t7448, label %then1585, label %else1586
then1585:
  %t7449 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7449)
  %t7450 = and i64 %t7449, -8
  %t7451 = inttoptr i64 %t7450 to ptr
  %t7452 = load i64, ptr %t7451
  %t7453 = inttoptr i64 %t7452 to ptr
  %t7454 = call fastcc i64%t7453(i64 %t7449, i64 3, i64 %a0, i64 %a1, i64 %t7440, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1587
else1586:
  br label %merge1587
merge1587:
  %t7455 = phi i64 [ %t7454, %then1585 ], [ %t7440, %else1586 ]
  %t7456 = call i64 @rt_cons(i64 %t7447, i64 %t7455)
  %t7457 = call i64 @rt_vector_set(i64 %t7432, i64 %t7439, i64 %t7456)
  %t7458 = icmp ne i64 %t7446, 1
  br i1 %t7458, label %then1588, label %else1589
then1588:
  ret i64 1
else1589:
  %t7459 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7459)
  %t7460 = and i64 %t7459, -8
  %t7461 = inttoptr i64 %t7460 to ptr
  %t7462 = load i64, ptr %t7461
  %t7463 = inttoptr i64 %t7462 to ptr
  %t7464 = call fastcc i64%t7463(i64 %t7459, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7465 = or i64 %t7464, 8
  %t7466 = and i64 %t7465, 7
  %t7467 = icmp eq i64 %t7466, 0
  br i1 %t7467, label %fixfast1590, label %fixslow1591
fixfast1590:
  %t7468 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7464, i64 8)
  %t7469 = extractvalue {i64, i1} %t7468, 0
  %t7470 = extractvalue {i64, i1} %t7468, 1
  br i1 %t7470, label %fixslow1591, label %fixmerge1592
fixslow1591:
  %t7471 = call i64 @rt_add(i64 %t7464, i64 8)
  br label %fixmerge1592
fixmerge1592:
  %t7472 = phi i64 [ %t7469, %fixfast1590 ], [ %t7471, %fixslow1591 ]
  %t7473 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7473)
  %t7474 = and i64 %t7473, -8
  %t7475 = inttoptr i64 %t7474 to ptr
  %t7476 = load i64, ptr %t7475
  %t7477 = inttoptr i64 %t7476 to ptr
  %t7478 = call fastcc i64%t7477(i64 %t7473, i64 2, i64 %a0, i64 %t7472, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7479 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7479)
  %t7480 = and i64 %t7479, -8
  %t7481 = inttoptr i64 %t7480 to ptr
  %t7482 = load i64, ptr %t7481
  %t7483 = inttoptr i64 %t7482 to ptr
  %t7484 = call fastcc i64%t7483(i64 %t7479, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7485 = load i64, ptr @"scheme.base:%ht-load-factor"
  %t7486 = or i64 %t7485, %t7433
  %t7487 = and i64 %t7486, 7
  %t7488 = icmp eq i64 %t7487, 0
  br i1 %t7488, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t7489 = ashr i64 %t7485, 3
  %t7490 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7489, i64 %t7433)
  %t7491 = extractvalue {i64, i1} %t7490, 0
  %t7492 = extractvalue {i64, i1} %t7490, 1
  br i1 %t7492, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t7493 = call i64 @rt_mul(i64 %t7485, i64 %t7433)
  br label %fixmerge1595
fixmerge1595:
  %t7494 = phi i64 [ %t7491, %fixfast1593 ], [ %t7493, %fixslow1594 ]
  %t7495 = or i64 %t7494, %t7484
  %t7496 = and i64 %t7495, 7
  %t7497 = icmp eq i64 %t7496, 0
  br i1 %t7497, label %fixfast1596, label %fixslow1597
fixfast1596:
  %t7498 = icmp slt i64 %t7494, %t7484
  %t7499 = select i1 %t7498, i64 257, i64 1
  br label %fixmerge1598
fixslow1597:
  %t7500 = call i64 @rt_lt(i64 %t7494, i64 %t7484)
  br label %fixmerge1598
fixmerge1598:
  %t7501 = phi i64 [ %t7499, %fixfast1596 ], [ %t7500, %fixslow1597 ]
  %t7502 = icmp ne i64 %t7501, 1
  br i1 %t7502, label %then1599, label %else1600
then1599:
  %t7503 = load i64, ptr @"scheme.base:%ht-grow!"
  call void @rt_check_callable(i64 %t7503)
  %t7504 = and i64 %t7503, -8
  %t7505 = inttoptr i64 %t7504 to ptr
  %t7506 = load i64, ptr %t7505
  %t7507 = inttoptr i64 %t7506 to ptr
  %t7508 = musttail call fastcc i64 %t7507(i64 %t7503, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7508
else1600:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7513 = icmp eq i64 %argc, 2
  br i1 %t7513, label %argok1602, label %arityerr1601
arityerr1601:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1602:
  %t7514 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7514)
  %t7515 = and i64 %t7514, -8
  %t7516 = inttoptr i64 %t7515 to ptr
  %t7517 = load i64, ptr %t7516
  %t7518 = inttoptr i64 %t7517 to ptr
  %t7519 = call fastcc i64%t7518(i64 %t7514, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7520 = call i64 @rt_vector_length(i64 %t7519)
  %t7521 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7521)
  %t7522 = and i64 %t7521, -8
  %t7523 = inttoptr i64 %t7522 to ptr
  %t7524 = load i64, ptr %t7523
  %t7525 = inttoptr i64 %t7524 to ptr
  %t7526 = call fastcc i64%t7525(i64 %t7521, i64 3, i64 %a0, i64 %a1, i64 %t7520, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7527 = call i64 @rt_vector_ref(i64 %t7519, i64 %t7526)
  %t7528 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7528)
  %t7529 = and i64 %t7528, -8
  %t7530 = inttoptr i64 %t7529 to ptr
  %t7531 = load i64, ptr %t7530
  %t7532 = inttoptr i64 %t7531 to ptr
  %t7533 = call fastcc i64%t7532(i64 %t7528, i64 3, i64 %a0, i64 %a1, i64 %t7527, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7534 = icmp ne i64 %t7533, 1
  br i1 %t7534, label %then1603, label %else1604
then1603:
  %t7535 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7535)
  %t7536 = and i64 %t7535, -8
  %t7537 = inttoptr i64 %t7536 to ptr
  %t7538 = load i64, ptr %t7537
  %t7539 = inttoptr i64 %t7538 to ptr
  %t7540 = call fastcc i64%t7539(i64 %t7535, i64 3, i64 %a0, i64 %a1, i64 %t7527, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7541 = call i64 @rt_vector_set(i64 %t7519, i64 %t7526, i64 %t7540)
  %t7542 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7542)
  %t7543 = and i64 %t7542, -8
  %t7544 = inttoptr i64 %t7543 to ptr
  %t7545 = load i64, ptr %t7544
  %t7546 = inttoptr i64 %t7545 to ptr
  %t7547 = call fastcc i64%t7546(i64 %t7542, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7548 = or i64 %t7547, 8
  %t7549 = and i64 %t7548, 7
  %t7550 = icmp eq i64 %t7549, 0
  br i1 %t7550, label %fixfast1605, label %fixslow1606
fixfast1605:
  %t7551 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7547, i64 8)
  %t7552 = extractvalue {i64, i1} %t7551, 0
  %t7553 = extractvalue {i64, i1} %t7551, 1
  br i1 %t7553, label %fixslow1606, label %fixmerge1607
fixslow1606:
  %t7554 = call i64 @rt_sub(i64 %t7547, i64 8)
  br label %fixmerge1607
fixmerge1607:
  %t7555 = phi i64 [ %t7552, %fixfast1605 ], [ %t7554, %fixslow1606 ]
  %t7556 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7556)
  %t7557 = and i64 %t7556, -8
  %t7558 = inttoptr i64 %t7557 to ptr
  %t7559 = load i64, ptr %t7558
  %t7560 = inttoptr i64 %t7559 to ptr
  %t7561 = musttail call fastcc i64 %t7560(i64 %t7556, i64 2, i64 %a0, i64 %t7555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7561
else1604:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1273"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7566 = icmp eq i64 %argc, 1
  br i1 %t7566, label %argok1609, label %arityerr1608
arityerr1608:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1609:
  %t7567 = call i64 @rt_null_p(i64 %a0)
  %t7568 = icmp ne i64 %t7567, 1
  br i1 %t7568, label %then1610, label %else1611
then1610:
  ret i64 1
else1611:
  %t7569 = call i64 @rt_car(i64 %a0)
  %t7570 = and i64 %self, -8
  %t7571 = inttoptr i64 %t7570 to ptr
  %t7572 = getelementptr i64, ptr %t7571, i64 1
  %t7573 = load i64, ptr %t7572
  %t7574 = call i64 @rt_car(i64 %t7569)
  %t7575 = and i64 %self, -8
  %t7576 = inttoptr i64 %t7575 to ptr
  %t7577 = getelementptr i64, ptr %t7576, i64 2
  %t7578 = load i64, ptr %t7577
  %t7579 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7579)
  %t7580 = and i64 %t7579, -8
  %t7581 = inttoptr i64 %t7580 to ptr
  %t7582 = load i64, ptr %t7581
  %t7583 = inttoptr i64 %t7582 to ptr
  %t7584 = call fastcc i64%t7583(i64 %t7579, i64 3, i64 %t7573, i64 %t7574, i64 %t7578, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7585 = and i64 %self, -8
  %t7586 = inttoptr i64 %t7585 to ptr
  %t7587 = getelementptr i64, ptr %t7586, i64 3
  %t7588 = load i64, ptr %t7587
  %t7589 = and i64 %self, -8
  %t7590 = inttoptr i64 %t7589 to ptr
  %t7591 = getelementptr i64, ptr %t7590, i64 3
  %t7592 = load i64, ptr %t7591
  %t7593 = call i64 @rt_vector_ref(i64 %t7592, i64 %t7584)
  %t7594 = call i64 @rt_cons(i64 %t7569, i64 %t7593)
  %t7595 = call i64 @rt_vector_set(i64 %t7588, i64 %t7584, i64 %t7594)
  %t7596 = call i64 @rt_cdr(i64 %a0)
  %t7597 = musttail call fastcc i64 @"scheme.base:code_1273"(i64 %self, i64 1, i64 %t7596, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7597
}

define fastcc i64 @"scheme.base:code_1271"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7598 = icmp eq i64 %argc, 1
  br i1 %t7598, label %argok1613, label %arityerr1612
arityerr1612:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1613:
  %t7599 = and i64 %self, -8
  %t7600 = inttoptr i64 %t7599 to ptr
  %t7601 = getelementptr i64, ptr %t7600, i64 1
  %t7602 = load i64, ptr %t7601
  %t7603 = call i64 @rt_vector_length(i64 %t7602)
  %t7604 = or i64 %a0, %t7603
  %t7605 = and i64 %t7604, 7
  %t7606 = icmp eq i64 %t7605, 0
  br i1 %t7606, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t7607 = icmp slt i64 %a0, %t7603
  %t7608 = select i1 %t7607, i64 257, i64 1
  br label %fixmerge1616
fixslow1615:
  %t7609 = call i64 @rt_lt(i64 %a0, i64 %t7603)
  br label %fixmerge1616
fixmerge1616:
  %t7610 = phi i64 [ %t7608, %fixfast1614 ], [ %t7609, %fixslow1615 ]
  %t7611 = icmp ne i64 %t7610, 1
  br i1 %t7611, label %then1617, label %else1618
then1617:
  %t7612 = call ptr @rt_alloc_words(i64 5)
  %t7613 = ptrtoint ptr %t7612 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1273" to i64), ptr %t7612
  %t7614 = or i64 %t7613, 4
  %t7615 = and i64 %self, -8
  %t7616 = inttoptr i64 %t7615 to ptr
  %t7617 = getelementptr i64, ptr %t7616, i64 2
  %t7618 = load i64, ptr %t7617
  %t7619 = getelementptr i64, ptr %t7612, i64 1
  store i64 %t7618, ptr %t7619
  %t7620 = and i64 %self, -8
  %t7621 = inttoptr i64 %t7620 to ptr
  %t7622 = getelementptr i64, ptr %t7621, i64 3
  %t7623 = load i64, ptr %t7622
  %t7624 = getelementptr i64, ptr %t7612, i64 2
  store i64 %t7623, ptr %t7624
  %t7625 = and i64 %self, -8
  %t7626 = inttoptr i64 %t7625 to ptr
  %t7627 = getelementptr i64, ptr %t7626, i64 4
  %t7628 = load i64, ptr %t7627
  %t7629 = getelementptr i64, ptr %t7612, i64 3
  store i64 %t7628, ptr %t7629
  %t7630 = getelementptr i64, ptr %t7612, i64 4
  store i64 %t7614, ptr %t7630
  %t7631 = and i64 %self, -8
  %t7632 = inttoptr i64 %t7631 to ptr
  %t7633 = getelementptr i64, ptr %t7632, i64 1
  %t7634 = load i64, ptr %t7633
  %t7635 = call i64 @rt_vector_ref(i64 %t7634, i64 %a0)
  %t7636 = call fastcc i64 @"scheme.base:code_1273"(i64 %t7614, i64 1, i64 %t7635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7637 = or i64 %a0, 8
  %t7638 = and i64 %t7637, 7
  %t7639 = icmp eq i64 %t7638, 0
  br i1 %t7639, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t7640 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7641 = extractvalue {i64, i1} %t7640, 0
  %t7642 = extractvalue {i64, i1} %t7640, 1
  br i1 %t7642, label %fixslow1620, label %fixmerge1621
fixslow1620:
  %t7643 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1621
fixmerge1621:
  %t7644 = phi i64 [ %t7641, %fixfast1619 ], [ %t7643, %fixslow1620 ]
  %t7645 = musttail call fastcc i64 @"scheme.base:code_1271"(i64 %self, i64 1, i64 %t7644, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7645
else1618:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7646 = icmp eq i64 %argc, 1
  br i1 %t7646, label %argok1623, label %arityerr1622
arityerr1622:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1623:
  %t7647 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7647)
  %t7648 = and i64 %t7647, -8
  %t7649 = inttoptr i64 %t7648 to ptr
  %t7650 = load i64, ptr %t7649
  %t7651 = inttoptr i64 %t7650 to ptr
  %t7652 = call fastcc i64%t7651(i64 %t7647, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7653 = call i64 @rt_vector_length(i64 %t7652)
  %t7654 = or i64 16, %t7653
  %t7655 = and i64 %t7654, 7
  %t7656 = icmp eq i64 %t7655, 0
  br i1 %t7656, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t7657 = ashr i64 16, 3
  %t7658 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7657, i64 %t7653)
  %t7659 = extractvalue {i64, i1} %t7658, 0
  %t7660 = extractvalue {i64, i1} %t7658, 1
  br i1 %t7660, label %fixslow1625, label %fixmerge1626
fixslow1625:
  %t7661 = call i64 @rt_mul(i64 16, i64 %t7653)
  br label %fixmerge1626
fixmerge1626:
  %t7662 = phi i64 [ %t7659, %fixfast1624 ], [ %t7661, %fixslow1625 ]
  %t7663 = call i64 @rt_make_vector(i64 %t7662, i64 2)
  %t7664 = call ptr @rt_alloc_words(i64 6)
  %t7665 = ptrtoint ptr %t7664 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1271" to i64), ptr %t7664
  %t7666 = or i64 %t7665, 4
  %t7667 = getelementptr i64, ptr %t7664, i64 1
  store i64 %t7652, ptr %t7667
  %t7668 = getelementptr i64, ptr %t7664, i64 2
  store i64 %a0, ptr %t7668
  %t7669 = getelementptr i64, ptr %t7664, i64 3
  store i64 %t7662, ptr %t7669
  %t7670 = getelementptr i64, ptr %t7664, i64 4
  store i64 %t7663, ptr %t7670
  %t7671 = getelementptr i64, ptr %t7664, i64 5
  store i64 %t7666, ptr %t7671
  %t7672 = call fastcc i64 @"scheme.base:code_1271"(i64 %t7666, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7673 = load i64, ptr @"scheme.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t7673)
  %t7674 = and i64 %t7673, -8
  %t7675 = inttoptr i64 %t7674 to ptr
  %t7676 = load i64, ptr %t7675
  %t7677 = inttoptr i64 %t7676 to ptr
  %t7678 = musttail call fastcc i64 %t7677(i64 %t7673, i64 2, i64 %a0, i64 %t7663, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7678
}

define fastcc i64 @"scheme.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7683 = icmp eq i64 %argc, 1
  br i1 %t7683, label %argok1628, label %arityerr1627
arityerr1627:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1628:
  %t7684 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7684)
  %t7685 = and i64 %t7684, -8
  %t7686 = inttoptr i64 %t7685 to ptr
  %t7687 = load i64, ptr %t7686
  %t7688 = inttoptr i64 %t7687 to ptr
  %t7689 = musttail call fastcc i64 %t7688(i64 %t7684, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7689
}

define fastcc i64 @"scheme.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7694 = icmp eq i64 %argc, 2
  br i1 %t7694, label %argok1630, label %arityerr1629
arityerr1629:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1630:
  %t7695 = call i64 @rt_null_p(i64 %a0)
  %t7696 = icmp ne i64 %t7695, 1
  br i1 %t7696, label %then1631, label %else1632
then1631:
  ret i64 %a1
else1632:
  %t7697 = call i64 @rt_car(i64 %a0)
  %t7698 = call i64 @rt_car(i64 %t7697)
  %t7699 = call i64 @rt_car(i64 %a0)
  %t7700 = call i64 @rt_cdr(i64 %t7699)
  %t7701 = call i64 @rt_cons(i64 %t7698, i64 %t7700)
  %t7702 = call i64 @rt_cdr(i64 %a0)
  %t7703 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7703)
  %t7704 = and i64 %t7703, -8
  %t7705 = inttoptr i64 %t7704 to ptr
  %t7706 = load i64, ptr %t7705
  %t7707 = inttoptr i64 %t7706 to ptr
  %t7708 = call fastcc i64%t7707(i64 %t7703, i64 2, i64 %t7702, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7709 = call i64 @rt_cons(i64 %t7701, i64 %t7708)
  ret i64 %t7709
}

define fastcc i64 @"scheme.base:code_1288"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7714 = icmp eq i64 %argc, 2
  br i1 %t7714, label %argok1634, label %arityerr1633
arityerr1633:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1634:
  %t7715 = and i64 %self, -8
  %t7716 = inttoptr i64 %t7715 to ptr
  %t7717 = getelementptr i64, ptr %t7716, i64 1
  %t7718 = load i64, ptr %t7717
  %t7719 = call i64 @rt_vector_length(i64 %t7718)
  %t7720 = or i64 %a0, %t7719
  %t7721 = and i64 %t7720, 7
  %t7722 = icmp eq i64 %t7721, 0
  br i1 %t7722, label %fixfast1635, label %fixslow1636
fixfast1635:
  %t7723 = icmp slt i64 %a0, %t7719
  %t7724 = select i1 %t7723, i64 257, i64 1
  br label %fixmerge1637
fixslow1636:
  %t7725 = call i64 @rt_lt(i64 %a0, i64 %t7719)
  br label %fixmerge1637
fixmerge1637:
  %t7726 = phi i64 [ %t7724, %fixfast1635 ], [ %t7725, %fixslow1636 ]
  %t7727 = icmp ne i64 %t7726, 1
  br i1 %t7727, label %then1638, label %else1639
then1638:
  %t7728 = or i64 %a0, 8
  %t7729 = and i64 %t7728, 7
  %t7730 = icmp eq i64 %t7729, 0
  br i1 %t7730, label %fixfast1640, label %fixslow1641
fixfast1640:
  %t7731 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7732 = extractvalue {i64, i1} %t7731, 0
  %t7733 = extractvalue {i64, i1} %t7731, 1
  br i1 %t7733, label %fixslow1641, label %fixmerge1642
fixslow1641:
  %t7734 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1642
fixmerge1642:
  %t7735 = phi i64 [ %t7732, %fixfast1640 ], [ %t7734, %fixslow1641 ]
  %t7736 = and i64 %self, -8
  %t7737 = inttoptr i64 %t7736 to ptr
  %t7738 = getelementptr i64, ptr %t7737, i64 1
  %t7739 = load i64, ptr %t7738
  %t7740 = call i64 @rt_vector_ref(i64 %t7739, i64 %a0)
  %t7741 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7741)
  %t7742 = and i64 %t7741, -8
  %t7743 = inttoptr i64 %t7742 to ptr
  %t7744 = load i64, ptr %t7743
  %t7745 = inttoptr i64 %t7744 to ptr
  %t7746 = call fastcc i64%t7745(i64 %t7741, i64 2, i64 %t7740, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7747 = musttail call fastcc i64 @"scheme.base:code_1288"(i64 %self, i64 2, i64 %t7735, i64 %t7746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7747
else1639:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7748 = icmp eq i64 %argc, 1
  br i1 %t7748, label %argok1644, label %arityerr1643
arityerr1643:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1644:
  %t7749 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7749)
  %t7750 = and i64 %t7749, -8
  %t7751 = inttoptr i64 %t7750 to ptr
  %t7752 = load i64, ptr %t7751
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = call fastcc i64%t7753(i64 %t7749, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7755 = call ptr @rt_alloc_words(i64 3)
  %t7756 = ptrtoint ptr %t7755 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1288" to i64), ptr %t7755
  %t7757 = or i64 %t7756, 4
  %t7758 = getelementptr i64, ptr %t7755, i64 1
  store i64 %t7754, ptr %t7758
  %t7759 = getelementptr i64, ptr %t7755, i64 2
  store i64 %t7757, ptr %t7759
  %t7760 = musttail call fastcc i64 @"scheme.base:code_1288"(i64 %t7757, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7760
}

define fastcc i64 @"scheme.base:code_1293"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7765 = icmp eq i64 %argc, 1
  br i1 %t7765, label %argok1646, label %arityerr1645
arityerr1645:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1646:
  %t7766 = call i64 @rt_car(i64 %a0)
  ret i64 %t7766
}

define fastcc i64 @"scheme.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7767 = icmp eq i64 %argc, 1
  br i1 %t7767, label %argok1648, label %arityerr1647
arityerr1647:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1648:
  %t7768 = call ptr @rt_alloc_words(i64 1)
  %t7769 = ptrtoint ptr %t7768 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1293" to i64), ptr %t7768
  %t7770 = or i64 %t7769, 4
  %t7771 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t7771)
  %t7772 = and i64 %t7771, -8
  %t7773 = inttoptr i64 %t7772 to ptr
  %t7774 = load i64, ptr %t7773
  %t7775 = inttoptr i64 %t7774 to ptr
  %t7776 = call fastcc i64%t7775(i64 %t7771, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7777 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t7777)
  %t7778 = and i64 %t7777, -8
  %t7779 = inttoptr i64 %t7778 to ptr
  %t7780 = load i64, ptr %t7779
  %t7781 = inttoptr i64 %t7780 to ptr
  %t7782 = musttail call fastcc i64 %t7781(i64 %t7777, i64 2, i64 %t7770, i64 %t7776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7782
}

define fastcc i64 @"scheme.base:code_1298"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7787 = icmp eq i64 %argc, 1
  br i1 %t7787, label %argok1650, label %arityerr1649
arityerr1649:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1650:
  %t7788 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t7788
}

define fastcc i64 @"scheme.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7789 = icmp eq i64 %argc, 1
  br i1 %t7789, label %argok1652, label %arityerr1651
arityerr1651:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1652:
  %t7790 = call ptr @rt_alloc_words(i64 1)
  %t7791 = ptrtoint ptr %t7790 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1298" to i64), ptr %t7790
  %t7792 = or i64 %t7791, 4
  %t7793 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t7793)
  %t7794 = and i64 %t7793, -8
  %t7795 = inttoptr i64 %t7794 to ptr
  %t7796 = load i64, ptr %t7795
  %t7797 = inttoptr i64 %t7796 to ptr
  %t7798 = call fastcc i64%t7797(i64 %t7793, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7799 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t7799)
  %t7800 = and i64 %t7799, -8
  %t7801 = inttoptr i64 %t7800 to ptr
  %t7802 = load i64, ptr %t7801
  %t7803 = inttoptr i64 %t7802 to ptr
  %t7804 = musttail call fastcc i64 %t7803(i64 %t7799, i64 2, i64 %t7792, i64 %t7798, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7804
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7809 = icmp eq i64 %argc, 3
  br i1 %t7809, label %argok1654, label %arityerr1653
arityerr1653:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1654:
  %t7810 = call i64 @rt_car(i64 %a2)
  %t7811 = call i64 @rt_cdr(i64 %a2)
  %t7812 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7813 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7812, i64 1, i64 %t7811, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7814 = call i64 @rt_intern(ptr @.str.sym.51)
  %t7815 = call i64 @rt_eq_p(i64 %t7810, i64 %t7814)
  %t7816 = icmp ne i64 %t7815, 1
  br i1 %t7816, label %then1655, label %else1656
then1655:
  %t7817 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7818 = call i64 @rt_make_string(ptr @.str.lit.52, i64 45)
  %t7819 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7819)
  %t7820 = and i64 %t7819, -8
  %t7821 = inttoptr i64 %t7820 to ptr
  %t7822 = load i64, ptr %t7821
  %t7823 = inttoptr i64 %t7822 to ptr
  %t7824 = musttail call fastcc i64 %t7823(i64 %t7819, i64 3, i64 %t7817, i64 %t7818, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7824
else1656:
  %t7825 = call i64 @rt_intern(ptr @.str.sym.53)
  %t7826 = call i64 @rt_eq_p(i64 %t7810, i64 %t7825)
  %t7827 = icmp ne i64 %t7826, 1
  br i1 %t7827, label %then1657, label %else1658
then1657:
  %t7828 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7829 = call i64 @rt_make_string(ptr @.str.lit.54, i64 41)
  %t7830 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7830)
  %t7831 = and i64 %t7830, -8
  %t7832 = inttoptr i64 %t7831 to ptr
  %t7833 = load i64, ptr %t7832
  %t7834 = inttoptr i64 %t7833 to ptr
  %t7835 = musttail call fastcc i64 %t7834(i64 %t7830, i64 3, i64 %t7828, i64 %t7829, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7835
else1658:
  %t7836 = call i64 @rt_intern(ptr @.str.sym.55)
  %t7837 = call i64 @rt_eq_p(i64 %t7810, i64 %t7836)
  %t7838 = icmp ne i64 %t7837, 1
  br i1 %t7838, label %then1659, label %else1660
then1659:
  %t7839 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7840 = call i64 @rt_make_string(ptr @.str.lit.56, i64 13)
  %t7841 = call i64 @rt_string_ref(i64 %a0, i64 %t7813)
  %t7842 = call i64 @rt_char_to_integer(i64 %t7841)
  %t7843 = or i64 %t7842, 728
  %t7844 = and i64 %t7843, 7
  %t7845 = icmp eq i64 %t7844, 0
  br i1 %t7845, label %fixfast1661, label %fixslow1662
fixfast1661:
  %t7846 = icmp eq i64 %t7842, 728
  %t7847 = select i1 %t7846, i64 257, i64 1
  br label %fixmerge1663
fixslow1662:
  %t7848 = call i64 @rt_num_eq(i64 %t7842, i64 728)
  br label %fixmerge1663
fixmerge1663:
  %t7849 = phi i64 [ %t7847, %fixfast1661 ], [ %t7848, %fixslow1662 ]
  %t7850 = icmp ne i64 %t7849, 1
  br i1 %t7850, label %then1664, label %else1665
then1664:
  %t7851 = call i64 @rt_make_string(ptr @.str.lit.57, i64 6)
  br label %merge1666
else1665:
  %t7852 = or i64 %t7842, 280
  %t7853 = and i64 %t7852, 7
  %t7854 = icmp eq i64 %t7853, 0
  br i1 %t7854, label %fixfast1667, label %fixslow1668
fixfast1667:
  %t7855 = icmp eq i64 %t7842, 280
  %t7856 = select i1 %t7855, i64 257, i64 1
  br label %fixmerge1669
fixslow1668:
  %t7857 = call i64 @rt_num_eq(i64 %t7842, i64 280)
  br label %fixmerge1669
fixmerge1669:
  %t7858 = phi i64 [ %t7856, %fixfast1667 ], [ %t7857, %fixslow1668 ]
  %t7859 = icmp ne i64 %t7858, 1
  br i1 %t7859, label %then1670, label %else1671
then1670:
  %t7860 = or i64 %t7813, 8
  %t7861 = and i64 %t7860, 7
  %t7862 = icmp eq i64 %t7861, 0
  br i1 %t7862, label %fixfast1673, label %fixslow1674
fixfast1673:
  %t7863 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7813, i64 8)
  %t7864 = extractvalue {i64, i1} %t7863, 0
  %t7865 = extractvalue {i64, i1} %t7863, 1
  br i1 %t7865, label %fixslow1674, label %fixmerge1675
fixslow1674:
  %t7866 = call i64 @rt_add(i64 %t7813, i64 8)
  br label %fixmerge1675
fixmerge1675:
  %t7867 = phi i64 [ %t7864, %fixfast1673 ], [ %t7866, %fixslow1674 ]
  %t7868 = or i64 %t7867, %a1
  %t7869 = and i64 %t7868, 7
  %t7870 = icmp eq i64 %t7869, 0
  br i1 %t7870, label %fixfast1676, label %fixslow1677
fixfast1676:
  %t7871 = icmp slt i64 %t7867, %a1
  %t7872 = select i1 %t7871, i64 257, i64 1
  br label %fixmerge1678
fixslow1677:
  %t7873 = call i64 @rt_lt(i64 %t7867, i64 %a1)
  br label %fixmerge1678
fixmerge1678:
  %t7874 = phi i64 [ %t7872, %fixfast1676 ], [ %t7873, %fixslow1677 ]
  %t7875 = icmp ne i64 %t7874, 1
  br i1 %t7875, label %then1679, label %else1680
then1679:
  %t7876 = or i64 %t7813, 8
  %t7877 = and i64 %t7876, 7
  %t7878 = icmp eq i64 %t7877, 0
  br i1 %t7878, label %fixfast1682, label %fixslow1683
fixfast1682:
  %t7879 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7813, i64 8)
  %t7880 = extractvalue {i64, i1} %t7879, 0
  %t7881 = extractvalue {i64, i1} %t7879, 1
  br i1 %t7881, label %fixslow1683, label %fixmerge1684
fixslow1683:
  %t7882 = call i64 @rt_add(i64 %t7813, i64 8)
  br label %fixmerge1684
fixmerge1684:
  %t7883 = phi i64 [ %t7880, %fixfast1682 ], [ %t7882, %fixslow1683 ]
  %t7884 = call i64 @rt_string_ref(i64 %a0, i64 %t7883)
  %t7885 = call i64 @rt_char_to_integer(i64 %t7884)
  %t7886 = or i64 %t7885, 936
  %t7887 = and i64 %t7886, 7
  %t7888 = icmp eq i64 %t7887, 0
  br i1 %t7888, label %fixfast1685, label %fixslow1686
fixfast1685:
  %t7889 = icmp eq i64 %t7885, 936
  %t7890 = select i1 %t7889, i64 257, i64 1
  br label %fixmerge1687
fixslow1686:
  %t7891 = call i64 @rt_num_eq(i64 %t7885, i64 936)
  br label %fixmerge1687
fixmerge1687:
  %t7892 = phi i64 [ %t7890, %fixfast1685 ], [ %t7891, %fixslow1686 ]
  br label %merge1681
else1680:
  br label %merge1681
merge1681:
  %t7893 = phi i64 [ %t7892, %fixmerge1687 ], [ 1, %else1680 ]
  br label %merge1672
else1671:
  br label %merge1672
merge1672:
  %t7894 = phi i64 [ %t7893, %merge1681 ], [ 1, %else1671 ]
  %t7895 = icmp ne i64 %t7894, 1
  br i1 %t7895, label %then1688, label %else1689
then1688:
  %t7896 = call i64 @rt_make_string(ptr @.str.lit.58, i64 15)
  br label %merge1690
else1689:
  %t7897 = or i64 %t7842, 280
  %t7898 = and i64 %t7897, 7
  %t7899 = icmp eq i64 %t7898, 0
  br i1 %t7899, label %fixfast1691, label %fixslow1692
fixfast1691:
  %t7900 = icmp eq i64 %t7842, 280
  %t7901 = select i1 %t7900, i64 257, i64 1
  br label %fixmerge1693
fixslow1692:
  %t7902 = call i64 @rt_num_eq(i64 %t7842, i64 280)
  br label %fixmerge1693
fixmerge1693:
  %t7903 = phi i64 [ %t7901, %fixfast1691 ], [ %t7902, %fixslow1692 ]
  %t7904 = icmp ne i64 %t7903, 1
  br i1 %t7904, label %then1694, label %else1695
then1694:
  %t7905 = call i64 @rt_make_string(ptr @.str.lit.59, i64 9)
  br label %merge1696
else1695:
  %t7906 = call i64 @rt_make_string(ptr @.str.lit.60, i64 6)
  br label %merge1696
merge1696:
  %t7907 = phi i64 [ %t7905, %then1694 ], [ %t7906, %else1695 ]
  br label %merge1690
merge1690:
  %t7908 = phi i64 [ %t7896, %then1688 ], [ %t7907, %merge1696 ]
  br label %merge1666
merge1666:
  %t7909 = phi i64 [ %t7851, %then1664 ], [ %t7908, %merge1690 ]
  %t7910 = call i64 @rt_string_append(i64 %t7840, i64 %t7909)
  %t7911 = call i64 @rt_make_string(ptr @.str.lit.61, i64 16)
  %t7912 = call i64 @rt_string_append(i64 %t7910, i64 %t7911)
  %t7913 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7913)
  %t7914 = and i64 %t7913, -8
  %t7915 = inttoptr i64 %t7914 to ptr
  %t7916 = load i64, ptr %t7915
  %t7917 = inttoptr i64 %t7916 to ptr
  %t7918 = musttail call fastcc i64 %t7917(i64 %t7913, i64 3, i64 %t7839, i64 %t7912, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7918
else1660:
  %t7919 = call i64 @rt_intern(ptr @.str.sym.62)
  %t7920 = call i64 @rt_eq_p(i64 %t7810, i64 %t7919)
  %t7921 = icmp ne i64 %t7920, 1
  br i1 %t7921, label %then1697, label %else1698
then1697:
  %t7922 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7923 = call i64 @rt_make_string(ptr @.str.lit.63, i64 37)
  %t7924 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7924)
  %t7925 = and i64 %t7924, -8
  %t7926 = inttoptr i64 %t7925 to ptr
  %t7927 = load i64, ptr %t7926
  %t7928 = inttoptr i64 %t7927 to ptr
  %t7929 = musttail call fastcc i64 %t7928(i64 %t7924, i64 3, i64 %t7922, i64 %t7923, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7929
else1698:
  %t7930 = call i64 @rt_intern(ptr @.str.sym.64)
  %t7931 = call i64 @rt_eq_p(i64 %t7810, i64 %t7930)
  %t7932 = icmp ne i64 %t7931, 1
  br i1 %t7932, label %then1699, label %else1700
then1699:
  %t7933 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7934 = call i64 @rt_make_string(ptr @.str.lit.65, i64 22)
  %t7935 = load i64, ptr @"emit.internal:rd-token-at"
  %t7936 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7935, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7937 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7937)
  %t7938 = and i64 %t7937, -8
  %t7939 = inttoptr i64 %t7938 to ptr
  %t7940 = load i64, ptr %t7939
  %t7941 = inttoptr i64 %t7940 to ptr
  %t7942 = musttail call fastcc i64 %t7941(i64 %t7937, i64 3, i64 %t7933, i64 %t7934, i64 %t7936, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7942
else1700:
  %t7943 = call i64 @rt_intern(ptr @.str.sym.66)
  %t7944 = call i64 @rt_eq_p(i64 %t7810, i64 %t7943)
  %t7945 = icmp ne i64 %t7944, 1
  br i1 %t7945, label %then1701, label %else1702
then1701:
  %t7946 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7947 = call i64 @rt_make_string(ptr @.str.lit.67, i64 44)
  %t7948 = load i64, ptr @"emit.internal:rd-token-at"
  %t7949 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7948, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7950 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7950)
  %t7951 = and i64 %t7950, -8
  %t7952 = inttoptr i64 %t7951 to ptr
  %t7953 = load i64, ptr %t7952
  %t7954 = inttoptr i64 %t7953 to ptr
  %t7955 = musttail call fastcc i64 %t7954(i64 %t7950, i64 3, i64 %t7946, i64 %t7947, i64 %t7949, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7955
else1702:
  %t7956 = call i64 @rt_intern(ptr @.str.sym.68)
  %t7957 = call i64 @rt_eq_p(i64 %t7810, i64 %t7956)
  %t7958 = icmp ne i64 %t7957, 1
  br i1 %t7958, label %then1703, label %else1704
then1703:
  %t7959 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7960 = call i64 @rt_make_string(ptr @.str.lit.69, i64 21)
  %t7961 = load i64, ptr @"emit.internal:rd-token-at"
  %t7962 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7961, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7963 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7963)
  %t7964 = and i64 %t7963, -8
  %t7965 = inttoptr i64 %t7964 to ptr
  %t7966 = load i64, ptr %t7965
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = musttail call fastcc i64 %t7967(i64 %t7963, i64 3, i64 %t7959, i64 %t7960, i64 %t7962, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7968
else1704:
  %t7969 = call i64 @rt_intern(ptr @.str.sym.70)
  %t7970 = call i64 @rt_eq_p(i64 %t7810, i64 %t7969)
  %t7971 = icmp ne i64 %t7970, 1
  br i1 %t7971, label %then1705, label %else1706
then1705:
  %t7972 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7973 = call i64 @rt_make_string(ptr @.str.lit.71, i64 47)
  %t7974 = load i64, ptr @"emit.internal:rd-token-at"
  %t7975 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7974, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7976 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7976)
  %t7977 = and i64 %t7976, -8
  %t7978 = inttoptr i64 %t7977 to ptr
  %t7979 = load i64, ptr %t7978
  %t7980 = inttoptr i64 %t7979 to ptr
  %t7981 = musttail call fastcc i64 %t7980(i64 %t7976, i64 3, i64 %t7972, i64 %t7973, i64 %t7975, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7981
else1706:
  %t7982 = call i64 @rt_intern(ptr @.str.sym.72)
  %t7983 = call i64 @rt_eq_p(i64 %t7810, i64 %t7982)
  %t7984 = icmp ne i64 %t7983, 1
  br i1 %t7984, label %then1707, label %else1708
then1707:
  %t7985 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7986 = call i64 @rt_make_string(ptr @.str.lit.73, i64 55)
  %t7987 = load i64, ptr @"emit.internal:rd-token-at"
  %t7988 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7987, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7989 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7989)
  %t7990 = and i64 %t7989, -8
  %t7991 = inttoptr i64 %t7990 to ptr
  %t7992 = load i64, ptr %t7991
  %t7993 = inttoptr i64 %t7992 to ptr
  %t7994 = musttail call fastcc i64 %t7993(i64 %t7989, i64 3, i64 %t7985, i64 %t7986, i64 %t7988, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7994
else1708:
  %t7995 = call i64 @rt_intern(ptr @.str.sym.74)
  %t7996 = call i64 @rt_eq_p(i64 %t7810, i64 %t7995)
  %t7997 = icmp ne i64 %t7996, 1
  br i1 %t7997, label %then1709, label %else1710
then1709:
  %t7998 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7999 = call i64 @rt_make_string(ptr @.str.lit.75, i64 21)
  %t8000 = load i64, ptr @"emit.internal:rd-token-at"
  %t8001 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8000, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8002 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8002)
  %t8003 = and i64 %t8002, -8
  %t8004 = inttoptr i64 %t8003 to ptr
  %t8005 = load i64, ptr %t8004
  %t8006 = inttoptr i64 %t8005 to ptr
  %t8007 = musttail call fastcc i64 %t8006(i64 %t8002, i64 3, i64 %t7998, i64 %t7999, i64 %t8001, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8007
else1710:
  %t8008 = call i64 @rt_intern(ptr @.str.sym.76)
  %t8009 = call i64 @rt_eq_p(i64 %t7810, i64 %t8008)
  %t8010 = icmp ne i64 %t8009, 1
  br i1 %t8010, label %then1711, label %else1712
then1711:
  %t8011 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8012 = call i64 @rt_make_string(ptr @.str.lit.77, i64 49)
  %t8013 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8013)
  %t8014 = and i64 %t8013, -8
  %t8015 = inttoptr i64 %t8014 to ptr
  %t8016 = load i64, ptr %t8015
  %t8017 = inttoptr i64 %t8016 to ptr
  %t8018 = musttail call fastcc i64 %t8017(i64 %t8013, i64 3, i64 %t8011, i64 %t8012, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8018
else1712:
  %t8019 = call i64 @rt_intern(ptr @.str.sym.78)
  %t8020 = call i64 @rt_eq_p(i64 %t7810, i64 %t8019)
  %t8021 = icmp ne i64 %t8020, 1
  br i1 %t8021, label %then1713, label %else1714
then1713:
  %t8022 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8023 = call i64 @rt_make_string(ptr @.str.lit.79, i64 23)
  %t8024 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8024)
  %t8025 = and i64 %t8024, -8
  %t8026 = inttoptr i64 %t8025 to ptr
  %t8027 = load i64, ptr %t8026
  %t8028 = inttoptr i64 %t8027 to ptr
  %t8029 = musttail call fastcc i64 %t8028(i64 %t8024, i64 3, i64 %t8022, i64 %t8023, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8029
else1714:
  %t8030 = call i64 @rt_intern(ptr @.str.sym.80)
  %t8031 = call i64 @rt_eq_p(i64 %t7810, i64 %t8030)
  %t8032 = icmp ne i64 %t8031, 1
  br i1 %t8032, label %then1715, label %else1716
then1715:
  %t8033 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8034 = call i64 @rt_make_string(ptr @.str.lit.81, i64 56)
  %t8035 = call i64 @rt_make_string(ptr @.str.lit.82, i64 38)
  %t8036 = call i64 @rt_string_append(i64 %t8034, i64 %t8035)
  %t8037 = load i64, ptr @"emit.internal:rd-token-at"
  %t8038 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8037, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8039 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8039)
  %t8040 = and i64 %t8039, -8
  %t8041 = inttoptr i64 %t8040 to ptr
  %t8042 = load i64, ptr %t8041
  %t8043 = inttoptr i64 %t8042 to ptr
  %t8044 = musttail call fastcc i64 %t8043(i64 %t8039, i64 3, i64 %t8033, i64 %t8036, i64 %t8038, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8044
else1716:
  %t8045 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8046 = call i64 @rt_make_string(ptr @.str.lit.83, i64 19)
  %t8047 = load i64, ptr @"emit.internal:rd-token-at"
  %t8048 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8047, i64 3, i64 %a0, i64 %a1, i64 %t7813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8049 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8049)
  %t8050 = and i64 %t8049, -8
  %t8051 = inttoptr i64 %t8050 to ptr
  %t8052 = load i64, ptr %t8051
  %t8053 = inttoptr i64 %t8052 to ptr
  %t8054 = musttail call fastcc i64 %t8053(i64 %t8049, i64 3, i64 %t8045, i64 %t8046, i64 %t8048, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8054
}

define fastcc i64 @"scheme.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8059 = icmp eq i64 %argc, 1
  br i1 %t8059, label %argok1718, label %arityerr1717
arityerr1717:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1718:
  %t8060 = call i64 @rt_string_length(i64 %a0)
  %t8061 = load i64, ptr @"emit.internal:rd-state"
  %t8062 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8061, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8063 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8064 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8063, i64 4, i64 %a0, i64 %t8060, i64 0, i64 %t8062, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8065 = load i64, ptr @"emit.internal:rd-datum"
  %t8066 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8065, i64 4, i64 %a0, i64 %t8060, i64 %t8064, i64 %t8062, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8067 = load i64, ptr @"emit.internal:rd-finish"
  %t8068 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8067, i64 2, i64 %t8062, i64 %t8066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8069 = call i64 @rt_cdr(i64 %t8068)
  %t8070 = load i64, ptr @"emit.internal:rd-fail?"
  %t8071 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8070, i64 1, i64 %t8069, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8072 = icmp ne i64 %t8071, 1
  br i1 %t8072, label %then1719, label %else1720
then1719:
  %t8073 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8073)
  %t8074 = and i64 %t8073, -8
  %t8075 = inttoptr i64 %t8074 to ptr
  %t8076 = load i64, ptr %t8075
  %t8077 = inttoptr i64 %t8076 to ptr
  %t8078 = musttail call fastcc i64 %t8077(i64 %t8073, i64 3, i64 %a0, i64 %t8060, i64 %t8068, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8078
else1720:
  %t8079 = call i64 @rt_car(i64 %t8068)
  ret i64 %t8079
}

define fastcc i64 @"scheme.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8084 = icmp eq i64 %argc, 1
  br i1 %t8084, label %argok1722, label %arityerr1721
arityerr1721:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1722:
  %t8085 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8085)
  %t8086 = and i64 %t8085, -8
  %t8087 = inttoptr i64 %t8086 to ptr
  %t8088 = load i64, ptr %t8087
  %t8089 = inttoptr i64 %t8088 to ptr
  %t8090 = musttail call fastcc i64 %t8089(i64 %t8085, i64 2, i64 %a0, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8090
}

define fastcc i64 @"scheme.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8095 = icmp eq i64 %argc, 1
  br i1 %t8095, label %argok1724, label %arityerr1723
arityerr1723:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1724:
  %t8096 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8096)
  %t8097 = and i64 %t8096, -8
  %t8098 = inttoptr i64 %t8097 to ptr
  %t8099 = load i64, ptr %t8098
  %t8100 = inttoptr i64 %t8099 to ptr
  %t8101 = musttail call fastcc i64 %t8100(i64 %t8096, i64 2, i64 %a0, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8101
}

define fastcc i64 @"scheme.base:code_1364"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8106 = icmp eq i64 %argc, 2
  br i1 %t8106, label %argok1726, label %arityerr1725
arityerr1725:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1726:
  %t8107 = load i64, ptr @"emit.internal:rd-fail?"
  %t8108 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8107, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8109 = icmp ne i64 %t8108, 1
  br i1 %t8109, label %then1727, label %else1728
then1727:
  %t8110 = and i64 %self, -8
  %t8111 = inttoptr i64 %t8110 to ptr
  %t8112 = getelementptr i64, ptr %t8111, i64 1
  %t8113 = load i64, ptr %t8112
  %t8114 = and i64 %self, -8
  %t8115 = inttoptr i64 %t8114 to ptr
  %t8116 = getelementptr i64, ptr %t8115, i64 2
  %t8117 = load i64, ptr %t8116
  %t8118 = call i64 @rt_intern(ptr @.str.sym.51)
  %t8119 = call i64 @rt_cons(i64 %t8118, i64 %a0)
  %t8120 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8120)
  %t8121 = and i64 %t8120, -8
  %t8122 = inttoptr i64 %t8121 to ptr
  %t8123 = load i64, ptr %t8122
  %t8124 = inttoptr i64 %t8123 to ptr
  %t8125 = musttail call fastcc i64 %t8124(i64 %t8120, i64 3, i64 %t8113, i64 %t8117, i64 %t8119, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8125
else1728:
  %t8126 = and i64 %self, -8
  %t8127 = inttoptr i64 %t8126 to ptr
  %t8128 = getelementptr i64, ptr %t8127, i64 2
  %t8129 = load i64, ptr %t8128
  %t8130 = or i64 %a0, %t8129
  %t8131 = and i64 %t8130, 7
  %t8132 = icmp eq i64 %t8131, 0
  br i1 %t8132, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t8133 = icmp slt i64 %a0, %t8129
  %t8134 = select i1 %t8133, i64 257, i64 1
  br label %fixmerge1731
fixslow1730:
  %t8135 = call i64 @rt_lt(i64 %a0, i64 %t8129)
  br label %fixmerge1731
fixmerge1731:
  %t8136 = phi i64 [ %t8134, %fixfast1729 ], [ %t8135, %fixslow1730 ]
  %t8137 = icmp ne i64 %t8136, 1
  br i1 %t8137, label %then1732, label %else1733
then1732:
  %t8138 = and i64 %self, -8
  %t8139 = inttoptr i64 %t8138 to ptr
  %t8140 = getelementptr i64, ptr %t8139, i64 3
  %t8141 = load i64, ptr %t8140
  %t8142 = load i64, ptr @"emit.internal:rd-state-child"
  %t8143 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t8142, i64 1, i64 %t8141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8144 = and i64 %self, -8
  %t8145 = inttoptr i64 %t8144 to ptr
  %t8146 = getelementptr i64, ptr %t8145, i64 1
  %t8147 = load i64, ptr %t8146
  %t8148 = and i64 %self, -8
  %t8149 = inttoptr i64 %t8148 to ptr
  %t8150 = getelementptr i64, ptr %t8149, i64 2
  %t8151 = load i64, ptr %t8150
  %t8152 = load i64, ptr @"emit.internal:rd-datum"
  %t8153 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8152, i64 4, i64 %t8147, i64 %t8151, i64 %a0, i64 %t8143, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8154 = load i64, ptr @"emit.internal:rd-finish"
  %t8155 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8154, i64 2, i64 %t8143, i64 %t8153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8156 = call i64 @rt_cdr(i64 %t8155)
  %t8157 = load i64, ptr @"emit.internal:rd-fail?"
  %t8158 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8157, i64 1, i64 %t8156, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8159 = icmp ne i64 %t8158, 1
  br i1 %t8159, label %then1734, label %else1735
then1734:
  %t8160 = and i64 %self, -8
  %t8161 = inttoptr i64 %t8160 to ptr
  %t8162 = getelementptr i64, ptr %t8161, i64 1
  %t8163 = load i64, ptr %t8162
  %t8164 = and i64 %self, -8
  %t8165 = inttoptr i64 %t8164 to ptr
  %t8166 = getelementptr i64, ptr %t8165, i64 2
  %t8167 = load i64, ptr %t8166
  %t8168 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8168)
  %t8169 = and i64 %t8168, -8
  %t8170 = inttoptr i64 %t8169 to ptr
  %t8171 = load i64, ptr %t8170
  %t8172 = inttoptr i64 %t8171 to ptr
  %t8173 = musttail call fastcc i64 %t8172(i64 %t8168, i64 3, i64 %t8163, i64 %t8167, i64 %t8155, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8173
else1735:
  %t8174 = and i64 %self, -8
  %t8175 = inttoptr i64 %t8174 to ptr
  %t8176 = getelementptr i64, ptr %t8175, i64 1
  %t8177 = load i64, ptr %t8176
  %t8178 = and i64 %self, -8
  %t8179 = inttoptr i64 %t8178 to ptr
  %t8180 = getelementptr i64, ptr %t8179, i64 2
  %t8181 = load i64, ptr %t8180
  %t8182 = call i64 @rt_cdr(i64 %t8155)
  %t8183 = and i64 %self, -8
  %t8184 = inttoptr i64 %t8183 to ptr
  %t8185 = getelementptr i64, ptr %t8184, i64 3
  %t8186 = load i64, ptr %t8185
  %t8187 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8188 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8187, i64 4, i64 %t8177, i64 %t8181, i64 %t8182, i64 %t8186, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8189 = call i64 @rt_car(i64 %t8155)
  %t8190 = call i64 @rt_cons(i64 %t8189, i64 %a1)
  %t8191 = musttail call fastcc i64 @"scheme.base:code_1364"(i64 %self, i64 2, i64 %t8188, i64 %t8190, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8191
else1733:
  %t8192 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t8192)
  %t8193 = and i64 %t8192, -8
  %t8194 = inttoptr i64 %t8193 to ptr
  %t8195 = load i64, ptr %t8194
  %t8196 = inttoptr i64 %t8195 to ptr
  %t8197 = musttail call fastcc i64 %t8196(i64 %t8192, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8197
}

define fastcc i64 @"scheme.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8198 = icmp eq i64 %argc, 2
  br i1 %t8198, label %argok1737, label %arityerr1736
arityerr1736:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1737:
  %t8199 = call i64 @rt_string_length(i64 %a0)
  %t8200 = load i64, ptr @"emit.internal:rd-state"
  %t8201 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8200, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8202 = call ptr @rt_alloc_words(i64 5)
  %t8203 = ptrtoint ptr %t8202 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1364" to i64), ptr %t8202
  %t8204 = or i64 %t8203, 4
  %t8205 = getelementptr i64, ptr %t8202, i64 1
  store i64 %a0, ptr %t8205
  %t8206 = getelementptr i64, ptr %t8202, i64 2
  store i64 %t8199, ptr %t8206
  %t8207 = getelementptr i64, ptr %t8202, i64 3
  store i64 %t8201, ptr %t8207
  %t8208 = getelementptr i64, ptr %t8202, i64 4
  store i64 %t8204, ptr %t8208
  %t8209 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8210 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8209, i64 4, i64 %a0, i64 %t8199, i64 0, i64 %t8201, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8211 = musttail call fastcc i64 @"scheme.base:code_1364"(i64 %t8204, i64 2, i64 %t8210, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8211
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8216 = icmp eq i64 %argc, 1
  br i1 %t8216, label %argok1739, label %arityerr1738
arityerr1738:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1739:
  %t8217 = load i64, ptr @"emit.internal:%port-rtd"
  %t8218 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t8217, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8219 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t8218)
  ret i64 %t8219
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8224 = icmp eq i64 %argc, 1
  br i1 %t8224, label %argok1741, label %arityerr1740
arityerr1740:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1741:
  %t8225 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8225)
  %t8226 = and i64 %t8225, -8
  %t8227 = inttoptr i64 %t8226 to ptr
  %t8228 = load i64, ptr %t8227
  %t8229 = inttoptr i64 %t8228 to ptr
  %t8230 = call fastcc i64%t8229(i64 %t8225, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8231 = icmp ne i64 %t8230, 1
  br i1 %t8231, label %then1742, label %else1743
then1742:
  %t8232 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t8232
else1743:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8237 = icmp eq i64 %argc, 1
  br i1 %t8237, label %argok1745, label %arityerr1744
arityerr1744:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1745:
  %t8238 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8238)
  %t8239 = and i64 %t8238, -8
  %t8240 = inttoptr i64 %t8239 to ptr
  %t8241 = load i64, ptr %t8240
  %t8242 = inttoptr i64 %t8241 to ptr
  %t8243 = call fastcc i64%t8242(i64 %t8238, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8244 = icmp ne i64 %t8243, 1
  br i1 %t8244, label %then1746, label %else1747
then1746:
  %t8245 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8246 = call i64 @rt_not(i64 %t8245)
  ret i64 %t8246
else1747:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8251 = icmp eq i64 %argc, 1
  br i1 %t8251, label %argok1749, label %arityerr1748
arityerr1748:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1749:
  %t8252 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8252)
  %t8253 = and i64 %t8252, -8
  %t8254 = inttoptr i64 %t8253 to ptr
  %t8255 = load i64, ptr %t8254
  %t8256 = inttoptr i64 %t8255 to ptr
  %t8257 = musttail call fastcc i64 %t8256(i64 %t8252, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8257
}

define fastcc i64 @"scheme.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8262 = icmp eq i64 %argc, 1
  br i1 %t8262, label %argok1751, label %arityerr1750
arityerr1750:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1751:
  %t8263 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t8263
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8268 = icmp eq i64 %argc, 1
  br i1 %t8268, label %argok1753, label %arityerr1752
arityerr1752:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1753:
  %t8269 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8269)
  %t8270 = and i64 %t8269, -8
  %t8271 = inttoptr i64 %t8270 to ptr
  %t8272 = load i64, ptr %t8271
  %t8273 = inttoptr i64 %t8272 to ptr
  %t8274 = call fastcc i64%t8273(i64 %t8269, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8275 = icmp ne i64 %t8274, 1
  br i1 %t8275, label %then1754, label %else1755
then1754:
  %t8276 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8277 = call i64 @rt_not(i64 %t8276)
  ret i64 %t8277
else1755:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8282 = icmp eq i64 %argc, 1
  br i1 %t8282, label %argok1757, label %arityerr1756
arityerr1756:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1757:
  %t8283 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8283)
  %t8284 = and i64 %t8283, -8
  %t8285 = inttoptr i64 %t8284 to ptr
  %t8286 = load i64, ptr %t8285
  %t8287 = inttoptr i64 %t8286 to ptr
  %t8288 = call fastcc i64%t8287(i64 %t8283, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8289 = icmp ne i64 %t8288, 1
  br i1 %t8289, label %then1758, label %else1759
then1758:
  %t8290 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8291 = call i64 @rt_not(i64 %t8290)
  ret i64 %t8291
else1759:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8296 = icmp eq i64 %argc, 2
  br i1 %t8296, label %argok1761, label %arityerr1760
arityerr1760:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1761:
  %t8297 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8297)
  %t8298 = and i64 %t8297, -8
  %t8299 = inttoptr i64 %t8298 to ptr
  %t8300 = load i64, ptr %t8299
  %t8301 = inttoptr i64 %t8300 to ptr
  %t8302 = call fastcc i64%t8301(i64 %t8297, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8303 = call i64 @rt_not(i64 %t8302)
  %t8304 = icmp ne i64 %t8303, 1
  br i1 %t8304, label %then1762, label %else1763
then1762:
  %t8305 = call i64 @rt_make_string(ptr @.str.lit.84, i64 17)
  %t8306 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8306)
  %t8307 = and i64 %t8306, -8
  %t8308 = inttoptr i64 %t8307 to ptr
  %t8309 = load i64, ptr %t8308
  %t8310 = inttoptr i64 %t8309 to ptr
  %t8311 = musttail call fastcc i64 %t8310(i64 %t8306, i64 3, i64 %a1, i64 %t8305, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8311
else1763:
  %t8312 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8313 = icmp ne i64 %t8312, 1
  br i1 %t8313, label %then1764, label %else1765
then1764:
  %t8314 = call i64 @rt_make_string(ptr @.str.lit.85, i64 14)
  %t8315 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8315)
  %t8316 = and i64 %t8315, -8
  %t8317 = inttoptr i64 %t8316 to ptr
  %t8318 = load i64, ptr %t8317
  %t8319 = inttoptr i64 %t8318 to ptr
  %t8320 = musttail call fastcc i64 %t8319(i64 %t8315, i64 3, i64 %a1, i64 %t8314, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8320
else1765:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8325 = icmp eq i64 %argc, 2
  br i1 %t8325, label %argok1767, label %arityerr1766
arityerr1766:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1767:
  %t8326 = call i64 @rt_null_p(i64 %a0)
  %t8327 = icmp ne i64 %t8326, 1
  br i1 %t8327, label %then1768, label %else1769
then1768:
  %t8328 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8328)
  %t8329 = and i64 %t8328, -8
  %t8330 = inttoptr i64 %t8329 to ptr
  %t8331 = load i64, ptr %t8330
  %t8332 = inttoptr i64 %t8331 to ptr
  %t8333 = call fastcc i64%t8332(i64 %t8328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8334 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8334)
  %t8335 = and i64 %t8334, -8
  %t8336 = inttoptr i64 %t8335 to ptr
  %t8337 = load i64, ptr %t8336
  %t8338 = inttoptr i64 %t8337 to ptr
  %t8339 = musttail call fastcc i64 %t8338(i64 %t8334, i64 2, i64 %t8333, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8339
else1769:
  %t8340 = call i64 @rt_cdr(i64 %a0)
  %t8341 = call i64 @rt_null_p(i64 %t8340)
  %t8342 = icmp ne i64 %t8341, 1
  br i1 %t8342, label %then1770, label %else1771
then1770:
  %t8343 = call i64 @rt_car(i64 %a0)
  %t8344 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8344)
  %t8345 = and i64 %t8344, -8
  %t8346 = inttoptr i64 %t8345 to ptr
  %t8347 = load i64, ptr %t8346
  %t8348 = inttoptr i64 %t8347 to ptr
  %t8349 = musttail call fastcc i64 %t8348(i64 %t8344, i64 2, i64 %t8343, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8349
else1771:
  %t8350 = call i64 @rt_make_string(ptr @.str.lit.86, i64 18)
  %t8351 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8351)
  %t8352 = and i64 %t8351, -8
  %t8353 = inttoptr i64 %t8352 to ptr
  %t8354 = load i64, ptr %t8353
  %t8355 = inttoptr i64 %t8354 to ptr
  %t8356 = musttail call fastcc i64 %t8355(i64 %t8351, i64 3, i64 %a1, i64 %t8350, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8356
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8361 = icmp eq i64 %argc, 2
  br i1 %t8361, label %argok1773, label %arityerr1772
arityerr1772:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1773:
  %t8362 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8362)
  %t8363 = and i64 %t8362, -8
  %t8364 = inttoptr i64 %t8363 to ptr
  %t8365 = load i64, ptr %t8364
  %t8366 = inttoptr i64 %t8365 to ptr
  %t8367 = call fastcc i64%t8366(i64 %t8362, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8368 = call i64 @rt_not(i64 %t8367)
  %t8369 = icmp ne i64 %t8368, 1
  br i1 %t8369, label %then1774, label %else1775
then1774:
  %t8370 = call i64 @rt_make_string(ptr @.str.lit.87, i64 18)
  %t8371 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8371)
  %t8372 = and i64 %t8371, -8
  %t8373 = inttoptr i64 %t8372 to ptr
  %t8374 = load i64, ptr %t8373
  %t8375 = inttoptr i64 %t8374 to ptr
  %t8376 = musttail call fastcc i64 %t8375(i64 %t8371, i64 3, i64 %a1, i64 %t8370, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8376
else1775:
  %t8377 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8378 = icmp ne i64 %t8377, 1
  br i1 %t8378, label %then1776, label %else1777
then1776:
  %t8379 = call i64 @rt_make_string(ptr @.str.lit.88, i64 14)
  %t8380 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8380)
  %t8381 = and i64 %t8380, -8
  %t8382 = inttoptr i64 %t8381 to ptr
  %t8383 = load i64, ptr %t8382
  %t8384 = inttoptr i64 %t8383 to ptr
  %t8385 = musttail call fastcc i64 %t8384(i64 %t8380, i64 3, i64 %a1, i64 %t8379, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8385
else1777:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8390 = icmp eq i64 %argc, 1
  br i1 %t8390, label %argok1779, label %arityerr1778
arityerr1778:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1779:
  %t8391 = load i64, ptr @"emit.internal:%make-port"
  %t8392 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8391, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8392
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8397 = icmp eq i64 %argc, 1
  br i1 %t8397, label %argok1781, label %arityerr1780
arityerr1780:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1781:
  %t8398 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8399 = load i64, ptr @"emit.internal:%port-buf"
  %t8400 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8399, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8401 = call i64 @rt_string_length(i64 %t8400)
  %t8402 = or i64 %t8401, %t8398
  %t8403 = and i64 %t8402, 7
  %t8404 = icmp eq i64 %t8403, 0
  br i1 %t8404, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t8405 = icmp slt i64 %t8401, %t8398
  %t8406 = select i1 %t8405, i64 257, i64 1
  br label %fixmerge1784
fixslow1783:
  %t8407 = call i64 @rt_lt(i64 %t8401, i64 %t8398)
  br label %fixmerge1784
fixmerge1784:
  %t8408 = phi i64 [ %t8406, %fixfast1782 ], [ %t8407, %fixslow1783 ]
  %t8409 = icmp ne i64 %t8408, 1
  br i1 %t8409, label %then1785, label %else1786
then1785:
  ret i64 257
else1786:
  %t8410 = or i64 %t8398, %t8401
  %t8411 = and i64 %t8410, 7
  %t8412 = icmp eq i64 %t8411, 0
  br i1 %t8412, label %fixfast1787, label %fixslow1788
fixfast1787:
  %t8413 = icmp eq i64 %t8398, %t8401
  %t8414 = select i1 %t8413, i64 257, i64 1
  br label %fixmerge1789
fixslow1788:
  %t8415 = call i64 @rt_num_eq(i64 %t8398, i64 %t8401)
  br label %fixmerge1789
fixmerge1789:
  %t8416 = phi i64 [ %t8414, %fixfast1787 ], [ %t8415, %fixslow1788 ]
  ret i64 %t8416
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8421 = icmp sge i64 %argc, 0
  br i1 %t8421, label %argok1791, label %arityerr1790
arityerr1790:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1791:
  %t8422 = call ptr @rt_alloc_words(i64 8)
  %t8423 = getelementptr i64, ptr %t8422, i64 0
  store i64 %a0, ptr %t8423
  %t8424 = getelementptr i64, ptr %t8422, i64 1
  store i64 %a1, ptr %t8424
  %t8425 = getelementptr i64, ptr %t8422, i64 2
  store i64 %a2, ptr %t8425
  %t8426 = getelementptr i64, ptr %t8422, i64 3
  store i64 %a3, ptr %t8426
  %t8427 = getelementptr i64, ptr %t8422, i64 4
  store i64 %a4, ptr %t8427
  %t8428 = getelementptr i64, ptr %t8422, i64 5
  store i64 %a5, ptr %t8428
  %t8429 = getelementptr i64, ptr %t8422, i64 6
  store i64 %a6, ptr %t8429
  %t8430 = getelementptr i64, ptr %t8422, i64 7
  store i64 %a7, ptr %t8430
  %t8431 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8422, ptr %overflow)
  %t8432 = call i64 @rt_intern(ptr @.str.sym.89)
  %t8433 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8433)
  %t8434 = and i64 %t8433, -8
  %t8435 = inttoptr i64 %t8434 to ptr
  %t8436 = load i64, ptr %t8435
  %t8437 = inttoptr i64 %t8436 to ptr
  %t8438 = call fastcc i64%t8437(i64 %t8433, i64 2, i64 %t8431, i64 %t8432, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8439 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8439)
  %t8440 = and i64 %t8439, -8
  %t8441 = inttoptr i64 %t8440 to ptr
  %t8442 = load i64, ptr %t8441
  %t8443 = inttoptr i64 %t8442 to ptr
  %t8444 = call fastcc i64%t8443(i64 %t8439, i64 1, i64 %t8438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8445 = icmp ne i64 %t8444, 1
  br i1 %t8445, label %then1792, label %else1793
then1792:
  %t8446 = call i64 @rt_eof_object()
  ret i64 %t8446
else1793:
  %t8447 = call i64 @rt_record_ref(i64 %t8438, i64 24)
  %t8448 = or i64 %t8447, 8
  %t8449 = and i64 %t8448, 7
  %t8450 = icmp eq i64 %t8449, 0
  br i1 %t8450, label %fixfast1794, label %fixslow1795
fixfast1794:
  %t8451 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8447, i64 8)
  %t8452 = extractvalue {i64, i1} %t8451, 0
  %t8453 = extractvalue {i64, i1} %t8451, 1
  br i1 %t8453, label %fixslow1795, label %fixmerge1796
fixslow1795:
  %t8454 = call i64 @rt_add(i64 %t8447, i64 8)
  br label %fixmerge1796
fixmerge1796:
  %t8455 = phi i64 [ %t8452, %fixfast1794 ], [ %t8454, %fixslow1795 ]
  %t8456 = call i64 @rt_record_set(i64 %t8438, i64 24, i64 %t8455)
  %t8457 = load i64, ptr @"emit.internal:%port-buf"
  %t8458 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8457, i64 1, i64 %t8438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8459 = call i64 @rt_string_ref(i64 %t8458, i64 %t8447)
  ret i64 %t8459
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8460 = call i64 @rt_intern(ptr @.str.sym.89)
  %t8461 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8461)
  %t8462 = and i64 %t8461, -8
  %t8463 = inttoptr i64 %t8462 to ptr
  %t8464 = load i64, ptr %t8463
  %t8465 = inttoptr i64 %t8464 to ptr
  %t8466 = call fastcc i64%t8465(i64 %t8461, i64 2, i64 2, i64 %t8460, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8467 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8467)
  %t8468 = and i64 %t8467, -8
  %t8469 = inttoptr i64 %t8468 to ptr
  %t8470 = load i64, ptr %t8469
  %t8471 = inttoptr i64 %t8470 to ptr
  %t8472 = call fastcc i64%t8471(i64 %t8467, i64 1, i64 %t8466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8473 = icmp ne i64 %t8472, 1
  br i1 %t8473, label %then1797, label %else1798
then1797:
  %t8474 = call i64 @rt_eof_object()
  ret i64 %t8474
else1798:
  %t8475 = call i64 @rt_record_ref(i64 %t8466, i64 24)
  %t8476 = or i64 %t8475, 8
  %t8477 = and i64 %t8476, 7
  %t8478 = icmp eq i64 %t8477, 0
  br i1 %t8478, label %fixfast1799, label %fixslow1800
fixfast1799:
  %t8479 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8475, i64 8)
  %t8480 = extractvalue {i64, i1} %t8479, 0
  %t8481 = extractvalue {i64, i1} %t8479, 1
  br i1 %t8481, label %fixslow1800, label %fixmerge1801
fixslow1800:
  %t8482 = call i64 @rt_add(i64 %t8475, i64 8)
  br label %fixmerge1801
fixmerge1801:
  %t8483 = phi i64 [ %t8480, %fixfast1799 ], [ %t8482, %fixslow1800 ]
  %t8484 = call i64 @rt_record_set(i64 %t8466, i64 24, i64 %t8483)
  %t8485 = load i64, ptr @"emit.internal:%port-buf"
  %t8486 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8485, i64 1, i64 %t8466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8487 = call i64 @rt_string_ref(i64 %t8486, i64 %t8475)
  ret i64 %t8487
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8492 = icmp sge i64 %argc, 0
  br i1 %t8492, label %argok1803, label %arityerr1802
arityerr1802:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1803:
  %t8493 = call ptr @rt_alloc_words(i64 8)
  %t8494 = getelementptr i64, ptr %t8493, i64 0
  store i64 %a0, ptr %t8494
  %t8495 = getelementptr i64, ptr %t8493, i64 1
  store i64 %a1, ptr %t8495
  %t8496 = getelementptr i64, ptr %t8493, i64 2
  store i64 %a2, ptr %t8496
  %t8497 = getelementptr i64, ptr %t8493, i64 3
  store i64 %a3, ptr %t8497
  %t8498 = getelementptr i64, ptr %t8493, i64 4
  store i64 %a4, ptr %t8498
  %t8499 = getelementptr i64, ptr %t8493, i64 5
  store i64 %a5, ptr %t8499
  %t8500 = getelementptr i64, ptr %t8493, i64 6
  store i64 %a6, ptr %t8500
  %t8501 = getelementptr i64, ptr %t8493, i64 7
  store i64 %a7, ptr %t8501
  %t8502 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8493, ptr %overflow)
  %t8503 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8504 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8504)
  %t8505 = and i64 %t8504, -8
  %t8506 = inttoptr i64 %t8505 to ptr
  %t8507 = load i64, ptr %t8506
  %t8508 = inttoptr i64 %t8507 to ptr
  %t8509 = call fastcc i64%t8508(i64 %t8504, i64 2, i64 %t8502, i64 %t8503, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8510 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8510)
  %t8511 = and i64 %t8510, -8
  %t8512 = inttoptr i64 %t8511 to ptr
  %t8513 = load i64, ptr %t8512
  %t8514 = inttoptr i64 %t8513 to ptr
  %t8515 = call fastcc i64%t8514(i64 %t8510, i64 1, i64 %t8509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8516 = icmp ne i64 %t8515, 1
  br i1 %t8516, label %then1804, label %else1805
then1804:
  %t8517 = call i64 @rt_eof_object()
  ret i64 %t8517
else1805:
  %t8518 = load i64, ptr @"emit.internal:%port-buf"
  %t8519 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8518, i64 1, i64 %t8509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8520 = call i64 @rt_record_ref(i64 %t8509, i64 24)
  %t8521 = call i64 @rt_string_ref(i64 %t8519, i64 %t8520)
  ret i64 %t8521
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8522 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8523 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8523)
  %t8524 = and i64 %t8523, -8
  %t8525 = inttoptr i64 %t8524 to ptr
  %t8526 = load i64, ptr %t8525
  %t8527 = inttoptr i64 %t8526 to ptr
  %t8528 = call fastcc i64%t8527(i64 %t8523, i64 2, i64 2, i64 %t8522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8529 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8529)
  %t8530 = and i64 %t8529, -8
  %t8531 = inttoptr i64 %t8530 to ptr
  %t8532 = load i64, ptr %t8531
  %t8533 = inttoptr i64 %t8532 to ptr
  %t8534 = call fastcc i64%t8533(i64 %t8529, i64 1, i64 %t8528, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8535 = icmp ne i64 %t8534, 1
  br i1 %t8535, label %then1806, label %else1807
then1806:
  %t8536 = call i64 @rt_eof_object()
  ret i64 %t8536
else1807:
  %t8537 = load i64, ptr @"emit.internal:%port-buf"
  %t8538 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8537, i64 1, i64 %t8528, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8539 = call i64 @rt_record_ref(i64 %t8528, i64 24)
  %t8540 = call i64 @rt_string_ref(i64 %t8538, i64 %t8539)
  ret i64 %t8540
}

define fastcc i64 @"scheme.base:code_1413"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8545 = icmp eq i64 %argc, 1
  br i1 %t8545, label %argok1809, label %arityerr1808
arityerr1808:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1809:
  %t8546 = and i64 %self, -8
  %t8547 = inttoptr i64 %t8546 to ptr
  %t8548 = getelementptr i64, ptr %t8547, i64 1
  %t8549 = load i64, ptr %t8548
  %t8550 = or i64 %t8549, %a0
  %t8551 = and i64 %t8550, 7
  %t8552 = icmp eq i64 %t8551, 0
  br i1 %t8552, label %fixfast1810, label %fixslow1811
fixfast1810:
  %t8553 = icmp slt i64 %t8549, %a0
  %t8554 = select i1 %t8553, i64 257, i64 1
  br label %fixmerge1812
fixslow1811:
  %t8555 = call i64 @rt_lt(i64 %t8549, i64 %a0)
  br label %fixmerge1812
fixmerge1812:
  %t8556 = phi i64 [ %t8554, %fixfast1810 ], [ %t8555, %fixslow1811 ]
  %t8557 = icmp ne i64 %t8556, 1
  br i1 %t8557, label %then1813, label %else1814
then1813:
  br label %merge1815
else1814:
  %t8558 = or i64 %a0, %t8549
  %t8559 = and i64 %t8558, 7
  %t8560 = icmp eq i64 %t8559, 0
  br i1 %t8560, label %fixfast1816, label %fixslow1817
fixfast1816:
  %t8561 = icmp eq i64 %a0, %t8549
  %t8562 = select i1 %t8561, i64 257, i64 1
  br label %fixmerge1818
fixslow1817:
  %t8563 = call i64 @rt_num_eq(i64 %a0, i64 %t8549)
  br label %fixmerge1818
fixmerge1818:
  %t8564 = phi i64 [ %t8562, %fixfast1816 ], [ %t8563, %fixslow1817 ]
  br label %merge1815
merge1815:
  %t8565 = phi i64 [ 257, %then1813 ], [ %t8564, %fixmerge1818 ]
  %t8566 = icmp ne i64 %t8565, 1
  br i1 %t8566, label %then1819, label %else1820
then1819:
  %t8567 = and i64 %self, -8
  %t8568 = inttoptr i64 %t8567 to ptr
  %t8569 = getelementptr i64, ptr %t8568, i64 2
  %t8570 = load i64, ptr %t8569
  %t8571 = call i64 @rt_record_ref(i64 %t8570, i64 24)
  %t8572 = and i64 %self, -8
  %t8573 = inttoptr i64 %t8572 to ptr
  %t8574 = getelementptr i64, ptr %t8573, i64 2
  %t8575 = load i64, ptr %t8574
  %t8576 = and i64 %self, -8
  %t8577 = inttoptr i64 %t8576 to ptr
  %t8578 = getelementptr i64, ptr %t8577, i64 1
  %t8579 = load i64, ptr %t8578
  %t8580 = call i64 @rt_record_set(i64 %t8575, i64 24, i64 %t8579)
  %t8581 = and i64 %self, -8
  %t8582 = inttoptr i64 %t8581 to ptr
  %t8583 = getelementptr i64, ptr %t8582, i64 3
  %t8584 = load i64, ptr %t8583
  %t8585 = and i64 %self, -8
  %t8586 = inttoptr i64 %t8585 to ptr
  %t8587 = getelementptr i64, ptr %t8586, i64 1
  %t8588 = load i64, ptr %t8587
  %t8589 = call i64 @rt_substring(i64 %t8584, i64 %t8571, i64 %t8588)
  ret i64 %t8589
else1820:
  %t8590 = and i64 %self, -8
  %t8591 = inttoptr i64 %t8590 to ptr
  %t8592 = getelementptr i64, ptr %t8591, i64 3
  %t8593 = load i64, ptr %t8592
  %t8594 = call i64 @rt_string_ref(i64 %t8593, i64 %a0)
  %t8595 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8595)
  %t8596 = and i64 %t8595, -8
  %t8597 = inttoptr i64 %t8596 to ptr
  %t8598 = load i64, ptr %t8597
  %t8599 = inttoptr i64 %t8598 to ptr
  %t8600 = call fastcc i64%t8599(i64 %t8595, i64 2, i64 %t8594, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8601 = icmp ne i64 %t8600, 1
  br i1 %t8601, label %then1821, label %else1822
then1821:
  %t8602 = and i64 %self, -8
  %t8603 = inttoptr i64 %t8602 to ptr
  %t8604 = getelementptr i64, ptr %t8603, i64 2
  %t8605 = load i64, ptr %t8604
  %t8606 = call i64 @rt_record_ref(i64 %t8605, i64 24)
  %t8607 = and i64 %self, -8
  %t8608 = inttoptr i64 %t8607 to ptr
  %t8609 = getelementptr i64, ptr %t8608, i64 2
  %t8610 = load i64, ptr %t8609
  %t8611 = or i64 %a0, 8
  %t8612 = and i64 %t8611, 7
  %t8613 = icmp eq i64 %t8612, 0
  br i1 %t8613, label %fixfast1823, label %fixslow1824
fixfast1823:
  %t8614 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8615 = extractvalue {i64, i1} %t8614, 0
  %t8616 = extractvalue {i64, i1} %t8614, 1
  br i1 %t8616, label %fixslow1824, label %fixmerge1825
fixslow1824:
  %t8617 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1825
fixmerge1825:
  %t8618 = phi i64 [ %t8615, %fixfast1823 ], [ %t8617, %fixslow1824 ]
  %t8619 = call i64 @rt_record_set(i64 %t8610, i64 24, i64 %t8618)
  %t8620 = and i64 %self, -8
  %t8621 = inttoptr i64 %t8620 to ptr
  %t8622 = getelementptr i64, ptr %t8621, i64 3
  %t8623 = load i64, ptr %t8622
  %t8624 = call i64 @rt_substring(i64 %t8623, i64 %t8606, i64 %a0)
  ret i64 %t8624
else1822:
  %t8625 = or i64 %a0, 8
  %t8626 = and i64 %t8625, 7
  %t8627 = icmp eq i64 %t8626, 0
  br i1 %t8627, label %fixfast1826, label %fixslow1827
fixfast1826:
  %t8628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8629 = extractvalue {i64, i1} %t8628, 0
  %t8630 = extractvalue {i64, i1} %t8628, 1
  br i1 %t8630, label %fixslow1827, label %fixmerge1828
fixslow1827:
  %t8631 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1828
fixmerge1828:
  %t8632 = phi i64 [ %t8629, %fixfast1826 ], [ %t8631, %fixslow1827 ]
  %t8633 = musttail call fastcc i64 @"scheme.base:code_1413"(i64 %self, i64 1, i64 %t8632, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8633
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8634 = icmp sge i64 %argc, 0
  br i1 %t8634, label %argok1830, label %arityerr1829
arityerr1829:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1830:
  %t8635 = call ptr @rt_alloc_words(i64 8)
  %t8636 = getelementptr i64, ptr %t8635, i64 0
  store i64 %a0, ptr %t8636
  %t8637 = getelementptr i64, ptr %t8635, i64 1
  store i64 %a1, ptr %t8637
  %t8638 = getelementptr i64, ptr %t8635, i64 2
  store i64 %a2, ptr %t8638
  %t8639 = getelementptr i64, ptr %t8635, i64 3
  store i64 %a3, ptr %t8639
  %t8640 = getelementptr i64, ptr %t8635, i64 4
  store i64 %a4, ptr %t8640
  %t8641 = getelementptr i64, ptr %t8635, i64 5
  store i64 %a5, ptr %t8641
  %t8642 = getelementptr i64, ptr %t8635, i64 6
  store i64 %a6, ptr %t8642
  %t8643 = getelementptr i64, ptr %t8635, i64 7
  store i64 %a7, ptr %t8643
  %t8644 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8635, ptr %overflow)
  %t8645 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8646 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8646)
  %t8647 = and i64 %t8646, -8
  %t8648 = inttoptr i64 %t8647 to ptr
  %t8649 = load i64, ptr %t8648
  %t8650 = inttoptr i64 %t8649 to ptr
  %t8651 = call fastcc i64%t8650(i64 %t8646, i64 2, i64 %t8644, i64 %t8645, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8652 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8652)
  %t8653 = and i64 %t8652, -8
  %t8654 = inttoptr i64 %t8653 to ptr
  %t8655 = load i64, ptr %t8654
  %t8656 = inttoptr i64 %t8655 to ptr
  %t8657 = call fastcc i64%t8656(i64 %t8652, i64 1, i64 %t8651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8658 = icmp ne i64 %t8657, 1
  br i1 %t8658, label %then1831, label %else1832
then1831:
  %t8659 = call i64 @rt_eof_object()
  ret i64 %t8659
else1832:
  %t8660 = load i64, ptr @"emit.internal:%port-buf"
  %t8661 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8660, i64 1, i64 %t8651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8662 = call i64 @rt_string_length(i64 %t8661)
  %t8663 = call ptr @rt_alloc_words(i64 5)
  %t8664 = ptrtoint ptr %t8663 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1413" to i64), ptr %t8663
  %t8665 = or i64 %t8664, 4
  %t8666 = getelementptr i64, ptr %t8663, i64 1
  store i64 %t8662, ptr %t8666
  %t8667 = getelementptr i64, ptr %t8663, i64 2
  store i64 %t8651, ptr %t8667
  %t8668 = getelementptr i64, ptr %t8663, i64 3
  store i64 %t8661, ptr %t8668
  %t8669 = getelementptr i64, ptr %t8663, i64 4
  store i64 %t8665, ptr %t8669
  %t8670 = call i64 @rt_record_ref(i64 %t8651, i64 24)
  %t8671 = musttail call fastcc i64 @"scheme.base:code_1413"(i64 %t8665, i64 1, i64 %t8670, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8671
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8672 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8673 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8673)
  %t8674 = and i64 %t8673, -8
  %t8675 = inttoptr i64 %t8674 to ptr
  %t8676 = load i64, ptr %t8675
  %t8677 = inttoptr i64 %t8676 to ptr
  %t8678 = call fastcc i64%t8677(i64 %t8673, i64 2, i64 2, i64 %t8672, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8679 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8679)
  %t8680 = and i64 %t8679, -8
  %t8681 = inttoptr i64 %t8680 to ptr
  %t8682 = load i64, ptr %t8681
  %t8683 = inttoptr i64 %t8682 to ptr
  %t8684 = call fastcc i64%t8683(i64 %t8679, i64 1, i64 %t8678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8685 = icmp ne i64 %t8684, 1
  br i1 %t8685, label %then1833, label %else1834
then1833:
  %t8686 = call i64 @rt_eof_object()
  ret i64 %t8686
else1834:
  %t8687 = load i64, ptr @"emit.internal:%port-buf"
  %t8688 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8687, i64 1, i64 %t8678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8689 = call i64 @rt_string_length(i64 %t8688)
  %t8690 = call ptr @rt_alloc_words(i64 5)
  %t8691 = ptrtoint ptr %t8690 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1413" to i64), ptr %t8690
  %t8692 = or i64 %t8691, 4
  %t8693 = getelementptr i64, ptr %t8690, i64 1
  store i64 %t8689, ptr %t8693
  %t8694 = getelementptr i64, ptr %t8690, i64 2
  store i64 %t8678, ptr %t8694
  %t8695 = getelementptr i64, ptr %t8690, i64 3
  store i64 %t8688, ptr %t8695
  %t8696 = getelementptr i64, ptr %t8690, i64 4
  store i64 %t8692, ptr %t8696
  %t8697 = call i64 @rt_record_ref(i64 %t8678, i64 24)
  %t8698 = musttail call fastcc i64 @"scheme.base:code_1413"(i64 %t8692, i64 1, i64 %t8697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8698
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8703 = icmp sge i64 %argc, 1
  br i1 %t8703, label %argok1836, label %arityerr1835
arityerr1835:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1836:
  %t8704 = call ptr @rt_alloc_words(i64 8)
  %t8705 = getelementptr i64, ptr %t8704, i64 0
  store i64 %a0, ptr %t8705
  %t8706 = getelementptr i64, ptr %t8704, i64 1
  store i64 %a1, ptr %t8706
  %t8707 = getelementptr i64, ptr %t8704, i64 2
  store i64 %a2, ptr %t8707
  %t8708 = getelementptr i64, ptr %t8704, i64 3
  store i64 %a3, ptr %t8708
  %t8709 = getelementptr i64, ptr %t8704, i64 4
  store i64 %a4, ptr %t8709
  %t8710 = getelementptr i64, ptr %t8704, i64 5
  store i64 %a5, ptr %t8710
  %t8711 = getelementptr i64, ptr %t8704, i64 6
  store i64 %a6, ptr %t8711
  %t8712 = getelementptr i64, ptr %t8704, i64 7
  store i64 %a7, ptr %t8712
  %t8713 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8704, ptr %overflow)
  %t8714 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8715 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8715)
  %t8716 = and i64 %t8715, -8
  %t8717 = inttoptr i64 %t8716 to ptr
  %t8718 = load i64, ptr %t8717
  %t8719 = inttoptr i64 %t8718 to ptr
  %t8720 = call fastcc i64%t8719(i64 %t8715, i64 2, i64 %t8713, i64 %t8714, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8721 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8721)
  %t8722 = and i64 %t8721, -8
  %t8723 = inttoptr i64 %t8722 to ptr
  %t8724 = load i64, ptr %t8723
  %t8725 = inttoptr i64 %t8724 to ptr
  %t8726 = call fastcc i64%t8725(i64 %t8721, i64 1, i64 %t8720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8727 = icmp ne i64 %t8726, 1
  br i1 %t8727, label %then1837, label %else1838
then1837:
  %t8728 = call i64 @rt_eof_object()
  ret i64 %t8728
else1838:
  %t8729 = load i64, ptr @"emit.internal:%port-buf"
  %t8730 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8729, i64 1, i64 %t8720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8731 = call i64 @rt_string_length(i64 %t8730)
  %t8732 = call i64 @rt_record_ref(i64 %t8720, i64 24)
  %t8733 = or i64 %t8732, %a0
  %t8734 = and i64 %t8733, 7
  %t8735 = icmp eq i64 %t8734, 0
  br i1 %t8735, label %fixfast1839, label %fixslow1840
fixfast1839:
  %t8736 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8732, i64 %a0)
  %t8737 = extractvalue {i64, i1} %t8736, 0
  %t8738 = extractvalue {i64, i1} %t8736, 1
  br i1 %t8738, label %fixslow1840, label %fixmerge1841
fixslow1840:
  %t8739 = call i64 @rt_add(i64 %t8732, i64 %a0)
  br label %fixmerge1841
fixmerge1841:
  %t8740 = phi i64 [ %t8737, %fixfast1839 ], [ %t8739, %fixslow1840 ]
  %t8741 = or i64 %t8731, %t8740
  %t8742 = and i64 %t8741, 7
  %t8743 = icmp eq i64 %t8742, 0
  br i1 %t8743, label %fixfast1842, label %fixslow1843
fixfast1842:
  %t8744 = icmp slt i64 %t8731, %t8740
  %t8745 = select i1 %t8744, i64 257, i64 1
  br label %fixmerge1844
fixslow1843:
  %t8746 = call i64 @rt_lt(i64 %t8731, i64 %t8740)
  br label %fixmerge1844
fixmerge1844:
  %t8747 = phi i64 [ %t8745, %fixfast1842 ], [ %t8746, %fixslow1843 ]
  %t8748 = icmp ne i64 %t8747, 1
  br i1 %t8748, label %then1845, label %else1846
then1845:
  br label %merge1847
else1846:
  %t8749 = or i64 %t8732, %a0
  %t8750 = and i64 %t8749, 7
  %t8751 = icmp eq i64 %t8750, 0
  br i1 %t8751, label %fixfast1848, label %fixslow1849
fixfast1848:
  %t8752 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8732, i64 %a0)
  %t8753 = extractvalue {i64, i1} %t8752, 0
  %t8754 = extractvalue {i64, i1} %t8752, 1
  br i1 %t8754, label %fixslow1849, label %fixmerge1850
fixslow1849:
  %t8755 = call i64 @rt_add(i64 %t8732, i64 %a0)
  br label %fixmerge1850
fixmerge1850:
  %t8756 = phi i64 [ %t8753, %fixfast1848 ], [ %t8755, %fixslow1849 ]
  br label %merge1847
merge1847:
  %t8757 = phi i64 [ %t8731, %then1845 ], [ %t8756, %fixmerge1850 ]
  %t8758 = call i64 @rt_record_set(i64 %t8720, i64 24, i64 %t8757)
  %t8759 = call i64 @rt_substring(i64 %t8730, i64 %t8732, i64 %t8757)
  ret i64 %t8759
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8760 = call i64 @rt_intern(ptr @.str.sym.92)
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
  br i1 %t8773, label %then1851, label %else1852
then1851:
  %t8774 = call i64 @rt_eof_object()
  ret i64 %t8774
else1852:
  %t8775 = load i64, ptr @"emit.internal:%port-buf"
  %t8776 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8775, i64 1, i64 %t8766, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8777 = call i64 @rt_string_length(i64 %t8776)
  %t8778 = call i64 @rt_record_ref(i64 %t8766, i64 24)
  %t8779 = or i64 %t8778, %a0
  %t8780 = and i64 %t8779, 7
  %t8781 = icmp eq i64 %t8780, 0
  br i1 %t8781, label %fixfast1853, label %fixslow1854
fixfast1853:
  %t8782 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8778, i64 %a0)
  %t8783 = extractvalue {i64, i1} %t8782, 0
  %t8784 = extractvalue {i64, i1} %t8782, 1
  br i1 %t8784, label %fixslow1854, label %fixmerge1855
fixslow1854:
  %t8785 = call i64 @rt_add(i64 %t8778, i64 %a0)
  br label %fixmerge1855
fixmerge1855:
  %t8786 = phi i64 [ %t8783, %fixfast1853 ], [ %t8785, %fixslow1854 ]
  %t8787 = or i64 %t8777, %t8786
  %t8788 = and i64 %t8787, 7
  %t8789 = icmp eq i64 %t8788, 0
  br i1 %t8789, label %fixfast1856, label %fixslow1857
fixfast1856:
  %t8790 = icmp slt i64 %t8777, %t8786
  %t8791 = select i1 %t8790, i64 257, i64 1
  br label %fixmerge1858
fixslow1857:
  %t8792 = call i64 @rt_lt(i64 %t8777, i64 %t8786)
  br label %fixmerge1858
fixmerge1858:
  %t8793 = phi i64 [ %t8791, %fixfast1856 ], [ %t8792, %fixslow1857 ]
  %t8794 = icmp ne i64 %t8793, 1
  br i1 %t8794, label %then1859, label %else1860
then1859:
  br label %merge1861
else1860:
  %t8795 = or i64 %t8778, %a0
  %t8796 = and i64 %t8795, 7
  %t8797 = icmp eq i64 %t8796, 0
  br i1 %t8797, label %fixfast1862, label %fixslow1863
fixfast1862:
  %t8798 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8778, i64 %a0)
  %t8799 = extractvalue {i64, i1} %t8798, 0
  %t8800 = extractvalue {i64, i1} %t8798, 1
  br i1 %t8800, label %fixslow1863, label %fixmerge1864
fixslow1863:
  %t8801 = call i64 @rt_add(i64 %t8778, i64 %a0)
  br label %fixmerge1864
fixmerge1864:
  %t8802 = phi i64 [ %t8799, %fixfast1862 ], [ %t8801, %fixslow1863 ]
  br label %merge1861
merge1861:
  %t8803 = phi i64 [ %t8777, %then1859 ], [ %t8802, %fixmerge1864 ]
  %t8804 = call i64 @rt_record_set(i64 %t8766, i64 24, i64 %t8803)
  %t8805 = call i64 @rt_substring(i64 %t8776, i64 %t8778, i64 %t8803)
  ret i64 %t8805
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8810 = icmp eq i64 %argc, 0
  br i1 %t8810, label %argok1866, label %arityerr1865
arityerr1865:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1866:
  %t8811 = call i64 @rt_port_open_output_string()
  %t8812 = icmp ne i64 %t8811, 1
  br i1 %t8812, label %then1867, label %else1868
then1867:
  %t8813 = load i64, ptr @"emit.internal:%make-port"
  %t8814 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8813, i64 6, i64 %t8811, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8814
else1868:
  %t8815 = call i64 @rt_intern(ptr @.str.sym.93)
  %t8816 = call i64 @rt_make_string(ptr @.str.lit.94, i64 33)
  %t8817 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8817)
  %t8818 = and i64 %t8817, -8
  %t8819 = inttoptr i64 %t8818 to ptr
  %t8820 = load i64, ptr %t8819
  %t8821 = inttoptr i64 %t8820 to ptr
  %t8822 = musttail call fastcc i64 %t8821(i64 %t8817, i64 2, i64 %t8815, i64 %t8816, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8822
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8827 = icmp eq i64 %argc, 1
  br i1 %t8827, label %argok1870, label %arityerr1869
arityerr1869:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1870:
  %t8828 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8828)
  %t8829 = and i64 %t8828, -8
  %t8830 = inttoptr i64 %t8829 to ptr
  %t8831 = load i64, ptr %t8830
  %t8832 = inttoptr i64 %t8831 to ptr
  %t8833 = call fastcc i64%t8832(i64 %t8828, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8834 = call i64 @rt_not(i64 %t8833)
  %t8835 = icmp ne i64 %t8834, 1
  br i1 %t8835, label %then1871, label %else1872
then1871:
  %t8836 = call i64 @rt_intern(ptr @.str.sym.95)
  %t8837 = call i64 @rt_make_string(ptr @.str.lit.96, i64 18)
  %t8838 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8838)
  %t8839 = and i64 %t8838, -8
  %t8840 = inttoptr i64 %t8839 to ptr
  %t8841 = load i64, ptr %t8840
  %t8842 = inttoptr i64 %t8841 to ptr
  %t8843 = musttail call fastcc i64 %t8842(i64 %t8838, i64 3, i64 %t8836, i64 %t8837, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8843
else1872:
  %t8844 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8845 = call i64 @rt_not(i64 %t8844)
  %t8846 = icmp ne i64 %t8845, 1
  br i1 %t8846, label %then1873, label %else1874
then1873:
  %t8847 = call i64 @rt_intern(ptr @.str.sym.95)
  %t8848 = call i64 @rt_make_string(ptr @.str.lit.97, i64 17)
  %t8849 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8849)
  %t8850 = and i64 %t8849, -8
  %t8851 = inttoptr i64 %t8850 to ptr
  %t8852 = load i64, ptr %t8851
  %t8853 = inttoptr i64 %t8852 to ptr
  %t8854 = musttail call fastcc i64 %t8853(i64 %t8849, i64 3, i64 %t8847, i64 %t8848, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8854
else1874:
  %t8855 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8856 = call i64 @rt_port_get_output_string(i64 %t8855)
  ret i64 %t8856
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8861 = icmp eq i64 %argc, 1
  br i1 %t8861, label %argok1876, label %arityerr1875
arityerr1875:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1876:
  %t8862 = call i64 @rt_intern(ptr @.str.sym.98)
  %t8863 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8863)
  %t8864 = and i64 %t8863, -8
  %t8865 = inttoptr i64 %t8864 to ptr
  %t8866 = load i64, ptr %t8865
  %t8867 = inttoptr i64 %t8866 to ptr
  %t8868 = call fastcc i64%t8867(i64 %t8863, i64 2, i64 %a0, i64 %t8862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8869 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8870 = call i64 @rt_port_flush(i64 %t8869)
  ret i64 %t8870
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8875 = icmp eq i64 %argc, 1
  br i1 %t8875, label %argok1878, label %arityerr1877
arityerr1877:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1878:
  %t8876 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8876)
  %t8877 = and i64 %t8876, -8
  %t8878 = inttoptr i64 %t8877 to ptr
  %t8879 = load i64, ptr %t8878
  %t8880 = inttoptr i64 %t8879 to ptr
  %t8881 = call fastcc i64%t8880(i64 %t8876, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8882 = call i64 @rt_not(i64 %t8881)
  %t8883 = icmp ne i64 %t8882, 1
  br i1 %t8883, label %then1879, label %else1880
then1879:
  %t8884 = call i64 @rt_intern(ptr @.str.sym.99)
  %t8885 = call i64 @rt_make_string(ptr @.str.lit.100, i64 10)
  %t8886 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8886)
  %t8887 = and i64 %t8886, -8
  %t8888 = inttoptr i64 %t8887 to ptr
  %t8889 = load i64, ptr %t8888
  %t8890 = inttoptr i64 %t8889 to ptr
  %t8891 = musttail call fastcc i64 %t8890(i64 %t8886, i64 3, i64 %t8884, i64 %t8885, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8891
else1880:
  %t8892 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8893 = icmp ne i64 %t8892, 1
  br i1 %t8893, label %then1881, label %else1882
then1881:
  %t8894 = icmp ne i64 1, 1
  br i1 %t8894, label %then1883, label %else1884
then1883:
  ret i64 1
else1884:
  ret i64 17
else1882:
  %t8895 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8896 = call i64 @rt_not(i64 %t8895)
  %t8897 = icmp ne i64 %t8896, 1
  br i1 %t8897, label %then1885, label %else1886
then1885:
  %t8898 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8899 = call i64 @rt_port_close(i64 %t8898)
  br label %merge1887
else1886:
  br label %merge1887
merge1887:
  %t8900 = phi i64 [ %t8899, %then1885 ], [ 17, %else1886 ]
  %t8901 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8902 = icmp ne i64 1, 1
  br i1 %t8902, label %then1888, label %else1889
then1888:
  ret i64 1
else1889:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8907 = icmp eq i64 %argc, 1
  br i1 %t8907, label %argok1891, label %arityerr1890
arityerr1890:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1891:
  %t8908 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8908)
  %t8909 = and i64 %t8908, -8
  %t8910 = inttoptr i64 %t8909 to ptr
  %t8911 = load i64, ptr %t8910
  %t8912 = inttoptr i64 %t8911 to ptr
  %t8913 = call fastcc i64%t8912(i64 %t8908, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8914 = icmp ne i64 %t8913, 1
  br i1 %t8914, label %then1892, label %else1893
then1892:
  %t8915 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8915)
  %t8916 = and i64 %t8915, -8
  %t8917 = inttoptr i64 %t8916 to ptr
  %t8918 = load i64, ptr %t8917
  %t8919 = inttoptr i64 %t8918 to ptr
  %t8920 = musttail call fastcc i64 %t8919(i64 %t8915, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8920
else1893:
  %t8921 = call i64 @rt_intern(ptr @.str.sym.101)
  %t8922 = call i64 @rt_make_string(ptr @.str.lit.102, i64 17)
  %t8923 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8923)
  %t8924 = and i64 %t8923, -8
  %t8925 = inttoptr i64 %t8924 to ptr
  %t8926 = load i64, ptr %t8925
  %t8927 = inttoptr i64 %t8926 to ptr
  %t8928 = musttail call fastcc i64 %t8927(i64 %t8923, i64 3, i64 %t8921, i64 %t8922, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8928
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8933 = icmp eq i64 %argc, 1
  br i1 %t8933, label %argok1895, label %arityerr1894
arityerr1894:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1895:
  %t8934 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8934)
  %t8935 = and i64 %t8934, -8
  %t8936 = inttoptr i64 %t8935 to ptr
  %t8937 = load i64, ptr %t8936
  %t8938 = inttoptr i64 %t8937 to ptr
  %t8939 = call fastcc i64%t8938(i64 %t8934, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8940 = icmp ne i64 %t8939, 1
  br i1 %t8940, label %then1896, label %else1897
then1896:
  %t8941 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8941)
  %t8942 = and i64 %t8941, -8
  %t8943 = inttoptr i64 %t8942 to ptr
  %t8944 = load i64, ptr %t8943
  %t8945 = inttoptr i64 %t8944 to ptr
  %t8946 = musttail call fastcc i64 %t8945(i64 %t8941, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8946
else1897:
  %t8947 = call i64 @rt_intern(ptr @.str.sym.103)
  %t8948 = call i64 @rt_make_string(ptr @.str.lit.104, i64 18)
  %t8949 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8949)
  %t8950 = and i64 %t8949, -8
  %t8951 = inttoptr i64 %t8950 to ptr
  %t8952 = load i64, ptr %t8951
  %t8953 = inttoptr i64 %t8952 to ptr
  %t8954 = musttail call fastcc i64 %t8953(i64 %t8949, i64 3, i64 %t8947, i64 %t8948, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8954
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8962 = icmp sge i64 %argc, 0
  br i1 %t8962, label %argok1899, label %arityerr1898
arityerr1898:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1899:
  %t8963 = call ptr @rt_alloc_words(i64 8)
  %t8964 = getelementptr i64, ptr %t8963, i64 0
  store i64 %a0, ptr %t8964
  %t8965 = getelementptr i64, ptr %t8963, i64 1
  store i64 %a1, ptr %t8965
  %t8966 = getelementptr i64, ptr %t8963, i64 2
  store i64 %a2, ptr %t8966
  %t8967 = getelementptr i64, ptr %t8963, i64 3
  store i64 %a3, ptr %t8967
  %t8968 = getelementptr i64, ptr %t8963, i64 4
  store i64 %a4, ptr %t8968
  %t8969 = getelementptr i64, ptr %t8963, i64 5
  store i64 %a5, ptr %t8969
  %t8970 = getelementptr i64, ptr %t8963, i64 6
  store i64 %a6, ptr %t8970
  %t8971 = getelementptr i64, ptr %t8963, i64 7
  store i64 %a7, ptr %t8971
  %t8972 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8963, ptr %overflow)
  %t8973 = call i64 @rt_null_p(i64 %t8972)
  %t8974 = icmp ne i64 %t8973, 1
  br i1 %t8974, label %then1900, label %else1901
then1900:
  %t8975 = load i64, ptr @"scheme.base:%stdout-port"
  %t8976 = call i64 @rt_not(i64 %t8975)
  %t8977 = icmp ne i64 %t8976, 1
  br i1 %t8977, label %then1902, label %else1903
then1902:
  %t8978 = load i64, ptr @"emit.internal:%make-port"
  %t8979 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8978, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t8980 = call i64 @rt_root(i64 %t8979)
  store i64 %t8980, ptr @"scheme.base:%stdout-port"
  %t8981 = call i64 @rt_set_current_output(i64 0)
  br label %merge1904
else1903:
  br label %merge1904
merge1904:
  %t8982 = phi i64 [ %t8981, %then1902 ], [ 17, %else1903 ]
  %t8983 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t8983
else1901:
  %t8984 = call i64 @rt_car(i64 %t8972)
  %t8985 = call i64 @rt_root(i64 %t8984)
  store i64 %t8985, ptr @"scheme.base:%stdout-port"
  %t8986 = call i64 @rt_record_ref(i64 %t8984, i64 0)
  %t8987 = call i64 @rt_set_current_output(i64 %t8986)
  %t8988 = icmp ne i64 1, 1
  br i1 %t8988, label %then1905, label %else1906
then1905:
  ret i64 1
else1906:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8989 = call i64 @rt_null_p(i64 2)
  %t8990 = icmp ne i64 %t8989, 1
  br i1 %t8990, label %then1907, label %else1908
then1907:
  %t8991 = load i64, ptr @"scheme.base:%stdout-port"
  %t8992 = call i64 @rt_not(i64 %t8991)
  %t8993 = icmp ne i64 %t8992, 1
  br i1 %t8993, label %then1909, label %else1910
then1909:
  %t8994 = load i64, ptr @"emit.internal:%make-port"
  %t8995 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8994, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t8996 = call i64 @rt_root(i64 %t8995)
  store i64 %t8996, ptr @"scheme.base:%stdout-port"
  %t8997 = call i64 @rt_set_current_output(i64 0)
  br label %merge1911
else1910:
  br label %merge1911
merge1911:
  %t8998 = phi i64 [ %t8997, %then1909 ], [ 17, %else1910 ]
  %t8999 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t8999
else1908:
  %t9000 = call i64 @rt_car(i64 2)
  %t9001 = call i64 @rt_root(i64 %t9000)
  store i64 %t9001, ptr @"scheme.base:%stdout-port"
  %t9002 = call i64 @rt_record_ref(i64 %t9000, i64 0)
  %t9003 = call i64 @rt_set_current_output(i64 %t9002)
  %t9004 = icmp ne i64 1, 1
  br i1 %t9004, label %then1912, label %else1913
then1912:
  ret i64 1
else1913:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9009 = icmp sge i64 %argc, 0
  br i1 %t9009, label %argok1915, label %arityerr1914
arityerr1914:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1915:
  %t9010 = call ptr @rt_alloc_words(i64 8)
  %t9011 = getelementptr i64, ptr %t9010, i64 0
  store i64 %a0, ptr %t9011
  %t9012 = getelementptr i64, ptr %t9010, i64 1
  store i64 %a1, ptr %t9012
  %t9013 = getelementptr i64, ptr %t9010, i64 2
  store i64 %a2, ptr %t9013
  %t9014 = getelementptr i64, ptr %t9010, i64 3
  store i64 %a3, ptr %t9014
  %t9015 = getelementptr i64, ptr %t9010, i64 4
  store i64 %a4, ptr %t9015
  %t9016 = getelementptr i64, ptr %t9010, i64 5
  store i64 %a5, ptr %t9016
  %t9017 = getelementptr i64, ptr %t9010, i64 6
  store i64 %a6, ptr %t9017
  %t9018 = getelementptr i64, ptr %t9010, i64 7
  store i64 %a7, ptr %t9018
  %t9019 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9010, ptr %overflow)
  %t9020 = call i64 @rt_null_p(i64 %t9019)
  %t9021 = icmp ne i64 %t9020, 1
  br i1 %t9021, label %then1916, label %else1917
then1916:
  %t9022 = load i64, ptr @"scheme.base:%stderr-port"
  %t9023 = call i64 @rt_not(i64 %t9022)
  %t9024 = icmp ne i64 %t9023, 1
  br i1 %t9024, label %then1918, label %else1919
then1918:
  %t9025 = load i64, ptr @"emit.internal:%make-port"
  %t9026 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9025, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9027 = call i64 @rt_root(i64 %t9026)
  store i64 %t9027, ptr @"scheme.base:%stderr-port"
  br label %merge1920
else1919:
  br label %merge1920
merge1920:
  %t9028 = phi i64 [ 17, %then1918 ], [ 17, %else1919 ]
  %t9029 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9029
else1917:
  %t9030 = call i64 @rt_car(i64 %t9019)
  %t9031 = call i64 @rt_root(i64 %t9030)
  store i64 %t9031, ptr @"scheme.base:%stderr-port"
  %t9032 = icmp ne i64 1, 1
  br i1 %t9032, label %then1921, label %else1922
then1921:
  ret i64 1
else1922:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9033 = call i64 @rt_null_p(i64 2)
  %t9034 = icmp ne i64 %t9033, 1
  br i1 %t9034, label %then1923, label %else1924
then1923:
  %t9035 = load i64, ptr @"scheme.base:%stderr-port"
  %t9036 = call i64 @rt_not(i64 %t9035)
  %t9037 = icmp ne i64 %t9036, 1
  br i1 %t9037, label %then1925, label %else1926
then1925:
  %t9038 = load i64, ptr @"emit.internal:%make-port"
  %t9039 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9038, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9040 = call i64 @rt_root(i64 %t9039)
  store i64 %t9040, ptr @"scheme.base:%stderr-port"
  br label %merge1927
else1926:
  br label %merge1927
merge1927:
  %t9041 = phi i64 [ 17, %then1925 ], [ 17, %else1926 ]
  %t9042 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9042
else1924:
  %t9043 = call i64 @rt_car(i64 2)
  %t9044 = call i64 @rt_root(i64 %t9043)
  store i64 %t9044, ptr @"scheme.base:%stderr-port"
  %t9045 = icmp ne i64 1, 1
  br i1 %t9045, label %then1928, label %else1929
then1928:
  ret i64 1
else1929:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9050 = icmp sge i64 %argc, 0
  br i1 %t9050, label %argok1931, label %arityerr1930
arityerr1930:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1931:
  %t9051 = call ptr @rt_alloc_words(i64 8)
  %t9052 = getelementptr i64, ptr %t9051, i64 0
  store i64 %a0, ptr %t9052
  %t9053 = getelementptr i64, ptr %t9051, i64 1
  store i64 %a1, ptr %t9053
  %t9054 = getelementptr i64, ptr %t9051, i64 2
  store i64 %a2, ptr %t9054
  %t9055 = getelementptr i64, ptr %t9051, i64 3
  store i64 %a3, ptr %t9055
  %t9056 = getelementptr i64, ptr %t9051, i64 4
  store i64 %a4, ptr %t9056
  %t9057 = getelementptr i64, ptr %t9051, i64 5
  store i64 %a5, ptr %t9057
  %t9058 = getelementptr i64, ptr %t9051, i64 6
  store i64 %a6, ptr %t9058
  %t9059 = getelementptr i64, ptr %t9051, i64 7
  store i64 %a7, ptr %t9059
  %t9060 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9051, ptr %overflow)
  %t9061 = call i64 @rt_null_p(i64 %t9060)
  %t9062 = icmp ne i64 %t9061, 1
  br i1 %t9062, label %then1932, label %else1933
then1932:
  %t9063 = load i64, ptr @"scheme.base:%stdin-port"
  %t9064 = call i64 @rt_not(i64 %t9063)
  %t9065 = icmp ne i64 %t9064, 1
  br i1 %t9065, label %then1934, label %else1935
then1934:
  %t9066 = load i64, ptr @"emit.internal:%make-port"
  %t9067 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9066, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9068 = call i64 @rt_root(i64 %t9067)
  store i64 %t9068, ptr @"scheme.base:%stdin-port"
  br label %merge1936
else1935:
  br label %merge1936
merge1936:
  %t9069 = phi i64 [ 17, %then1934 ], [ 17, %else1935 ]
  %t9070 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9070
else1933:
  %t9071 = call i64 @rt_car(i64 %t9060)
  %t9072 = call i64 @rt_root(i64 %t9071)
  store i64 %t9072, ptr @"scheme.base:%stdin-port"
  %t9073 = icmp ne i64 1, 1
  br i1 %t9073, label %then1937, label %else1938
then1937:
  ret i64 1
else1938:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9074 = call i64 @rt_null_p(i64 2)
  %t9075 = icmp ne i64 %t9074, 1
  br i1 %t9075, label %then1939, label %else1940
then1939:
  %t9076 = load i64, ptr @"scheme.base:%stdin-port"
  %t9077 = call i64 @rt_not(i64 %t9076)
  %t9078 = icmp ne i64 %t9077, 1
  br i1 %t9078, label %then1941, label %else1942
then1941:
  %t9079 = load i64, ptr @"emit.internal:%make-port"
  %t9080 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9079, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9081 = call i64 @rt_root(i64 %t9080)
  store i64 %t9081, ptr @"scheme.base:%stdin-port"
  br label %merge1943
else1942:
  br label %merge1943
merge1943:
  %t9082 = phi i64 [ 17, %then1941 ], [ 17, %else1942 ]
  %t9083 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9083
else1940:
  %t9084 = call i64 @rt_car(i64 2)
  %t9085 = call i64 @rt_root(i64 %t9084)
  store i64 %t9085, ptr @"scheme.base:%stdin-port"
  %t9086 = icmp ne i64 1, 1
  br i1 %t9086, label %then1944, label %else1945
then1944:
  ret i64 1
else1945:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1447"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9091 = icmp eq i64 %argc, 0
  br i1 %t9091, label %argok1947, label %arityerr1946
arityerr1946:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1947:
  %t9092 = icmp ne i64 1, 1
  br i1 %t9092, label %then1948, label %else1949
then1948:
  ret i64 1
else1949:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1449"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9093 = icmp eq i64 %argc, 0
  br i1 %t9093, label %argok1951, label %arityerr1950
arityerr1950:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1951:
  %t9094 = and i64 %self, -8
  %t9095 = inttoptr i64 %t9094 to ptr
  %t9096 = getelementptr i64, ptr %t9095, i64 2
  %t9097 = load i64, ptr %t9096
  %t9098 = and i64 %self, -8
  %t9099 = inttoptr i64 %t9098 to ptr
  %t9100 = getelementptr i64, ptr %t9099, i64 1
  %t9101 = load i64, ptr %t9100
  call void @rt_check_callable(i64 %t9101)
  %t9102 = and i64 %t9101, -8
  %t9103 = inttoptr i64 %t9102 to ptr
  %t9104 = load i64, ptr %t9103
  %t9105 = inttoptr i64 %t9104 to ptr
  %t9106 = musttail call fastcc i64 %t9105(i64 %t9101, i64 1, i64 %t9097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9106
}

define fastcc i64 @"scheme.base:code_1451"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9107 = icmp eq i64 %argc, 0
  br i1 %t9107, label %argok1953, label %arityerr1952
arityerr1952:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1953:
  %t9108 = and i64 %self, -8
  %t9109 = inttoptr i64 %t9108 to ptr
  %t9110 = getelementptr i64, ptr %t9109, i64 1
  %t9111 = load i64, ptr %t9110
  %t9112 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9112)
  %t9113 = and i64 %t9112, -8
  %t9114 = inttoptr i64 %t9113 to ptr
  %t9115 = load i64, ptr %t9114
  %t9116 = inttoptr i64 %t9115 to ptr
  %t9117 = musttail call fastcc i64 %t9116(i64 %t9112, i64 1, i64 %t9111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9117
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9118 = icmp eq i64 %argc, 2
  br i1 %t9118, label %argok1955, label %arityerr1954
arityerr1954:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1955:
  %t9119 = call ptr @rt_alloc_words(i64 1)
  %t9120 = ptrtoint ptr %t9119 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1447" to i64), ptr %t9119
  %t9121 = or i64 %t9120, 4
  %t9122 = call ptr @rt_alloc_words(i64 3)
  %t9123 = ptrtoint ptr %t9122 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1449" to i64), ptr %t9122
  %t9124 = getelementptr i64, ptr %t9122, i64 1
  store i64 %a1, ptr %t9124
  %t9125 = getelementptr i64, ptr %t9122, i64 2
  store i64 %a0, ptr %t9125
  %t9126 = or i64 %t9123, 4
  %t9127 = call ptr @rt_alloc_words(i64 2)
  %t9128 = ptrtoint ptr %t9127 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1451" to i64), ptr %t9127
  %t9129 = getelementptr i64, ptr %t9127, i64 1
  store i64 %a0, ptr %t9129
  %t9130 = or i64 %t9128, 4
  %t9131 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t9131)
  %t9132 = and i64 %t9131, -8
  %t9133 = inttoptr i64 %t9132 to ptr
  %t9134 = load i64, ptr %t9133
  %t9135 = inttoptr i64 %t9134 to ptr
  %t9136 = musttail call fastcc i64 %t9135(i64 %t9131, i64 3, i64 %t9121, i64 %t9126, i64 %t9130, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9136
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
  %t1306 = call ptr @rt_alloc_words(i64 1)
  %t1307 = ptrtoint ptr %t1306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%expt-exact" to i64), ptr %t1306
  %t1308 = or i64 %t1307, 4
  %t1309 = call i64 @rt_root(i64 %t1308)
  store i64 %t1309, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1338 = call ptr @rt_alloc_words(i64 1)
  %t1339 = ptrtoint ptr %t1338 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:expt" to i64), ptr %t1338
  %t1340 = or i64 %t1339, 4
  %t1341 = call i64 @rt_root(i64 %t1340)
  store i64 %t1341, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1367 = call ptr @rt_alloc_words(i64 1)
  %t1368 = ptrtoint ptr %t1367 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt-loop" to i64), ptr %t1367
  %t1369 = or i64 %t1368, 4
  %t1370 = call i64 @rt_root(i64 %t1369)
  store i64 %t1370, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1386 = call ptr @rt_alloc_words(i64 1)
  %t1387 = ptrtoint ptr %t1386 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt" to i64), ptr %t1386
  %t1388 = or i64 %t1387, 4
  %t1389 = call i64 @rt_root(i64 %t1388)
  store i64 %t1389, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1420 = call ptr @rt_alloc_words(i64 1)
  %t1421 = ptrtoint ptr %t1420 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64), ptr %t1420
  %t1422 = or i64 %t1421, 4
  %t1423 = call i64 @rt_root(i64 %t1422)
  store i64 %t1423, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1428 = call ptr @rt_alloc_words(i64 1)
  %t1429 = ptrtoint ptr %t1428 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor" to i64), ptr %t1428
  %t1430 = or i64 %t1429, 4
  %t1431 = call i64 @rt_root(i64 %t1430)
  store i64 %t1431, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1436 = call ptr @rt_alloc_words(i64 1)
  %t1437 = ptrtoint ptr %t1436 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64), ptr %t1436
  %t1438 = or i64 %t1437, 4
  %t1439 = call i64 @rt_root(i64 %t1438)
  store i64 %t1439, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1444 = call ptr @rt_alloc_words(i64 1)
  %t1445 = ptrtoint ptr %t1444 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64), ptr %t1444
  %t1446 = or i64 %t1445, 4
  %t1447 = call i64 @rt_root(i64 %t1446)
  store i64 %t1447, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1452 = call ptr @rt_alloc_words(i64 1)
  %t1453 = ptrtoint ptr %t1452 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:round" to i64), ptr %t1452
  %t1454 = or i64 %t1453, 4
  %t1455 = call i64 @rt_root(i64 %t1454)
  store i64 %t1455, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1458 = call ptr @rt_alloc_words(i64 1)
  %t1459 = ptrtoint ptr %t1458 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64), ptr %t1458
  %t1460 = or i64 %t1459, 4
  %t1461 = call i64 @rt_root(i64 %t1460)
  store i64 %t1461, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1464 = call ptr @rt_alloc_words(i64 1)
  %t1465 = ptrtoint ptr %t1464 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64), ptr %t1464
  %t1466 = or i64 %t1465, 4
  %t1467 = call i64 @rt_root(i64 %t1466)
  store i64 %t1467, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1470 = call ptr @rt_alloc_words(i64 1)
  %t1471 = ptrtoint ptr %t1470 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64), ptr %t1470
  %t1472 = or i64 %t1471, 4
  %t1473 = call i64 @rt_root(i64 %t1472)
  store i64 %t1473, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1485 = call ptr @rt_alloc_words(i64 1)
  %t1486 = ptrtoint ptr %t1485 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64), ptr %t1485
  %t1487 = or i64 %t1486, 4
  %t1488 = call i64 @rt_root(i64 %t1487)
  store i64 %t1488, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1498 = call ptr @rt_alloc_words(i64 1)
  %t1499 = ptrtoint ptr %t1498 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64), ptr %t1498
  %t1500 = or i64 %t1499, 4
  %t1501 = call i64 @rt_root(i64 %t1500)
  store i64 %t1501, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1516 = call ptr @rt_alloc_words(i64 1)
  %t1517 = ptrtoint ptr %t1516 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64), ptr %t1516
  %t1518 = or i64 %t1517, 4
  %t1519 = call i64 @rt_root(i64 %t1518)
  store i64 %t1519, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1530 = call ptr @rt_alloc_words(i64 1)
  %t1531 = ptrtoint ptr %t1530 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64), ptr %t1530
  %t1532 = or i64 %t1531, 4
  %t1533 = call i64 @rt_root(i64 %t1532)
  store i64 %t1533, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1547 = call ptr @rt_alloc_words(i64 1)
  %t1548 = ptrtoint ptr %t1547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64), ptr %t1547
  %t1549 = or i64 %t1548, 4
  %t1550 = call i64 @rt_root(i64 %t1549)
  store i64 %t1550, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1553 = call ptr @rt_alloc_words(i64 1)
  %t1554 = ptrtoint ptr %t1553 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64), ptr %t1553
  %t1555 = or i64 %t1554, 4
  %t1556 = call i64 @rt_root(i64 %t1555)
  store i64 %t1556, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1559 = call ptr @rt_alloc_words(i64 1)
  %t1560 = ptrtoint ptr %t1559 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact" to i64), ptr %t1559
  %t1561 = or i64 %t1560, 4
  %t1562 = call i64 @rt_root(i64 %t1561)
  store i64 %t1562, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1565 = call ptr @rt_alloc_words(i64 1)
  %t1566 = ptrtoint ptr %t1565 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:void" to i64), ptr %t1565
  %t1567 = or i64 %t1566, 4
  %t1568 = call i64 @rt_root(i64 %t1567)
  store i64 %t1568, ptr @"scheme.base:void"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1582 = call ptr @rt_alloc_words(i64 1)
  %t1583 = ptrtoint ptr %t1582 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string" to i64), ptr %t1582
  %t1584 = or i64 %t1583, 4
  %t1585 = call i64 @rt_root(i64 %t1584)
  store i64 %t1585, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1599 = call ptr @rt_alloc_words(i64 1)
  %t1600 = ptrtoint ptr %t1599 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64), ptr %t1599
  %t1601 = or i64 %t1600, 4
  %t1602 = call i64 @rt_root(i64 %t1601)
  store i64 %t1602, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1622 = call ptr @rt_alloc_words(i64 1)
  %t1623 = ptrtoint ptr %t1622 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64), ptr %t1622
  %t1624 = or i64 %t1623, 4
  %t1625 = call i64 @rt_root(i64 %t1624)
  store i64 %t1625, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1663 = call ptr @rt_alloc_words(i64 1)
  %t1664 = ptrtoint ptr %t1663 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64), ptr %t1663
  %t1665 = or i64 %t1664, 4
  %t1666 = call i64 @rt_root(i64 %t1665)
  store i64 %t1666, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1704 = call ptr @rt_alloc_words(i64 1)
  %t1705 = ptrtoint ptr %t1704 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64), ptr %t1704
  %t1706 = or i64 %t1705, 4
  %t1707 = call i64 @rt_root(i64 %t1706)
  store i64 %t1707, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1745 = call ptr @rt_alloc_words(i64 1)
  %t1746 = ptrtoint ptr %t1745 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64), ptr %t1745
  %t1747 = or i64 %t1746, 4
  %t1748 = call i64 @rt_root(i64 %t1747)
  store i64 %t1748, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1794 = call ptr @rt_alloc_words(i64 1)
  %t1795 = ptrtoint ptr %t1794 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64), ptr %t1794
  %t1796 = or i64 %t1795, 4
  %t1797 = call i64 @rt_root(i64 %t1796)
  store i64 %t1797, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1843 = call ptr @rt_alloc_words(i64 1)
  %t1844 = ptrtoint ptr %t1843 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64), ptr %t1843
  %t1845 = or i64 %t1844, 4
  %t1846 = call i64 @rt_root(i64 %t1845)
  store i64 %t1846, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t1956 = call ptr @rt_alloc_words(i64 1)
  %t1957 = ptrtoint ptr %t1956 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64), ptr %t1956
  %t1958 = or i64 %t1957, 4
  %t1959 = call i64 @rt_root(i64 %t1958)
  store i64 %t1959, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t1967 = call ptr @rt_alloc_words(i64 1)
  %t1968 = ptrtoint ptr %t1967 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64), ptr %t1967
  %t1969 = or i64 %t1968, 4
  %t1970 = call i64 @rt_root(i64 %t1969)
  store i64 %t1970, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t1998 = call ptr @rt_alloc_words(i64 1)
  %t1999 = ptrtoint ptr %t1998 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64), ptr %t1998
  %t2000 = or i64 %t1999, 4
  %t2001 = call i64 @rt_root(i64 %t2000)
  store i64 %t2001, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2035 = call ptr @rt_alloc_words(i64 1)
  %t2036 = ptrtoint ptr %t2035 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64), ptr %t2035
  %t2037 = or i64 %t2036, 4
  %t2038 = call i64 @rt_root(i64 %t2037)
  store i64 %t2038, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2071 = call ptr @rt_alloc_words(i64 1)
  %t2072 = ptrtoint ptr %t2071 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64), ptr %t2071
  %t2073 = or i64 %t2072, 4
  %t2074 = call i64 @rt_root(i64 %t2073)
  store i64 %t2074, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2238 = call ptr @rt_alloc_words(i64 1)
  %t2239 = ptrtoint ptr %t2238 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64), ptr %t2238
  %t2240 = or i64 %t2239, 4
  %t2241 = call i64 @rt_root(i64 %t2240)
  store i64 %t2241, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2297 = call ptr @rt_alloc_words(i64 1)
  %t2298 = ptrtoint ptr %t2297 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64), ptr %t2297
  %t2299 = or i64 %t2298, 4
  %t2300 = call i64 @rt_root(i64 %t2299)
  store i64 %t2300, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2324 = call ptr @rt_alloc_words(i64 1)
  %t2325 = ptrtoint ptr %t2324 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64), ptr %t2324
  %t2326 = or i64 %t2325, 4
  %t2327 = call i64 @rt_root(i64 %t2326)
  store i64 %t2327, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2353 = call ptr @rt_alloc_words(i64 1)
  %t2354 = ptrtoint ptr %t2353 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error" to i64), ptr %t2353
  %t2355 = or i64 %t2354, 4
  %t2356 = call i64 @rt_root(i64 %t2355)
  store i64 %t2356, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2382 = call ptr @rt_alloc_words(i64 1)
  %t2383 = ptrtoint ptr %t2382 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64), ptr %t2382
  %t2384 = or i64 %t2383, 4
  %t2385 = call i64 @rt_root(i64 %t2384)
  store i64 %t2385, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2386 = call i64 @rt_root(i64 2)
  store i64 %t2386, ptr @"scheme.base:*winds*"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2395 = call ptr @rt_alloc_words(i64 1)
  %t2396 = ptrtoint ptr %t2395 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_629" to i64), ptr %t2395
  %t2397 = or i64 %t2396, 4
  %t2398 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2397)
  %t2399 = call i64 @rt_root(i64 2)
  store i64 %t2399, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2424 = call ptr @rt_alloc_words(i64 1)
  %t2425 = ptrtoint ptr %t2424 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%unwind-to" to i64), ptr %t2424
  %t2426 = or i64 %t2425, 4
  %t2427 = call i64 @rt_root(i64 %t2426)
  store i64 %t2427, ptr @"scheme.base:%unwind-to"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2435 = call ptr @rt_alloc_words(i64 1)
  %t2436 = ptrtoint ptr %t2435 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:unwind-all!" to i64), ptr %t2435
  %t2437 = or i64 %t2436, 4
  %t2438 = call i64 @rt_root(i64 %t2437)
  store i64 %t2438, ptr @"scheme.base:unwind-all!"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2550 = call ptr @rt_alloc_words(i64 1)
  %t2551 = ptrtoint ptr %t2550 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:dynamic-wind" to i64), ptr %t2550
  %t2552 = or i64 %t2551, 4
  %t2553 = call i64 @rt_root(i64 %t2552)
  store i64 %t2553, ptr @"scheme.base:dynamic-wind"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2710 = call ptr @rt_alloc_words(i64 1)
  %t2711 = ptrtoint ptr %t2710 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64), ptr %t2710
  %t2712 = or i64 %t2711, 4
  %t2713 = call i64 @rt_root(i64 %t2712)
  store i64 %t2713, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2721 = call ptr @rt_alloc_words(i64 1)
  %t2722 = ptrtoint ptr %t2721 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64), ptr %t2721
  %t2723 = or i64 %t2722, 4
  %t2724 = call i64 @rt_root(i64 %t2723)
  store i64 %t2724, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2759 = call ptr @rt_alloc_words(i64 1)
  %t2760 = ptrtoint ptr %t2759 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64), ptr %t2759
  %t2761 = or i64 %t2760, 4
  %t2762 = call i64 @rt_root(i64 %t2761)
  store i64 %t2762, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2781 = call ptr @rt_alloc_words(i64 1)
  %t2782 = ptrtoint ptr %t2781 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise" to i64), ptr %t2781
  %t2783 = or i64 %t2782, 4
  %t2784 = call i64 @rt_root(i64 %t2783)
  store i64 %t2784, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2839 = call ptr @rt_alloc_words(i64 1)
  %t2840 = ptrtoint ptr %t2839 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64), ptr %t2839
  %t2841 = or i64 %t2840, 4
  %t2842 = call i64 @rt_root(i64 %t2841)
  store i64 %t2842, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2898 = call ptr @rt_alloc_words(i64 1)
  %t2899 = ptrtoint ptr %t2898 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:features" to i64), ptr %t2898
  %t2900 = or i64 %t2899, 4
  %t2901 = call i64 @rt_root(i64 %t2900)
  store i64 %t2901, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2904 = call ptr @rt_alloc_words(i64 1)
  %t2905 = ptrtoint ptr %t2904 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64), ptr %t2904
  %t2906 = or i64 %t2905, 4
  %t2907 = call i64 @rt_root(i64 %t2906)
  store i64 %t2907, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2910 = call ptr @rt_alloc_words(i64 1)
  %t2911 = ptrtoint ptr %t2910 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64), ptr %t2910
  %t2912 = or i64 %t2911, 4
  %t2913 = call i64 @rt_root(i64 %t2912)
  store i64 %t2913, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2916 = call ptr @rt_alloc_words(i64 1)
  %t2917 = ptrtoint ptr %t2916 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64), ptr %t2916
  %t2918 = or i64 %t2917, 4
  %t2919 = call i64 @rt_root(i64 %t2918)
  store i64 %t2919, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t2926 = call ptr @rt_alloc_words(i64 1)
  %t2927 = ptrtoint ptr %t2926 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64), ptr %t2926
  %t2928 = or i64 %t2927, 4
  %t2929 = call i64 @rt_root(i64 %t2928)
  store i64 %t2929, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t2936 = call ptr @rt_alloc_words(i64 1)
  %t2937 = ptrtoint ptr %t2936 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64), ptr %t2936
  %t2938 = or i64 %t2937, 4
  %t2939 = call i64 @rt_root(i64 %t2938)
  store i64 %t2939, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3078 = call ptr @rt_alloc_words(i64 1)
  %t3079 = ptrtoint ptr %t3078 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64), ptr %t3078
  %t3080 = or i64 %t3079, 4
  %t3081 = call i64 @rt_root(i64 %t3080)
  store i64 %t3081, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3162 = call ptr @rt_alloc_words(i64 1)
  %t3163 = ptrtoint ptr %t3162 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64), ptr %t3162
  %t3164 = or i64 %t3163, 4
  %t3165 = call i64 @rt_root(i64 %t3164)
  store i64 %t3165, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3203 = call ptr @rt_alloc_words(i64 1)
  %t3204 = ptrtoint ptr %t3203 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64), ptr %t3203
  %t3205 = or i64 %t3204, 4
  %t3206 = call i64 @rt_root(i64 %t3205)
  store i64 %t3206, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3230 = call ptr @rt_alloc_words(i64 1)
  %t3231 = ptrtoint ptr %t3230 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector" to i64), ptr %t3230
  %t3232 = or i64 %t3231, 4
  %t3233 = call i64 @rt_root(i64 %t3232)
  store i64 %t3233, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3271 = call ptr @rt_alloc_words(i64 1)
  %t3272 = ptrtoint ptr %t3271 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->bytevector" to i64), ptr %t3271
  %t3273 = or i64 %t3272, 4
  %t3274 = call i64 @rt_root(i64 %t3273)
  store i64 %t3274, ptr @"scheme.base:list->bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3298 = call ptr @rt_alloc_words(i64 1)
  %t3299 = ptrtoint ptr %t3298 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64), ptr %t3298
  %t3300 = or i64 %t3299, 4
  %t3301 = call i64 @rt_root(i64 %t3300)
  store i64 %t3301, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3306 = call ptr @rt_alloc_words(i64 1)
  %t3307 = ptrtoint ptr %t3306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64), ptr %t3306
  %t3308 = or i64 %t3307, 4
  %t3309 = call i64 @rt_root(i64 %t3308)
  store i64 %t3309, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3319 = call ptr @rt_alloc_words(i64 1)
  %t3320 = ptrtoint ptr %t3319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64), ptr %t3319
  %t3321 = or i64 %t3320, 4
  %t3322 = call i64 @rt_root(i64 %t3321)
  store i64 %t3322, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3384 = call ptr @rt_alloc_words(i64 1)
  %t3385 = ptrtoint ptr %t3384 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64), ptr %t3384
  %t3386 = or i64 %t3385, 4
  %t3387 = call i64 @rt_root(i64 %t3386)
  store i64 %t3387, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3403 = call ptr @rt_alloc_words(i64 1)
  %t3404 = ptrtoint ptr %t3403 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assv" to i64), ptr %t3403
  %t3405 = or i64 %t3404, 4
  %t3406 = call i64 @rt_root(i64 %t3405)
  store i64 %t3406, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3433 = call ptr @rt_alloc_words(i64 1)
  %t3434 = ptrtoint ptr %t3433 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64), ptr %t3433
  %t3435 = or i64 %t3434, 4
  %t3436 = call i64 @rt_root(i64 %t3435)
  store i64 %t3436, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3462 = call ptr @rt_alloc_words(i64 1)
  %t3463 = ptrtoint ptr %t3462 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64), ptr %t3462
  %t3464 = or i64 %t3463, 4
  %t3465 = call i64 @rt_root(i64 %t3464)
  store i64 %t3465, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3491 = call ptr @rt_alloc_words(i64 1)
  %t3492 = ptrtoint ptr %t3491 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64), ptr %t3491
  %t3493 = or i64 %t3492, 4
  %t3494 = call i64 @rt_root(i64 %t3493)
  store i64 %t3494, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3509 = call ptr @rt_alloc_words(i64 1)
  %t3510 = ptrtoint ptr %t3509 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64), ptr %t3509
  %t3511 = or i64 %t3510, 4
  %t3512 = call i64 @rt_root(i64 %t3511)
  store i64 %t3512, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3612 = call ptr @rt_alloc_words(i64 1)
  %t3613 = ptrtoint ptr %t3612 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64), ptr %t3612
  %t3614 = or i64 %t3613, 4
  %t3615 = call i64 @rt_root(i64 %t3614)
  store i64 %t3615, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3634 = call ptr @rt_alloc_words(i64 1)
  %t3635 = ptrtoint ptr %t3634 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64), ptr %t3634
  %t3636 = or i64 %t3635, 4
  %t3637 = call i64 @rt_root(i64 %t3636)
  store i64 %t3637, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t3683 = call ptr @rt_alloc_words(i64 1)
  %t3684 = ptrtoint ptr %t3683 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3683
  %t3685 = or i64 %t3684, 4
  %t3686 = call i64 @rt_root(i64 %t3685)
  store i64 %t3686, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3732 = call ptr @rt_alloc_words(i64 1)
  %t3733 = ptrtoint ptr %t3732 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3732
  %t3734 = or i64 %t3733, 4
  %t3735 = call i64 @rt_root(i64 %t3734)
  store i64 %t3735, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t3782 = call ptr @rt_alloc_words(i64 1)
  %t3783 = ptrtoint ptr %t3782 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3782
  %t3784 = or i64 %t3783, 4
  %t3785 = call i64 @rt_root(i64 %t3784)
  store i64 %t3785, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t3832 = call ptr @rt_alloc_words(i64 1)
  %t3833 = ptrtoint ptr %t3832 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3832
  %t3834 = or i64 %t3833, 4
  %t3835 = call i64 @rt_root(i64 %t3834)
  store i64 %t3835, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t3945 = call ptr @rt_alloc_words(i64 1)
  %t3946 = ptrtoint ptr %t3945 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t3945
  %t3947 = or i64 %t3946, 4
  %t3948 = call i64 @rt_root(i64 %t3947)
  store i64 %t3948, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4084 = call ptr @rt_alloc_words(i64 1)
  %t4085 = ptrtoint ptr %t4084 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t4084
  %t4086 = or i64 %t4085, 4
  %t4087 = call i64 @rt_root(i64 %t4086)
  store i64 %t4087, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4223 = call ptr @rt_alloc_words(i64 1)
  %t4224 = ptrtoint ptr %t4223 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t4223
  %t4225 = or i64 %t4224, 4
  %t4226 = call i64 @rt_root(i64 %t4225)
  store i64 %t4226, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4247 = call ptr @rt_alloc_words(i64 1)
  %t4248 = ptrtoint ptr %t4247 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t4247
  %t4249 = or i64 %t4248, 4
  %t4250 = call i64 @rt_root(i64 %t4249)
  store i64 %t4250, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4355 = call ptr @rt_alloc_words(i64 1)
  %t4356 = ptrtoint ptr %t4355 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4355
  %t4357 = or i64 %t4356, 4
  %t4358 = call i64 @rt_root(i64 %t4357)
  store i64 %t4358, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4676 = call ptr @rt_alloc_words(i64 1)
  %t4677 = ptrtoint ptr %t4676 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4676
  %t4678 = or i64 %t4677, 4
  %t4679 = call i64 @rt_root(i64 %t4678)
  store i64 %t4679, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4868 = call ptr @rt_alloc_words(i64 1)
  %t4869 = ptrtoint ptr %t4868 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4868
  %t4870 = or i64 %t4869, 4
  %t4871 = call i64 @rt_root(i64 %t4870)
  store i64 %t4871, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5046 = call ptr @rt_alloc_words(i64 1)
  %t5047 = ptrtoint ptr %t5046 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t5046
  %t5048 = or i64 %t5047, 4
  %t5049 = call i64 @rt_root(i64 %t5048)
  store i64 %t5049, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5073 = call ptr @rt_alloc_words(i64 1)
  %t5074 = ptrtoint ptr %t5073 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t5073
  %t5075 = or i64 %t5074, 4
  %t5076 = call i64 @rt_root(i64 %t5075)
  store i64 %t5076, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5090 = call ptr @rt_alloc_words(i64 1)
  %t5091 = ptrtoint ptr %t5090 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t5090
  %t5092 = or i64 %t5091, 4
  %t5093 = call i64 @rt_root(i64 %t5092)
  store i64 %t5093, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5229 = call ptr @rt_alloc_words(i64 1)
  %t5230 = ptrtoint ptr %t5229 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t5229
  %t5231 = or i64 %t5230, 4
  %t5232 = call i64 @rt_root(i64 %t5231)
  store i64 %t5232, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5298 = call ptr @rt_alloc_words(i64 1)
  %t5299 = ptrtoint ptr %t5298 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5298
  %t5300 = or i64 %t5299, 4
  %t5301 = call i64 @rt_root(i64 %t5300)
  store i64 %t5301, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5359 = call ptr @rt_alloc_words(i64 1)
  %t5360 = ptrtoint ptr %t5359 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5359
  %t5361 = or i64 %t5360, 4
  %t5362 = call i64 @rt_root(i64 %t5361)
  store i64 %t5362, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5380 = call ptr @rt_alloc_words(i64 1)
  %t5381 = ptrtoint ptr %t5380 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map1" to i64), ptr %t5380
  %t5382 = or i64 %t5381, 4
  %t5383 = call i64 @rt_root(i64 %t5382)
  store i64 %t5383, ptr @"scheme.base:str-map1"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5463 = call ptr @rt_alloc_words(i64 1)
  %t5464 = ptrtoint ptr %t5463 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-mapn" to i64), ptr %t5463
  %t5465 = or i64 %t5464, 4
  %t5466 = call i64 @rt_root(i64 %t5465)
  store i64 %t5466, ptr @"scheme.base:str-mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5641 = call ptr @rt_alloc_words(i64 1)
  %t5642 = ptrtoint ptr %t5641 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5641
  %t5643 = or i64 %t5642, 4
  %t5644 = call i64 @rt_root(i64 %t5643)
  store i64 %t5644, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5668 = call ptr @rt_alloc_words(i64 1)
  %t5669 = ptrtoint ptr %t5668 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5668
  %t5670 = or i64 %t5669, 4
  %t5671 = call i64 @rt_root(i64 %t5670)
  store i64 %t5671, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t5685 = call ptr @rt_alloc_words(i64 1)
  %t5686 = ptrtoint ptr %t5685 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5685
  %t5687 = or i64 %t5686, 4
  %t5688 = call i64 @rt_root(i64 %t5687)
  store i64 %t5688, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t5793 = call ptr @rt_alloc_words(i64 1)
  %t5794 = ptrtoint ptr %t5793 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t5793
  %t5795 = or i64 %t5794, 4
  %t5796 = call i64 @rt_root(i64 %t5795)
  store i64 %t5796, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6114 = call ptr @rt_alloc_words(i64 1)
  %t6115 = ptrtoint ptr %t6114 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6114
  %t6116 = or i64 %t6115, 4
  %t6117 = call i64 @rt_root(i64 %t6116)
  store i64 %t6117, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6253 = call ptr @rt_alloc_words(i64 1)
  %t6254 = ptrtoint ptr %t6253 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6253
  %t6255 = or i64 %t6254, 4
  %t6256 = call i64 @rt_root(i64 %t6255)
  store i64 %t6256, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6574 = call ptr @rt_alloc_words(i64 1)
  %t6575 = ptrtoint ptr %t6574 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6574
  %t6576 = or i64 %t6575, 4
  %t6577 = call i64 @rt_root(i64 %t6576)
  store i64 %t6577, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6713 = call ptr @rt_alloc_words(i64 1)
  %t6714 = ptrtoint ptr %t6713 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t6713
  %t6715 = or i64 %t6714, 4
  %t6716 = call i64 @rt_root(i64 %t6715)
  store i64 %t6716, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6737 = call ptr @rt_alloc_words(i64 1)
  %t6738 = ptrtoint ptr %t6737 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t6737
  %t6739 = or i64 %t6738, 4
  %t6740 = call i64 @rt_root(i64 %t6739)
  store i64 %t6740, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6741 = call i64 @rt_root(i64 8000000)
  store i64 %t6741, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6790 = call ptr @rt_alloc_words(i64 1)
  %t6791 = ptrtoint ptr %t6790 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t6790
  %t6792 = or i64 %t6791, 4
  %t6793 = call i64 @rt_root(i64 %t6792)
  store i64 %t6793, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t6910 = call ptr @rt_alloc_words(i64 1)
  %t6911 = ptrtoint ptr %t6910 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t6910
  %t6912 = or i64 %t6911, 4
  %t6913 = call i64 @rt_root(i64 %t6912)
  store i64 %t6913, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t6915 = call ptr @rt_alloc_words(i64 1)
  %t6916 = ptrtoint ptr %t6915 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t6915
  %t6917 = or i64 %t6916, 4
  %t6918 = call i64 @rt_root(i64 %t6917)
  store i64 %t6918, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t6920 = call ptr @rt_alloc_words(i64 1)
  %t6921 = ptrtoint ptr %t6920 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t6920
  %t6922 = or i64 %t6921, 4
  %t6923 = call i64 @rt_root(i64 %t6922)
  store i64 %t6923, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7040 = call ptr @rt_alloc_words(i64 1)
  %t7041 = ptrtoint ptr %t7040 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t7040
  %t7042 = or i64 %t7041, 4
  %t7043 = call i64 @rt_root(i64 %t7042)
  store i64 %t7043, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7069 = call ptr @rt_alloc_words(i64 1)
  %t7070 = ptrtoint ptr %t7069 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7069
  %t7071 = or i64 %t7070, 4
  %t7072 = call i64 @rt_root(i64 %t7071)
  store i64 %t7072, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7098 = call ptr @rt_alloc_words(i64 1)
  %t7099 = ptrtoint ptr %t7098 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7098
  %t7100 = or i64 %t7099, 4
  %t7101 = call i64 @rt_root(i64 %t7100)
  store i64 %t7101, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7129 = call ptr @rt_alloc_words(i64 1)
  %t7130 = ptrtoint ptr %t7129 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7129
  %t7131 = or i64 %t7130, 4
  %t7132 = call i64 @rt_root(i64 %t7131)
  store i64 %t7132, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7174 = call ptr @rt_alloc_words(i64 1)
  %t7175 = ptrtoint ptr %t7174 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7174
  %t7176 = or i64 %t7175, 4
  %t7177 = call i64 @rt_root(i64 %t7176)
  store i64 %t7177, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7178 = call i64 @rt_root(i64 64)
  store i64 %t7178, ptr @"scheme.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7179 = call i64 @rt_root(i64 24)
  store i64 %t7179, ptr @"scheme.base:%ht-load-factor"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7190 = call ptr @rt_alloc_words(i64 1)
  %t7191 = ptrtoint ptr %t7190 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-hash-table" to i64), ptr %t7190
  %t7192 = or i64 %t7191, 4
  %t7193 = call i64 @rt_root(i64 %t7192)
  store i64 %t7193, ptr @"scheme.base:make-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7204 = call ptr @rt_alloc_words(i64 1)
  %t7205 = ptrtoint ptr %t7204 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-eq-hash-table" to i64), ptr %t7204
  %t7206 = or i64 %t7205, 4
  %t7207 = call i64 @rt_root(i64 %t7206)
  store i64 %t7207, ptr @"scheme.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7210 = call ptr @rt_alloc_words(i64 1)
  %t7211 = ptrtoint ptr %t7210 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table?" to i64), ptr %t7210
  %t7212 = or i64 %t7211, 4
  %t7213 = call i64 @rt_root(i64 %t7212)
  store i64 %t7213, ptr @"scheme.base:hash-table?"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7217 = call ptr @rt_alloc_words(i64 1)
  %t7218 = ptrtoint ptr %t7217 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-count" to i64), ptr %t7217
  %t7219 = or i64 %t7218, 4
  %t7220 = call i64 @rt_root(i64 %t7219)
  store i64 %t7220, ptr @"scheme.base:%ht-count"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7224 = call ptr @rt_alloc_words(i64 1)
  %t7225 = ptrtoint ptr %t7224 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-buckets" to i64), ptr %t7224
  %t7226 = or i64 %t7225, 4
  %t7227 = call i64 @rt_root(i64 %t7226)
  store i64 %t7227, ptr @"scheme.base:%ht-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7231 = call ptr @rt_alloc_words(i64 1)
  %t7232 = ptrtoint ptr %t7231 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-identity?" to i64), ptr %t7231
  %t7233 = or i64 %t7232, 4
  %t7234 = call i64 @rt_root(i64 %t7233)
  store i64 %t7234, ptr @"scheme.base:%ht-identity?"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7238 = call ptr @rt_alloc_words(i64 1)
  %t7239 = ptrtoint ptr %t7238 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-count!" to i64), ptr %t7238
  %t7240 = or i64 %t7239, 4
  %t7241 = call i64 @rt_root(i64 %t7240)
  store i64 %t7241, ptr @"scheme.base:%ht-set-count!"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7245 = call ptr @rt_alloc_words(i64 1)
  %t7246 = ptrtoint ptr %t7245 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-buckets!" to i64), ptr %t7245
  %t7247 = or i64 %t7246, 4
  %t7248 = call i64 @rt_root(i64 %t7247)
  store i64 %t7248, ptr @"scheme.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7259 = call ptr @rt_alloc_words(i64 1)
  %t7260 = ptrtoint ptr %t7259 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-hash" to i64), ptr %t7259
  %t7261 = or i64 %t7260, 4
  %t7262 = call i64 @rt_root(i64 %t7261)
  store i64 %t7262, ptr @"scheme.base:%ht-hash"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7273 = call ptr @rt_alloc_words(i64 1)
  %t7274 = ptrtoint ptr %t7273 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-key=?" to i64), ptr %t7273
  %t7275 = or i64 %t7274, 4
  %t7276 = call i64 @rt_root(i64 %t7275)
  store i64 %t7276, ptr @"scheme.base:%ht-key=?"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7285 = call ptr @rt_alloc_words(i64 1)
  %t7286 = ptrtoint ptr %t7285 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-index" to i64), ptr %t7285
  %t7287 = or i64 %t7286, 4
  %t7288 = call i64 @rt_root(i64 %t7287)
  store i64 %t7288, ptr @"scheme.base:%ht-index"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7309 = call ptr @rt_alloc_words(i64 1)
  %t7310 = ptrtoint ptr %t7309 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-assoc" to i64), ptr %t7309
  %t7311 = or i64 %t7310, 4
  %t7312 = call i64 @rt_root(i64 %t7311)
  store i64 %t7312, ptr @"scheme.base:%ht-assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7335 = call ptr @rt_alloc_words(i64 1)
  %t7336 = ptrtoint ptr %t7335 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-remove" to i64), ptr %t7335
  %t7337 = or i64 %t7336, 4
  %t7338 = call i64 @rt_root(i64 %t7337)
  store i64 %t7338, ptr @"scheme.base:%ht-remove"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7362 = call ptr @rt_alloc_words(i64 1)
  %t7363 = ptrtoint ptr %t7362 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref/default" to i64), ptr %t7362
  %t7364 = or i64 %t7363, 4
  %t7365 = call i64 @rt_root(i64 %t7364)
  store i64 %t7365, ptr @"scheme.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7388 = call ptr @rt_alloc_words(i64 1)
  %t7389 = ptrtoint ptr %t7388 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-contains?" to i64), ptr %t7388
  %t7390 = or i64 %t7389, 4
  %t7391 = call i64 @rt_root(i64 %t7390)
  store i64 %t7391, ptr @"scheme.base:hash-table-contains?"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t7422 = call ptr @rt_alloc_words(i64 1)
  %t7423 = ptrtoint ptr %t7422 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref" to i64), ptr %t7422
  %t7424 = or i64 %t7423, 4
  %t7425 = call i64 @rt_root(i64 %t7424)
  store i64 %t7425, ptr @"scheme.base:hash-table-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t7509 = call ptr @rt_alloc_words(i64 1)
  %t7510 = ptrtoint ptr %t7509 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-set!" to i64), ptr %t7509
  %t7511 = or i64 %t7510, 4
  %t7512 = call i64 @rt_root(i64 %t7511)
  store i64 %t7512, ptr @"scheme.base:hash-table-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t7562 = call ptr @rt_alloc_words(i64 1)
  %t7563 = ptrtoint ptr %t7562 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-delete!" to i64), ptr %t7562
  %t7564 = or i64 %t7563, 4
  %t7565 = call i64 @rt_root(i64 %t7564)
  store i64 %t7565, ptr @"scheme.base:hash-table-delete!"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t7679 = call ptr @rt_alloc_words(i64 1)
  %t7680 = ptrtoint ptr %t7679 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-grow!" to i64), ptr %t7679
  %t7681 = or i64 %t7680, 4
  %t7682 = call i64 @rt_root(i64 %t7681)
  store i64 %t7682, ptr @"scheme.base:%ht-grow!"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t7690 = call ptr @rt_alloc_words(i64 1)
  %t7691 = ptrtoint ptr %t7690 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-size" to i64), ptr %t7690
  %t7692 = or i64 %t7691, 4
  %t7693 = call i64 @rt_root(i64 %t7692)
  store i64 %t7693, ptr @"scheme.base:hash-table-size"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t7710 = call ptr @rt_alloc_words(i64 1)
  %t7711 = ptrtoint ptr %t7710 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-fold-buckets" to i64), ptr %t7710
  %t7712 = or i64 %t7711, 4
  %t7713 = call i64 @rt_root(i64 %t7712)
  store i64 %t7713, ptr @"scheme.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t7761 = call ptr @rt_alloc_words(i64 1)
  %t7762 = ptrtoint ptr %t7761 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table->alist" to i64), ptr %t7761
  %t7763 = or i64 %t7762, 4
  %t7764 = call i64 @rt_root(i64 %t7763)
  store i64 %t7764, ptr @"scheme.base:hash-table->alist"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t7783 = call ptr @rt_alloc_words(i64 1)
  %t7784 = ptrtoint ptr %t7783 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-keys" to i64), ptr %t7783
  %t7785 = or i64 %t7784, 4
  %t7786 = call i64 @rt_root(i64 %t7785)
  store i64 %t7786, ptr @"scheme.base:hash-table-keys"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t7805 = call ptr @rt_alloc_words(i64 1)
  %t7806 = ptrtoint ptr %t7805 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-values" to i64), ptr %t7805
  %t7807 = or i64 %t7806, 4
  %t7808 = call i64 @rt_root(i64 %t7807)
  store i64 %t7808, ptr @"scheme.base:hash-table-values"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8055 = call ptr @rt_alloc_words(i64 1)
  %t8056 = ptrtoint ptr %t8055 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t8055
  %t8057 = or i64 %t8056, 4
  %t8058 = call i64 @rt_root(i64 %t8057)
  store i64 %t8058, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8080 = call ptr @rt_alloc_words(i64 1)
  %t8081 = ptrtoint ptr %t8080 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-from-string" to i64), ptr %t8080
  %t8082 = or i64 %t8081, 4
  %t8083 = call i64 @rt_root(i64 %t8082)
  store i64 %t8083, ptr @"scheme.base:read-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8091 = call ptr @rt_alloc_words(i64 1)
  %t8092 = ptrtoint ptr %t8091 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string" to i64), ptr %t8091
  %t8093 = or i64 %t8092, 4
  %t8094 = call i64 @rt_root(i64 %t8093)
  store i64 %t8094, ptr @"scheme.base:read-all-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8102 = call ptr @rt_alloc_words(i64 1)
  %t8103 = ptrtoint ptr %t8102 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string-ci" to i64), ptr %t8102
  %t8104 = or i64 %t8103, 4
  %t8105 = call i64 @rt_root(i64 %t8104)
  store i64 %t8105, ptr @"scheme.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8212 = call ptr @rt_alloc_words(i64 1)
  %t8213 = ptrtoint ptr %t8212 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-all" to i64), ptr %t8212
  %t8214 = or i64 %t8213, 4
  %t8215 = call i64 @rt_root(i64 %t8214)
  store i64 %t8215, ptr @"scheme.base:rd-all"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8220 = call ptr @rt_alloc_words(i64 1)
  %t8221 = ptrtoint ptr %t8220 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t8220
  %t8222 = or i64 %t8221, 4
  %t8223 = call i64 @rt_root(i64 %t8222)
  store i64 %t8223, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8233 = call ptr @rt_alloc_words(i64 1)
  %t8234 = ptrtoint ptr %t8233 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t8233
  %t8235 = or i64 %t8234, 4
  %t8236 = call i64 @rt_root(i64 %t8235)
  store i64 %t8236, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8247 = call ptr @rt_alloc_words(i64 1)
  %t8248 = ptrtoint ptr %t8247 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t8247
  %t8249 = or i64 %t8248, 4
  %t8250 = call i64 @rt_root(i64 %t8249)
  store i64 %t8250, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8258 = call ptr @rt_alloc_words(i64 1)
  %t8259 = ptrtoint ptr %t8258 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t8258
  %t8260 = or i64 %t8259, 4
  %t8261 = call i64 @rt_root(i64 %t8260)
  store i64 %t8261, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t8264 = call ptr @rt_alloc_words(i64 1)
  %t8265 = ptrtoint ptr %t8264 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port-closed?" to i64), ptr %t8264
  %t8266 = or i64 %t8265, 4
  %t8267 = call i64 @rt_root(i64 %t8266)
  store i64 %t8267, ptr @"scheme.base:port-closed?"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t8278 = call ptr @rt_alloc_words(i64 1)
  %t8279 = ptrtoint ptr %t8278 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t8278
  %t8280 = or i64 %t8279, 4
  %t8281 = call i64 @rt_root(i64 %t8280)
  store i64 %t8281, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t8292 = call ptr @rt_alloc_words(i64 1)
  %t8293 = ptrtoint ptr %t8292 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t8292
  %t8294 = or i64 %t8293, 4
  %t8295 = call i64 @rt_root(i64 %t8294)
  store i64 %t8295, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t8321 = call ptr @rt_alloc_words(i64 1)
  %t8322 = ptrtoint ptr %t8321 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t8321
  %t8323 = or i64 %t8322, 4
  %t8324 = call i64 @rt_root(i64 %t8323)
  store i64 %t8324, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t8357 = call ptr @rt_alloc_words(i64 1)
  %t8358 = ptrtoint ptr %t8357 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t8357
  %t8359 = or i64 %t8358, 4
  %t8360 = call i64 @rt_root(i64 %t8359)
  store i64 %t8360, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t8386 = call ptr @rt_alloc_words(i64 1)
  %t8387 = ptrtoint ptr %t8386 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t8386
  %t8388 = or i64 %t8387, 4
  %t8389 = call i64 @rt_root(i64 %t8388)
  store i64 %t8389, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t8393 = call ptr @rt_alloc_words(i64 1)
  %t8394 = ptrtoint ptr %t8393 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t8393
  %t8395 = or i64 %t8394, 4
  %t8396 = call i64 @rt_root(i64 %t8395)
  store i64 %t8396, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t8417 = call ptr @rt_alloc_words(i64 1)
  %t8418 = ptrtoint ptr %t8417 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t8417
  %t8419 = or i64 %t8418, 4
  %t8420 = call i64 @rt_root(i64 %t8419)
  store i64 %t8420, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t8488 = call ptr @rt_alloc_words(i64 1)
  %t8489 = ptrtoint ptr %t8488 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t8488
  %t8490 = or i64 %t8489, 4
  %t8491 = call i64 @rt_root(i64 %t8490)
  store i64 %t8491, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t8541 = call ptr @rt_alloc_words(i64 1)
  %t8542 = ptrtoint ptr %t8541 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t8541
  %t8543 = or i64 %t8542, 4
  %t8544 = call i64 @rt_root(i64 %t8543)
  store i64 %t8544, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t8699 = call ptr @rt_alloc_words(i64 1)
  %t8700 = ptrtoint ptr %t8699 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t8699
  %t8701 = or i64 %t8700, 4
  %t8702 = call i64 @rt_root(i64 %t8701)
  store i64 %t8702, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t8806 = call ptr @rt_alloc_words(i64 1)
  %t8807 = ptrtoint ptr %t8806 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t8806
  %t8808 = or i64 %t8807, 4
  %t8809 = call i64 @rt_root(i64 %t8808)
  store i64 %t8809, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t8823 = call ptr @rt_alloc_words(i64 1)
  %t8824 = ptrtoint ptr %t8823 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t8823
  %t8825 = or i64 %t8824, 4
  %t8826 = call i64 @rt_root(i64 %t8825)
  store i64 %t8826, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t8857 = call ptr @rt_alloc_words(i64 1)
  %t8858 = ptrtoint ptr %t8857 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t8857
  %t8859 = or i64 %t8858, 4
  %t8860 = call i64 @rt_root(i64 %t8859)
  store i64 %t8860, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_209"() {
entry:
  %t8871 = call ptr @rt_alloc_words(i64 1)
  %t8872 = ptrtoint ptr %t8871 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t8871
  %t8873 = or i64 %t8872, 4
  %t8874 = call i64 @rt_root(i64 %t8873)
  store i64 %t8874, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_210"() {
entry:
  %t8903 = call ptr @rt_alloc_words(i64 1)
  %t8904 = ptrtoint ptr %t8903 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t8903
  %t8905 = or i64 %t8904, 4
  %t8906 = call i64 @rt_root(i64 %t8905)
  store i64 %t8906, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_211"() {
entry:
  %t8929 = call ptr @rt_alloc_words(i64 1)
  %t8930 = ptrtoint ptr %t8929 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t8929
  %t8931 = or i64 %t8930, 4
  %t8932 = call i64 @rt_root(i64 %t8931)
  store i64 %t8932, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_212"() {
entry:
  %t8955 = call ptr @rt_alloc_words(i64 1)
  %t8956 = ptrtoint ptr %t8955 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t8955
  %t8957 = or i64 %t8956, 4
  %t8958 = call i64 @rt_root(i64 %t8957)
  store i64 %t8958, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_213"() {
entry:
  %t8959 = call i64 @rt_root(i64 1)
  store i64 %t8959, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_214"() {
entry:
  %t8960 = call i64 @rt_root(i64 1)
  store i64 %t8960, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_215"() {
entry:
  %t8961 = call i64 @rt_root(i64 1)
  store i64 %t8961, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_216"() {
entry:
  %t9005 = call ptr @rt_alloc_words(i64 1)
  %t9006 = ptrtoint ptr %t9005 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9005
  %t9007 = or i64 %t9006, 4
  %t9008 = call i64 @rt_root(i64 %t9007)
  store i64 %t9008, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_217"() {
entry:
  %t9046 = call ptr @rt_alloc_words(i64 1)
  %t9047 = ptrtoint ptr %t9046 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9046
  %t9048 = or i64 %t9047, 4
  %t9049 = call i64 @rt_root(i64 %t9048)
  store i64 %t9049, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_218"() {
entry:
  %t9087 = call ptr @rt_alloc_words(i64 1)
  %t9088 = ptrtoint ptr %t9087 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9087
  %t9089 = or i64 %t9088, 4
  %t9090 = call i64 @rt_root(i64 %t9089)
  store i64 %t9090, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_219"() {
entry:
  %t9137 = call ptr @rt_alloc_words(i64 1)
  %t9138 = ptrtoint ptr %t9137 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9137
  %t9139 = or i64 %t9138, 4
  %t9140 = call i64 @rt_root(i64 %t9139)
  store i64 %t9140, ptr @"scheme.base:call-with-port"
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

