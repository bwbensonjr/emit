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

define fastcc i64 @"scheme.base:code_243"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t56 = musttail call fastcc i64 @"scheme.base:code_243"(i64 %self, i64 2, i64 %t47, i64 %t55, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_243" to i64), ptr %t58
  %t60 = or i64 %t59, 4
  %t61 = getelementptr i64, ptr %t58, i64 1
  store i64 %t60, ptr %t61
  %t62 = musttail call fastcc i64 @"scheme.base:code_243"(i64 %t60, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t62
}

define fastcc i64 @"scheme.base:code_250"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t73 = musttail call fastcc i64 @"scheme.base:code_250"(i64 %self, i64 2, i64 %t70, i64 %t72, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_250" to i64), ptr %t75
  %t77 = or i64 %t76, 4
  %t78 = getelementptr i64, ptr %t75, i64 1
  store i64 %t77, ptr %t78
  %t79 = musttail call fastcc i64 @"scheme.base:code_250"(i64 %t77, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t79
}

define fastcc i64 @"scheme.base:code_260"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t99 = musttail call fastcc i64 @"scheme.base:code_260"(i64 %self, i64 2, i64 %t96, i64 %t98, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_260" to i64), ptr %t105
  %t107 = or i64 %t106, 4
  %t108 = getelementptr i64, ptr %t105, i64 1
  store i64 %t104, ptr %t108
  %t109 = getelementptr i64, ptr %t105, i64 2
  store i64 %a1, ptr %t109
  %t110 = getelementptr i64, ptr %t105, i64 3
  store i64 %t107, ptr %t110
  %t111 = call i64 @rt_cdr(i64 %a0)
  %t112 = musttail call fastcc i64 @"scheme.base:code_260"(i64 %t107, i64 2, i64 %t104, i64 %t111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t112
}

define fastcc i64 @"scheme.base:code_268"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t128 = musttail call fastcc i64 @"scheme.base:code_268"(i64 %self, i64 2, i64 %t126, i64 %t127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_268" to i64), ptr %t148
  %t150 = or i64 %t149, 4
  %t151 = getelementptr i64, ptr %t148, i64 1
  store i64 %t150, ptr %t151
  %t152 = call i64 @rt_car(i64 %t147)
  %t153 = call i64 @rt_cdr(i64 %t147)
  %t154 = musttail call fastcc i64 @"scheme.base:code_268"(i64 %t150, i64 2, i64 %t152, i64 %t153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_268" to i64), ptr %t163
  %t165 = or i64 %t164, 4
  %t166 = getelementptr i64, ptr %t163, i64 1
  store i64 %t165, ptr %t166
  %t167 = call i64 @rt_car(i64 %t162)
  %t168 = call i64 @rt_cdr(i64 %t162)
  %t169 = musttail call fastcc i64 @"scheme.base:code_268"(i64 %t165, i64 2, i64 %t167, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_280"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_282"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_280" to i64), ptr %t224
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
  store i64 ptrtoint (ptr @"scheme.base:code_282" to i64), ptr %t260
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

define fastcc i64 @"scheme.base:code_331"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_333"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_331" to i64), ptr %t594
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
  store i64 ptrtoint (ptr @"scheme.base:code_333" to i64), ptr %t630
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

define fastcc i64 @"scheme.base:code_355"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t752 = musttail call fastcc i64 @"scheme.base:code_355"(i64 %self, i64 2, i64 %t748, i64 %t749, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_355" to i64), ptr %t754
  %t756 = or i64 %t755, 4
  %t757 = getelementptr i64, ptr %t754, i64 1
  store i64 %t756, ptr %t757
  %t758 = musttail call fastcc i64 @"scheme.base:code_355"(i64 %t756, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_393"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_393" to i64), ptr %t940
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
  store i64 ptrtoint (ptr @"scheme.base:code_393" to i64), ptr %t949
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

define fastcc i64 @"scheme.base:code_402"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_402" to i64), ptr %t982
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
  store i64 ptrtoint (ptr @"scheme.base:code_402" to i64), ptr %t991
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

define fastcc i64 @"scheme.base:code_530"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_530" to i64), ptr %t1653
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
  store i64 ptrtoint (ptr @"scheme.base:code_530" to i64), ptr %t1662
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

define fastcc i64 @"scheme.base:code_540"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_540" to i64), ptr %t1694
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
  store i64 ptrtoint (ptr @"scheme.base:code_540" to i64), ptr %t1703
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

define fastcc i64 @"scheme.base:code_550"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_550" to i64), ptr %t1735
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
  store i64 ptrtoint (ptr @"scheme.base:code_550" to i64), ptr %t1744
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

define fastcc i64 @"scheme.base:code_560"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_560" to i64), ptr %t1784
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
  store i64 ptrtoint (ptr @"scheme.base:code_560" to i64), ptr %t1793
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

define fastcc i64 @"scheme.base:code_570"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_570" to i64), ptr %t1833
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
  store i64 ptrtoint (ptr @"scheme.base:code_570" to i64), ptr %t1842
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

define fastcc i64 @"scheme.base:code_583"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1882 = musttail call fastcc i64 @"scheme.base:code_583"(i64 %self, i64 2, i64 %t1875, i64 %t1881, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_583" to i64), ptr %t1914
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
  %t1928 = musttail call fastcc i64 @"scheme.base:code_583"(i64 %t1916, i64 2, i64 %t1927, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_583" to i64), ptr %t1949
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
  %t1963 = musttail call fastcc i64 @"scheme.base:code_583"(i64 %t1951, i64 2, i64 %t1962, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_635"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_648"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$scheme.base$ccode_648"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_648" to i64), ptr %t2548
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

define fastcc i64 @"scheme.base:code_657"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$scheme.base$ccode_657"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_655"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_657" to i64), ptr %t2695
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
  store i64 ptrtoint (ptr @"scheme.base:code_655" to i64), ptr %t2711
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

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2752
  %t2754 = getelementptr i64, ptr %t2752, i64 1
  store i64 %a0, ptr %t2754
  %t2755 = getelementptr i64, ptr %t2752, i64 2
  store i64 %t2751, ptr %t2755
  %t2756 = or i64 %t2753, 4
  %t2757 = call ptr @rt_alloc_words(i64 2)
  %t2758 = ptrtoint ptr %t2757 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_667" to i64), ptr %t2757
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

define fastcc i64 @"scheme.base:code_677"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_679"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_681"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_677" to i64), ptr %t2828
  %t2830 = getelementptr i64, ptr %t2828, i64 1
  store i64 %t2827, ptr %t2830
  %t2831 = or i64 %t2829, 4
  %t2832 = call ptr @rt_alloc_words(i64 3)
  %t2833 = ptrtoint ptr %t2832 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_679" to i64), ptr %t2832
  %t2834 = getelementptr i64, ptr %t2832, i64 1
  store i64 %t2826, ptr %t2834
  %t2835 = getelementptr i64, ptr %t2832, i64 2
  store i64 %a0, ptr %t2835
  %t2836 = or i64 %t2833, 4
  %t2837 = call ptr @rt_alloc_words(i64 2)
  %t2838 = ptrtoint ptr %t2837 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_681" to i64), ptr %t2837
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

define fastcc i64 @"scheme.base:code_706"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2948 = icmp eq i64 %argc, 1
  br i1 %t2948, label %argok678, label %arityerr677
arityerr677:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok678:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_708"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2949 = icmp eq i64 %argc, 1
  br i1 %t2949, label %argok680, label %arityerr679
arityerr679:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok680:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_710"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$scheme.base$ccode_710"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_706" to i64), ptr %t3036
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
  store i64 ptrtoint (ptr @"scheme.base:code_708" to i64), ptr %t3044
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
  store i64 ptrtoint (ptr @"scheme.base:code_710" to i64), ptr %t3055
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
  store i64 ptrtoint (ptr @"scheme.base:code_706" to i64), ptr %t3062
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
  store i64 ptrtoint (ptr @"scheme.base:code_708" to i64), ptr %t3070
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
  store i64 ptrtoint (ptr @"scheme.base:code_710" to i64), ptr %t3081
  %t3083 = getelementptr i64, ptr %t3081, i64 1
  store i64 %t3067, ptr %t3083
  %t3084 = getelementptr i64, ptr %t3081, i64 2
  store i64 %t3066, ptr %t3084
  %t3085 = or i64 %t3082, 4
  ret i64 %t3085
}

define fastcc i64 @"scheme.base:code_722"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_726"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_724"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3102 = icmp eq i64 %argc, 0
  br i1 %t3102, label %argok710, label %arityerr709
arityerr709:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok710:
  %t3103 = call ptr @rt_alloc_words(i64 1)
  %t3104 = ptrtoint ptr %t3103 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_726" to i64), ptr %t3103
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

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_728"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3126 = icmp eq i64 %argc, 0
  br i1 %t3126, label %argok714, label %arityerr713
arityerr713:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok714:
  %t3127 = call ptr @rt_alloc_words(i64 1)
  %t3128 = ptrtoint ptr %t3127 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_730" to i64), ptr %t3127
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
  store i64 ptrtoint (ptr @"scheme.base:code_722" to i64), ptr %t3145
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
  store i64 ptrtoint (ptr @"scheme.base:code_724" to i64), ptr %t3154
  %t3156 = getelementptr i64, ptr %t3154, i64 1
  store i64 %a0, ptr %t3156
  %t3157 = getelementptr i64, ptr %t3154, i64 2
  store i64 %a1, ptr %t3157
  %t3158 = or i64 %t3155, 4
  %t3159 = call ptr @rt_alloc_words(i64 3)
  %t3160 = ptrtoint ptr %t3159 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_728" to i64), ptr %t3159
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

define fastcc i64 @"scheme.base:code_738"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t3196 = musttail call fastcc i64 @"scheme.base:code_738"(i64 %self, i64 2, i64 %t3187, i64 %t3195, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_738" to i64), ptr %t3205
  %t3207 = or i64 %t3206, 4
  %t3208 = getelementptr i64, ptr %t3205, i64 1
  store i64 %t3204, ptr %t3208
  %t3209 = getelementptr i64, ptr %t3205, i64 2
  store i64 %t3207, ptr %t3209
  %t3210 = musttail call fastcc i64 @"scheme.base:code_738"(i64 %t3207, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_748"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t3264 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %self, i64 2, i64 %t3255, i64 %t3263, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_748" to i64), ptr %t3273
  %t3275 = or i64 %t3274, 4
  %t3276 = getelementptr i64, ptr %t3273, i64 1
  store i64 %t3272, ptr %t3276
  %t3277 = getelementptr i64, ptr %t3273, i64 2
  store i64 %t3275, ptr %t3277
  %t3278 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %t3275, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_780"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t3423 = musttail call fastcc i64 @"scheme.base:code_780"(i64 %self, i64 2, i64 %t3420, i64 %t3422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_780" to i64), ptr %t3434
  %t3436 = or i64 %t3435, 4
  %t3437 = getelementptr i64, ptr %t3434, i64 1
  store i64 %t3436, ptr %t3437
  %t3438 = getelementptr i64, ptr %t3434, i64 2
  store i64 %t3433, ptr %t3438
  %t3439 = call i64 @rt_cdr(i64 %a0)
  %t3440 = musttail call fastcc i64 @"scheme.base:code_780"(i64 %t3436, i64 2, i64 %t3433, i64 %t3439, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_816"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t3607 = musttail call fastcc i64 @"scheme.base:code_816"(i64 %self, i64 1, i64 %t3606, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_816" to i64), ptr %t3611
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
  %t3619 = musttail call fastcc i64 @"scheme.base:code_816"(i64 %t3613, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_830"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3646 = icmp eq i64 %argc, 2
  br i1 %t3646, label %argok856, label %arityerr855
arityerr855:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok856:
  %t3647 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3647)
  %t3648 = and i64 %t3647, -8
  %t3649 = inttoptr i64 %t3648 to ptr
  %t3650 = load i64, ptr %t3649
  %t3651 = inttoptr i64 %t3650 to ptr
  %t3652 = call fastcc i64%t3651(i64 %t3647, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3653 = or i64 %t3652, 0
  %t3654 = and i64 %t3653, 7
  %t3655 = icmp eq i64 %t3654, 0
  br i1 %t3655, label %fixfast857, label %fixslow858
fixfast857:
  %t3656 = icmp slt i64 %t3652, 0
  %t3657 = select i1 %t3656, i64 257, i64 1
  br label %fixmerge859
fixslow858:
  %t3658 = call i64 @rt_lt(i64 %t3652, i64 0)
  br label %fixmerge859
fixmerge859:
  %t3659 = phi i64 [ %t3657, %fixfast857 ], [ %t3658, %fixslow858 ]
  ret i64 %t3659
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3660 = icmp sge i64 %argc, 2
  br i1 %t3660, label %argok861, label %arityerr860
arityerr860:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok861:
  %t3661 = call ptr @rt_alloc_words(i64 8)
  %t3662 = getelementptr i64, ptr %t3661, i64 0
  store i64 %a0, ptr %t3662
  %t3663 = getelementptr i64, ptr %t3661, i64 1
  store i64 %a1, ptr %t3663
  %t3664 = getelementptr i64, ptr %t3661, i64 2
  store i64 %a2, ptr %t3664
  %t3665 = getelementptr i64, ptr %t3661, i64 3
  store i64 %a3, ptr %t3665
  %t3666 = getelementptr i64, ptr %t3661, i64 4
  store i64 %a4, ptr %t3666
  %t3667 = getelementptr i64, ptr %t3661, i64 5
  store i64 %a5, ptr %t3667
  %t3668 = getelementptr i64, ptr %t3661, i64 6
  store i64 %a6, ptr %t3668
  %t3669 = getelementptr i64, ptr %t3661, i64 7
  store i64 %a7, ptr %t3669
  %t3670 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3661, ptr %overflow)
  %t3671 = call ptr @rt_alloc_words(i64 1)
  %t3672 = ptrtoint ptr %t3671 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_830" to i64), ptr %t3671
  %t3673 = or i64 %t3672, 4
  %t3674 = call i64 @rt_cons(i64 %a1, i64 %t3670)
  %t3675 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3675)
  %t3676 = and i64 %t3675, -8
  %t3677 = inttoptr i64 %t3676 to ptr
  %t3678 = load i64, ptr %t3677
  %t3679 = inttoptr i64 %t3678 to ptr
  %t3680 = musttail call fastcc i64 %t3679(i64 %t3675, i64 3, i64 %t3673, i64 %a0, i64 %t3674, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3680
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3681 = call ptr @rt_alloc_words(i64 1)
  %t3682 = ptrtoint ptr %t3681 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_830" to i64), ptr %t3681
  %t3683 = or i64 %t3682, 4
  %t3684 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3685 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3685)
  %t3686 = and i64 %t3685, -8
  %t3687 = inttoptr i64 %t3686 to ptr
  %t3688 = load i64, ptr %t3687
  %t3689 = inttoptr i64 %t3688 to ptr
  %t3690 = musttail call fastcc i64 %t3689(i64 %t3685, i64 3, i64 %t3683, i64 %a0, i64 %t3684, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3690
}

define fastcc i64 @"scheme.base:code_840"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3695 = icmp eq i64 %argc, 2
  br i1 %t3695, label %argok863, label %arityerr862
arityerr862:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok863:
  %t3696 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3696)
  %t3697 = and i64 %t3696, -8
  %t3698 = inttoptr i64 %t3697 to ptr
  %t3699 = load i64, ptr %t3698
  %t3700 = inttoptr i64 %t3699 to ptr
  %t3701 = call fastcc i64%t3700(i64 %t3696, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3702 = or i64 0, %t3701
  %t3703 = and i64 %t3702, 7
  %t3704 = icmp eq i64 %t3703, 0
  br i1 %t3704, label %fixfast864, label %fixslow865
fixfast864:
  %t3705 = icmp slt i64 0, %t3701
  %t3706 = select i1 %t3705, i64 257, i64 1
  br label %fixmerge866
fixslow865:
  %t3707 = call i64 @rt_lt(i64 0, i64 %t3701)
  br label %fixmerge866
fixmerge866:
  %t3708 = phi i64 [ %t3706, %fixfast864 ], [ %t3707, %fixslow865 ]
  ret i64 %t3708
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3709 = icmp sge i64 %argc, 2
  br i1 %t3709, label %argok868, label %arityerr867
arityerr867:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok868:
  %t3710 = call ptr @rt_alloc_words(i64 8)
  %t3711 = getelementptr i64, ptr %t3710, i64 0
  store i64 %a0, ptr %t3711
  %t3712 = getelementptr i64, ptr %t3710, i64 1
  store i64 %a1, ptr %t3712
  %t3713 = getelementptr i64, ptr %t3710, i64 2
  store i64 %a2, ptr %t3713
  %t3714 = getelementptr i64, ptr %t3710, i64 3
  store i64 %a3, ptr %t3714
  %t3715 = getelementptr i64, ptr %t3710, i64 4
  store i64 %a4, ptr %t3715
  %t3716 = getelementptr i64, ptr %t3710, i64 5
  store i64 %a5, ptr %t3716
  %t3717 = getelementptr i64, ptr %t3710, i64 6
  store i64 %a6, ptr %t3717
  %t3718 = getelementptr i64, ptr %t3710, i64 7
  store i64 %a7, ptr %t3718
  %t3719 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3710, ptr %overflow)
  %t3720 = call ptr @rt_alloc_words(i64 1)
  %t3721 = ptrtoint ptr %t3720 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_840" to i64), ptr %t3720
  %t3722 = or i64 %t3721, 4
  %t3723 = call i64 @rt_cons(i64 %a1, i64 %t3719)
  %t3724 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3724)
  %t3725 = and i64 %t3724, -8
  %t3726 = inttoptr i64 %t3725 to ptr
  %t3727 = load i64, ptr %t3726
  %t3728 = inttoptr i64 %t3727 to ptr
  %t3729 = musttail call fastcc i64 %t3728(i64 %t3724, i64 3, i64 %t3722, i64 %a0, i64 %t3723, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3729
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3730 = call ptr @rt_alloc_words(i64 1)
  %t3731 = ptrtoint ptr %t3730 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_840" to i64), ptr %t3730
  %t3732 = or i64 %t3731, 4
  %t3733 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3734 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3734)
  %t3735 = and i64 %t3734, -8
  %t3736 = inttoptr i64 %t3735 to ptr
  %t3737 = load i64, ptr %t3736
  %t3738 = inttoptr i64 %t3737 to ptr
  %t3739 = musttail call fastcc i64 %t3738(i64 %t3734, i64 3, i64 %t3732, i64 %a0, i64 %t3733, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3739
}

define fastcc i64 @"scheme.base:code_850"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3744 = icmp eq i64 %argc, 2
  br i1 %t3744, label %argok870, label %arityerr869
arityerr869:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok870:
  %t3745 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3745)
  %t3746 = and i64 %t3745, -8
  %t3747 = inttoptr i64 %t3746 to ptr
  %t3748 = load i64, ptr %t3747
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = call fastcc i64%t3749(i64 %t3745, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3751 = or i64 0, %t3750
  %t3752 = and i64 %t3751, 7
  %t3753 = icmp eq i64 %t3752, 0
  br i1 %t3753, label %fixfast871, label %fixslow872
fixfast871:
  %t3754 = icmp slt i64 0, %t3750
  %t3755 = select i1 %t3754, i64 257, i64 1
  br label %fixmerge873
fixslow872:
  %t3756 = call i64 @rt_lt(i64 0, i64 %t3750)
  br label %fixmerge873
fixmerge873:
  %t3757 = phi i64 [ %t3755, %fixfast871 ], [ %t3756, %fixslow872 ]
  %t3758 = call i64 @rt_not(i64 %t3757)
  ret i64 %t3758
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3759 = icmp sge i64 %argc, 2
  br i1 %t3759, label %argok875, label %arityerr874
arityerr874:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok875:
  %t3760 = call ptr @rt_alloc_words(i64 8)
  %t3761 = getelementptr i64, ptr %t3760, i64 0
  store i64 %a0, ptr %t3761
  %t3762 = getelementptr i64, ptr %t3760, i64 1
  store i64 %a1, ptr %t3762
  %t3763 = getelementptr i64, ptr %t3760, i64 2
  store i64 %a2, ptr %t3763
  %t3764 = getelementptr i64, ptr %t3760, i64 3
  store i64 %a3, ptr %t3764
  %t3765 = getelementptr i64, ptr %t3760, i64 4
  store i64 %a4, ptr %t3765
  %t3766 = getelementptr i64, ptr %t3760, i64 5
  store i64 %a5, ptr %t3766
  %t3767 = getelementptr i64, ptr %t3760, i64 6
  store i64 %a6, ptr %t3767
  %t3768 = getelementptr i64, ptr %t3760, i64 7
  store i64 %a7, ptr %t3768
  %t3769 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3760, ptr %overflow)
  %t3770 = call ptr @rt_alloc_words(i64 1)
  %t3771 = ptrtoint ptr %t3770 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_850" to i64), ptr %t3770
  %t3772 = or i64 %t3771, 4
  %t3773 = call i64 @rt_cons(i64 %a1, i64 %t3769)
  %t3774 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3774)
  %t3775 = and i64 %t3774, -8
  %t3776 = inttoptr i64 %t3775 to ptr
  %t3777 = load i64, ptr %t3776
  %t3778 = inttoptr i64 %t3777 to ptr
  %t3779 = musttail call fastcc i64 %t3778(i64 %t3774, i64 3, i64 %t3772, i64 %a0, i64 %t3773, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3779
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3780 = call ptr @rt_alloc_words(i64 1)
  %t3781 = ptrtoint ptr %t3780 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_850" to i64), ptr %t3780
  %t3782 = or i64 %t3781, 4
  %t3783 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3784 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3784)
  %t3785 = and i64 %t3784, -8
  %t3786 = inttoptr i64 %t3785 to ptr
  %t3787 = load i64, ptr %t3786
  %t3788 = inttoptr i64 %t3787 to ptr
  %t3789 = musttail call fastcc i64 %t3788(i64 %t3784, i64 3, i64 %t3782, i64 %a0, i64 %t3783, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3789
}

define fastcc i64 @"scheme.base:code_860"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3794 = icmp eq i64 %argc, 2
  br i1 %t3794, label %argok877, label %arityerr876
arityerr876:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok877:
  %t3795 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3795)
  %t3796 = and i64 %t3795, -8
  %t3797 = inttoptr i64 %t3796 to ptr
  %t3798 = load i64, ptr %t3797
  %t3799 = inttoptr i64 %t3798 to ptr
  %t3800 = call fastcc i64%t3799(i64 %t3795, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3801 = or i64 %t3800, 0
  %t3802 = and i64 %t3801, 7
  %t3803 = icmp eq i64 %t3802, 0
  br i1 %t3803, label %fixfast878, label %fixslow879
fixfast878:
  %t3804 = icmp slt i64 %t3800, 0
  %t3805 = select i1 %t3804, i64 257, i64 1
  br label %fixmerge880
fixslow879:
  %t3806 = call i64 @rt_lt(i64 %t3800, i64 0)
  br label %fixmerge880
fixmerge880:
  %t3807 = phi i64 [ %t3805, %fixfast878 ], [ %t3806, %fixslow879 ]
  %t3808 = call i64 @rt_not(i64 %t3807)
  ret i64 %t3808
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3809 = icmp sge i64 %argc, 2
  br i1 %t3809, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok882:
  %t3810 = call ptr @rt_alloc_words(i64 8)
  %t3811 = getelementptr i64, ptr %t3810, i64 0
  store i64 %a0, ptr %t3811
  %t3812 = getelementptr i64, ptr %t3810, i64 1
  store i64 %a1, ptr %t3812
  %t3813 = getelementptr i64, ptr %t3810, i64 2
  store i64 %a2, ptr %t3813
  %t3814 = getelementptr i64, ptr %t3810, i64 3
  store i64 %a3, ptr %t3814
  %t3815 = getelementptr i64, ptr %t3810, i64 4
  store i64 %a4, ptr %t3815
  %t3816 = getelementptr i64, ptr %t3810, i64 5
  store i64 %a5, ptr %t3816
  %t3817 = getelementptr i64, ptr %t3810, i64 6
  store i64 %a6, ptr %t3817
  %t3818 = getelementptr i64, ptr %t3810, i64 7
  store i64 %a7, ptr %t3818
  %t3819 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3810, ptr %overflow)
  %t3820 = call ptr @rt_alloc_words(i64 1)
  %t3821 = ptrtoint ptr %t3820 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_860" to i64), ptr %t3820
  %t3822 = or i64 %t3821, 4
  %t3823 = call i64 @rt_cons(i64 %a1, i64 %t3819)
  %t3824 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3824)
  %t3825 = and i64 %t3824, -8
  %t3826 = inttoptr i64 %t3825 to ptr
  %t3827 = load i64, ptr %t3826
  %t3828 = inttoptr i64 %t3827 to ptr
  %t3829 = musttail call fastcc i64 %t3828(i64 %t3824, i64 3, i64 %t3822, i64 %a0, i64 %t3823, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3829
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3830 = call ptr @rt_alloc_words(i64 1)
  %t3831 = ptrtoint ptr %t3830 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_860" to i64), ptr %t3830
  %t3832 = or i64 %t3831, 4
  %t3833 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3834 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3834)
  %t3835 = and i64 %t3834, -8
  %t3836 = inttoptr i64 %t3835 to ptr
  %t3837 = load i64, ptr %t3836
  %t3838 = inttoptr i64 %t3837 to ptr
  %t3839 = musttail call fastcc i64 %t3838(i64 %t3834, i64 3, i64 %t3832, i64 %a0, i64 %t3833, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3839
}

define fastcc i64 @"scheme.base:code_873"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3844 = icmp eq i64 %argc, 2
  br i1 %t3844, label %argok884, label %arityerr883
arityerr883:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok884:
  %t3845 = and i64 %self, -8
  %t3846 = inttoptr i64 %t3845 to ptr
  %t3847 = getelementptr i64, ptr %t3846, i64 1
  %t3848 = load i64, ptr %t3847
  %t3849 = or i64 %a0, %t3848
  %t3850 = and i64 %t3849, 7
  %t3851 = icmp eq i64 %t3850, 0
  br i1 %t3851, label %fixfast885, label %fixslow886
fixfast885:
  %t3852 = icmp slt i64 %a0, %t3848
  %t3853 = select i1 %t3852, i64 257, i64 1
  br label %fixmerge887
fixslow886:
  %t3854 = call i64 @rt_lt(i64 %a0, i64 %t3848)
  br label %fixmerge887
fixmerge887:
  %t3855 = phi i64 [ %t3853, %fixfast885 ], [ %t3854, %fixslow886 ]
  %t3856 = icmp ne i64 %t3855, 1
  br i1 %t3856, label %then888, label %else889
then888:
  ret i64 %a1
else889:
  %t3857 = or i64 %a0, 8
  %t3858 = and i64 %t3857, 7
  %t3859 = icmp eq i64 %t3858, 0
  br i1 %t3859, label %fixfast890, label %fixslow891
fixfast890:
  %t3860 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3861 = extractvalue {i64, i1} %t3860, 0
  %t3862 = extractvalue {i64, i1} %t3860, 1
  br i1 %t3862, label %fixslow891, label %fixmerge892
fixslow891:
  %t3863 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge892
fixmerge892:
  %t3864 = phi i64 [ %t3861, %fixfast890 ], [ %t3863, %fixslow891 ]
  %t3865 = and i64 %self, -8
  %t3866 = inttoptr i64 %t3865 to ptr
  %t3867 = getelementptr i64, ptr %t3866, i64 3
  %t3868 = load i64, ptr %t3867
  %t3869 = call i64 @rt_vector_ref(i64 %t3868, i64 %a0)
  %t3870 = call i64 @rt_cons(i64 %t3869, i64 %a1)
  %t3871 = musttail call fastcc i64 @"scheme.base:code_873"(i64 %self, i64 2, i64 %t3864, i64 %t3870, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3871
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3872 = icmp sge i64 %argc, 1
  br i1 %t3872, label %argok894, label %arityerr893
arityerr893:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok894:
  %t3873 = call ptr @rt_alloc_words(i64 8)
  %t3874 = getelementptr i64, ptr %t3873, i64 0
  store i64 %a0, ptr %t3874
  %t3875 = getelementptr i64, ptr %t3873, i64 1
  store i64 %a1, ptr %t3875
  %t3876 = getelementptr i64, ptr %t3873, i64 2
  store i64 %a2, ptr %t3876
  %t3877 = getelementptr i64, ptr %t3873, i64 3
  store i64 %a3, ptr %t3877
  %t3878 = getelementptr i64, ptr %t3873, i64 4
  store i64 %a4, ptr %t3878
  %t3879 = getelementptr i64, ptr %t3873, i64 5
  store i64 %a5, ptr %t3879
  %t3880 = getelementptr i64, ptr %t3873, i64 6
  store i64 %a6, ptr %t3880
  %t3881 = getelementptr i64, ptr %t3873, i64 7
  store i64 %a7, ptr %t3881
  %t3882 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3873, ptr %overflow)
  %t3883 = call i64 @rt_vector_length(i64 %a0)
  %t3884 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3884)
  %t3885 = and i64 %t3884, -8
  %t3886 = inttoptr i64 %t3885 to ptr
  %t3887 = load i64, ptr %t3886
  %t3888 = inttoptr i64 %t3887 to ptr
  %t3889 = call fastcc i64%t3888(i64 %t3884, i64 1, i64 %t3882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3890 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3890)
  %t3891 = and i64 %t3890, -8
  %t3892 = inttoptr i64 %t3891 to ptr
  %t3893 = load i64, ptr %t3892
  %t3894 = inttoptr i64 %t3893 to ptr
  %t3895 = call fastcc i64%t3894(i64 %t3890, i64 2, i64 %t3882, i64 %t3883, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3896 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3897 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3897)
  %t3898 = and i64 %t3897, -8
  %t3899 = inttoptr i64 %t3898 to ptr
  %t3900 = load i64, ptr %t3899
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = call fastcc i64%t3901(i64 %t3897, i64 4, i64 %t3896, i64 %t3889, i64 %t3895, i64 %t3883, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3903 = call ptr @rt_alloc_words(i64 4)
  %t3904 = ptrtoint ptr %t3903 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_873" to i64), ptr %t3903
  %t3905 = or i64 %t3904, 4
  %t3906 = getelementptr i64, ptr %t3903, i64 1
  store i64 %t3889, ptr %t3906
  %t3907 = getelementptr i64, ptr %t3903, i64 2
  store i64 %t3905, ptr %t3907
  %t3908 = getelementptr i64, ptr %t3903, i64 3
  store i64 %a0, ptr %t3908
  %t3909 = or i64 %t3895, 8
  %t3910 = and i64 %t3909, 7
  %t3911 = icmp eq i64 %t3910, 0
  br i1 %t3911, label %fixfast895, label %fixslow896
fixfast895:
  %t3912 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3895, i64 8)
  %t3913 = extractvalue {i64, i1} %t3912, 0
  %t3914 = extractvalue {i64, i1} %t3912, 1
  br i1 %t3914, label %fixslow896, label %fixmerge897
fixslow896:
  %t3915 = call i64 @rt_sub(i64 %t3895, i64 8)
  br label %fixmerge897
fixmerge897:
  %t3916 = phi i64 [ %t3913, %fixfast895 ], [ %t3915, %fixslow896 ]
  %t3917 = musttail call fastcc i64 @"scheme.base:code_873"(i64 %t3905, i64 2, i64 %t3916, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3917
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3918 = call i64 @rt_vector_length(i64 %a0)
  %t3919 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3919)
  %t3920 = and i64 %t3919, -8
  %t3921 = inttoptr i64 %t3920 to ptr
  %t3922 = load i64, ptr %t3921
  %t3923 = inttoptr i64 %t3922 to ptr
  %t3924 = call fastcc i64%t3923(i64 %t3919, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3925 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3925)
  %t3926 = and i64 %t3925, -8
  %t3927 = inttoptr i64 %t3926 to ptr
  %t3928 = load i64, ptr %t3927
  %t3929 = inttoptr i64 %t3928 to ptr
  %t3930 = call fastcc i64%t3929(i64 %t3925, i64 2, i64 2, i64 %t3918, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3931 = call i64 @rt_intern(ptr @.str.sym.34)
  %t3932 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3932)
  %t3933 = and i64 %t3932, -8
  %t3934 = inttoptr i64 %t3933 to ptr
  %t3935 = load i64, ptr %t3934
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = call fastcc i64%t3936(i64 %t3932, i64 4, i64 %t3931, i64 %t3924, i64 %t3930, i64 %t3918, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3938 = call ptr @rt_alloc_words(i64 4)
  %t3939 = ptrtoint ptr %t3938 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_873" to i64), ptr %t3938
  %t3940 = or i64 %t3939, 4
  %t3941 = getelementptr i64, ptr %t3938, i64 1
  store i64 %t3924, ptr %t3941
  %t3942 = getelementptr i64, ptr %t3938, i64 2
  store i64 %t3940, ptr %t3942
  %t3943 = getelementptr i64, ptr %t3938, i64 3
  store i64 %a0, ptr %t3943
  %t3944 = or i64 %t3930, 8
  %t3945 = and i64 %t3944, 7
  %t3946 = icmp eq i64 %t3945, 0
  br i1 %t3946, label %fixfast898, label %fixslow899
fixfast898:
  %t3947 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3930, i64 8)
  %t3948 = extractvalue {i64, i1} %t3947, 0
  %t3949 = extractvalue {i64, i1} %t3947, 1
  br i1 %t3949, label %fixslow899, label %fixmerge900
fixslow899:
  %t3950 = call i64 @rt_sub(i64 %t3930, i64 8)
  br label %fixmerge900
fixmerge900:
  %t3951 = phi i64 [ %t3948, %fixfast898 ], [ %t3950, %fixslow899 ]
  %t3952 = musttail call fastcc i64 @"scheme.base:code_873"(i64 %t3940, i64 2, i64 %t3951, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3952
}

define fastcc i64 @"scheme.base:code_886"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3957 = icmp eq i64 %argc, 1
  br i1 %t3957, label %argok902, label %arityerr901
arityerr901:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok902:
  %t3958 = and i64 %self, -8
  %t3959 = inttoptr i64 %t3958 to ptr
  %t3960 = getelementptr i64, ptr %t3959, i64 1
  %t3961 = load i64, ptr %t3960
  %t3962 = or i64 %a0, %t3961
  %t3963 = and i64 %t3962, 7
  %t3964 = icmp eq i64 %t3963, 0
  br i1 %t3964, label %fixfast903, label %fixslow904
fixfast903:
  %t3965 = icmp eq i64 %a0, %t3961
  %t3966 = select i1 %t3965, i64 257, i64 1
  br label %fixmerge905
fixslow904:
  %t3967 = call i64 @rt_num_eq(i64 %a0, i64 %t3961)
  br label %fixmerge905
fixmerge905:
  %t3968 = phi i64 [ %t3966, %fixfast903 ], [ %t3967, %fixslow904 ]
  %t3969 = icmp ne i64 %t3968, 1
  br i1 %t3969, label %then906, label %else907
then906:
  %t3970 = and i64 %self, -8
  %t3971 = inttoptr i64 %t3970 to ptr
  %t3972 = getelementptr i64, ptr %t3971, i64 2
  %t3973 = load i64, ptr %t3972
  ret i64 %t3973
else907:
  %t3974 = and i64 %self, -8
  %t3975 = inttoptr i64 %t3974 to ptr
  %t3976 = getelementptr i64, ptr %t3975, i64 2
  %t3977 = load i64, ptr %t3976
  %t3978 = and i64 %self, -8
  %t3979 = inttoptr i64 %t3978 to ptr
  %t3980 = getelementptr i64, ptr %t3979, i64 3
  %t3981 = load i64, ptr %t3980
  %t3982 = or i64 %a0, %t3981
  %t3983 = and i64 %t3982, 7
  %t3984 = icmp eq i64 %t3983, 0
  br i1 %t3984, label %fixfast908, label %fixslow909
fixfast908:
  %t3985 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3981)
  %t3986 = extractvalue {i64, i1} %t3985, 0
  %t3987 = extractvalue {i64, i1} %t3985, 1
  br i1 %t3987, label %fixslow909, label %fixmerge910
fixslow909:
  %t3988 = call i64 @rt_sub(i64 %a0, i64 %t3981)
  br label %fixmerge910
fixmerge910:
  %t3989 = phi i64 [ %t3986, %fixfast908 ], [ %t3988, %fixslow909 ]
  %t3990 = and i64 %self, -8
  %t3991 = inttoptr i64 %t3990 to ptr
  %t3992 = getelementptr i64, ptr %t3991, i64 4
  %t3993 = load i64, ptr %t3992
  %t3994 = call i64 @rt_vector_ref(i64 %t3993, i64 %a0)
  %t3995 = call i64 @rt_vector_set(i64 %t3977, i64 %t3989, i64 %t3994)
  %t3996 = or i64 %a0, 8
  %t3997 = and i64 %t3996, 7
  %t3998 = icmp eq i64 %t3997, 0
  br i1 %t3998, label %fixfast911, label %fixslow912
fixfast911:
  %t3999 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4000 = extractvalue {i64, i1} %t3999, 0
  %t4001 = extractvalue {i64, i1} %t3999, 1
  br i1 %t4001, label %fixslow912, label %fixmerge913
fixslow912:
  %t4002 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge913
fixmerge913:
  %t4003 = phi i64 [ %t4000, %fixfast911 ], [ %t4002, %fixslow912 ]
  %t4004 = musttail call fastcc i64 @"scheme.base:code_886"(i64 %self, i64 1, i64 %t4003, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4004
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4005 = icmp sge i64 %argc, 1
  br i1 %t4005, label %argok915, label %arityerr914
arityerr914:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok915:
  %t4006 = call ptr @rt_alloc_words(i64 8)
  %t4007 = getelementptr i64, ptr %t4006, i64 0
  store i64 %a0, ptr %t4007
  %t4008 = getelementptr i64, ptr %t4006, i64 1
  store i64 %a1, ptr %t4008
  %t4009 = getelementptr i64, ptr %t4006, i64 2
  store i64 %a2, ptr %t4009
  %t4010 = getelementptr i64, ptr %t4006, i64 3
  store i64 %a3, ptr %t4010
  %t4011 = getelementptr i64, ptr %t4006, i64 4
  store i64 %a4, ptr %t4011
  %t4012 = getelementptr i64, ptr %t4006, i64 5
  store i64 %a5, ptr %t4012
  %t4013 = getelementptr i64, ptr %t4006, i64 6
  store i64 %a6, ptr %t4013
  %t4014 = getelementptr i64, ptr %t4006, i64 7
  store i64 %a7, ptr %t4014
  %t4015 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4006, ptr %overflow)
  %t4016 = call i64 @rt_vector_length(i64 %a0)
  %t4017 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4017)
  %t4018 = and i64 %t4017, -8
  %t4019 = inttoptr i64 %t4018 to ptr
  %t4020 = load i64, ptr %t4019
  %t4021 = inttoptr i64 %t4020 to ptr
  %t4022 = call fastcc i64%t4021(i64 %t4017, i64 1, i64 %t4015, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4023 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4023)
  %t4024 = and i64 %t4023, -8
  %t4025 = inttoptr i64 %t4024 to ptr
  %t4026 = load i64, ptr %t4025
  %t4027 = inttoptr i64 %t4026 to ptr
  %t4028 = call fastcc i64%t4027(i64 %t4023, i64 2, i64 %t4015, i64 %t4016, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4029 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4030 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4030)
  %t4031 = and i64 %t4030, -8
  %t4032 = inttoptr i64 %t4031 to ptr
  %t4033 = load i64, ptr %t4032
  %t4034 = inttoptr i64 %t4033 to ptr
  %t4035 = call fastcc i64%t4034(i64 %t4030, i64 4, i64 %t4029, i64 %t4022, i64 %t4028, i64 %t4016, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4036 = or i64 %t4028, %t4022
  %t4037 = and i64 %t4036, 7
  %t4038 = icmp eq i64 %t4037, 0
  br i1 %t4038, label %fixfast916, label %fixslow917
fixfast916:
  %t4039 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4028, i64 %t4022)
  %t4040 = extractvalue {i64, i1} %t4039, 0
  %t4041 = extractvalue {i64, i1} %t4039, 1
  br i1 %t4041, label %fixslow917, label %fixmerge918
fixslow917:
  %t4042 = call i64 @rt_sub(i64 %t4028, i64 %t4022)
  br label %fixmerge918
fixmerge918:
  %t4043 = phi i64 [ %t4040, %fixfast916 ], [ %t4042, %fixslow917 ]
  %t4044 = call i64 @rt_make_vector(i64 %t4043, i64 0)
  %t4045 = call ptr @rt_alloc_words(i64 6)
  %t4046 = ptrtoint ptr %t4045 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_886" to i64), ptr %t4045
  %t4047 = or i64 %t4046, 4
  %t4048 = getelementptr i64, ptr %t4045, i64 1
  store i64 %t4028, ptr %t4048
  %t4049 = getelementptr i64, ptr %t4045, i64 2
  store i64 %t4044, ptr %t4049
  %t4050 = getelementptr i64, ptr %t4045, i64 3
  store i64 %t4022, ptr %t4050
  %t4051 = getelementptr i64, ptr %t4045, i64 4
  store i64 %a0, ptr %t4051
  %t4052 = getelementptr i64, ptr %t4045, i64 5
  store i64 %t4047, ptr %t4052
  %t4053 = musttail call fastcc i64 @"scheme.base:code_886"(i64 %t4047, i64 1, i64 %t4022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4053
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4054 = call i64 @rt_vector_length(i64 %a0)
  %t4055 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4055)
  %t4056 = and i64 %t4055, -8
  %t4057 = inttoptr i64 %t4056 to ptr
  %t4058 = load i64, ptr %t4057
  %t4059 = inttoptr i64 %t4058 to ptr
  %t4060 = call fastcc i64%t4059(i64 %t4055, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4061 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4061)
  %t4062 = and i64 %t4061, -8
  %t4063 = inttoptr i64 %t4062 to ptr
  %t4064 = load i64, ptr %t4063
  %t4065 = inttoptr i64 %t4064 to ptr
  %t4066 = call fastcc i64%t4065(i64 %t4061, i64 2, i64 2, i64 %t4054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4067 = call i64 @rt_intern(ptr @.str.sym.35)
  %t4068 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4068)
  %t4069 = and i64 %t4068, -8
  %t4070 = inttoptr i64 %t4069 to ptr
  %t4071 = load i64, ptr %t4070
  %t4072 = inttoptr i64 %t4071 to ptr
  %t4073 = call fastcc i64%t4072(i64 %t4068, i64 4, i64 %t4067, i64 %t4060, i64 %t4066, i64 %t4054, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4074 = or i64 %t4066, %t4060
  %t4075 = and i64 %t4074, 7
  %t4076 = icmp eq i64 %t4075, 0
  br i1 %t4076, label %fixfast919, label %fixslow920
fixfast919:
  %t4077 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4066, i64 %t4060)
  %t4078 = extractvalue {i64, i1} %t4077, 0
  %t4079 = extractvalue {i64, i1} %t4077, 1
  br i1 %t4079, label %fixslow920, label %fixmerge921
fixslow920:
  %t4080 = call i64 @rt_sub(i64 %t4066, i64 %t4060)
  br label %fixmerge921
fixmerge921:
  %t4081 = phi i64 [ %t4078, %fixfast919 ], [ %t4080, %fixslow920 ]
  %t4082 = call i64 @rt_make_vector(i64 %t4081, i64 0)
  %t4083 = call ptr @rt_alloc_words(i64 6)
  %t4084 = ptrtoint ptr %t4083 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_886" to i64), ptr %t4083
  %t4085 = or i64 %t4084, 4
  %t4086 = getelementptr i64, ptr %t4083, i64 1
  store i64 %t4066, ptr %t4086
  %t4087 = getelementptr i64, ptr %t4083, i64 2
  store i64 %t4082, ptr %t4087
  %t4088 = getelementptr i64, ptr %t4083, i64 3
  store i64 %t4060, ptr %t4088
  %t4089 = getelementptr i64, ptr %t4083, i64 4
  store i64 %a0, ptr %t4089
  %t4090 = getelementptr i64, ptr %t4083, i64 5
  store i64 %t4085, ptr %t4090
  %t4091 = musttail call fastcc i64 @"scheme.base:code_886"(i64 %t4085, i64 1, i64 %t4060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4091
}

define fastcc i64 @"scheme.base:code_902"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4096 = icmp eq i64 %argc, 1
  br i1 %t4096, label %argok923, label %arityerr922
arityerr922:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok923:
  %t4097 = and i64 %self, -8
  %t4098 = inttoptr i64 %t4097 to ptr
  %t4099 = getelementptr i64, ptr %t4098, i64 1
  %t4100 = load i64, ptr %t4099
  %t4101 = or i64 %a0, %t4100
  %t4102 = and i64 %t4101, 7
  %t4103 = icmp eq i64 %t4102, 0
  br i1 %t4103, label %fixfast924, label %fixslow925
fixfast924:
  %t4104 = icmp eq i64 %a0, %t4100
  %t4105 = select i1 %t4104, i64 257, i64 1
  br label %fixmerge926
fixslow925:
  %t4106 = call i64 @rt_num_eq(i64 %a0, i64 %t4100)
  br label %fixmerge926
fixmerge926:
  %t4107 = phi i64 [ %t4105, %fixfast924 ], [ %t4106, %fixslow925 ]
  %t4108 = icmp ne i64 %t4107, 1
  br i1 %t4108, label %then927, label %else928
then927:
  %t4109 = and i64 %self, -8
  %t4110 = inttoptr i64 %t4109 to ptr
  %t4111 = getelementptr i64, ptr %t4110, i64 3
  %t4112 = load i64, ptr %t4111
  %t4113 = call i64 @rt_cdr(i64 %t4112)
  %t4114 = and i64 %self, -8
  %t4115 = inttoptr i64 %t4114 to ptr
  %t4116 = getelementptr i64, ptr %t4115, i64 4
  %t4117 = load i64, ptr %t4116
  %t4118 = and i64 %self, -8
  %t4119 = inttoptr i64 %t4118 to ptr
  %t4120 = getelementptr i64, ptr %t4119, i64 1
  %t4121 = load i64, ptr %t4120
  %t4122 = or i64 %t4117, %t4121
  %t4123 = and i64 %t4122, 7
  %t4124 = icmp eq i64 %t4123, 0
  br i1 %t4124, label %fixfast929, label %fixslow930
fixfast929:
  %t4125 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4117, i64 %t4121)
  %t4126 = extractvalue {i64, i1} %t4125, 0
  %t4127 = extractvalue {i64, i1} %t4125, 1
  br i1 %t4127, label %fixslow930, label %fixmerge931
fixslow930:
  %t4128 = call i64 @rt_add(i64 %t4117, i64 %t4121)
  br label %fixmerge931
fixmerge931:
  %t4129 = phi i64 [ %t4126, %fixfast929 ], [ %t4128, %fixslow930 ]
  %t4130 = and i64 %self, -8
  %t4131 = inttoptr i64 %t4130 to ptr
  %t4132 = getelementptr i64, ptr %t4131, i64 2
  %t4133 = load i64, ptr %t4132
  %t4134 = musttail call fastcc i64 @"scheme.base:code_900"(i64 %t4133, i64 2, i64 %t4113, i64 %t4129, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4134
else928:
  %t4135 = and i64 %self, -8
  %t4136 = inttoptr i64 %t4135 to ptr
  %t4137 = getelementptr i64, ptr %t4136, i64 5
  %t4138 = load i64, ptr %t4137
  %t4139 = and i64 %self, -8
  %t4140 = inttoptr i64 %t4139 to ptr
  %t4141 = getelementptr i64, ptr %t4140, i64 4
  %t4142 = load i64, ptr %t4141
  %t4143 = or i64 %t4142, %a0
  %t4144 = and i64 %t4143, 7
  %t4145 = icmp eq i64 %t4144, 0
  br i1 %t4145, label %fixfast932, label %fixslow933
fixfast932:
  %t4146 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4142, i64 %a0)
  %t4147 = extractvalue {i64, i1} %t4146, 0
  %t4148 = extractvalue {i64, i1} %t4146, 1
  br i1 %t4148, label %fixslow933, label %fixmerge934
fixslow933:
  %t4149 = call i64 @rt_add(i64 %t4142, i64 %a0)
  br label %fixmerge934
fixmerge934:
  %t4150 = phi i64 [ %t4147, %fixfast932 ], [ %t4149, %fixslow933 ]
  %t4151 = and i64 %self, -8
  %t4152 = inttoptr i64 %t4151 to ptr
  %t4153 = getelementptr i64, ptr %t4152, i64 6
  %t4154 = load i64, ptr %t4153
  %t4155 = call i64 @rt_vector_ref(i64 %t4154, i64 %a0)
  %t4156 = call i64 @rt_vector_set(i64 %t4138, i64 %t4150, i64 %t4155)
  %t4157 = or i64 %a0, 8
  %t4158 = and i64 %t4157, 7
  %t4159 = icmp eq i64 %t4158, 0
  br i1 %t4159, label %fixfast935, label %fixslow936
fixfast935:
  %t4160 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4161 = extractvalue {i64, i1} %t4160, 0
  %t4162 = extractvalue {i64, i1} %t4160, 1
  br i1 %t4162, label %fixslow936, label %fixmerge937
fixslow936:
  %t4163 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge937
fixmerge937:
  %t4164 = phi i64 [ %t4161, %fixfast935 ], [ %t4163, %fixslow936 ]
  %t4165 = musttail call fastcc i64 @"scheme.base:code_902"(i64 %self, i64 1, i64 %t4164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4165
}

define fastcc i64 @"scheme.base:code_900"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4166 = icmp eq i64 %argc, 2
  br i1 %t4166, label %argok939, label %arityerr938
arityerr938:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok939:
  %t4167 = call i64 @rt_null_p(i64 %a0)
  %t4168 = icmp ne i64 %t4167, 1
  br i1 %t4168, label %then940, label %else941
then940:
  %t4169 = and i64 %self, -8
  %t4170 = inttoptr i64 %t4169 to ptr
  %t4171 = getelementptr i64, ptr %t4170, i64 1
  %t4172 = load i64, ptr %t4171
  ret i64 %t4172
else941:
  %t4173 = call i64 @rt_car(i64 %a0)
  %t4174 = call i64 @rt_vector_length(i64 %t4173)
  %t4175 = call ptr @rt_alloc_words(i64 8)
  %t4176 = ptrtoint ptr %t4175 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_902" to i64), ptr %t4175
  %t4177 = or i64 %t4176, 4
  %t4178 = getelementptr i64, ptr %t4175, i64 1
  store i64 %t4174, ptr %t4178
  %t4179 = and i64 %self, -8
  %t4180 = inttoptr i64 %t4179 to ptr
  %t4181 = getelementptr i64, ptr %t4180, i64 2
  %t4182 = load i64, ptr %t4181
  %t4183 = getelementptr i64, ptr %t4175, i64 2
  store i64 %t4182, ptr %t4183
  %t4184 = getelementptr i64, ptr %t4175, i64 3
  store i64 %a0, ptr %t4184
  %t4185 = getelementptr i64, ptr %t4175, i64 4
  store i64 %a1, ptr %t4185
  %t4186 = and i64 %self, -8
  %t4187 = inttoptr i64 %t4186 to ptr
  %t4188 = getelementptr i64, ptr %t4187, i64 1
  %t4189 = load i64, ptr %t4188
  %t4190 = getelementptr i64, ptr %t4175, i64 5
  store i64 %t4189, ptr %t4190
  %t4191 = getelementptr i64, ptr %t4175, i64 6
  store i64 %t4173, ptr %t4191
  %t4192 = getelementptr i64, ptr %t4175, i64 7
  store i64 %t4177, ptr %t4192
  %t4193 = musttail call fastcc i64 @"scheme.base:code_902"(i64 %t4177, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4193
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4194 = icmp sge i64 %argc, 0
  br i1 %t4194, label %argok943, label %arityerr942
arityerr942:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok943:
  %t4195 = call ptr @rt_alloc_words(i64 8)
  %t4196 = getelementptr i64, ptr %t4195, i64 0
  store i64 %a0, ptr %t4196
  %t4197 = getelementptr i64, ptr %t4195, i64 1
  store i64 %a1, ptr %t4197
  %t4198 = getelementptr i64, ptr %t4195, i64 2
  store i64 %a2, ptr %t4198
  %t4199 = getelementptr i64, ptr %t4195, i64 3
  store i64 %a3, ptr %t4199
  %t4200 = getelementptr i64, ptr %t4195, i64 4
  store i64 %a4, ptr %t4200
  %t4201 = getelementptr i64, ptr %t4195, i64 5
  store i64 %a5, ptr %t4201
  %t4202 = getelementptr i64, ptr %t4195, i64 6
  store i64 %a6, ptr %t4202
  %t4203 = getelementptr i64, ptr %t4195, i64 7
  store i64 %a7, ptr %t4203
  %t4204 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t4195, ptr %overflow)
  %t4205 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4205)
  %t4206 = and i64 %t4205, -8
  %t4207 = inttoptr i64 %t4206 to ptr
  %t4208 = load i64, ptr %t4207
  %t4209 = inttoptr i64 %t4208 to ptr
  %t4210 = call fastcc i64%t4209(i64 %t4205, i64 1, i64 %t4204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4211 = call i64 @rt_make_vector(i64 %t4210, i64 0)
  %t4212 = call ptr @rt_alloc_words(i64 3)
  %t4213 = ptrtoint ptr %t4212 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_900" to i64), ptr %t4212
  %t4214 = or i64 %t4213, 4
  %t4215 = getelementptr i64, ptr %t4212, i64 1
  store i64 %t4211, ptr %t4215
  %t4216 = getelementptr i64, ptr %t4212, i64 2
  store i64 %t4214, ptr %t4216
  %t4217 = musttail call fastcc i64 @"scheme.base:code_900"(i64 %t4214, i64 2, i64 %t4204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4217
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4218 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4218)
  %t4219 = and i64 %t4218, -8
  %t4220 = inttoptr i64 %t4219 to ptr
  %t4221 = load i64, ptr %t4220
  %t4222 = inttoptr i64 %t4221 to ptr
  %t4223 = call fastcc i64%t4222(i64 %t4218, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4224 = call i64 @rt_make_vector(i64 %t4223, i64 0)
  %t4225 = call ptr @rt_alloc_words(i64 3)
  %t4226 = ptrtoint ptr %t4225 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_900" to i64), ptr %t4225
  %t4227 = or i64 %t4226, 4
  %t4228 = getelementptr i64, ptr %t4225, i64 1
  store i64 %t4224, ptr %t4228
  %t4229 = getelementptr i64, ptr %t4225, i64 2
  store i64 %t4227, ptr %t4229
  %t4230 = musttail call fastcc i64 @"scheme.base:code_900"(i64 %t4227, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4230
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4235 = icmp eq i64 %argc, 1
  br i1 %t4235, label %argok945, label %arityerr944
arityerr944:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok945:
  %t4236 = call i64 @rt_null_p(i64 %a0)
  %t4237 = icmp ne i64 %t4236, 1
  br i1 %t4237, label %then946, label %else947
then946:
  ret i64 0
else947:
  %t4238 = call i64 @rt_car(i64 %a0)
  %t4239 = call i64 @rt_vector_length(i64 %t4238)
  %t4240 = call i64 @rt_cdr(i64 %a0)
  %t4241 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4241)
  %t4242 = and i64 %t4241, -8
  %t4243 = inttoptr i64 %t4242 to ptr
  %t4244 = load i64, ptr %t4243
  %t4245 = inttoptr i64 %t4244 to ptr
  %t4246 = call fastcc i64%t4245(i64 %t4241, i64 1, i64 %t4240, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4247 = or i64 %t4239, %t4246
  %t4248 = and i64 %t4247, 7
  %t4249 = icmp eq i64 %t4248, 0
  br i1 %t4249, label %fixfast948, label %fixslow949
fixfast948:
  %t4250 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4239, i64 %t4246)
  %t4251 = extractvalue {i64, i1} %t4250, 0
  %t4252 = extractvalue {i64, i1} %t4250, 1
  br i1 %t4252, label %fixslow949, label %fixmerge950
fixslow949:
  %t4253 = call i64 @rt_add(i64 %t4239, i64 %t4246)
  br label %fixmerge950
fixmerge950:
  %t4254 = phi i64 [ %t4251, %fixfast948 ], [ %t4253, %fixslow949 ]
  ret i64 %t4254
}

define fastcc i64 @"scheme.base:code_917"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4259 = icmp eq i64 %argc, 1
  br i1 %t4259, label %argok952, label %arityerr951
arityerr951:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok952:
  %t4260 = and i64 %self, -8
  %t4261 = inttoptr i64 %t4260 to ptr
  %t4262 = getelementptr i64, ptr %t4261, i64 1
  %t4263 = load i64, ptr %t4262
  %t4264 = or i64 %a0, %t4263
  %t4265 = and i64 %t4264, 7
  %t4266 = icmp eq i64 %t4265, 0
  br i1 %t4266, label %fixfast953, label %fixslow954
fixfast953:
  %t4267 = icmp eq i64 %a0, %t4263
  %t4268 = select i1 %t4267, i64 257, i64 1
  br label %fixmerge955
fixslow954:
  %t4269 = call i64 @rt_num_eq(i64 %a0, i64 %t4263)
  br label %fixmerge955
fixmerge955:
  %t4270 = phi i64 [ %t4268, %fixfast953 ], [ %t4269, %fixslow954 ]
  %t4271 = icmp ne i64 %t4270, 1
  br i1 %t4271, label %then956, label %else957
then956:
  %t4272 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4272)
  %t4273 = and i64 %t4272, -8
  %t4274 = inttoptr i64 %t4273 to ptr
  %t4275 = load i64, ptr %t4274
  %t4276 = inttoptr i64 %t4275 to ptr
  %t4277 = musttail call fastcc i64 %t4276(i64 %t4272, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4277
else957:
  %t4278 = and i64 %self, -8
  %t4279 = inttoptr i64 %t4278 to ptr
  %t4280 = getelementptr i64, ptr %t4279, i64 2
  %t4281 = load i64, ptr %t4280
  %t4282 = and i64 %self, -8
  %t4283 = inttoptr i64 %t4282 to ptr
  %t4284 = getelementptr i64, ptr %t4283, i64 3
  %t4285 = load i64, ptr %t4284
  %t4286 = call i64 @rt_vector_set(i64 %t4281, i64 %a0, i64 %t4285)
  %t4287 = or i64 %a0, 8
  %t4288 = and i64 %t4287, 7
  %t4289 = icmp eq i64 %t4288, 0
  br i1 %t4289, label %fixfast958, label %fixslow959
fixfast958:
  %t4290 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4291 = extractvalue {i64, i1} %t4290, 0
  %t4292 = extractvalue {i64, i1} %t4290, 1
  br i1 %t4292, label %fixslow959, label %fixmerge960
fixslow959:
  %t4293 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge960
fixmerge960:
  %t4294 = phi i64 [ %t4291, %fixfast958 ], [ %t4293, %fixslow959 ]
  %t4295 = musttail call fastcc i64 @"scheme.base:code_917"(i64 %self, i64 1, i64 %t4294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4295
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4296 = icmp sge i64 %argc, 2
  br i1 %t4296, label %argok962, label %arityerr961
arityerr961:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok962:
  %t4297 = call ptr @rt_alloc_words(i64 8)
  %t4298 = getelementptr i64, ptr %t4297, i64 0
  store i64 %a0, ptr %t4298
  %t4299 = getelementptr i64, ptr %t4297, i64 1
  store i64 %a1, ptr %t4299
  %t4300 = getelementptr i64, ptr %t4297, i64 2
  store i64 %a2, ptr %t4300
  %t4301 = getelementptr i64, ptr %t4297, i64 3
  store i64 %a3, ptr %t4301
  %t4302 = getelementptr i64, ptr %t4297, i64 4
  store i64 %a4, ptr %t4302
  %t4303 = getelementptr i64, ptr %t4297, i64 5
  store i64 %a5, ptr %t4303
  %t4304 = getelementptr i64, ptr %t4297, i64 6
  store i64 %a6, ptr %t4304
  %t4305 = getelementptr i64, ptr %t4297, i64 7
  store i64 %a7, ptr %t4305
  %t4306 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4297, ptr %overflow)
  %t4307 = call i64 @rt_vector_length(i64 %a0)
  %t4308 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4308)
  %t4309 = and i64 %t4308, -8
  %t4310 = inttoptr i64 %t4309 to ptr
  %t4311 = load i64, ptr %t4310
  %t4312 = inttoptr i64 %t4311 to ptr
  %t4313 = call fastcc i64%t4312(i64 %t4308, i64 1, i64 %t4306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4314 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4314)
  %t4315 = and i64 %t4314, -8
  %t4316 = inttoptr i64 %t4315 to ptr
  %t4317 = load i64, ptr %t4316
  %t4318 = inttoptr i64 %t4317 to ptr
  %t4319 = call fastcc i64%t4318(i64 %t4314, i64 2, i64 %t4306, i64 %t4307, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4320 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4321 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4321)
  %t4322 = and i64 %t4321, -8
  %t4323 = inttoptr i64 %t4322 to ptr
  %t4324 = load i64, ptr %t4323
  %t4325 = inttoptr i64 %t4324 to ptr
  %t4326 = call fastcc i64%t4325(i64 %t4321, i64 4, i64 %t4320, i64 %t4313, i64 %t4319, i64 %t4307, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4327 = call ptr @rt_alloc_words(i64 5)
  %t4328 = ptrtoint ptr %t4327 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_917" to i64), ptr %t4327
  %t4329 = or i64 %t4328, 4
  %t4330 = getelementptr i64, ptr %t4327, i64 1
  store i64 %t4319, ptr %t4330
  %t4331 = getelementptr i64, ptr %t4327, i64 2
  store i64 %a0, ptr %t4331
  %t4332 = getelementptr i64, ptr %t4327, i64 3
  store i64 %a1, ptr %t4332
  %t4333 = getelementptr i64, ptr %t4327, i64 4
  store i64 %t4329, ptr %t4333
  %t4334 = musttail call fastcc i64 @"scheme.base:code_917"(i64 %t4329, i64 1, i64 %t4313, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4334
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4335 = call i64 @rt_vector_length(i64 %a0)
  %t4336 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4336)
  %t4337 = and i64 %t4336, -8
  %t4338 = inttoptr i64 %t4337 to ptr
  %t4339 = load i64, ptr %t4338
  %t4340 = inttoptr i64 %t4339 to ptr
  %t4341 = call fastcc i64%t4340(i64 %t4336, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4342 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4342)
  %t4343 = and i64 %t4342, -8
  %t4344 = inttoptr i64 %t4343 to ptr
  %t4345 = load i64, ptr %t4344
  %t4346 = inttoptr i64 %t4345 to ptr
  %t4347 = call fastcc i64%t4346(i64 %t4342, i64 2, i64 2, i64 %t4335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4348 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4349 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4349)
  %t4350 = and i64 %t4349, -8
  %t4351 = inttoptr i64 %t4350 to ptr
  %t4352 = load i64, ptr %t4351
  %t4353 = inttoptr i64 %t4352 to ptr
  %t4354 = call fastcc i64%t4353(i64 %t4349, i64 4, i64 %t4348, i64 %t4341, i64 %t4347, i64 %t4335, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4355 = call ptr @rt_alloc_words(i64 5)
  %t4356 = ptrtoint ptr %t4355 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_917" to i64), ptr %t4355
  %t4357 = or i64 %t4356, 4
  %t4358 = getelementptr i64, ptr %t4355, i64 1
  store i64 %t4347, ptr %t4358
  %t4359 = getelementptr i64, ptr %t4355, i64 2
  store i64 %a0, ptr %t4359
  %t4360 = getelementptr i64, ptr %t4355, i64 3
  store i64 %a1, ptr %t4360
  %t4361 = getelementptr i64, ptr %t4355, i64 4
  store i64 %t4357, ptr %t4361
  %t4362 = musttail call fastcc i64 @"scheme.base:code_917"(i64 %t4357, i64 1, i64 %t4341, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4362
}

define fastcc i64 @"scheme.base:code_937"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4367 = icmp eq i64 %argc, 1
  br i1 %t4367, label %argok964, label %arityerr963
arityerr963:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok964:
  %t4368 = or i64 %a0, 0
  %t4369 = and i64 %t4368, 7
  %t4370 = icmp eq i64 %t4369, 0
  br i1 %t4370, label %fixfast965, label %fixslow966
fixfast965:
  %t4371 = icmp slt i64 %a0, 0
  %t4372 = select i1 %t4371, i64 257, i64 1
  br label %fixmerge967
fixslow966:
  %t4373 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge967
fixmerge967:
  %t4374 = phi i64 [ %t4372, %fixfast965 ], [ %t4373, %fixslow966 ]
  %t4375 = icmp ne i64 %t4374, 1
  br i1 %t4375, label %then968, label %else969
then968:
  %t4376 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4376)
  %t4377 = and i64 %t4376, -8
  %t4378 = inttoptr i64 %t4377 to ptr
  %t4379 = load i64, ptr %t4378
  %t4380 = inttoptr i64 %t4379 to ptr
  %t4381 = musttail call fastcc i64 %t4380(i64 %t4376, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4381
else969:
  %t4382 = and i64 %self, -8
  %t4383 = inttoptr i64 %t4382 to ptr
  %t4384 = getelementptr i64, ptr %t4383, i64 1
  %t4385 = load i64, ptr %t4384
  %t4386 = and i64 %self, -8
  %t4387 = inttoptr i64 %t4386 to ptr
  %t4388 = getelementptr i64, ptr %t4387, i64 2
  %t4389 = load i64, ptr %t4388
  %t4390 = or i64 %t4389, %a0
  %t4391 = and i64 %t4390, 7
  %t4392 = icmp eq i64 %t4391, 0
  br i1 %t4392, label %fixfast970, label %fixslow971
fixfast970:
  %t4393 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4389, i64 %a0)
  %t4394 = extractvalue {i64, i1} %t4393, 0
  %t4395 = extractvalue {i64, i1} %t4393, 1
  br i1 %t4395, label %fixslow971, label %fixmerge972
fixslow971:
  %t4396 = call i64 @rt_add(i64 %t4389, i64 %a0)
  br label %fixmerge972
fixmerge972:
  %t4397 = phi i64 [ %t4394, %fixfast970 ], [ %t4396, %fixslow971 ]
  %t4398 = and i64 %self, -8
  %t4399 = inttoptr i64 %t4398 to ptr
  %t4400 = getelementptr i64, ptr %t4399, i64 3
  %t4401 = load i64, ptr %t4400
  %t4402 = and i64 %self, -8
  %t4403 = inttoptr i64 %t4402 to ptr
  %t4404 = getelementptr i64, ptr %t4403, i64 4
  %t4405 = load i64, ptr %t4404
  %t4406 = or i64 %t4405, %a0
  %t4407 = and i64 %t4406, 7
  %t4408 = icmp eq i64 %t4407, 0
  br i1 %t4408, label %fixfast973, label %fixslow974
fixfast973:
  %t4409 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4405, i64 %a0)
  %t4410 = extractvalue {i64, i1} %t4409, 0
  %t4411 = extractvalue {i64, i1} %t4409, 1
  br i1 %t4411, label %fixslow974, label %fixmerge975
fixslow974:
  %t4412 = call i64 @rt_add(i64 %t4405, i64 %a0)
  br label %fixmerge975
fixmerge975:
  %t4413 = phi i64 [ %t4410, %fixfast973 ], [ %t4412, %fixslow974 ]
  %t4414 = call i64 @rt_vector_ref(i64 %t4401, i64 %t4413)
  %t4415 = call i64 @rt_vector_set(i64 %t4385, i64 %t4397, i64 %t4414)
  %t4416 = or i64 %a0, 8
  %t4417 = and i64 %t4416, 7
  %t4418 = icmp eq i64 %t4417, 0
  br i1 %t4418, label %fixfast976, label %fixslow977
fixfast976:
  %t4419 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4420 = extractvalue {i64, i1} %t4419, 0
  %t4421 = extractvalue {i64, i1} %t4419, 1
  br i1 %t4421, label %fixslow977, label %fixmerge978
fixslow977:
  %t4422 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge978
fixmerge978:
  %t4423 = phi i64 [ %t4420, %fixfast976 ], [ %t4422, %fixslow977 ]
  %t4424 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %self, i64 1, i64 %t4423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4424
}

define fastcc i64 @"scheme.base:code_939"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4425 = icmp eq i64 %argc, 1
  br i1 %t4425, label %argok980, label %arityerr979
arityerr979:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok980:
  %t4426 = and i64 %self, -8
  %t4427 = inttoptr i64 %t4426 to ptr
  %t4428 = getelementptr i64, ptr %t4427, i64 1
  %t4429 = load i64, ptr %t4428
  %t4430 = and i64 %self, -8
  %t4431 = inttoptr i64 %t4430 to ptr
  %t4432 = getelementptr i64, ptr %t4431, i64 2
  %t4433 = load i64, ptr %t4432
  %t4434 = or i64 %t4429, %t4433
  %t4435 = and i64 %t4434, 7
  %t4436 = icmp eq i64 %t4435, 0
  br i1 %t4436, label %fixfast981, label %fixslow982
fixfast981:
  %t4437 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4429, i64 %t4433)
  %t4438 = extractvalue {i64, i1} %t4437, 0
  %t4439 = extractvalue {i64, i1} %t4437, 1
  br i1 %t4439, label %fixslow982, label %fixmerge983
fixslow982:
  %t4440 = call i64 @rt_sub(i64 %t4429, i64 %t4433)
  br label %fixmerge983
fixmerge983:
  %t4441 = phi i64 [ %t4438, %fixfast981 ], [ %t4440, %fixslow982 ]
  %t4442 = or i64 %a0, %t4441
  %t4443 = and i64 %t4442, 7
  %t4444 = icmp eq i64 %t4443, 0
  br i1 %t4444, label %fixfast984, label %fixslow985
fixfast984:
  %t4445 = icmp eq i64 %a0, %t4441
  %t4446 = select i1 %t4445, i64 257, i64 1
  br label %fixmerge986
fixslow985:
  %t4447 = call i64 @rt_num_eq(i64 %a0, i64 %t4441)
  br label %fixmerge986
fixmerge986:
  %t4448 = phi i64 [ %t4446, %fixfast984 ], [ %t4447, %fixslow985 ]
  %t4449 = icmp ne i64 %t4448, 1
  br i1 %t4449, label %then987, label %else988
then987:
  %t4450 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4450)
  %t4451 = and i64 %t4450, -8
  %t4452 = inttoptr i64 %t4451 to ptr
  %t4453 = load i64, ptr %t4452
  %t4454 = inttoptr i64 %t4453 to ptr
  %t4455 = musttail call fastcc i64 %t4454(i64 %t4450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4455
else988:
  %t4456 = and i64 %self, -8
  %t4457 = inttoptr i64 %t4456 to ptr
  %t4458 = getelementptr i64, ptr %t4457, i64 3
  %t4459 = load i64, ptr %t4458
  %t4460 = and i64 %self, -8
  %t4461 = inttoptr i64 %t4460 to ptr
  %t4462 = getelementptr i64, ptr %t4461, i64 4
  %t4463 = load i64, ptr %t4462
  %t4464 = or i64 %t4463, %a0
  %t4465 = and i64 %t4464, 7
  %t4466 = icmp eq i64 %t4465, 0
  br i1 %t4466, label %fixfast989, label %fixslow990
fixfast989:
  %t4467 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4463, i64 %a0)
  %t4468 = extractvalue {i64, i1} %t4467, 0
  %t4469 = extractvalue {i64, i1} %t4467, 1
  br i1 %t4469, label %fixslow990, label %fixmerge991
fixslow990:
  %t4470 = call i64 @rt_add(i64 %t4463, i64 %a0)
  br label %fixmerge991
fixmerge991:
  %t4471 = phi i64 [ %t4468, %fixfast989 ], [ %t4470, %fixslow990 ]
  %t4472 = and i64 %self, -8
  %t4473 = inttoptr i64 %t4472 to ptr
  %t4474 = getelementptr i64, ptr %t4473, i64 5
  %t4475 = load i64, ptr %t4474
  %t4476 = and i64 %self, -8
  %t4477 = inttoptr i64 %t4476 to ptr
  %t4478 = getelementptr i64, ptr %t4477, i64 2
  %t4479 = load i64, ptr %t4478
  %t4480 = or i64 %t4479, %a0
  %t4481 = and i64 %t4480, 7
  %t4482 = icmp eq i64 %t4481, 0
  br i1 %t4482, label %fixfast992, label %fixslow993
fixfast992:
  %t4483 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4479, i64 %a0)
  %t4484 = extractvalue {i64, i1} %t4483, 0
  %t4485 = extractvalue {i64, i1} %t4483, 1
  br i1 %t4485, label %fixslow993, label %fixmerge994
fixslow993:
  %t4486 = call i64 @rt_add(i64 %t4479, i64 %a0)
  br label %fixmerge994
fixmerge994:
  %t4487 = phi i64 [ %t4484, %fixfast992 ], [ %t4486, %fixslow993 ]
  %t4488 = call i64 @rt_vector_ref(i64 %t4475, i64 %t4487)
  %t4489 = call i64 @rt_vector_set(i64 %t4459, i64 %t4471, i64 %t4488)
  %t4490 = or i64 %a0, 8
  %t4491 = and i64 %t4490, 7
  %t4492 = icmp eq i64 %t4491, 0
  br i1 %t4492, label %fixfast995, label %fixslow996
fixfast995:
  %t4493 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4494 = extractvalue {i64, i1} %t4493, 0
  %t4495 = extractvalue {i64, i1} %t4493, 1
  br i1 %t4495, label %fixslow996, label %fixmerge997
fixslow996:
  %t4496 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge997
fixmerge997:
  %t4497 = phi i64 [ %t4494, %fixfast995 ], [ %t4496, %fixslow996 ]
  %t4498 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %self, i64 1, i64 %t4497, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4498
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4499 = icmp sge i64 %argc, 3
  br i1 %t4499, label %argok999, label %arityerr998
arityerr998:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok999:
  %t4500 = call ptr @rt_alloc_words(i64 8)
  %t4501 = getelementptr i64, ptr %t4500, i64 0
  store i64 %a0, ptr %t4501
  %t4502 = getelementptr i64, ptr %t4500, i64 1
  store i64 %a1, ptr %t4502
  %t4503 = getelementptr i64, ptr %t4500, i64 2
  store i64 %a2, ptr %t4503
  %t4504 = getelementptr i64, ptr %t4500, i64 3
  store i64 %a3, ptr %t4504
  %t4505 = getelementptr i64, ptr %t4500, i64 4
  store i64 %a4, ptr %t4505
  %t4506 = getelementptr i64, ptr %t4500, i64 5
  store i64 %a5, ptr %t4506
  %t4507 = getelementptr i64, ptr %t4500, i64 6
  store i64 %a6, ptr %t4507
  %t4508 = getelementptr i64, ptr %t4500, i64 7
  store i64 %a7, ptr %t4508
  %t4509 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4500, ptr %overflow)
  %t4510 = call i64 @rt_vector_length(i64 %a2)
  %t4511 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4511)
  %t4512 = and i64 %t4511, -8
  %t4513 = inttoptr i64 %t4512 to ptr
  %t4514 = load i64, ptr %t4513
  %t4515 = inttoptr i64 %t4514 to ptr
  %t4516 = call fastcc i64%t4515(i64 %t4511, i64 1, i64 %t4509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4517 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4517)
  %t4518 = and i64 %t4517, -8
  %t4519 = inttoptr i64 %t4518 to ptr
  %t4520 = load i64, ptr %t4519
  %t4521 = inttoptr i64 %t4520 to ptr
  %t4522 = call fastcc i64%t4521(i64 %t4517, i64 2, i64 %t4509, i64 %t4510, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4523 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4524 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4524)
  %t4525 = and i64 %t4524, -8
  %t4526 = inttoptr i64 %t4525 to ptr
  %t4527 = load i64, ptr %t4526
  %t4528 = inttoptr i64 %t4527 to ptr
  %t4529 = call fastcc i64%t4528(i64 %t4524, i64 4, i64 %t4523, i64 %t4516, i64 %t4522, i64 %t4510, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4530 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4531 = or i64 %t4522, %t4516
  %t4532 = and i64 %t4531, 7
  %t4533 = icmp eq i64 %t4532, 0
  br i1 %t4533, label %fixfast1000, label %fixslow1001
fixfast1000:
  %t4534 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4522, i64 %t4516)
  %t4535 = extractvalue {i64, i1} %t4534, 0
  %t4536 = extractvalue {i64, i1} %t4534, 1
  br i1 %t4536, label %fixslow1001, label %fixmerge1002
fixslow1001:
  %t4537 = call i64 @rt_sub(i64 %t4522, i64 %t4516)
  br label %fixmerge1002
fixmerge1002:
  %t4538 = phi i64 [ %t4535, %fixfast1000 ], [ %t4537, %fixslow1001 ]
  %t4539 = or i64 %a1, %t4538
  %t4540 = and i64 %t4539, 7
  %t4541 = icmp eq i64 %t4540, 0
  br i1 %t4541, label %fixfast1003, label %fixslow1004
fixfast1003:
  %t4542 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4538)
  %t4543 = extractvalue {i64, i1} %t4542, 0
  %t4544 = extractvalue {i64, i1} %t4542, 1
  br i1 %t4544, label %fixslow1004, label %fixmerge1005
fixslow1004:
  %t4545 = call i64 @rt_add(i64 %a1, i64 %t4538)
  br label %fixmerge1005
fixmerge1005:
  %t4546 = phi i64 [ %t4543, %fixfast1003 ], [ %t4545, %fixslow1004 ]
  %t4547 = call i64 @rt_vector_length(i64 %a0)
  %t4548 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4548)
  %t4549 = and i64 %t4548, -8
  %t4550 = inttoptr i64 %t4549 to ptr
  %t4551 = load i64, ptr %t4550
  %t4552 = inttoptr i64 %t4551 to ptr
  %t4553 = call fastcc i64%t4552(i64 %t4548, i64 4, i64 %t4530, i64 %a1, i64 %t4546, i64 %t4547, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4554 = or i64 %t4516, %a1
  %t4555 = and i64 %t4554, 7
  %t4556 = icmp eq i64 %t4555, 0
  br i1 %t4556, label %fixfast1006, label %fixslow1007
fixfast1006:
  %t4557 = icmp slt i64 %t4516, %a1
  %t4558 = select i1 %t4557, i64 257, i64 1
  br label %fixmerge1008
fixslow1007:
  %t4559 = call i64 @rt_lt(i64 %t4516, i64 %a1)
  br label %fixmerge1008
fixmerge1008:
  %t4560 = phi i64 [ %t4558, %fixfast1006 ], [ %t4559, %fixslow1007 ]
  %t4561 = icmp ne i64 %t4560, 1
  br i1 %t4561, label %then1009, label %else1010
then1009:
  %t4562 = call ptr @rt_alloc_words(i64 6)
  %t4563 = ptrtoint ptr %t4562 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4562
  %t4564 = or i64 %t4563, 4
  %t4565 = getelementptr i64, ptr %t4562, i64 1
  store i64 %a0, ptr %t4565
  %t4566 = getelementptr i64, ptr %t4562, i64 2
  store i64 %a1, ptr %t4566
  %t4567 = getelementptr i64, ptr %t4562, i64 3
  store i64 %a2, ptr %t4567
  %t4568 = getelementptr i64, ptr %t4562, i64 4
  store i64 %t4516, ptr %t4568
  %t4569 = getelementptr i64, ptr %t4562, i64 5
  store i64 %t4564, ptr %t4569
  %t4570 = or i64 %t4522, %t4516
  %t4571 = and i64 %t4570, 7
  %t4572 = icmp eq i64 %t4571, 0
  br i1 %t4572, label %fixfast1011, label %fixslow1012
fixfast1011:
  %t4573 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4522, i64 %t4516)
  %t4574 = extractvalue {i64, i1} %t4573, 0
  %t4575 = extractvalue {i64, i1} %t4573, 1
  br i1 %t4575, label %fixslow1012, label %fixmerge1013
fixslow1012:
  %t4576 = call i64 @rt_sub(i64 %t4522, i64 %t4516)
  br label %fixmerge1013
fixmerge1013:
  %t4577 = phi i64 [ %t4574, %fixfast1011 ], [ %t4576, %fixslow1012 ]
  %t4578 = or i64 %t4577, 8
  %t4579 = and i64 %t4578, 7
  %t4580 = icmp eq i64 %t4579, 0
  br i1 %t4580, label %fixfast1014, label %fixslow1015
fixfast1014:
  %t4581 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4577, i64 8)
  %t4582 = extractvalue {i64, i1} %t4581, 0
  %t4583 = extractvalue {i64, i1} %t4581, 1
  br i1 %t4583, label %fixslow1015, label %fixmerge1016
fixslow1015:
  %t4584 = call i64 @rt_sub(i64 %t4577, i64 8)
  br label %fixmerge1016
fixmerge1016:
  %t4585 = phi i64 [ %t4582, %fixfast1014 ], [ %t4584, %fixslow1015 ]
  %t4586 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4564, i64 1, i64 %t4585, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4586
else1010:
  %t4587 = call ptr @rt_alloc_words(i64 7)
  %t4588 = ptrtoint ptr %t4587 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4587
  %t4589 = or i64 %t4588, 4
  %t4590 = getelementptr i64, ptr %t4587, i64 1
  store i64 %t4522, ptr %t4590
  %t4591 = getelementptr i64, ptr %t4587, i64 2
  store i64 %t4516, ptr %t4591
  %t4592 = getelementptr i64, ptr %t4587, i64 3
  store i64 %a0, ptr %t4592
  %t4593 = getelementptr i64, ptr %t4587, i64 4
  store i64 %a1, ptr %t4593
  %t4594 = getelementptr i64, ptr %t4587, i64 5
  store i64 %a2, ptr %t4594
  %t4595 = getelementptr i64, ptr %t4587, i64 6
  store i64 %t4589, ptr %t4595
  %t4596 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4589, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4596
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4597 = call i64 @rt_vector_length(i64 %a2)
  %t4598 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4598)
  %t4599 = and i64 %t4598, -8
  %t4600 = inttoptr i64 %t4599 to ptr
  %t4601 = load i64, ptr %t4600
  %t4602 = inttoptr i64 %t4601 to ptr
  %t4603 = call fastcc i64%t4602(i64 %t4598, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4604 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4604)
  %t4605 = and i64 %t4604, -8
  %t4606 = inttoptr i64 %t4605 to ptr
  %t4607 = load i64, ptr %t4606
  %t4608 = inttoptr i64 %t4607 to ptr
  %t4609 = call fastcc i64%t4608(i64 %t4604, i64 2, i64 2, i64 %t4597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4610 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4611 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4611)
  %t4612 = and i64 %t4611, -8
  %t4613 = inttoptr i64 %t4612 to ptr
  %t4614 = load i64, ptr %t4613
  %t4615 = inttoptr i64 %t4614 to ptr
  %t4616 = call fastcc i64%t4615(i64 %t4611, i64 4, i64 %t4610, i64 %t4603, i64 %t4609, i64 %t4597, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4617 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4618 = or i64 %t4609, %t4603
  %t4619 = and i64 %t4618, 7
  %t4620 = icmp eq i64 %t4619, 0
  br i1 %t4620, label %fixfast1017, label %fixslow1018
fixfast1017:
  %t4621 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4609, i64 %t4603)
  %t4622 = extractvalue {i64, i1} %t4621, 0
  %t4623 = extractvalue {i64, i1} %t4621, 1
  br i1 %t4623, label %fixslow1018, label %fixmerge1019
fixslow1018:
  %t4624 = call i64 @rt_sub(i64 %t4609, i64 %t4603)
  br label %fixmerge1019
fixmerge1019:
  %t4625 = phi i64 [ %t4622, %fixfast1017 ], [ %t4624, %fixslow1018 ]
  %t4626 = or i64 %a1, %t4625
  %t4627 = and i64 %t4626, 7
  %t4628 = icmp eq i64 %t4627, 0
  br i1 %t4628, label %fixfast1020, label %fixslow1021
fixfast1020:
  %t4629 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4625)
  %t4630 = extractvalue {i64, i1} %t4629, 0
  %t4631 = extractvalue {i64, i1} %t4629, 1
  br i1 %t4631, label %fixslow1021, label %fixmerge1022
fixslow1021:
  %t4632 = call i64 @rt_add(i64 %a1, i64 %t4625)
  br label %fixmerge1022
fixmerge1022:
  %t4633 = phi i64 [ %t4630, %fixfast1020 ], [ %t4632, %fixslow1021 ]
  %t4634 = call i64 @rt_vector_length(i64 %a0)
  %t4635 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4635)
  %t4636 = and i64 %t4635, -8
  %t4637 = inttoptr i64 %t4636 to ptr
  %t4638 = load i64, ptr %t4637
  %t4639 = inttoptr i64 %t4638 to ptr
  %t4640 = call fastcc i64%t4639(i64 %t4635, i64 4, i64 %t4617, i64 %a1, i64 %t4633, i64 %t4634, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4641 = or i64 %t4603, %a1
  %t4642 = and i64 %t4641, 7
  %t4643 = icmp eq i64 %t4642, 0
  br i1 %t4643, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t4644 = icmp slt i64 %t4603, %a1
  %t4645 = select i1 %t4644, i64 257, i64 1
  br label %fixmerge1025
fixslow1024:
  %t4646 = call i64 @rt_lt(i64 %t4603, i64 %a1)
  br label %fixmerge1025
fixmerge1025:
  %t4647 = phi i64 [ %t4645, %fixfast1023 ], [ %t4646, %fixslow1024 ]
  %t4648 = icmp ne i64 %t4647, 1
  br i1 %t4648, label %then1026, label %else1027
then1026:
  %t4649 = call ptr @rt_alloc_words(i64 6)
  %t4650 = ptrtoint ptr %t4649 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4649
  %t4651 = or i64 %t4650, 4
  %t4652 = getelementptr i64, ptr %t4649, i64 1
  store i64 %a0, ptr %t4652
  %t4653 = getelementptr i64, ptr %t4649, i64 2
  store i64 %a1, ptr %t4653
  %t4654 = getelementptr i64, ptr %t4649, i64 3
  store i64 %a2, ptr %t4654
  %t4655 = getelementptr i64, ptr %t4649, i64 4
  store i64 %t4603, ptr %t4655
  %t4656 = getelementptr i64, ptr %t4649, i64 5
  store i64 %t4651, ptr %t4656
  %t4657 = or i64 %t4609, %t4603
  %t4658 = and i64 %t4657, 7
  %t4659 = icmp eq i64 %t4658, 0
  br i1 %t4659, label %fixfast1028, label %fixslow1029
fixfast1028:
  %t4660 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4609, i64 %t4603)
  %t4661 = extractvalue {i64, i1} %t4660, 0
  %t4662 = extractvalue {i64, i1} %t4660, 1
  br i1 %t4662, label %fixslow1029, label %fixmerge1030
fixslow1029:
  %t4663 = call i64 @rt_sub(i64 %t4609, i64 %t4603)
  br label %fixmerge1030
fixmerge1030:
  %t4664 = phi i64 [ %t4661, %fixfast1028 ], [ %t4663, %fixslow1029 ]
  %t4665 = or i64 %t4664, 8
  %t4666 = and i64 %t4665, 7
  %t4667 = icmp eq i64 %t4666, 0
  br i1 %t4667, label %fixfast1031, label %fixslow1032
fixfast1031:
  %t4668 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4664, i64 8)
  %t4669 = extractvalue {i64, i1} %t4668, 0
  %t4670 = extractvalue {i64, i1} %t4668, 1
  br i1 %t4670, label %fixslow1032, label %fixmerge1033
fixslow1032:
  %t4671 = call i64 @rt_sub(i64 %t4664, i64 8)
  br label %fixmerge1033
fixmerge1033:
  %t4672 = phi i64 [ %t4669, %fixfast1031 ], [ %t4671, %fixslow1032 ]
  %t4673 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4651, i64 1, i64 %t4672, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4673
else1027:
  %t4674 = call ptr @rt_alloc_words(i64 7)
  %t4675 = ptrtoint ptr %t4674 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4674
  %t4676 = or i64 %t4675, 4
  %t4677 = getelementptr i64, ptr %t4674, i64 1
  store i64 %t4609, ptr %t4677
  %t4678 = getelementptr i64, ptr %t4674, i64 2
  store i64 %t4603, ptr %t4678
  %t4679 = getelementptr i64, ptr %t4674, i64 3
  store i64 %a0, ptr %t4679
  %t4680 = getelementptr i64, ptr %t4674, i64 4
  store i64 %a1, ptr %t4680
  %t4681 = getelementptr i64, ptr %t4674, i64 5
  store i64 %a2, ptr %t4681
  %t4682 = getelementptr i64, ptr %t4674, i64 6
  store i64 %t4676, ptr %t4682
  %t4683 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4676, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4683
}

define fastcc i64 @"scheme.base:code_958"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4688 = icmp eq i64 %argc, 1
  br i1 %t4688, label %argok1035, label %arityerr1034
arityerr1034:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1035:
  %t4689 = and i64 %self, -8
  %t4690 = inttoptr i64 %t4689 to ptr
  %t4691 = getelementptr i64, ptr %t4690, i64 1
  %t4692 = load i64, ptr %t4691
  %t4693 = or i64 %a0, %t4692
  %t4694 = and i64 %t4693, 7
  %t4695 = icmp eq i64 %t4694, 0
  br i1 %t4695, label %fixfast1036, label %fixslow1037
fixfast1036:
  %t4696 = icmp eq i64 %a0, %t4692
  %t4697 = select i1 %t4696, i64 257, i64 1
  br label %fixmerge1038
fixslow1037:
  %t4698 = call i64 @rt_num_eq(i64 %a0, i64 %t4692)
  br label %fixmerge1038
fixmerge1038:
  %t4699 = phi i64 [ %t4697, %fixfast1036 ], [ %t4698, %fixslow1037 ]
  %t4700 = icmp ne i64 %t4699, 1
  br i1 %t4700, label %then1039, label %else1040
then1039:
  %t4701 = and i64 %self, -8
  %t4702 = inttoptr i64 %t4701 to ptr
  %t4703 = getelementptr i64, ptr %t4702, i64 2
  %t4704 = load i64, ptr %t4703
  ret i64 %t4704
else1040:
  %t4705 = and i64 %self, -8
  %t4706 = inttoptr i64 %t4705 to ptr
  %t4707 = getelementptr i64, ptr %t4706, i64 2
  %t4708 = load i64, ptr %t4707
  %t4709 = and i64 %self, -8
  %t4710 = inttoptr i64 %t4709 to ptr
  %t4711 = getelementptr i64, ptr %t4710, i64 4
  %t4712 = load i64, ptr %t4711
  %t4713 = call i64 @rt_vector_ref(i64 %t4712, i64 %a0)
  %t4714 = and i64 %self, -8
  %t4715 = inttoptr i64 %t4714 to ptr
  %t4716 = getelementptr i64, ptr %t4715, i64 3
  %t4717 = load i64, ptr %t4716
  call void @rt_check_callable(i64 %t4717)
  %t4718 = and i64 %t4717, -8
  %t4719 = inttoptr i64 %t4718 to ptr
  %t4720 = load i64, ptr %t4719
  %t4721 = inttoptr i64 %t4720 to ptr
  %t4722 = call fastcc i64%t4721(i64 %t4717, i64 1, i64 %t4713, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4723 = call i64 @rt_vector_set(i64 %t4708, i64 %a0, i64 %t4722)
  %t4724 = or i64 %a0, 8
  %t4725 = and i64 %t4724, 7
  %t4726 = icmp eq i64 %t4725, 0
  br i1 %t4726, label %fixfast1041, label %fixslow1042
fixfast1041:
  %t4727 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4728 = extractvalue {i64, i1} %t4727, 0
  %t4729 = extractvalue {i64, i1} %t4727, 1
  br i1 %t4729, label %fixslow1042, label %fixmerge1043
fixslow1042:
  %t4730 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1043
fixmerge1043:
  %t4731 = phi i64 [ %t4728, %fixfast1041 ], [ %t4730, %fixslow1042 ]
  %t4732 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %self, i64 1, i64 %t4731, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4732
}

define fastcc i64 @"scheme.base:code_960"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4733 = icmp eq i64 %argc, 1
  br i1 %t4733, label %argok1045, label %arityerr1044
arityerr1044:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1045:
  %t4734 = and i64 %self, -8
  %t4735 = inttoptr i64 %t4734 to ptr
  %t4736 = getelementptr i64, ptr %t4735, i64 1
  %t4737 = load i64, ptr %t4736
  %t4738 = or i64 %a0, %t4737
  %t4739 = and i64 %t4738, 7
  %t4740 = icmp eq i64 %t4739, 0
  br i1 %t4740, label %fixfast1046, label %fixslow1047
fixfast1046:
  %t4741 = icmp eq i64 %a0, %t4737
  %t4742 = select i1 %t4741, i64 257, i64 1
  br label %fixmerge1048
fixslow1047:
  %t4743 = call i64 @rt_num_eq(i64 %a0, i64 %t4737)
  br label %fixmerge1048
fixmerge1048:
  %t4744 = phi i64 [ %t4742, %fixfast1046 ], [ %t4743, %fixslow1047 ]
  %t4745 = icmp ne i64 %t4744, 1
  br i1 %t4745, label %then1049, label %else1050
then1049:
  %t4746 = and i64 %self, -8
  %t4747 = inttoptr i64 %t4746 to ptr
  %t4748 = getelementptr i64, ptr %t4747, i64 2
  %t4749 = load i64, ptr %t4748
  ret i64 %t4749
else1050:
  %t4750 = and i64 %self, -8
  %t4751 = inttoptr i64 %t4750 to ptr
  %t4752 = getelementptr i64, ptr %t4751, i64 2
  %t4753 = load i64, ptr %t4752
  %t4754 = and i64 %self, -8
  %t4755 = inttoptr i64 %t4754 to ptr
  %t4756 = getelementptr i64, ptr %t4755, i64 4
  %t4757 = load i64, ptr %t4756
  %t4758 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4758)
  %t4759 = and i64 %t4758, -8
  %t4760 = inttoptr i64 %t4759 to ptr
  %t4761 = load i64, ptr %t4760
  %t4762 = inttoptr i64 %t4761 to ptr
  %t4763 = call fastcc i64%t4762(i64 %t4758, i64 2, i64 %t4757, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4764 = and i64 %self, -8
  %t4765 = inttoptr i64 %t4764 to ptr
  %t4766 = getelementptr i64, ptr %t4765, i64 3
  %t4767 = load i64, ptr %t4766
  call void @rt_check_callable(i64 %t4767)
  %t4768 = and i64 %t4767, -8
  %t4769 = inttoptr i64 %t4768 to ptr
  %t4770 = load i64, ptr %t4769
  %t4771 = inttoptr i64 %t4770 to ptr
  %t4772 = call i64 @rt_list_length(i64 %t4763)
  %t4773 = add i64 0, %t4772
  %t4774 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4763, i64 8)
  %t4786 = getelementptr i64, ptr %t4774, i64 0
  %t4778 = load i64, ptr %t4786
  %t4787 = getelementptr i64, ptr %t4774, i64 1
  %t4779 = load i64, ptr %t4787
  %t4788 = getelementptr i64, ptr %t4774, i64 2
  %t4780 = load i64, ptr %t4788
  %t4789 = getelementptr i64, ptr %t4774, i64 3
  %t4781 = load i64, ptr %t4789
  %t4790 = getelementptr i64, ptr %t4774, i64 4
  %t4782 = load i64, ptr %t4790
  %t4791 = getelementptr i64, ptr %t4774, i64 5
  %t4783 = load i64, ptr %t4791
  %t4792 = getelementptr i64, ptr %t4774, i64 6
  %t4784 = load i64, ptr %t4792
  %t4793 = getelementptr i64, ptr %t4774, i64 7
  %t4785 = load i64, ptr %t4793
  %t4775 = icmp sgt i64 %t4773, 8
  %t4776 = getelementptr i64, ptr %t4774, i64 8
  %t4777 = select i1 %t4775, ptr %t4776, ptr null
  %t4794 = call fastcc i64%t4771(i64 %t4767, i64 %t4773, i64 %t4778, i64 %t4779, i64 %t4780, i64 %t4781, i64 %t4782, i64 %t4783, i64 %t4784, i64 %t4785, ptr %t4777)
  %t4795 = call i64 @rt_vector_set(i64 %t4753, i64 %a0, i64 %t4794)
  %t4796 = or i64 %a0, 8
  %t4797 = and i64 %t4796, 7
  %t4798 = icmp eq i64 %t4797, 0
  br i1 %t4798, label %fixfast1051, label %fixslow1052
fixfast1051:
  %t4799 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4800 = extractvalue {i64, i1} %t4799, 0
  %t4801 = extractvalue {i64, i1} %t4799, 1
  br i1 %t4801, label %fixslow1052, label %fixmerge1053
fixslow1052:
  %t4802 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1053
fixmerge1053:
  %t4803 = phi i64 [ %t4800, %fixfast1051 ], [ %t4802, %fixslow1052 ]
  %t4804 = musttail call fastcc i64 @"scheme.base:code_960"(i64 %self, i64 1, i64 %t4803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4804
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4805 = icmp sge i64 %argc, 2
  br i1 %t4805, label %argok1055, label %arityerr1054
arityerr1054:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1055:
  %t4806 = call ptr @rt_alloc_words(i64 8)
  %t4807 = getelementptr i64, ptr %t4806, i64 0
  store i64 %a0, ptr %t4807
  %t4808 = getelementptr i64, ptr %t4806, i64 1
  store i64 %a1, ptr %t4808
  %t4809 = getelementptr i64, ptr %t4806, i64 2
  store i64 %a2, ptr %t4809
  %t4810 = getelementptr i64, ptr %t4806, i64 3
  store i64 %a3, ptr %t4810
  %t4811 = getelementptr i64, ptr %t4806, i64 4
  store i64 %a4, ptr %t4811
  %t4812 = getelementptr i64, ptr %t4806, i64 5
  store i64 %a5, ptr %t4812
  %t4813 = getelementptr i64, ptr %t4806, i64 6
  store i64 %a6, ptr %t4813
  %t4814 = getelementptr i64, ptr %t4806, i64 7
  store i64 %a7, ptr %t4814
  %t4815 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4806, ptr %overflow)
  %t4816 = call i64 @rt_null_p(i64 %t4815)
  %t4817 = icmp ne i64 %t4816, 1
  br i1 %t4817, label %then1056, label %else1057
then1056:
  %t4818 = call i64 @rt_vector_length(i64 %a1)
  %t4819 = call i64 @rt_make_vector(i64 %t4818, i64 0)
  %t4820 = call ptr @rt_alloc_words(i64 6)
  %t4821 = ptrtoint ptr %t4820 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4820
  %t4822 = or i64 %t4821, 4
  %t4823 = getelementptr i64, ptr %t4820, i64 1
  store i64 %t4818, ptr %t4823
  %t4824 = getelementptr i64, ptr %t4820, i64 2
  store i64 %t4819, ptr %t4824
  %t4825 = getelementptr i64, ptr %t4820, i64 3
  store i64 %a0, ptr %t4825
  %t4826 = getelementptr i64, ptr %t4820, i64 4
  store i64 %a1, ptr %t4826
  %t4827 = getelementptr i64, ptr %t4820, i64 5
  store i64 %t4822, ptr %t4827
  %t4828 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4822, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4828
else1057:
  %t4829 = call i64 @rt_cons(i64 %a1, i64 %t4815)
  %t4830 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4830)
  %t4831 = and i64 %t4830, -8
  %t4832 = inttoptr i64 %t4831 to ptr
  %t4833 = load i64, ptr %t4832
  %t4834 = inttoptr i64 %t4833 to ptr
  %t4835 = call fastcc i64%t4834(i64 %t4830, i64 1, i64 %t4829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4836 = call i64 @rt_make_vector(i64 %t4835, i64 0)
  %t4837 = call ptr @rt_alloc_words(i64 6)
  %t4838 = ptrtoint ptr %t4837 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_960" to i64), ptr %t4837
  %t4839 = or i64 %t4838, 4
  %t4840 = getelementptr i64, ptr %t4837, i64 1
  store i64 %t4835, ptr %t4840
  %t4841 = getelementptr i64, ptr %t4837, i64 2
  store i64 %t4836, ptr %t4841
  %t4842 = getelementptr i64, ptr %t4837, i64 3
  store i64 %a0, ptr %t4842
  %t4843 = getelementptr i64, ptr %t4837, i64 4
  store i64 %t4829, ptr %t4843
  %t4844 = getelementptr i64, ptr %t4837, i64 5
  store i64 %t4839, ptr %t4844
  %t4845 = musttail call fastcc i64 @"scheme.base:code_960"(i64 %t4839, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4845
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4846 = call i64 @rt_null_p(i64 2)
  %t4847 = icmp ne i64 %t4846, 1
  br i1 %t4847, label %then1058, label %else1059
then1058:
  %t4848 = call i64 @rt_vector_length(i64 %a1)
  %t4849 = call i64 @rt_make_vector(i64 %t4848, i64 0)
  %t4850 = call ptr @rt_alloc_words(i64 6)
  %t4851 = ptrtoint ptr %t4850 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4850
  %t4852 = or i64 %t4851, 4
  %t4853 = getelementptr i64, ptr %t4850, i64 1
  store i64 %t4848, ptr %t4853
  %t4854 = getelementptr i64, ptr %t4850, i64 2
  store i64 %t4849, ptr %t4854
  %t4855 = getelementptr i64, ptr %t4850, i64 3
  store i64 %a0, ptr %t4855
  %t4856 = getelementptr i64, ptr %t4850, i64 4
  store i64 %a1, ptr %t4856
  %t4857 = getelementptr i64, ptr %t4850, i64 5
  store i64 %t4852, ptr %t4857
  %t4858 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4852, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4858
else1059:
  %t4859 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4860 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4860)
  %t4861 = and i64 %t4860, -8
  %t4862 = inttoptr i64 %t4861 to ptr
  %t4863 = load i64, ptr %t4862
  %t4864 = inttoptr i64 %t4863 to ptr
  %t4865 = call fastcc i64%t4864(i64 %t4860, i64 1, i64 %t4859, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4866 = call i64 @rt_make_vector(i64 %t4865, i64 0)
  %t4867 = call ptr @rt_alloc_words(i64 6)
  %t4868 = ptrtoint ptr %t4867 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_960" to i64), ptr %t4867
  %t4869 = or i64 %t4868, 4
  %t4870 = getelementptr i64, ptr %t4867, i64 1
  store i64 %t4865, ptr %t4870
  %t4871 = getelementptr i64, ptr %t4867, i64 2
  store i64 %t4866, ptr %t4871
  %t4872 = getelementptr i64, ptr %t4867, i64 3
  store i64 %a0, ptr %t4872
  %t4873 = getelementptr i64, ptr %t4867, i64 4
  store i64 %t4859, ptr %t4873
  %t4874 = getelementptr i64, ptr %t4867, i64 5
  store i64 %t4869, ptr %t4874
  %t4875 = musttail call fastcc i64 @"scheme.base:code_960"(i64 %t4869, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4875
}

define fastcc i64 @"scheme.base:code_977"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4880 = icmp eq i64 %argc, 1
  br i1 %t4880, label %argok1061, label %arityerr1060
arityerr1060:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1061:
  %t4881 = and i64 %self, -8
  %t4882 = inttoptr i64 %t4881 to ptr
  %t4883 = getelementptr i64, ptr %t4882, i64 1
  %t4884 = load i64, ptr %t4883
  %t4885 = or i64 %a0, %t4884
  %t4886 = and i64 %t4885, 7
  %t4887 = icmp eq i64 %t4886, 0
  br i1 %t4887, label %fixfast1062, label %fixslow1063
fixfast1062:
  %t4888 = icmp eq i64 %a0, %t4884
  %t4889 = select i1 %t4888, i64 257, i64 1
  br label %fixmerge1064
fixslow1063:
  %t4890 = call i64 @rt_num_eq(i64 %a0, i64 %t4884)
  br label %fixmerge1064
fixmerge1064:
  %t4891 = phi i64 [ %t4889, %fixfast1062 ], [ %t4890, %fixslow1063 ]
  %t4892 = icmp ne i64 %t4891, 1
  br i1 %t4892, label %then1065, label %else1066
then1065:
  %t4893 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4893)
  %t4894 = and i64 %t4893, -8
  %t4895 = inttoptr i64 %t4894 to ptr
  %t4896 = load i64, ptr %t4895
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = musttail call fastcc i64 %t4897(i64 %t4893, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4898
else1066:
  %t4899 = and i64 %self, -8
  %t4900 = inttoptr i64 %t4899 to ptr
  %t4901 = getelementptr i64, ptr %t4900, i64 3
  %t4902 = load i64, ptr %t4901
  %t4903 = call i64 @rt_vector_ref(i64 %t4902, i64 %a0)
  %t4904 = and i64 %self, -8
  %t4905 = inttoptr i64 %t4904 to ptr
  %t4906 = getelementptr i64, ptr %t4905, i64 2
  %t4907 = load i64, ptr %t4906
  call void @rt_check_callable(i64 %t4907)
  %t4908 = and i64 %t4907, -8
  %t4909 = inttoptr i64 %t4908 to ptr
  %t4910 = load i64, ptr %t4909
  %t4911 = inttoptr i64 %t4910 to ptr
  %t4912 = call fastcc i64%t4911(i64 %t4907, i64 1, i64 %t4903, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4913 = or i64 %a0, 8
  %t4914 = and i64 %t4913, 7
  %t4915 = icmp eq i64 %t4914, 0
  br i1 %t4915, label %fixfast1067, label %fixslow1068
fixfast1067:
  %t4916 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4917 = extractvalue {i64, i1} %t4916, 0
  %t4918 = extractvalue {i64, i1} %t4916, 1
  br i1 %t4918, label %fixslow1068, label %fixmerge1069
fixslow1068:
  %t4919 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1069
fixmerge1069:
  %t4920 = phi i64 [ %t4917, %fixfast1067 ], [ %t4919, %fixslow1068 ]
  %t4921 = musttail call fastcc i64 @"scheme.base:code_977"(i64 %self, i64 1, i64 %t4920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4921
}

define fastcc i64 @"scheme.base:code_979"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4922 = icmp eq i64 %argc, 1
  br i1 %t4922, label %argok1071, label %arityerr1070
arityerr1070:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1071:
  %t4923 = and i64 %self, -8
  %t4924 = inttoptr i64 %t4923 to ptr
  %t4925 = getelementptr i64, ptr %t4924, i64 1
  %t4926 = load i64, ptr %t4925
  %t4927 = or i64 %a0, %t4926
  %t4928 = and i64 %t4927, 7
  %t4929 = icmp eq i64 %t4928, 0
  br i1 %t4929, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t4930 = icmp eq i64 %a0, %t4926
  %t4931 = select i1 %t4930, i64 257, i64 1
  br label %fixmerge1074
fixslow1073:
  %t4932 = call i64 @rt_num_eq(i64 %a0, i64 %t4926)
  br label %fixmerge1074
fixmerge1074:
  %t4933 = phi i64 [ %t4931, %fixfast1072 ], [ %t4932, %fixslow1073 ]
  %t4934 = icmp ne i64 %t4933, 1
  br i1 %t4934, label %then1075, label %else1076
then1075:
  %t4935 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4935)
  %t4936 = and i64 %t4935, -8
  %t4937 = inttoptr i64 %t4936 to ptr
  %t4938 = load i64, ptr %t4937
  %t4939 = inttoptr i64 %t4938 to ptr
  %t4940 = musttail call fastcc i64 %t4939(i64 %t4935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4940
else1076:
  %t4941 = and i64 %self, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = getelementptr i64, ptr %t4942, i64 3
  %t4944 = load i64, ptr %t4943
  %t4945 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4945)
  %t4946 = and i64 %t4945, -8
  %t4947 = inttoptr i64 %t4946 to ptr
  %t4948 = load i64, ptr %t4947
  %t4949 = inttoptr i64 %t4948 to ptr
  %t4950 = call fastcc i64%t4949(i64 %t4945, i64 2, i64 %t4944, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4951 = and i64 %self, -8
  %t4952 = inttoptr i64 %t4951 to ptr
  %t4953 = getelementptr i64, ptr %t4952, i64 2
  %t4954 = load i64, ptr %t4953
  call void @rt_check_callable(i64 %t4954)
  %t4955 = and i64 %t4954, -8
  %t4956 = inttoptr i64 %t4955 to ptr
  %t4957 = load i64, ptr %t4956
  %t4958 = inttoptr i64 %t4957 to ptr
  %t4959 = call i64 @rt_list_length(i64 %t4950)
  %t4960 = add i64 0, %t4959
  %t4961 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4950, i64 8)
  %t4973 = getelementptr i64, ptr %t4961, i64 0
  %t4965 = load i64, ptr %t4973
  %t4974 = getelementptr i64, ptr %t4961, i64 1
  %t4966 = load i64, ptr %t4974
  %t4975 = getelementptr i64, ptr %t4961, i64 2
  %t4967 = load i64, ptr %t4975
  %t4976 = getelementptr i64, ptr %t4961, i64 3
  %t4968 = load i64, ptr %t4976
  %t4977 = getelementptr i64, ptr %t4961, i64 4
  %t4969 = load i64, ptr %t4977
  %t4978 = getelementptr i64, ptr %t4961, i64 5
  %t4970 = load i64, ptr %t4978
  %t4979 = getelementptr i64, ptr %t4961, i64 6
  %t4971 = load i64, ptr %t4979
  %t4980 = getelementptr i64, ptr %t4961, i64 7
  %t4972 = load i64, ptr %t4980
  %t4962 = icmp sgt i64 %t4960, 8
  %t4963 = getelementptr i64, ptr %t4961, i64 8
  %t4964 = select i1 %t4962, ptr %t4963, ptr null
  %t4981 = call fastcc i64%t4958(i64 %t4954, i64 %t4960, i64 %t4965, i64 %t4966, i64 %t4967, i64 %t4968, i64 %t4969, i64 %t4970, i64 %t4971, i64 %t4972, ptr %t4964)
  %t4982 = or i64 %a0, 8
  %t4983 = and i64 %t4982, 7
  %t4984 = icmp eq i64 %t4983, 0
  br i1 %t4984, label %fixfast1077, label %fixslow1078
fixfast1077:
  %t4985 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4986 = extractvalue {i64, i1} %t4985, 0
  %t4987 = extractvalue {i64, i1} %t4985, 1
  br i1 %t4987, label %fixslow1078, label %fixmerge1079
fixslow1078:
  %t4988 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1079
fixmerge1079:
  %t4989 = phi i64 [ %t4986, %fixfast1077 ], [ %t4988, %fixslow1078 ]
  %t4990 = musttail call fastcc i64 @"scheme.base:code_979"(i64 %self, i64 1, i64 %t4989, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4990
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4991 = icmp sge i64 %argc, 2
  br i1 %t4991, label %argok1081, label %arityerr1080
arityerr1080:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1081:
  %t4992 = call ptr @rt_alloc_words(i64 8)
  %t4993 = getelementptr i64, ptr %t4992, i64 0
  store i64 %a0, ptr %t4993
  %t4994 = getelementptr i64, ptr %t4992, i64 1
  store i64 %a1, ptr %t4994
  %t4995 = getelementptr i64, ptr %t4992, i64 2
  store i64 %a2, ptr %t4995
  %t4996 = getelementptr i64, ptr %t4992, i64 3
  store i64 %a3, ptr %t4996
  %t4997 = getelementptr i64, ptr %t4992, i64 4
  store i64 %a4, ptr %t4997
  %t4998 = getelementptr i64, ptr %t4992, i64 5
  store i64 %a5, ptr %t4998
  %t4999 = getelementptr i64, ptr %t4992, i64 6
  store i64 %a6, ptr %t4999
  %t5000 = getelementptr i64, ptr %t4992, i64 7
  store i64 %a7, ptr %t5000
  %t5001 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4992, ptr %overflow)
  %t5002 = call i64 @rt_null_p(i64 %t5001)
  %t5003 = icmp ne i64 %t5002, 1
  br i1 %t5003, label %then1082, label %else1083
then1082:
  %t5004 = call i64 @rt_vector_length(i64 %a1)
  %t5005 = call ptr @rt_alloc_words(i64 5)
  %t5006 = ptrtoint ptr %t5005 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_977" to i64), ptr %t5005
  %t5007 = or i64 %t5006, 4
  %t5008 = getelementptr i64, ptr %t5005, i64 1
  store i64 %t5004, ptr %t5008
  %t5009 = getelementptr i64, ptr %t5005, i64 2
  store i64 %a0, ptr %t5009
  %t5010 = getelementptr i64, ptr %t5005, i64 3
  store i64 %a1, ptr %t5010
  %t5011 = getelementptr i64, ptr %t5005, i64 4
  store i64 %t5007, ptr %t5011
  %t5012 = musttail call fastcc i64 @"scheme.base:code_977"(i64 %t5007, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5012
else1083:
  %t5013 = call i64 @rt_cons(i64 %a1, i64 %t5001)
  %t5014 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5014)
  %t5015 = and i64 %t5014, -8
  %t5016 = inttoptr i64 %t5015 to ptr
  %t5017 = load i64, ptr %t5016
  %t5018 = inttoptr i64 %t5017 to ptr
  %t5019 = call fastcc i64%t5018(i64 %t5014, i64 1, i64 %t5013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5020 = call ptr @rt_alloc_words(i64 5)
  %t5021 = ptrtoint ptr %t5020 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_979" to i64), ptr %t5020
  %t5022 = or i64 %t5021, 4
  %t5023 = getelementptr i64, ptr %t5020, i64 1
  store i64 %t5019, ptr %t5023
  %t5024 = getelementptr i64, ptr %t5020, i64 2
  store i64 %a0, ptr %t5024
  %t5025 = getelementptr i64, ptr %t5020, i64 3
  store i64 %t5013, ptr %t5025
  %t5026 = getelementptr i64, ptr %t5020, i64 4
  store i64 %t5022, ptr %t5026
  %t5027 = musttail call fastcc i64 @"scheme.base:code_979"(i64 %t5022, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5027
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5028 = call i64 @rt_null_p(i64 2)
  %t5029 = icmp ne i64 %t5028, 1
  br i1 %t5029, label %then1084, label %else1085
then1084:
  %t5030 = call i64 @rt_vector_length(i64 %a1)
  %t5031 = call ptr @rt_alloc_words(i64 5)
  %t5032 = ptrtoint ptr %t5031 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_977" to i64), ptr %t5031
  %t5033 = or i64 %t5032, 4
  %t5034 = getelementptr i64, ptr %t5031, i64 1
  store i64 %t5030, ptr %t5034
  %t5035 = getelementptr i64, ptr %t5031, i64 2
  store i64 %a0, ptr %t5035
  %t5036 = getelementptr i64, ptr %t5031, i64 3
  store i64 %a1, ptr %t5036
  %t5037 = getelementptr i64, ptr %t5031, i64 4
  store i64 %t5033, ptr %t5037
  %t5038 = musttail call fastcc i64 @"scheme.base:code_977"(i64 %t5033, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5038
else1085:
  %t5039 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5040 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5040)
  %t5041 = and i64 %t5040, -8
  %t5042 = inttoptr i64 %t5041 to ptr
  %t5043 = load i64, ptr %t5042
  %t5044 = inttoptr i64 %t5043 to ptr
  %t5045 = call fastcc i64%t5044(i64 %t5040, i64 1, i64 %t5039, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5046 = call ptr @rt_alloc_words(i64 5)
  %t5047 = ptrtoint ptr %t5046 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_979" to i64), ptr %t5046
  %t5048 = or i64 %t5047, 4
  %t5049 = getelementptr i64, ptr %t5046, i64 1
  store i64 %t5045, ptr %t5049
  %t5050 = getelementptr i64, ptr %t5046, i64 2
  store i64 %a0, ptr %t5050
  %t5051 = getelementptr i64, ptr %t5046, i64 3
  store i64 %t5039, ptr %t5051
  %t5052 = getelementptr i64, ptr %t5046, i64 4
  store i64 %t5048, ptr %t5052
  %t5053 = musttail call fastcc i64 @"scheme.base:code_979"(i64 %t5048, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5053
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5058 = icmp eq i64 %argc, 1
  br i1 %t5058, label %argok1087, label %arityerr1086
arityerr1086:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1087:
  %t5059 = call i64 @rt_cdr(i64 %a0)
  %t5060 = call i64 @rt_null_p(i64 %t5059)
  %t5061 = icmp ne i64 %t5060, 1
  br i1 %t5061, label %then1088, label %else1089
then1088:
  %t5062 = call i64 @rt_car(i64 %a0)
  %t5063 = call i64 @rt_vector_length(i64 %t5062)
  ret i64 %t5063
else1089:
  %t5064 = call i64 @rt_car(i64 %a0)
  %t5065 = call i64 @rt_vector_length(i64 %t5064)
  %t5066 = call i64 @rt_cdr(i64 %a0)
  %t5067 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5067)
  %t5068 = and i64 %t5067, -8
  %t5069 = inttoptr i64 %t5068 to ptr
  %t5070 = load i64, ptr %t5069
  %t5071 = inttoptr i64 %t5070 to ptr
  %t5072 = call fastcc i64%t5071(i64 %t5067, i64 1, i64 %t5066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5073 = or i64 %t5065, %t5072
  %t5074 = and i64 %t5073, 7
  %t5075 = icmp eq i64 %t5074, 0
  br i1 %t5075, label %fixfast1090, label %fixslow1091
fixfast1090:
  %t5076 = icmp slt i64 %t5065, %t5072
  %t5077 = select i1 %t5076, i64 257, i64 1
  br label %fixmerge1092
fixslow1091:
  %t5078 = call i64 @rt_lt(i64 %t5065, i64 %t5072)
  br label %fixmerge1092
fixmerge1092:
  %t5079 = phi i64 [ %t5077, %fixfast1090 ], [ %t5078, %fixslow1091 ]
  %t5080 = icmp ne i64 %t5079, 1
  br i1 %t5080, label %then1093, label %else1094
then1093:
  ret i64 %t5065
else1094:
  ret i64 %t5072
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5085 = icmp eq i64 %argc, 2
  br i1 %t5085, label %argok1096, label %arityerr1095
arityerr1095:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1096:
  %t5086 = call i64 @rt_null_p(i64 %a0)
  %t5087 = icmp ne i64 %t5086, 1
  br i1 %t5087, label %then1097, label %else1098
then1097:
  ret i64 2
else1098:
  %t5088 = call i64 @rt_car(i64 %a0)
  %t5089 = call i64 @rt_vector_ref(i64 %t5088, i64 %a1)
  %t5090 = call i64 @rt_cdr(i64 %a0)
  %t5091 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5091)
  %t5092 = and i64 %t5091, -8
  %t5093 = inttoptr i64 %t5092 to ptr
  %t5094 = load i64, ptr %t5093
  %t5095 = inttoptr i64 %t5094 to ptr
  %t5096 = call fastcc i64%t5095(i64 %t5091, i64 2, i64 %t5090, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5097 = call i64 @rt_cons(i64 %t5089, i64 %t5096)
  ret i64 %t5097
}

define fastcc i64 @"scheme.base:code_1001"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5102 = icmp eq i64 %argc, 1
  br i1 %t5102, label %argok1100, label %arityerr1099
arityerr1099:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1100:
  %t5103 = and i64 %self, -8
  %t5104 = inttoptr i64 %t5103 to ptr
  %t5105 = getelementptr i64, ptr %t5104, i64 1
  %t5106 = load i64, ptr %t5105
  %t5107 = or i64 %a0, %t5106
  %t5108 = and i64 %t5107, 7
  %t5109 = icmp eq i64 %t5108, 0
  br i1 %t5109, label %fixfast1101, label %fixslow1102
fixfast1101:
  %t5110 = icmp eq i64 %a0, %t5106
  %t5111 = select i1 %t5110, i64 257, i64 1
  br label %fixmerge1103
fixslow1102:
  %t5112 = call i64 @rt_num_eq(i64 %a0, i64 %t5106)
  br label %fixmerge1103
fixmerge1103:
  %t5113 = phi i64 [ %t5111, %fixfast1101 ], [ %t5112, %fixslow1102 ]
  %t5114 = icmp ne i64 %t5113, 1
  br i1 %t5114, label %then1104, label %else1105
then1104:
  %t5115 = and i64 %self, -8
  %t5116 = inttoptr i64 %t5115 to ptr
  %t5117 = getelementptr i64, ptr %t5116, i64 2
  %t5118 = load i64, ptr %t5117
  ret i64 %t5118
else1105:
  %t5119 = and i64 %self, -8
  %t5120 = inttoptr i64 %t5119 to ptr
  %t5121 = getelementptr i64, ptr %t5120, i64 2
  %t5122 = load i64, ptr %t5121
  %t5123 = and i64 %self, -8
  %t5124 = inttoptr i64 %t5123 to ptr
  %t5125 = getelementptr i64, ptr %t5124, i64 3
  %t5126 = load i64, ptr %t5125
  %t5127 = or i64 %a0, %t5126
  %t5128 = and i64 %t5127, 7
  %t5129 = icmp eq i64 %t5128, 0
  br i1 %t5129, label %fixfast1106, label %fixslow1107
fixfast1106:
  %t5130 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5126)
  %t5131 = extractvalue {i64, i1} %t5130, 0
  %t5132 = extractvalue {i64, i1} %t5130, 1
  br i1 %t5132, label %fixslow1107, label %fixmerge1108
fixslow1107:
  %t5133 = call i64 @rt_sub(i64 %a0, i64 %t5126)
  br label %fixmerge1108
fixmerge1108:
  %t5134 = phi i64 [ %t5131, %fixfast1106 ], [ %t5133, %fixslow1107 ]
  %t5135 = and i64 %self, -8
  %t5136 = inttoptr i64 %t5135 to ptr
  %t5137 = getelementptr i64, ptr %t5136, i64 4
  %t5138 = load i64, ptr %t5137
  %t5139 = call i64 @rt_string_ref(i64 %t5138, i64 %a0)
  %t5140 = call i64 @rt_vector_set(i64 %t5122, i64 %t5134, i64 %t5139)
  %t5141 = or i64 %a0, 8
  %t5142 = and i64 %t5141, 7
  %t5143 = icmp eq i64 %t5142, 0
  br i1 %t5143, label %fixfast1109, label %fixslow1110
fixfast1109:
  %t5144 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5145 = extractvalue {i64, i1} %t5144, 0
  %t5146 = extractvalue {i64, i1} %t5144, 1
  br i1 %t5146, label %fixslow1110, label %fixmerge1111
fixslow1110:
  %t5147 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1111
fixmerge1111:
  %t5148 = phi i64 [ %t5145, %fixfast1109 ], [ %t5147, %fixslow1110 ]
  %t5149 = musttail call fastcc i64 @"scheme.base:code_1001"(i64 %self, i64 1, i64 %t5148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5149
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5150 = icmp sge i64 %argc, 1
  br i1 %t5150, label %argok1113, label %arityerr1112
arityerr1112:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1113:
  %t5151 = call ptr @rt_alloc_words(i64 8)
  %t5152 = getelementptr i64, ptr %t5151, i64 0
  store i64 %a0, ptr %t5152
  %t5153 = getelementptr i64, ptr %t5151, i64 1
  store i64 %a1, ptr %t5153
  %t5154 = getelementptr i64, ptr %t5151, i64 2
  store i64 %a2, ptr %t5154
  %t5155 = getelementptr i64, ptr %t5151, i64 3
  store i64 %a3, ptr %t5155
  %t5156 = getelementptr i64, ptr %t5151, i64 4
  store i64 %a4, ptr %t5156
  %t5157 = getelementptr i64, ptr %t5151, i64 5
  store i64 %a5, ptr %t5157
  %t5158 = getelementptr i64, ptr %t5151, i64 6
  store i64 %a6, ptr %t5158
  %t5159 = getelementptr i64, ptr %t5151, i64 7
  store i64 %a7, ptr %t5159
  %t5160 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5151, ptr %overflow)
  %t5161 = call i64 @rt_string_length(i64 %a0)
  %t5162 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5162)
  %t5163 = and i64 %t5162, -8
  %t5164 = inttoptr i64 %t5163 to ptr
  %t5165 = load i64, ptr %t5164
  %t5166 = inttoptr i64 %t5165 to ptr
  %t5167 = call fastcc i64%t5166(i64 %t5162, i64 1, i64 %t5160, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5168 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5168)
  %t5169 = and i64 %t5168, -8
  %t5170 = inttoptr i64 %t5169 to ptr
  %t5171 = load i64, ptr %t5170
  %t5172 = inttoptr i64 %t5171 to ptr
  %t5173 = call fastcc i64%t5172(i64 %t5168, i64 2, i64 %t5160, i64 %t5161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5174 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5175 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5175)
  %t5176 = and i64 %t5175, -8
  %t5177 = inttoptr i64 %t5176 to ptr
  %t5178 = load i64, ptr %t5177
  %t5179 = inttoptr i64 %t5178 to ptr
  %t5180 = call fastcc i64%t5179(i64 %t5175, i64 4, i64 %t5174, i64 %t5167, i64 %t5173, i64 %t5161, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5181 = or i64 %t5173, %t5167
  %t5182 = and i64 %t5181, 7
  %t5183 = icmp eq i64 %t5182, 0
  br i1 %t5183, label %fixfast1114, label %fixslow1115
fixfast1114:
  %t5184 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5173, i64 %t5167)
  %t5185 = extractvalue {i64, i1} %t5184, 0
  %t5186 = extractvalue {i64, i1} %t5184, 1
  br i1 %t5186, label %fixslow1115, label %fixmerge1116
fixslow1115:
  %t5187 = call i64 @rt_sub(i64 %t5173, i64 %t5167)
  br label %fixmerge1116
fixmerge1116:
  %t5188 = phi i64 [ %t5185, %fixfast1114 ], [ %t5187, %fixslow1115 ]
  %t5189 = call i64 @rt_make_vector(i64 %t5188, i64 0)
  %t5190 = call ptr @rt_alloc_words(i64 6)
  %t5191 = ptrtoint ptr %t5190 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1001" to i64), ptr %t5190
  %t5192 = or i64 %t5191, 4
  %t5193 = getelementptr i64, ptr %t5190, i64 1
  store i64 %t5173, ptr %t5193
  %t5194 = getelementptr i64, ptr %t5190, i64 2
  store i64 %t5189, ptr %t5194
  %t5195 = getelementptr i64, ptr %t5190, i64 3
  store i64 %t5167, ptr %t5195
  %t5196 = getelementptr i64, ptr %t5190, i64 4
  store i64 %a0, ptr %t5196
  %t5197 = getelementptr i64, ptr %t5190, i64 5
  store i64 %t5192, ptr %t5197
  %t5198 = musttail call fastcc i64 @"scheme.base:code_1001"(i64 %t5192, i64 1, i64 %t5167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5198
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5199 = call i64 @rt_string_length(i64 %a0)
  %t5200 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5200)
  %t5201 = and i64 %t5200, -8
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = load i64, ptr %t5202
  %t5204 = inttoptr i64 %t5203 to ptr
  %t5205 = call fastcc i64%t5204(i64 %t5200, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5206 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5206)
  %t5207 = and i64 %t5206, -8
  %t5208 = inttoptr i64 %t5207 to ptr
  %t5209 = load i64, ptr %t5208
  %t5210 = inttoptr i64 %t5209 to ptr
  %t5211 = call fastcc i64%t5210(i64 %t5206, i64 2, i64 2, i64 %t5199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5212 = call i64 @rt_intern(ptr @.str.sym.38)
  %t5213 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5213)
  %t5214 = and i64 %t5213, -8
  %t5215 = inttoptr i64 %t5214 to ptr
  %t5216 = load i64, ptr %t5215
  %t5217 = inttoptr i64 %t5216 to ptr
  %t5218 = call fastcc i64%t5217(i64 %t5213, i64 4, i64 %t5212, i64 %t5205, i64 %t5211, i64 %t5199, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5219 = or i64 %t5211, %t5205
  %t5220 = and i64 %t5219, 7
  %t5221 = icmp eq i64 %t5220, 0
  br i1 %t5221, label %fixfast1117, label %fixslow1118
fixfast1117:
  %t5222 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5211, i64 %t5205)
  %t5223 = extractvalue {i64, i1} %t5222, 0
  %t5224 = extractvalue {i64, i1} %t5222, 1
  br i1 %t5224, label %fixslow1118, label %fixmerge1119
fixslow1118:
  %t5225 = call i64 @rt_sub(i64 %t5211, i64 %t5205)
  br label %fixmerge1119
fixmerge1119:
  %t5226 = phi i64 [ %t5223, %fixfast1117 ], [ %t5225, %fixslow1118 ]
  %t5227 = call i64 @rt_make_vector(i64 %t5226, i64 0)
  %t5228 = call ptr @rt_alloc_words(i64 6)
  %t5229 = ptrtoint ptr %t5228 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1001" to i64), ptr %t5228
  %t5230 = or i64 %t5229, 4
  %t5231 = getelementptr i64, ptr %t5228, i64 1
  store i64 %t5211, ptr %t5231
  %t5232 = getelementptr i64, ptr %t5228, i64 2
  store i64 %t5227, ptr %t5232
  %t5233 = getelementptr i64, ptr %t5228, i64 3
  store i64 %t5205, ptr %t5233
  %t5234 = getelementptr i64, ptr %t5228, i64 4
  store i64 %a0, ptr %t5234
  %t5235 = getelementptr i64, ptr %t5228, i64 5
  store i64 %t5230, ptr %t5235
  %t5236 = musttail call fastcc i64 @"scheme.base:code_1001"(i64 %t5230, i64 1, i64 %t5205, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5236
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5241 = icmp sge i64 %argc, 1
  br i1 %t5241, label %argok1121, label %arityerr1120
arityerr1120:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1121:
  %t5242 = call ptr @rt_alloc_words(i64 8)
  %t5243 = getelementptr i64, ptr %t5242, i64 0
  store i64 %a0, ptr %t5243
  %t5244 = getelementptr i64, ptr %t5242, i64 1
  store i64 %a1, ptr %t5244
  %t5245 = getelementptr i64, ptr %t5242, i64 2
  store i64 %a2, ptr %t5245
  %t5246 = getelementptr i64, ptr %t5242, i64 3
  store i64 %a3, ptr %t5246
  %t5247 = getelementptr i64, ptr %t5242, i64 4
  store i64 %a4, ptr %t5247
  %t5248 = getelementptr i64, ptr %t5242, i64 5
  store i64 %a5, ptr %t5248
  %t5249 = getelementptr i64, ptr %t5242, i64 6
  store i64 %a6, ptr %t5249
  %t5250 = getelementptr i64, ptr %t5242, i64 7
  store i64 %a7, ptr %t5250
  %t5251 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5242, ptr %overflow)
  %t5252 = call i64 @rt_vector_length(i64 %a0)
  %t5253 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5253)
  %t5254 = and i64 %t5253, -8
  %t5255 = inttoptr i64 %t5254 to ptr
  %t5256 = load i64, ptr %t5255
  %t5257 = inttoptr i64 %t5256 to ptr
  %t5258 = call fastcc i64%t5257(i64 %t5253, i64 1, i64 %t5251, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5259 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5259)
  %t5260 = and i64 %t5259, -8
  %t5261 = inttoptr i64 %t5260 to ptr
  %t5262 = load i64, ptr %t5261
  %t5263 = inttoptr i64 %t5262 to ptr
  %t5264 = call fastcc i64%t5263(i64 %t5259, i64 2, i64 %t5251, i64 %t5252, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5265 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5266 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5266)
  %t5267 = and i64 %t5266, -8
  %t5268 = inttoptr i64 %t5267 to ptr
  %t5269 = load i64, ptr %t5268
  %t5270 = inttoptr i64 %t5269 to ptr
  %t5271 = call fastcc i64%t5270(i64 %t5266, i64 4, i64 %t5265, i64 %t5258, i64 %t5264, i64 %t5252, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5272 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5272)
  %t5273 = and i64 %t5272, -8
  %t5274 = inttoptr i64 %t5273 to ptr
  %t5275 = load i64, ptr %t5274
  %t5276 = inttoptr i64 %t5275 to ptr
  %t5277 = call fastcc i64%t5276(i64 %t5272, i64 3, i64 %a0, i64 %t5258, i64 %t5264, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5278 = call i64 @rt_list_to_string(i64 %t5277)
  ret i64 %t5278
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5279 = call i64 @rt_vector_length(i64 %a0)
  %t5280 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5280)
  %t5281 = and i64 %t5280, -8
  %t5282 = inttoptr i64 %t5281 to ptr
  %t5283 = load i64, ptr %t5282
  %t5284 = inttoptr i64 %t5283 to ptr
  %t5285 = call fastcc i64%t5284(i64 %t5280, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5286 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5286)
  %t5287 = and i64 %t5286, -8
  %t5288 = inttoptr i64 %t5287 to ptr
  %t5289 = load i64, ptr %t5288
  %t5290 = inttoptr i64 %t5289 to ptr
  %t5291 = call fastcc i64%t5290(i64 %t5286, i64 2, i64 2, i64 %t5279, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5292 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5293 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5293)
  %t5294 = and i64 %t5293, -8
  %t5295 = inttoptr i64 %t5294 to ptr
  %t5296 = load i64, ptr %t5295
  %t5297 = inttoptr i64 %t5296 to ptr
  %t5298 = call fastcc i64%t5297(i64 %t5293, i64 4, i64 %t5292, i64 %t5285, i64 %t5291, i64 %t5279, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5299 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5299)
  %t5300 = and i64 %t5299, -8
  %t5301 = inttoptr i64 %t5300 to ptr
  %t5302 = load i64, ptr %t5301
  %t5303 = inttoptr i64 %t5302 to ptr
  %t5304 = call fastcc i64%t5303(i64 %t5299, i64 3, i64 %a0, i64 %t5285, i64 %t5291, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5305 = call i64 @rt_list_to_string(i64 %t5304)
  ret i64 %t5305
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5310 = icmp sge i64 %argc, 2
  br i1 %t5310, label %argok1123, label %arityerr1122
arityerr1122:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1123:
  %t5311 = call ptr @rt_alloc_words(i64 8)
  %t5312 = getelementptr i64, ptr %t5311, i64 0
  store i64 %a0, ptr %t5312
  %t5313 = getelementptr i64, ptr %t5311, i64 1
  store i64 %a1, ptr %t5313
  %t5314 = getelementptr i64, ptr %t5311, i64 2
  store i64 %a2, ptr %t5314
  %t5315 = getelementptr i64, ptr %t5311, i64 3
  store i64 %a3, ptr %t5315
  %t5316 = getelementptr i64, ptr %t5311, i64 4
  store i64 %a4, ptr %t5316
  %t5317 = getelementptr i64, ptr %t5311, i64 5
  store i64 %a5, ptr %t5317
  %t5318 = getelementptr i64, ptr %t5311, i64 6
  store i64 %a6, ptr %t5318
  %t5319 = getelementptr i64, ptr %t5311, i64 7
  store i64 %a7, ptr %t5319
  %t5320 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5311, ptr %overflow)
  %t5321 = call i64 @rt_null_p(i64 %t5320)
  %t5322 = icmp ne i64 %t5321, 1
  br i1 %t5322, label %then1124, label %else1125
then1124:
  %t5323 = load i64, ptr @"scheme.base:string->list"
  call void @rt_check_callable(i64 %t5323)
  %t5324 = and i64 %t5323, -8
  %t5325 = inttoptr i64 %t5324 to ptr
  %t5326 = load i64, ptr %t5325
  %t5327 = inttoptr i64 %t5326 to ptr
  %t5328 = call fastcc i64%t5327(i64 %t5323, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5329 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5329)
  %t5330 = and i64 %t5329, -8
  %t5331 = inttoptr i64 %t5330 to ptr
  %t5332 = load i64, ptr %t5331
  %t5333 = inttoptr i64 %t5332 to ptr
  %t5334 = call fastcc i64%t5333(i64 %t5329, i64 2, i64 %a0, i64 %t5328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5335 = call i64 @rt_list_to_string(i64 %t5334)
  ret i64 %t5335
else1125:
  %t5336 = call i64 @rt_cons(i64 %a1, i64 %t5320)
  %t5337 = load i64, ptr @"scheme.base:str-mapn"
  call void @rt_check_callable(i64 %t5337)
  %t5338 = and i64 %t5337, -8
  %t5339 = inttoptr i64 %t5338 to ptr
  %t5340 = load i64, ptr %t5339
  %t5341 = inttoptr i64 %t5340 to ptr
  %t5342 = call fastcc i64%t5341(i64 %t5337, i64 2, i64 %a0, i64 %t5336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5343 = call i64 @rt_list_to_string(i64 %t5342)
  ret i64 %t5343
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5344 = call i64 @rt_null_p(i64 2)
  %t5345 = icmp ne i64 %t5344, 1
  br i1 %t5345, label %then1126, label %else1127
then1126:
  %t5346 = load i64, ptr @"scheme.base:string->list"
  call void @rt_check_callable(i64 %t5346)
  %t5347 = and i64 %t5346, -8
  %t5348 = inttoptr i64 %t5347 to ptr
  %t5349 = load i64, ptr %t5348
  %t5350 = inttoptr i64 %t5349 to ptr
  %t5351 = call fastcc i64%t5350(i64 %t5346, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5352 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5352)
  %t5353 = and i64 %t5352, -8
  %t5354 = inttoptr i64 %t5353 to ptr
  %t5355 = load i64, ptr %t5354
  %t5356 = inttoptr i64 %t5355 to ptr
  %t5357 = call fastcc i64%t5356(i64 %t5352, i64 2, i64 %a0, i64 %t5351, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5358 = call i64 @rt_list_to_string(i64 %t5357)
  ret i64 %t5358
else1127:
  %t5359 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5360 = load i64, ptr @"scheme.base:str-mapn"
  call void @rt_check_callable(i64 %t5360)
  %t5361 = and i64 %t5360, -8
  %t5362 = inttoptr i64 %t5361 to ptr
  %t5363 = load i64, ptr %t5362
  %t5364 = inttoptr i64 %t5363 to ptr
  %t5365 = call fastcc i64%t5364(i64 %t5360, i64 2, i64 %a0, i64 %t5359, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5366 = call i64 @rt_list_to_string(i64 %t5365)
  ret i64 %t5366
}

define fastcc i64 @"scheme.base:code:str-map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5371 = icmp eq i64 %argc, 2
  br i1 %t5371, label %argok1129, label %arityerr1128
arityerr1128:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1129:
  %t5372 = call i64 @rt_null_p(i64 %a1)
  %t5373 = icmp ne i64 %t5372, 1
  br i1 %t5373, label %then1130, label %else1131
then1130:
  ret i64 2
else1131:
  %t5374 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t5375 = and i64 %a0, -8
  %t5376 = inttoptr i64 %t5375 to ptr
  %t5377 = load i64, ptr %t5376
  %t5378 = inttoptr i64 %t5377 to ptr
  %t5379 = call fastcc i64%t5378(i64 %a0, i64 1, i64 %t5374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5380 = call i64 @rt_cdr(i64 %a1)
  %t5381 = load i64, ptr @"scheme.base:str-map1"
  call void @rt_check_callable(i64 %t5381)
  %t5382 = and i64 %t5381, -8
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = load i64, ptr %t5383
  %t5385 = inttoptr i64 %t5384 to ptr
  %t5386 = call fastcc i64%t5385(i64 %t5381, i64 2, i64 %a0, i64 %t5380, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5387 = call i64 @rt_cons(i64 %t5379, i64 %t5386)
  ret i64 %t5387
}

define fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5392 = icmp eq i64 %argc, 1
  br i1 %t5392, label %argok1133, label %arityerr1132
arityerr1132:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1133:
  %t5393 = and i64 %self, -8
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = getelementptr i64, ptr %t5394, i64 1
  %t5396 = load i64, ptr %t5395
  %t5397 = or i64 %a0, %t5396
  %t5398 = and i64 %t5397, 7
  %t5399 = icmp eq i64 %t5398, 0
  br i1 %t5399, label %fixfast1134, label %fixslow1135
fixfast1134:
  %t5400 = icmp eq i64 %a0, %t5396
  %t5401 = select i1 %t5400, i64 257, i64 1
  br label %fixmerge1136
fixslow1135:
  %t5402 = call i64 @rt_num_eq(i64 %a0, i64 %t5396)
  br label %fixmerge1136
fixmerge1136:
  %t5403 = phi i64 [ %t5401, %fixfast1134 ], [ %t5402, %fixslow1135 ]
  %t5404 = icmp ne i64 %t5403, 1
  br i1 %t5404, label %then1137, label %else1138
then1137:
  ret i64 2
else1138:
  %t5405 = and i64 %self, -8
  %t5406 = inttoptr i64 %t5405 to ptr
  %t5407 = getelementptr i64, ptr %t5406, i64 3
  %t5408 = load i64, ptr %t5407
  %t5409 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5409)
  %t5410 = and i64 %t5409, -8
  %t5411 = inttoptr i64 %t5410 to ptr
  %t5412 = load i64, ptr %t5411
  %t5413 = inttoptr i64 %t5412 to ptr
  %t5414 = call fastcc i64%t5413(i64 %t5409, i64 2, i64 %t5408, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5415 = and i64 %self, -8
  %t5416 = inttoptr i64 %t5415 to ptr
  %t5417 = getelementptr i64, ptr %t5416, i64 2
  %t5418 = load i64, ptr %t5417
  call void @rt_check_callable(i64 %t5418)
  %t5419 = and i64 %t5418, -8
  %t5420 = inttoptr i64 %t5419 to ptr
  %t5421 = load i64, ptr %t5420
  %t5422 = inttoptr i64 %t5421 to ptr
  %t5423 = call i64 @rt_list_length(i64 %t5414)
  %t5424 = add i64 0, %t5423
  %t5425 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5414, i64 8)
  %t5437 = getelementptr i64, ptr %t5425, i64 0
  %t5429 = load i64, ptr %t5437
  %t5438 = getelementptr i64, ptr %t5425, i64 1
  %t5430 = load i64, ptr %t5438
  %t5439 = getelementptr i64, ptr %t5425, i64 2
  %t5431 = load i64, ptr %t5439
  %t5440 = getelementptr i64, ptr %t5425, i64 3
  %t5432 = load i64, ptr %t5440
  %t5441 = getelementptr i64, ptr %t5425, i64 4
  %t5433 = load i64, ptr %t5441
  %t5442 = getelementptr i64, ptr %t5425, i64 5
  %t5434 = load i64, ptr %t5442
  %t5443 = getelementptr i64, ptr %t5425, i64 6
  %t5435 = load i64, ptr %t5443
  %t5444 = getelementptr i64, ptr %t5425, i64 7
  %t5436 = load i64, ptr %t5444
  %t5426 = icmp sgt i64 %t5424, 8
  %t5427 = getelementptr i64, ptr %t5425, i64 8
  %t5428 = select i1 %t5426, ptr %t5427, ptr null
  %t5445 = call fastcc i64%t5422(i64 %t5418, i64 %t5424, i64 %t5429, i64 %t5430, i64 %t5431, i64 %t5432, i64 %t5433, i64 %t5434, i64 %t5435, i64 %t5436, ptr %t5428)
  %t5446 = or i64 %a0, 8
  %t5447 = and i64 %t5446, 7
  %t5448 = icmp eq i64 %t5447, 0
  br i1 %t5448, label %fixfast1139, label %fixslow1140
fixfast1139:
  %t5449 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5450 = extractvalue {i64, i1} %t5449, 0
  %t5451 = extractvalue {i64, i1} %t5449, 1
  br i1 %t5451, label %fixslow1140, label %fixmerge1141
fixslow1140:
  %t5452 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1141
fixmerge1141:
  %t5453 = phi i64 [ %t5450, %fixfast1139 ], [ %t5452, %fixslow1140 ]
  %t5454 = call fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 1, i64 %t5453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5455 = call i64 @rt_cons(i64 %t5445, i64 %t5454)
  ret i64 %t5455
}

define fastcc i64 @"scheme.base:code:str-mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5456 = icmp eq i64 %argc, 2
  br i1 %t5456, label %argok1143, label %arityerr1142
arityerr1142:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1143:
  %t5457 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5457)
  %t5458 = and i64 %t5457, -8
  %t5459 = inttoptr i64 %t5458 to ptr
  %t5460 = load i64, ptr %t5459
  %t5461 = inttoptr i64 %t5460 to ptr
  %t5462 = call fastcc i64%t5461(i64 %t5457, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5463 = call ptr @rt_alloc_words(i64 5)
  %t5464 = ptrtoint ptr %t5463 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1024" to i64), ptr %t5463
  %t5465 = or i64 %t5464, 4
  %t5466 = getelementptr i64, ptr %t5463, i64 1
  store i64 %t5462, ptr %t5466
  %t5467 = getelementptr i64, ptr %t5463, i64 2
  store i64 %a0, ptr %t5467
  %t5468 = getelementptr i64, ptr %t5463, i64 3
  store i64 %a1, ptr %t5468
  %t5469 = getelementptr i64, ptr %t5463, i64 4
  store i64 %t5465, ptr %t5469
  %t5470 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %t5465, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5470
}

define fastcc i64 @"scheme.base:code_1041"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5475 = icmp eq i64 %argc, 1
  br i1 %t5475, label %argok1145, label %arityerr1144
arityerr1144:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1145:
  %t5476 = and i64 %self, -8
  %t5477 = inttoptr i64 %t5476 to ptr
  %t5478 = getelementptr i64, ptr %t5477, i64 1
  %t5479 = load i64, ptr %t5478
  %t5480 = or i64 %a0, %t5479
  %t5481 = and i64 %t5480, 7
  %t5482 = icmp eq i64 %t5481, 0
  br i1 %t5482, label %fixfast1146, label %fixslow1147
fixfast1146:
  %t5483 = icmp eq i64 %a0, %t5479
  %t5484 = select i1 %t5483, i64 257, i64 1
  br label %fixmerge1148
fixslow1147:
  %t5485 = call i64 @rt_num_eq(i64 %a0, i64 %t5479)
  br label %fixmerge1148
fixmerge1148:
  %t5486 = phi i64 [ %t5484, %fixfast1146 ], [ %t5485, %fixslow1147 ]
  %t5487 = icmp ne i64 %t5486, 1
  br i1 %t5487, label %then1149, label %else1150
then1149:
  %t5488 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5488)
  %t5489 = and i64 %t5488, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = load i64, ptr %t5490
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = musttail call fastcc i64 %t5492(i64 %t5488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5493
else1150:
  %t5494 = and i64 %self, -8
  %t5495 = inttoptr i64 %t5494 to ptr
  %t5496 = getelementptr i64, ptr %t5495, i64 3
  %t5497 = load i64, ptr %t5496
  %t5498 = call i64 @rt_string_ref(i64 %t5497, i64 %a0)
  %t5499 = and i64 %self, -8
  %t5500 = inttoptr i64 %t5499 to ptr
  %t5501 = getelementptr i64, ptr %t5500, i64 2
  %t5502 = load i64, ptr %t5501
  call void @rt_check_callable(i64 %t5502)
  %t5503 = and i64 %t5502, -8
  %t5504 = inttoptr i64 %t5503 to ptr
  %t5505 = load i64, ptr %t5504
  %t5506 = inttoptr i64 %t5505 to ptr
  %t5507 = call fastcc i64%t5506(i64 %t5502, i64 1, i64 %t5498, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5508 = or i64 %a0, 8
  %t5509 = and i64 %t5508, 7
  %t5510 = icmp eq i64 %t5509, 0
  br i1 %t5510, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t5511 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5512 = extractvalue {i64, i1} %t5511, 0
  %t5513 = extractvalue {i64, i1} %t5511, 1
  br i1 %t5513, label %fixslow1152, label %fixmerge1153
fixslow1152:
  %t5514 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1153
fixmerge1153:
  %t5515 = phi i64 [ %t5512, %fixfast1151 ], [ %t5514, %fixslow1152 ]
  %t5516 = musttail call fastcc i64 @"scheme.base:code_1041"(i64 %self, i64 1, i64 %t5515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5516
}

define fastcc i64 @"scheme.base:code_1043"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5517 = icmp eq i64 %argc, 1
  br i1 %t5517, label %argok1155, label %arityerr1154
arityerr1154:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1155:
  %t5518 = and i64 %self, -8
  %t5519 = inttoptr i64 %t5518 to ptr
  %t5520 = getelementptr i64, ptr %t5519, i64 1
  %t5521 = load i64, ptr %t5520
  %t5522 = or i64 %a0, %t5521
  %t5523 = and i64 %t5522, 7
  %t5524 = icmp eq i64 %t5523, 0
  br i1 %t5524, label %fixfast1156, label %fixslow1157
fixfast1156:
  %t5525 = icmp eq i64 %a0, %t5521
  %t5526 = select i1 %t5525, i64 257, i64 1
  br label %fixmerge1158
fixslow1157:
  %t5527 = call i64 @rt_num_eq(i64 %a0, i64 %t5521)
  br label %fixmerge1158
fixmerge1158:
  %t5528 = phi i64 [ %t5526, %fixfast1156 ], [ %t5527, %fixslow1157 ]
  %t5529 = icmp ne i64 %t5528, 1
  br i1 %t5529, label %then1159, label %else1160
then1159:
  %t5530 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5530)
  %t5531 = and i64 %t5530, -8
  %t5532 = inttoptr i64 %t5531 to ptr
  %t5533 = load i64, ptr %t5532
  %t5534 = inttoptr i64 %t5533 to ptr
  %t5535 = musttail call fastcc i64 %t5534(i64 %t5530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5535
else1160:
  %t5536 = and i64 %self, -8
  %t5537 = inttoptr i64 %t5536 to ptr
  %t5538 = getelementptr i64, ptr %t5537, i64 3
  %t5539 = load i64, ptr %t5538
  %t5540 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5540)
  %t5541 = and i64 %t5540, -8
  %t5542 = inttoptr i64 %t5541 to ptr
  %t5543 = load i64, ptr %t5542
  %t5544 = inttoptr i64 %t5543 to ptr
  %t5545 = call fastcc i64%t5544(i64 %t5540, i64 2, i64 %t5539, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5546 = and i64 %self, -8
  %t5547 = inttoptr i64 %t5546 to ptr
  %t5548 = getelementptr i64, ptr %t5547, i64 2
  %t5549 = load i64, ptr %t5548
  call void @rt_check_callable(i64 %t5549)
  %t5550 = and i64 %t5549, -8
  %t5551 = inttoptr i64 %t5550 to ptr
  %t5552 = load i64, ptr %t5551
  %t5553 = inttoptr i64 %t5552 to ptr
  %t5554 = call i64 @rt_list_length(i64 %t5545)
  %t5555 = add i64 0, %t5554
  %t5556 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5545, i64 8)
  %t5568 = getelementptr i64, ptr %t5556, i64 0
  %t5560 = load i64, ptr %t5568
  %t5569 = getelementptr i64, ptr %t5556, i64 1
  %t5561 = load i64, ptr %t5569
  %t5570 = getelementptr i64, ptr %t5556, i64 2
  %t5562 = load i64, ptr %t5570
  %t5571 = getelementptr i64, ptr %t5556, i64 3
  %t5563 = load i64, ptr %t5571
  %t5572 = getelementptr i64, ptr %t5556, i64 4
  %t5564 = load i64, ptr %t5572
  %t5573 = getelementptr i64, ptr %t5556, i64 5
  %t5565 = load i64, ptr %t5573
  %t5574 = getelementptr i64, ptr %t5556, i64 6
  %t5566 = load i64, ptr %t5574
  %t5575 = getelementptr i64, ptr %t5556, i64 7
  %t5567 = load i64, ptr %t5575
  %t5557 = icmp sgt i64 %t5555, 8
  %t5558 = getelementptr i64, ptr %t5556, i64 8
  %t5559 = select i1 %t5557, ptr %t5558, ptr null
  %t5576 = call fastcc i64%t5553(i64 %t5549, i64 %t5555, i64 %t5560, i64 %t5561, i64 %t5562, i64 %t5563, i64 %t5564, i64 %t5565, i64 %t5566, i64 %t5567, ptr %t5559)
  %t5577 = or i64 %a0, 8
  %t5578 = and i64 %t5577, 7
  %t5579 = icmp eq i64 %t5578, 0
  br i1 %t5579, label %fixfast1161, label %fixslow1162
fixfast1161:
  %t5580 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5581 = extractvalue {i64, i1} %t5580, 0
  %t5582 = extractvalue {i64, i1} %t5580, 1
  br i1 %t5582, label %fixslow1162, label %fixmerge1163
fixslow1162:
  %t5583 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1163
fixmerge1163:
  %t5584 = phi i64 [ %t5581, %fixfast1161 ], [ %t5583, %fixslow1162 ]
  %t5585 = musttail call fastcc i64 @"scheme.base:code_1043"(i64 %self, i64 1, i64 %t5584, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5585
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5586 = icmp sge i64 %argc, 2
  br i1 %t5586, label %argok1165, label %arityerr1164
arityerr1164:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1165:
  %t5587 = call ptr @rt_alloc_words(i64 8)
  %t5588 = getelementptr i64, ptr %t5587, i64 0
  store i64 %a0, ptr %t5588
  %t5589 = getelementptr i64, ptr %t5587, i64 1
  store i64 %a1, ptr %t5589
  %t5590 = getelementptr i64, ptr %t5587, i64 2
  store i64 %a2, ptr %t5590
  %t5591 = getelementptr i64, ptr %t5587, i64 3
  store i64 %a3, ptr %t5591
  %t5592 = getelementptr i64, ptr %t5587, i64 4
  store i64 %a4, ptr %t5592
  %t5593 = getelementptr i64, ptr %t5587, i64 5
  store i64 %a5, ptr %t5593
  %t5594 = getelementptr i64, ptr %t5587, i64 6
  store i64 %a6, ptr %t5594
  %t5595 = getelementptr i64, ptr %t5587, i64 7
  store i64 %a7, ptr %t5595
  %t5596 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5587, ptr %overflow)
  %t5597 = call i64 @rt_null_p(i64 %t5596)
  %t5598 = icmp ne i64 %t5597, 1
  br i1 %t5598, label %then1166, label %else1167
then1166:
  %t5599 = call i64 @rt_string_length(i64 %a1)
  %t5600 = call ptr @rt_alloc_words(i64 5)
  %t5601 = ptrtoint ptr %t5600 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1041" to i64), ptr %t5600
  %t5602 = or i64 %t5601, 4
  %t5603 = getelementptr i64, ptr %t5600, i64 1
  store i64 %t5599, ptr %t5603
  %t5604 = getelementptr i64, ptr %t5600, i64 2
  store i64 %a0, ptr %t5604
  %t5605 = getelementptr i64, ptr %t5600, i64 3
  store i64 %a1, ptr %t5605
  %t5606 = getelementptr i64, ptr %t5600, i64 4
  store i64 %t5602, ptr %t5606
  %t5607 = musttail call fastcc i64 @"scheme.base:code_1041"(i64 %t5602, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5607
else1167:
  %t5608 = call i64 @rt_cons(i64 %a1, i64 %t5596)
  %t5609 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5609)
  %t5610 = and i64 %t5609, -8
  %t5611 = inttoptr i64 %t5610 to ptr
  %t5612 = load i64, ptr %t5611
  %t5613 = inttoptr i64 %t5612 to ptr
  %t5614 = call fastcc i64%t5613(i64 %t5609, i64 1, i64 %t5608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5615 = call ptr @rt_alloc_words(i64 5)
  %t5616 = ptrtoint ptr %t5615 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1043" to i64), ptr %t5615
  %t5617 = or i64 %t5616, 4
  %t5618 = getelementptr i64, ptr %t5615, i64 1
  store i64 %t5614, ptr %t5618
  %t5619 = getelementptr i64, ptr %t5615, i64 2
  store i64 %a0, ptr %t5619
  %t5620 = getelementptr i64, ptr %t5615, i64 3
  store i64 %t5608, ptr %t5620
  %t5621 = getelementptr i64, ptr %t5615, i64 4
  store i64 %t5617, ptr %t5621
  %t5622 = musttail call fastcc i64 @"scheme.base:code_1043"(i64 %t5617, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5622
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5623 = call i64 @rt_null_p(i64 2)
  %t5624 = icmp ne i64 %t5623, 1
  br i1 %t5624, label %then1168, label %else1169
then1168:
  %t5625 = call i64 @rt_string_length(i64 %a1)
  %t5626 = call ptr @rt_alloc_words(i64 5)
  %t5627 = ptrtoint ptr %t5626 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1041" to i64), ptr %t5626
  %t5628 = or i64 %t5627, 4
  %t5629 = getelementptr i64, ptr %t5626, i64 1
  store i64 %t5625, ptr %t5629
  %t5630 = getelementptr i64, ptr %t5626, i64 2
  store i64 %a0, ptr %t5630
  %t5631 = getelementptr i64, ptr %t5626, i64 3
  store i64 %a1, ptr %t5631
  %t5632 = getelementptr i64, ptr %t5626, i64 4
  store i64 %t5628, ptr %t5632
  %t5633 = musttail call fastcc i64 @"scheme.base:code_1041"(i64 %t5628, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5633
else1169:
  %t5634 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5635 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5635)
  %t5636 = and i64 %t5635, -8
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = load i64, ptr %t5637
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = call fastcc i64%t5639(i64 %t5635, i64 1, i64 %t5634, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5641 = call ptr @rt_alloc_words(i64 5)
  %t5642 = ptrtoint ptr %t5641 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1043" to i64), ptr %t5641
  %t5643 = or i64 %t5642, 4
  %t5644 = getelementptr i64, ptr %t5641, i64 1
  store i64 %t5640, ptr %t5644
  %t5645 = getelementptr i64, ptr %t5641, i64 2
  store i64 %a0, ptr %t5645
  %t5646 = getelementptr i64, ptr %t5641, i64 3
  store i64 %t5634, ptr %t5646
  %t5647 = getelementptr i64, ptr %t5641, i64 4
  store i64 %t5643, ptr %t5647
  %t5648 = musttail call fastcc i64 @"scheme.base:code_1043"(i64 %t5643, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5648
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5653 = icmp eq i64 %argc, 1
  br i1 %t5653, label %argok1171, label %arityerr1170
arityerr1170:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1171:
  %t5654 = call i64 @rt_cdr(i64 %a0)
  %t5655 = call i64 @rt_null_p(i64 %t5654)
  %t5656 = icmp ne i64 %t5655, 1
  br i1 %t5656, label %then1172, label %else1173
then1172:
  %t5657 = call i64 @rt_car(i64 %a0)
  %t5658 = call i64 @rt_string_length(i64 %t5657)
  ret i64 %t5658
else1173:
  %t5659 = call i64 @rt_car(i64 %a0)
  %t5660 = call i64 @rt_string_length(i64 %t5659)
  %t5661 = call i64 @rt_cdr(i64 %a0)
  %t5662 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5662)
  %t5663 = and i64 %t5662, -8
  %t5664 = inttoptr i64 %t5663 to ptr
  %t5665 = load i64, ptr %t5664
  %t5666 = inttoptr i64 %t5665 to ptr
  %t5667 = call fastcc i64%t5666(i64 %t5662, i64 1, i64 %t5661, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5668 = or i64 %t5660, %t5667
  %t5669 = and i64 %t5668, 7
  %t5670 = icmp eq i64 %t5669, 0
  br i1 %t5670, label %fixfast1174, label %fixslow1175
fixfast1174:
  %t5671 = icmp slt i64 %t5660, %t5667
  %t5672 = select i1 %t5671, i64 257, i64 1
  br label %fixmerge1176
fixslow1175:
  %t5673 = call i64 @rt_lt(i64 %t5660, i64 %t5667)
  br label %fixmerge1176
fixmerge1176:
  %t5674 = phi i64 [ %t5672, %fixfast1174 ], [ %t5673, %fixslow1175 ]
  %t5675 = icmp ne i64 %t5674, 1
  br i1 %t5675, label %then1177, label %else1178
then1177:
  ret i64 %t5660
else1178:
  ret i64 %t5667
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5680 = icmp eq i64 %argc, 2
  br i1 %t5680, label %argok1180, label %arityerr1179
arityerr1179:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1180:
  %t5681 = call i64 @rt_null_p(i64 %a0)
  %t5682 = icmp ne i64 %t5681, 1
  br i1 %t5682, label %then1181, label %else1182
then1181:
  ret i64 2
else1182:
  %t5683 = call i64 @rt_car(i64 %a0)
  %t5684 = call i64 @rt_string_ref(i64 %t5683, i64 %a1)
  %t5685 = call i64 @rt_cdr(i64 %a0)
  %t5686 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5686)
  %t5687 = and i64 %t5686, -8
  %t5688 = inttoptr i64 %t5687 to ptr
  %t5689 = load i64, ptr %t5688
  %t5690 = inttoptr i64 %t5689 to ptr
  %t5691 = call fastcc i64%t5690(i64 %t5686, i64 2, i64 %t5685, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5692 = call i64 @rt_cons(i64 %t5684, i64 %t5691)
  ret i64 %t5692
}

define fastcc i64 @"scheme.base:code_1065"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5697 = icmp eq i64 %argc, 1
  br i1 %t5697, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1184:
  %t5698 = and i64 %self, -8
  %t5699 = inttoptr i64 %t5698 to ptr
  %t5700 = getelementptr i64, ptr %t5699, i64 1
  %t5701 = load i64, ptr %t5700
  %t5702 = or i64 %a0, %t5701
  %t5703 = and i64 %t5702, 7
  %t5704 = icmp eq i64 %t5703, 0
  br i1 %t5704, label %fixfast1185, label %fixslow1186
fixfast1185:
  %t5705 = icmp eq i64 %a0, %t5701
  %t5706 = select i1 %t5705, i64 257, i64 1
  br label %fixmerge1187
fixslow1186:
  %t5707 = call i64 @rt_num_eq(i64 %a0, i64 %t5701)
  br label %fixmerge1187
fixmerge1187:
  %t5708 = phi i64 [ %t5706, %fixfast1185 ], [ %t5707, %fixslow1186 ]
  %t5709 = icmp ne i64 %t5708, 1
  br i1 %t5709, label %then1188, label %else1189
then1188:
  %t5710 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5710)
  %t5711 = and i64 %t5710, -8
  %t5712 = inttoptr i64 %t5711 to ptr
  %t5713 = load i64, ptr %t5712
  %t5714 = inttoptr i64 %t5713 to ptr
  %t5715 = musttail call fastcc i64 %t5714(i64 %t5710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5715
else1189:
  %t5716 = and i64 %self, -8
  %t5717 = inttoptr i64 %t5716 to ptr
  %t5718 = getelementptr i64, ptr %t5717, i64 2
  %t5719 = load i64, ptr %t5718
  %t5720 = and i64 %self, -8
  %t5721 = inttoptr i64 %t5720 to ptr
  %t5722 = getelementptr i64, ptr %t5721, i64 3
  %t5723 = load i64, ptr %t5722
  %t5724 = call i64 @rt_string_set(i64 %t5719, i64 %a0, i64 %t5723)
  %t5725 = or i64 %a0, 8
  %t5726 = and i64 %t5725, 7
  %t5727 = icmp eq i64 %t5726, 0
  br i1 %t5727, label %fixfast1190, label %fixslow1191
fixfast1190:
  %t5728 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5729 = extractvalue {i64, i1} %t5728, 0
  %t5730 = extractvalue {i64, i1} %t5728, 1
  br i1 %t5730, label %fixslow1191, label %fixmerge1192
fixslow1191:
  %t5731 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1192
fixmerge1192:
  %t5732 = phi i64 [ %t5729, %fixfast1190 ], [ %t5731, %fixslow1191 ]
  %t5733 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %self, i64 1, i64 %t5732, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5733
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5734 = icmp sge i64 %argc, 2
  br i1 %t5734, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1194:
  %t5735 = call ptr @rt_alloc_words(i64 8)
  %t5736 = getelementptr i64, ptr %t5735, i64 0
  store i64 %a0, ptr %t5736
  %t5737 = getelementptr i64, ptr %t5735, i64 1
  store i64 %a1, ptr %t5737
  %t5738 = getelementptr i64, ptr %t5735, i64 2
  store i64 %a2, ptr %t5738
  %t5739 = getelementptr i64, ptr %t5735, i64 3
  store i64 %a3, ptr %t5739
  %t5740 = getelementptr i64, ptr %t5735, i64 4
  store i64 %a4, ptr %t5740
  %t5741 = getelementptr i64, ptr %t5735, i64 5
  store i64 %a5, ptr %t5741
  %t5742 = getelementptr i64, ptr %t5735, i64 6
  store i64 %a6, ptr %t5742
  %t5743 = getelementptr i64, ptr %t5735, i64 7
  store i64 %a7, ptr %t5743
  %t5744 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5735, ptr %overflow)
  %t5745 = call i64 @rt_string_length(i64 %a0)
  %t5746 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5746)
  %t5747 = and i64 %t5746, -8
  %t5748 = inttoptr i64 %t5747 to ptr
  %t5749 = load i64, ptr %t5748
  %t5750 = inttoptr i64 %t5749 to ptr
  %t5751 = call fastcc i64%t5750(i64 %t5746, i64 1, i64 %t5744, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5752 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5752)
  %t5753 = and i64 %t5752, -8
  %t5754 = inttoptr i64 %t5753 to ptr
  %t5755 = load i64, ptr %t5754
  %t5756 = inttoptr i64 %t5755 to ptr
  %t5757 = call fastcc i64%t5756(i64 %t5752, i64 2, i64 %t5744, i64 %t5745, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5758 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5759 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5759)
  %t5760 = and i64 %t5759, -8
  %t5761 = inttoptr i64 %t5760 to ptr
  %t5762 = load i64, ptr %t5761
  %t5763 = inttoptr i64 %t5762 to ptr
  %t5764 = call fastcc i64%t5763(i64 %t5759, i64 4, i64 %t5758, i64 %t5751, i64 %t5757, i64 %t5745, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5765 = call ptr @rt_alloc_words(i64 5)
  %t5766 = ptrtoint ptr %t5765 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1065" to i64), ptr %t5765
  %t5767 = or i64 %t5766, 4
  %t5768 = getelementptr i64, ptr %t5765, i64 1
  store i64 %t5757, ptr %t5768
  %t5769 = getelementptr i64, ptr %t5765, i64 2
  store i64 %a0, ptr %t5769
  %t5770 = getelementptr i64, ptr %t5765, i64 3
  store i64 %a1, ptr %t5770
  %t5771 = getelementptr i64, ptr %t5765, i64 4
  store i64 %t5767, ptr %t5771
  %t5772 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %t5767, i64 1, i64 %t5751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5772
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5773 = call i64 @rt_string_length(i64 %a0)
  %t5774 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5774)
  %t5775 = and i64 %t5774, -8
  %t5776 = inttoptr i64 %t5775 to ptr
  %t5777 = load i64, ptr %t5776
  %t5778 = inttoptr i64 %t5777 to ptr
  %t5779 = call fastcc i64%t5778(i64 %t5774, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5780 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5780)
  %t5781 = and i64 %t5780, -8
  %t5782 = inttoptr i64 %t5781 to ptr
  %t5783 = load i64, ptr %t5782
  %t5784 = inttoptr i64 %t5783 to ptr
  %t5785 = call fastcc i64%t5784(i64 %t5780, i64 2, i64 2, i64 %t5773, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5786 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5787 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5787)
  %t5788 = and i64 %t5787, -8
  %t5789 = inttoptr i64 %t5788 to ptr
  %t5790 = load i64, ptr %t5789
  %t5791 = inttoptr i64 %t5790 to ptr
  %t5792 = call fastcc i64%t5791(i64 %t5787, i64 4, i64 %t5786, i64 %t5779, i64 %t5785, i64 %t5773, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5793 = call ptr @rt_alloc_words(i64 5)
  %t5794 = ptrtoint ptr %t5793 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1065" to i64), ptr %t5793
  %t5795 = or i64 %t5794, 4
  %t5796 = getelementptr i64, ptr %t5793, i64 1
  store i64 %t5785, ptr %t5796
  %t5797 = getelementptr i64, ptr %t5793, i64 2
  store i64 %a0, ptr %t5797
  %t5798 = getelementptr i64, ptr %t5793, i64 3
  store i64 %a1, ptr %t5798
  %t5799 = getelementptr i64, ptr %t5793, i64 4
  store i64 %t5795, ptr %t5799
  %t5800 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %t5795, i64 1, i64 %t5779, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5800
}

define fastcc i64 @"scheme.base:code_1085"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5805 = icmp eq i64 %argc, 1
  br i1 %t5805, label %argok1196, label %arityerr1195
arityerr1195:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1196:
  %t5806 = or i64 %a0, 0
  %t5807 = and i64 %t5806, 7
  %t5808 = icmp eq i64 %t5807, 0
  br i1 %t5808, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t5809 = icmp slt i64 %a0, 0
  %t5810 = select i1 %t5809, i64 257, i64 1
  br label %fixmerge1199
fixslow1198:
  %t5811 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1199
fixmerge1199:
  %t5812 = phi i64 [ %t5810, %fixfast1197 ], [ %t5811, %fixslow1198 ]
  %t5813 = icmp ne i64 %t5812, 1
  br i1 %t5813, label %then1200, label %else1201
then1200:
  %t5814 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5814)
  %t5815 = and i64 %t5814, -8
  %t5816 = inttoptr i64 %t5815 to ptr
  %t5817 = load i64, ptr %t5816
  %t5818 = inttoptr i64 %t5817 to ptr
  %t5819 = musttail call fastcc i64 %t5818(i64 %t5814, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5819
else1201:
  %t5820 = and i64 %self, -8
  %t5821 = inttoptr i64 %t5820 to ptr
  %t5822 = getelementptr i64, ptr %t5821, i64 1
  %t5823 = load i64, ptr %t5822
  %t5824 = and i64 %self, -8
  %t5825 = inttoptr i64 %t5824 to ptr
  %t5826 = getelementptr i64, ptr %t5825, i64 2
  %t5827 = load i64, ptr %t5826
  %t5828 = or i64 %t5827, %a0
  %t5829 = and i64 %t5828, 7
  %t5830 = icmp eq i64 %t5829, 0
  br i1 %t5830, label %fixfast1202, label %fixslow1203
fixfast1202:
  %t5831 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5827, i64 %a0)
  %t5832 = extractvalue {i64, i1} %t5831, 0
  %t5833 = extractvalue {i64, i1} %t5831, 1
  br i1 %t5833, label %fixslow1203, label %fixmerge1204
fixslow1203:
  %t5834 = call i64 @rt_add(i64 %t5827, i64 %a0)
  br label %fixmerge1204
fixmerge1204:
  %t5835 = phi i64 [ %t5832, %fixfast1202 ], [ %t5834, %fixslow1203 ]
  %t5836 = and i64 %self, -8
  %t5837 = inttoptr i64 %t5836 to ptr
  %t5838 = getelementptr i64, ptr %t5837, i64 3
  %t5839 = load i64, ptr %t5838
  %t5840 = and i64 %self, -8
  %t5841 = inttoptr i64 %t5840 to ptr
  %t5842 = getelementptr i64, ptr %t5841, i64 4
  %t5843 = load i64, ptr %t5842
  %t5844 = or i64 %t5843, %a0
  %t5845 = and i64 %t5844, 7
  %t5846 = icmp eq i64 %t5845, 0
  br i1 %t5846, label %fixfast1205, label %fixslow1206
fixfast1205:
  %t5847 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5843, i64 %a0)
  %t5848 = extractvalue {i64, i1} %t5847, 0
  %t5849 = extractvalue {i64, i1} %t5847, 1
  br i1 %t5849, label %fixslow1206, label %fixmerge1207
fixslow1206:
  %t5850 = call i64 @rt_add(i64 %t5843, i64 %a0)
  br label %fixmerge1207
fixmerge1207:
  %t5851 = phi i64 [ %t5848, %fixfast1205 ], [ %t5850, %fixslow1206 ]
  %t5852 = call i64 @rt_string_ref(i64 %t5839, i64 %t5851)
  %t5853 = call i64 @rt_string_set(i64 %t5823, i64 %t5835, i64 %t5852)
  %t5854 = or i64 %a0, 8
  %t5855 = and i64 %t5854, 7
  %t5856 = icmp eq i64 %t5855, 0
  br i1 %t5856, label %fixfast1208, label %fixslow1209
fixfast1208:
  %t5857 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5858 = extractvalue {i64, i1} %t5857, 0
  %t5859 = extractvalue {i64, i1} %t5857, 1
  br i1 %t5859, label %fixslow1209, label %fixmerge1210
fixslow1209:
  %t5860 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1210
fixmerge1210:
  %t5861 = phi i64 [ %t5858, %fixfast1208 ], [ %t5860, %fixslow1209 ]
  %t5862 = musttail call fastcc i64 @"scheme.base:code_1085"(i64 %self, i64 1, i64 %t5861, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5862
}

define fastcc i64 @"scheme.base:code_1087"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5863 = icmp eq i64 %argc, 1
  br i1 %t5863, label %argok1212, label %arityerr1211
arityerr1211:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1212:
  %t5864 = and i64 %self, -8
  %t5865 = inttoptr i64 %t5864 to ptr
  %t5866 = getelementptr i64, ptr %t5865, i64 1
  %t5867 = load i64, ptr %t5866
  %t5868 = and i64 %self, -8
  %t5869 = inttoptr i64 %t5868 to ptr
  %t5870 = getelementptr i64, ptr %t5869, i64 2
  %t5871 = load i64, ptr %t5870
  %t5872 = or i64 %t5867, %t5871
  %t5873 = and i64 %t5872, 7
  %t5874 = icmp eq i64 %t5873, 0
  br i1 %t5874, label %fixfast1213, label %fixslow1214
fixfast1213:
  %t5875 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5867, i64 %t5871)
  %t5876 = extractvalue {i64, i1} %t5875, 0
  %t5877 = extractvalue {i64, i1} %t5875, 1
  br i1 %t5877, label %fixslow1214, label %fixmerge1215
fixslow1214:
  %t5878 = call i64 @rt_sub(i64 %t5867, i64 %t5871)
  br label %fixmerge1215
fixmerge1215:
  %t5879 = phi i64 [ %t5876, %fixfast1213 ], [ %t5878, %fixslow1214 ]
  %t5880 = or i64 %a0, %t5879
  %t5881 = and i64 %t5880, 7
  %t5882 = icmp eq i64 %t5881, 0
  br i1 %t5882, label %fixfast1216, label %fixslow1217
fixfast1216:
  %t5883 = icmp eq i64 %a0, %t5879
  %t5884 = select i1 %t5883, i64 257, i64 1
  br label %fixmerge1218
fixslow1217:
  %t5885 = call i64 @rt_num_eq(i64 %a0, i64 %t5879)
  br label %fixmerge1218
fixmerge1218:
  %t5886 = phi i64 [ %t5884, %fixfast1216 ], [ %t5885, %fixslow1217 ]
  %t5887 = icmp ne i64 %t5886, 1
  br i1 %t5887, label %then1219, label %else1220
then1219:
  %t5888 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5888)
  %t5889 = and i64 %t5888, -8
  %t5890 = inttoptr i64 %t5889 to ptr
  %t5891 = load i64, ptr %t5890
  %t5892 = inttoptr i64 %t5891 to ptr
  %t5893 = musttail call fastcc i64 %t5892(i64 %t5888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5893
else1220:
  %t5894 = and i64 %self, -8
  %t5895 = inttoptr i64 %t5894 to ptr
  %t5896 = getelementptr i64, ptr %t5895, i64 3
  %t5897 = load i64, ptr %t5896
  %t5898 = and i64 %self, -8
  %t5899 = inttoptr i64 %t5898 to ptr
  %t5900 = getelementptr i64, ptr %t5899, i64 4
  %t5901 = load i64, ptr %t5900
  %t5902 = or i64 %t5901, %a0
  %t5903 = and i64 %t5902, 7
  %t5904 = icmp eq i64 %t5903, 0
  br i1 %t5904, label %fixfast1221, label %fixslow1222
fixfast1221:
  %t5905 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5901, i64 %a0)
  %t5906 = extractvalue {i64, i1} %t5905, 0
  %t5907 = extractvalue {i64, i1} %t5905, 1
  br i1 %t5907, label %fixslow1222, label %fixmerge1223
fixslow1222:
  %t5908 = call i64 @rt_add(i64 %t5901, i64 %a0)
  br label %fixmerge1223
fixmerge1223:
  %t5909 = phi i64 [ %t5906, %fixfast1221 ], [ %t5908, %fixslow1222 ]
  %t5910 = and i64 %self, -8
  %t5911 = inttoptr i64 %t5910 to ptr
  %t5912 = getelementptr i64, ptr %t5911, i64 5
  %t5913 = load i64, ptr %t5912
  %t5914 = and i64 %self, -8
  %t5915 = inttoptr i64 %t5914 to ptr
  %t5916 = getelementptr i64, ptr %t5915, i64 2
  %t5917 = load i64, ptr %t5916
  %t5918 = or i64 %t5917, %a0
  %t5919 = and i64 %t5918, 7
  %t5920 = icmp eq i64 %t5919, 0
  br i1 %t5920, label %fixfast1224, label %fixslow1225
fixfast1224:
  %t5921 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5917, i64 %a0)
  %t5922 = extractvalue {i64, i1} %t5921, 0
  %t5923 = extractvalue {i64, i1} %t5921, 1
  br i1 %t5923, label %fixslow1225, label %fixmerge1226
fixslow1225:
  %t5924 = call i64 @rt_add(i64 %t5917, i64 %a0)
  br label %fixmerge1226
fixmerge1226:
  %t5925 = phi i64 [ %t5922, %fixfast1224 ], [ %t5924, %fixslow1225 ]
  %t5926 = call i64 @rt_string_ref(i64 %t5913, i64 %t5925)
  %t5927 = call i64 @rt_string_set(i64 %t5897, i64 %t5909, i64 %t5926)
  %t5928 = or i64 %a0, 8
  %t5929 = and i64 %t5928, 7
  %t5930 = icmp eq i64 %t5929, 0
  br i1 %t5930, label %fixfast1227, label %fixslow1228
fixfast1227:
  %t5931 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5932 = extractvalue {i64, i1} %t5931, 0
  %t5933 = extractvalue {i64, i1} %t5931, 1
  br i1 %t5933, label %fixslow1228, label %fixmerge1229
fixslow1228:
  %t5934 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1229
fixmerge1229:
  %t5935 = phi i64 [ %t5932, %fixfast1227 ], [ %t5934, %fixslow1228 ]
  %t5936 = musttail call fastcc i64 @"scheme.base:code_1087"(i64 %self, i64 1, i64 %t5935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5936
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5937 = icmp sge i64 %argc, 3
  br i1 %t5937, label %argok1231, label %arityerr1230
arityerr1230:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1231:
  %t5938 = call ptr @rt_alloc_words(i64 8)
  %t5939 = getelementptr i64, ptr %t5938, i64 0
  store i64 %a0, ptr %t5939
  %t5940 = getelementptr i64, ptr %t5938, i64 1
  store i64 %a1, ptr %t5940
  %t5941 = getelementptr i64, ptr %t5938, i64 2
  store i64 %a2, ptr %t5941
  %t5942 = getelementptr i64, ptr %t5938, i64 3
  store i64 %a3, ptr %t5942
  %t5943 = getelementptr i64, ptr %t5938, i64 4
  store i64 %a4, ptr %t5943
  %t5944 = getelementptr i64, ptr %t5938, i64 5
  store i64 %a5, ptr %t5944
  %t5945 = getelementptr i64, ptr %t5938, i64 6
  store i64 %a6, ptr %t5945
  %t5946 = getelementptr i64, ptr %t5938, i64 7
  store i64 %a7, ptr %t5946
  %t5947 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t5938, ptr %overflow)
  %t5948 = call i64 @rt_string_length(i64 %a2)
  %t5949 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5949)
  %t5950 = and i64 %t5949, -8
  %t5951 = inttoptr i64 %t5950 to ptr
  %t5952 = load i64, ptr %t5951
  %t5953 = inttoptr i64 %t5952 to ptr
  %t5954 = call fastcc i64%t5953(i64 %t5949, i64 1, i64 %t5947, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5955 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5955)
  %t5956 = and i64 %t5955, -8
  %t5957 = inttoptr i64 %t5956 to ptr
  %t5958 = load i64, ptr %t5957
  %t5959 = inttoptr i64 %t5958 to ptr
  %t5960 = call fastcc i64%t5959(i64 %t5955, i64 2, i64 %t5947, i64 %t5948, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5961 = call i64 @rt_intern(ptr @.str.sym.41)
  %t5962 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5962)
  %t5963 = and i64 %t5962, -8
  %t5964 = inttoptr i64 %t5963 to ptr
  %t5965 = load i64, ptr %t5964
  %t5966 = inttoptr i64 %t5965 to ptr
  %t5967 = call fastcc i64%t5966(i64 %t5962, i64 4, i64 %t5961, i64 %t5954, i64 %t5960, i64 %t5948, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5968 = call i64 @rt_intern(ptr @.str.sym.41)
  %t5969 = or i64 %t5960, %t5954
  %t5970 = and i64 %t5969, 7
  %t5971 = icmp eq i64 %t5970, 0
  br i1 %t5971, label %fixfast1232, label %fixslow1233
fixfast1232:
  %t5972 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5960, i64 %t5954)
  %t5973 = extractvalue {i64, i1} %t5972, 0
  %t5974 = extractvalue {i64, i1} %t5972, 1
  br i1 %t5974, label %fixslow1233, label %fixmerge1234
fixslow1233:
  %t5975 = call i64 @rt_sub(i64 %t5960, i64 %t5954)
  br label %fixmerge1234
fixmerge1234:
  %t5976 = phi i64 [ %t5973, %fixfast1232 ], [ %t5975, %fixslow1233 ]
  %t5977 = or i64 %a1, %t5976
  %t5978 = and i64 %t5977, 7
  %t5979 = icmp eq i64 %t5978, 0
  br i1 %t5979, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t5980 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5976)
  %t5981 = extractvalue {i64, i1} %t5980, 0
  %t5982 = extractvalue {i64, i1} %t5980, 1
  br i1 %t5982, label %fixslow1236, label %fixmerge1237
fixslow1236:
  %t5983 = call i64 @rt_add(i64 %a1, i64 %t5976)
  br label %fixmerge1237
fixmerge1237:
  %t5984 = phi i64 [ %t5981, %fixfast1235 ], [ %t5983, %fixslow1236 ]
  %t5985 = call i64 @rt_string_length(i64 %a0)
  %t5986 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5986)
  %t5987 = and i64 %t5986, -8
  %t5988 = inttoptr i64 %t5987 to ptr
  %t5989 = load i64, ptr %t5988
  %t5990 = inttoptr i64 %t5989 to ptr
  %t5991 = call fastcc i64%t5990(i64 %t5986, i64 4, i64 %t5968, i64 %a1, i64 %t5984, i64 %t5985, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5992 = or i64 %t5954, %a1
  %t5993 = and i64 %t5992, 7
  %t5994 = icmp eq i64 %t5993, 0
  br i1 %t5994, label %fixfast1238, label %fixslow1239
fixfast1238:
  %t5995 = icmp slt i64 %t5954, %a1
  %t5996 = select i1 %t5995, i64 257, i64 1
  br label %fixmerge1240
fixslow1239:
  %t5997 = call i64 @rt_lt(i64 %t5954, i64 %a1)
  br label %fixmerge1240
fixmerge1240:
  %t5998 = phi i64 [ %t5996, %fixfast1238 ], [ %t5997, %fixslow1239 ]
  %t5999 = icmp ne i64 %t5998, 1
  br i1 %t5999, label %then1241, label %else1242
then1241:
  %t6000 = call ptr @rt_alloc_words(i64 6)
  %t6001 = ptrtoint ptr %t6000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1085" to i64), ptr %t6000
  %t6002 = or i64 %t6001, 4
  %t6003 = getelementptr i64, ptr %t6000, i64 1
  store i64 %a0, ptr %t6003
  %t6004 = getelementptr i64, ptr %t6000, i64 2
  store i64 %a1, ptr %t6004
  %t6005 = getelementptr i64, ptr %t6000, i64 3
  store i64 %a2, ptr %t6005
  %t6006 = getelementptr i64, ptr %t6000, i64 4
  store i64 %t5954, ptr %t6006
  %t6007 = getelementptr i64, ptr %t6000, i64 5
  store i64 %t6002, ptr %t6007
  %t6008 = or i64 %t5960, %t5954
  %t6009 = and i64 %t6008, 7
  %t6010 = icmp eq i64 %t6009, 0
  br i1 %t6010, label %fixfast1243, label %fixslow1244
fixfast1243:
  %t6011 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5960, i64 %t5954)
  %t6012 = extractvalue {i64, i1} %t6011, 0
  %t6013 = extractvalue {i64, i1} %t6011, 1
  br i1 %t6013, label %fixslow1244, label %fixmerge1245
fixslow1244:
  %t6014 = call i64 @rt_sub(i64 %t5960, i64 %t5954)
  br label %fixmerge1245
fixmerge1245:
  %t6015 = phi i64 [ %t6012, %fixfast1243 ], [ %t6014, %fixslow1244 ]
  %t6016 = or i64 %t6015, 8
  %t6017 = and i64 %t6016, 7
  %t6018 = icmp eq i64 %t6017, 0
  br i1 %t6018, label %fixfast1246, label %fixslow1247
fixfast1246:
  %t6019 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6015, i64 8)
  %t6020 = extractvalue {i64, i1} %t6019, 0
  %t6021 = extractvalue {i64, i1} %t6019, 1
  br i1 %t6021, label %fixslow1247, label %fixmerge1248
fixslow1247:
  %t6022 = call i64 @rt_sub(i64 %t6015, i64 8)
  br label %fixmerge1248
fixmerge1248:
  %t6023 = phi i64 [ %t6020, %fixfast1246 ], [ %t6022, %fixslow1247 ]
  %t6024 = musttail call fastcc i64 @"scheme.base:code_1085"(i64 %t6002, i64 1, i64 %t6023, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6024
else1242:
  %t6025 = call ptr @rt_alloc_words(i64 7)
  %t6026 = ptrtoint ptr %t6025 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1087" to i64), ptr %t6025
  %t6027 = or i64 %t6026, 4
  %t6028 = getelementptr i64, ptr %t6025, i64 1
  store i64 %t5960, ptr %t6028
  %t6029 = getelementptr i64, ptr %t6025, i64 2
  store i64 %t5954, ptr %t6029
  %t6030 = getelementptr i64, ptr %t6025, i64 3
  store i64 %a0, ptr %t6030
  %t6031 = getelementptr i64, ptr %t6025, i64 4
  store i64 %a1, ptr %t6031
  %t6032 = getelementptr i64, ptr %t6025, i64 5
  store i64 %a2, ptr %t6032
  %t6033 = getelementptr i64, ptr %t6025, i64 6
  store i64 %t6027, ptr %t6033
  %t6034 = musttail call fastcc i64 @"scheme.base:code_1087"(i64 %t6027, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6034
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6035 = call i64 @rt_string_length(i64 %a2)
  %t6036 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6036)
  %t6037 = and i64 %t6036, -8
  %t6038 = inttoptr i64 %t6037 to ptr
  %t6039 = load i64, ptr %t6038
  %t6040 = inttoptr i64 %t6039 to ptr
  %t6041 = call fastcc i64%t6040(i64 %t6036, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6042 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6042)
  %t6043 = and i64 %t6042, -8
  %t6044 = inttoptr i64 %t6043 to ptr
  %t6045 = load i64, ptr %t6044
  %t6046 = inttoptr i64 %t6045 to ptr
  %t6047 = call fastcc i64%t6046(i64 %t6042, i64 2, i64 2, i64 %t6035, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6048 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6049 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6049)
  %t6050 = and i64 %t6049, -8
  %t6051 = inttoptr i64 %t6050 to ptr
  %t6052 = load i64, ptr %t6051
  %t6053 = inttoptr i64 %t6052 to ptr
  %t6054 = call fastcc i64%t6053(i64 %t6049, i64 4, i64 %t6048, i64 %t6041, i64 %t6047, i64 %t6035, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6055 = call i64 @rt_intern(ptr @.str.sym.41)
  %t6056 = or i64 %t6047, %t6041
  %t6057 = and i64 %t6056, 7
  %t6058 = icmp eq i64 %t6057, 0
  br i1 %t6058, label %fixfast1249, label %fixslow1250
fixfast1249:
  %t6059 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6047, i64 %t6041)
  %t6060 = extractvalue {i64, i1} %t6059, 0
  %t6061 = extractvalue {i64, i1} %t6059, 1
  br i1 %t6061, label %fixslow1250, label %fixmerge1251
fixslow1250:
  %t6062 = call i64 @rt_sub(i64 %t6047, i64 %t6041)
  br label %fixmerge1251
fixmerge1251:
  %t6063 = phi i64 [ %t6060, %fixfast1249 ], [ %t6062, %fixslow1250 ]
  %t6064 = or i64 %a1, %t6063
  %t6065 = and i64 %t6064, 7
  %t6066 = icmp eq i64 %t6065, 0
  br i1 %t6066, label %fixfast1252, label %fixslow1253
fixfast1252:
  %t6067 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6063)
  %t6068 = extractvalue {i64, i1} %t6067, 0
  %t6069 = extractvalue {i64, i1} %t6067, 1
  br i1 %t6069, label %fixslow1253, label %fixmerge1254
fixslow1253:
  %t6070 = call i64 @rt_add(i64 %a1, i64 %t6063)
  br label %fixmerge1254
fixmerge1254:
  %t6071 = phi i64 [ %t6068, %fixfast1252 ], [ %t6070, %fixslow1253 ]
  %t6072 = call i64 @rt_string_length(i64 %a0)
  %t6073 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6073)
  %t6074 = and i64 %t6073, -8
  %t6075 = inttoptr i64 %t6074 to ptr
  %t6076 = load i64, ptr %t6075
  %t6077 = inttoptr i64 %t6076 to ptr
  %t6078 = call fastcc i64%t6077(i64 %t6073, i64 4, i64 %t6055, i64 %a1, i64 %t6071, i64 %t6072, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6079 = or i64 %t6041, %a1
  %t6080 = and i64 %t6079, 7
  %t6081 = icmp eq i64 %t6080, 0
  br i1 %t6081, label %fixfast1255, label %fixslow1256
fixfast1255:
  %t6082 = icmp slt i64 %t6041, %a1
  %t6083 = select i1 %t6082, i64 257, i64 1
  br label %fixmerge1257
fixslow1256:
  %t6084 = call i64 @rt_lt(i64 %t6041, i64 %a1)
  br label %fixmerge1257
fixmerge1257:
  %t6085 = phi i64 [ %t6083, %fixfast1255 ], [ %t6084, %fixslow1256 ]
  %t6086 = icmp ne i64 %t6085, 1
  br i1 %t6086, label %then1258, label %else1259
then1258:
  %t6087 = call ptr @rt_alloc_words(i64 6)
  %t6088 = ptrtoint ptr %t6087 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1085" to i64), ptr %t6087
  %t6089 = or i64 %t6088, 4
  %t6090 = getelementptr i64, ptr %t6087, i64 1
  store i64 %a0, ptr %t6090
  %t6091 = getelementptr i64, ptr %t6087, i64 2
  store i64 %a1, ptr %t6091
  %t6092 = getelementptr i64, ptr %t6087, i64 3
  store i64 %a2, ptr %t6092
  %t6093 = getelementptr i64, ptr %t6087, i64 4
  store i64 %t6041, ptr %t6093
  %t6094 = getelementptr i64, ptr %t6087, i64 5
  store i64 %t6089, ptr %t6094
  %t6095 = or i64 %t6047, %t6041
  %t6096 = and i64 %t6095, 7
  %t6097 = icmp eq i64 %t6096, 0
  br i1 %t6097, label %fixfast1260, label %fixslow1261
fixfast1260:
  %t6098 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6047, i64 %t6041)
  %t6099 = extractvalue {i64, i1} %t6098, 0
  %t6100 = extractvalue {i64, i1} %t6098, 1
  br i1 %t6100, label %fixslow1261, label %fixmerge1262
fixslow1261:
  %t6101 = call i64 @rt_sub(i64 %t6047, i64 %t6041)
  br label %fixmerge1262
fixmerge1262:
  %t6102 = phi i64 [ %t6099, %fixfast1260 ], [ %t6101, %fixslow1261 ]
  %t6103 = or i64 %t6102, 8
  %t6104 = and i64 %t6103, 7
  %t6105 = icmp eq i64 %t6104, 0
  br i1 %t6105, label %fixfast1263, label %fixslow1264
fixfast1263:
  %t6106 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6102, i64 8)
  %t6107 = extractvalue {i64, i1} %t6106, 0
  %t6108 = extractvalue {i64, i1} %t6106, 1
  br i1 %t6108, label %fixslow1264, label %fixmerge1265
fixslow1264:
  %t6109 = call i64 @rt_sub(i64 %t6102, i64 8)
  br label %fixmerge1265
fixmerge1265:
  %t6110 = phi i64 [ %t6107, %fixfast1263 ], [ %t6109, %fixslow1264 ]
  %t6111 = musttail call fastcc i64 @"scheme.base:code_1085"(i64 %t6089, i64 1, i64 %t6110, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6111
else1259:
  %t6112 = call ptr @rt_alloc_words(i64 7)
  %t6113 = ptrtoint ptr %t6112 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1087" to i64), ptr %t6112
  %t6114 = or i64 %t6113, 4
  %t6115 = getelementptr i64, ptr %t6112, i64 1
  store i64 %t6047, ptr %t6115
  %t6116 = getelementptr i64, ptr %t6112, i64 2
  store i64 %t6041, ptr %t6116
  %t6117 = getelementptr i64, ptr %t6112, i64 3
  store i64 %a0, ptr %t6117
  %t6118 = getelementptr i64, ptr %t6112, i64 4
  store i64 %a1, ptr %t6118
  %t6119 = getelementptr i64, ptr %t6112, i64 5
  store i64 %a2, ptr %t6119
  %t6120 = getelementptr i64, ptr %t6112, i64 6
  store i64 %t6114, ptr %t6120
  %t6121 = musttail call fastcc i64 @"scheme.base:code_1087"(i64 %t6114, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6121
}

define fastcc i64 @"scheme.base:code_1100"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6126 = icmp eq i64 %argc, 1
  br i1 %t6126, label %argok1267, label %arityerr1266
arityerr1266:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1267:
  %t6127 = and i64 %self, -8
  %t6128 = inttoptr i64 %t6127 to ptr
  %t6129 = getelementptr i64, ptr %t6128, i64 1
  %t6130 = load i64, ptr %t6129
  %t6131 = or i64 %a0, %t6130
  %t6132 = and i64 %t6131, 7
  %t6133 = icmp eq i64 %t6132, 0
  br i1 %t6133, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t6134 = icmp eq i64 %a0, %t6130
  %t6135 = select i1 %t6134, i64 257, i64 1
  br label %fixmerge1270
fixslow1269:
  %t6136 = call i64 @rt_num_eq(i64 %a0, i64 %t6130)
  br label %fixmerge1270
fixmerge1270:
  %t6137 = phi i64 [ %t6135, %fixfast1268 ], [ %t6136, %fixslow1269 ]
  %t6138 = icmp ne i64 %t6137, 1
  br i1 %t6138, label %then1271, label %else1272
then1271:
  %t6139 = and i64 %self, -8
  %t6140 = inttoptr i64 %t6139 to ptr
  %t6141 = getelementptr i64, ptr %t6140, i64 2
  %t6142 = load i64, ptr %t6141
  ret i64 %t6142
else1272:
  %t6143 = and i64 %self, -8
  %t6144 = inttoptr i64 %t6143 to ptr
  %t6145 = getelementptr i64, ptr %t6144, i64 2
  %t6146 = load i64, ptr %t6145
  %t6147 = and i64 %self, -8
  %t6148 = inttoptr i64 %t6147 to ptr
  %t6149 = getelementptr i64, ptr %t6148, i64 3
  %t6150 = load i64, ptr %t6149
  %t6151 = or i64 %a0, %t6150
  %t6152 = and i64 %t6151, 7
  %t6153 = icmp eq i64 %t6152, 0
  br i1 %t6153, label %fixfast1273, label %fixslow1274
fixfast1273:
  %t6154 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6150)
  %t6155 = extractvalue {i64, i1} %t6154, 0
  %t6156 = extractvalue {i64, i1} %t6154, 1
  br i1 %t6156, label %fixslow1274, label %fixmerge1275
fixslow1274:
  %t6157 = call i64 @rt_sub(i64 %a0, i64 %t6150)
  br label %fixmerge1275
fixmerge1275:
  %t6158 = phi i64 [ %t6155, %fixfast1273 ], [ %t6157, %fixslow1274 ]
  %t6159 = and i64 %self, -8
  %t6160 = inttoptr i64 %t6159 to ptr
  %t6161 = getelementptr i64, ptr %t6160, i64 4
  %t6162 = load i64, ptr %t6161
  %t6163 = call i64 @rt_bytevector_u8_ref(i64 %t6162, i64 %a0)
  %t6164 = call i64 @rt_bytevector_u8_set(i64 %t6146, i64 %t6158, i64 %t6163)
  %t6165 = or i64 %a0, 8
  %t6166 = and i64 %t6165, 7
  %t6167 = icmp eq i64 %t6166, 0
  br i1 %t6167, label %fixfast1276, label %fixslow1277
fixfast1276:
  %t6168 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6169 = extractvalue {i64, i1} %t6168, 0
  %t6170 = extractvalue {i64, i1} %t6168, 1
  br i1 %t6170, label %fixslow1277, label %fixmerge1278
fixslow1277:
  %t6171 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1278
fixmerge1278:
  %t6172 = phi i64 [ %t6169, %fixfast1276 ], [ %t6171, %fixslow1277 ]
  %t6173 = musttail call fastcc i64 @"scheme.base:code_1100"(i64 %self, i64 1, i64 %t6172, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6173
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6174 = icmp sge i64 %argc, 1
  br i1 %t6174, label %argok1280, label %arityerr1279
arityerr1279:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1280:
  %t6175 = call ptr @rt_alloc_words(i64 8)
  %t6176 = getelementptr i64, ptr %t6175, i64 0
  store i64 %a0, ptr %t6176
  %t6177 = getelementptr i64, ptr %t6175, i64 1
  store i64 %a1, ptr %t6177
  %t6178 = getelementptr i64, ptr %t6175, i64 2
  store i64 %a2, ptr %t6178
  %t6179 = getelementptr i64, ptr %t6175, i64 3
  store i64 %a3, ptr %t6179
  %t6180 = getelementptr i64, ptr %t6175, i64 4
  store i64 %a4, ptr %t6180
  %t6181 = getelementptr i64, ptr %t6175, i64 5
  store i64 %a5, ptr %t6181
  %t6182 = getelementptr i64, ptr %t6175, i64 6
  store i64 %a6, ptr %t6182
  %t6183 = getelementptr i64, ptr %t6175, i64 7
  store i64 %a7, ptr %t6183
  %t6184 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6175, ptr %overflow)
  %t6185 = call i64 @rt_bytevector_length(i64 %a0)
  %t6186 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6186)
  %t6187 = and i64 %t6186, -8
  %t6188 = inttoptr i64 %t6187 to ptr
  %t6189 = load i64, ptr %t6188
  %t6190 = inttoptr i64 %t6189 to ptr
  %t6191 = call fastcc i64%t6190(i64 %t6186, i64 1, i64 %t6184, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6192 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6192)
  %t6193 = and i64 %t6192, -8
  %t6194 = inttoptr i64 %t6193 to ptr
  %t6195 = load i64, ptr %t6194
  %t6196 = inttoptr i64 %t6195 to ptr
  %t6197 = call fastcc i64%t6196(i64 %t6192, i64 2, i64 %t6184, i64 %t6185, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6198 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6199 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6199)
  %t6200 = and i64 %t6199, -8
  %t6201 = inttoptr i64 %t6200 to ptr
  %t6202 = load i64, ptr %t6201
  %t6203 = inttoptr i64 %t6202 to ptr
  %t6204 = call fastcc i64%t6203(i64 %t6199, i64 4, i64 %t6198, i64 %t6191, i64 %t6197, i64 %t6185, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6205 = or i64 %t6197, %t6191
  %t6206 = and i64 %t6205, 7
  %t6207 = icmp eq i64 %t6206, 0
  br i1 %t6207, label %fixfast1281, label %fixslow1282
fixfast1281:
  %t6208 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6197, i64 %t6191)
  %t6209 = extractvalue {i64, i1} %t6208, 0
  %t6210 = extractvalue {i64, i1} %t6208, 1
  br i1 %t6210, label %fixslow1282, label %fixmerge1283
fixslow1282:
  %t6211 = call i64 @rt_sub(i64 %t6197, i64 %t6191)
  br label %fixmerge1283
fixmerge1283:
  %t6212 = phi i64 [ %t6209, %fixfast1281 ], [ %t6211, %fixslow1282 ]
  %t6213 = call i64 @rt_make_bytevector(i64 %t6212, i64 0)
  %t6214 = call ptr @rt_alloc_words(i64 6)
  %t6215 = ptrtoint ptr %t6214 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1100" to i64), ptr %t6214
  %t6216 = or i64 %t6215, 4
  %t6217 = getelementptr i64, ptr %t6214, i64 1
  store i64 %t6197, ptr %t6217
  %t6218 = getelementptr i64, ptr %t6214, i64 2
  store i64 %t6213, ptr %t6218
  %t6219 = getelementptr i64, ptr %t6214, i64 3
  store i64 %t6191, ptr %t6219
  %t6220 = getelementptr i64, ptr %t6214, i64 4
  store i64 %a0, ptr %t6220
  %t6221 = getelementptr i64, ptr %t6214, i64 5
  store i64 %t6216, ptr %t6221
  %t6222 = musttail call fastcc i64 @"scheme.base:code_1100"(i64 %t6216, i64 1, i64 %t6191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6222
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6223 = call i64 @rt_bytevector_length(i64 %a0)
  %t6224 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6224)
  %t6225 = and i64 %t6224, -8
  %t6226 = inttoptr i64 %t6225 to ptr
  %t6227 = load i64, ptr %t6226
  %t6228 = inttoptr i64 %t6227 to ptr
  %t6229 = call fastcc i64%t6228(i64 %t6224, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6230 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6230)
  %t6231 = and i64 %t6230, -8
  %t6232 = inttoptr i64 %t6231 to ptr
  %t6233 = load i64, ptr %t6232
  %t6234 = inttoptr i64 %t6233 to ptr
  %t6235 = call fastcc i64%t6234(i64 %t6230, i64 2, i64 2, i64 %t6223, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6236 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6237 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6237)
  %t6238 = and i64 %t6237, -8
  %t6239 = inttoptr i64 %t6238 to ptr
  %t6240 = load i64, ptr %t6239
  %t6241 = inttoptr i64 %t6240 to ptr
  %t6242 = call fastcc i64%t6241(i64 %t6237, i64 4, i64 %t6236, i64 %t6229, i64 %t6235, i64 %t6223, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6243 = or i64 %t6235, %t6229
  %t6244 = and i64 %t6243, 7
  %t6245 = icmp eq i64 %t6244, 0
  br i1 %t6245, label %fixfast1284, label %fixslow1285
fixfast1284:
  %t6246 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6235, i64 %t6229)
  %t6247 = extractvalue {i64, i1} %t6246, 0
  %t6248 = extractvalue {i64, i1} %t6246, 1
  br i1 %t6248, label %fixslow1285, label %fixmerge1286
fixslow1285:
  %t6249 = call i64 @rt_sub(i64 %t6235, i64 %t6229)
  br label %fixmerge1286
fixmerge1286:
  %t6250 = phi i64 [ %t6247, %fixfast1284 ], [ %t6249, %fixslow1285 ]
  %t6251 = call i64 @rt_make_bytevector(i64 %t6250, i64 0)
  %t6252 = call ptr @rt_alloc_words(i64 6)
  %t6253 = ptrtoint ptr %t6252 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1100" to i64), ptr %t6252
  %t6254 = or i64 %t6253, 4
  %t6255 = getelementptr i64, ptr %t6252, i64 1
  store i64 %t6235, ptr %t6255
  %t6256 = getelementptr i64, ptr %t6252, i64 2
  store i64 %t6251, ptr %t6256
  %t6257 = getelementptr i64, ptr %t6252, i64 3
  store i64 %t6229, ptr %t6257
  %t6258 = getelementptr i64, ptr %t6252, i64 4
  store i64 %a0, ptr %t6258
  %t6259 = getelementptr i64, ptr %t6252, i64 5
  store i64 %t6254, ptr %t6259
  %t6260 = musttail call fastcc i64 @"scheme.base:code_1100"(i64 %t6254, i64 1, i64 %t6229, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6260
}

define fastcc i64 @"scheme.base:code_1120"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6265 = icmp eq i64 %argc, 1
  br i1 %t6265, label %argok1288, label %arityerr1287
arityerr1287:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1288:
  %t6266 = or i64 %a0, 0
  %t6267 = and i64 %t6266, 7
  %t6268 = icmp eq i64 %t6267, 0
  br i1 %t6268, label %fixfast1289, label %fixslow1290
fixfast1289:
  %t6269 = icmp slt i64 %a0, 0
  %t6270 = select i1 %t6269, i64 257, i64 1
  br label %fixmerge1291
fixslow1290:
  %t6271 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1291
fixmerge1291:
  %t6272 = phi i64 [ %t6270, %fixfast1289 ], [ %t6271, %fixslow1290 ]
  %t6273 = icmp ne i64 %t6272, 1
  br i1 %t6273, label %then1292, label %else1293
then1292:
  %t6274 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6274)
  %t6275 = and i64 %t6274, -8
  %t6276 = inttoptr i64 %t6275 to ptr
  %t6277 = load i64, ptr %t6276
  %t6278 = inttoptr i64 %t6277 to ptr
  %t6279 = musttail call fastcc i64 %t6278(i64 %t6274, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6279
else1293:
  %t6280 = and i64 %self, -8
  %t6281 = inttoptr i64 %t6280 to ptr
  %t6282 = getelementptr i64, ptr %t6281, i64 1
  %t6283 = load i64, ptr %t6282
  %t6284 = and i64 %self, -8
  %t6285 = inttoptr i64 %t6284 to ptr
  %t6286 = getelementptr i64, ptr %t6285, i64 2
  %t6287 = load i64, ptr %t6286
  %t6288 = or i64 %t6287, %a0
  %t6289 = and i64 %t6288, 7
  %t6290 = icmp eq i64 %t6289, 0
  br i1 %t6290, label %fixfast1294, label %fixslow1295
fixfast1294:
  %t6291 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6287, i64 %a0)
  %t6292 = extractvalue {i64, i1} %t6291, 0
  %t6293 = extractvalue {i64, i1} %t6291, 1
  br i1 %t6293, label %fixslow1295, label %fixmerge1296
fixslow1295:
  %t6294 = call i64 @rt_add(i64 %t6287, i64 %a0)
  br label %fixmerge1296
fixmerge1296:
  %t6295 = phi i64 [ %t6292, %fixfast1294 ], [ %t6294, %fixslow1295 ]
  %t6296 = and i64 %self, -8
  %t6297 = inttoptr i64 %t6296 to ptr
  %t6298 = getelementptr i64, ptr %t6297, i64 3
  %t6299 = load i64, ptr %t6298
  %t6300 = and i64 %self, -8
  %t6301 = inttoptr i64 %t6300 to ptr
  %t6302 = getelementptr i64, ptr %t6301, i64 4
  %t6303 = load i64, ptr %t6302
  %t6304 = or i64 %t6303, %a0
  %t6305 = and i64 %t6304, 7
  %t6306 = icmp eq i64 %t6305, 0
  br i1 %t6306, label %fixfast1297, label %fixslow1298
fixfast1297:
  %t6307 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6303, i64 %a0)
  %t6308 = extractvalue {i64, i1} %t6307, 0
  %t6309 = extractvalue {i64, i1} %t6307, 1
  br i1 %t6309, label %fixslow1298, label %fixmerge1299
fixslow1298:
  %t6310 = call i64 @rt_add(i64 %t6303, i64 %a0)
  br label %fixmerge1299
fixmerge1299:
  %t6311 = phi i64 [ %t6308, %fixfast1297 ], [ %t6310, %fixslow1298 ]
  %t6312 = call i64 @rt_bytevector_u8_ref(i64 %t6299, i64 %t6311)
  %t6313 = call i64 @rt_bytevector_u8_set(i64 %t6283, i64 %t6295, i64 %t6312)
  %t6314 = or i64 %a0, 8
  %t6315 = and i64 %t6314, 7
  %t6316 = icmp eq i64 %t6315, 0
  br i1 %t6316, label %fixfast1300, label %fixslow1301
fixfast1300:
  %t6317 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6318 = extractvalue {i64, i1} %t6317, 0
  %t6319 = extractvalue {i64, i1} %t6317, 1
  br i1 %t6319, label %fixslow1301, label %fixmerge1302
fixslow1301:
  %t6320 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1302
fixmerge1302:
  %t6321 = phi i64 [ %t6318, %fixfast1300 ], [ %t6320, %fixslow1301 ]
  %t6322 = musttail call fastcc i64 @"scheme.base:code_1120"(i64 %self, i64 1, i64 %t6321, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6322
}

define fastcc i64 @"scheme.base:code_1122"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6323 = icmp eq i64 %argc, 1
  br i1 %t6323, label %argok1304, label %arityerr1303
arityerr1303:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1304:
  %t6324 = and i64 %self, -8
  %t6325 = inttoptr i64 %t6324 to ptr
  %t6326 = getelementptr i64, ptr %t6325, i64 1
  %t6327 = load i64, ptr %t6326
  %t6328 = and i64 %self, -8
  %t6329 = inttoptr i64 %t6328 to ptr
  %t6330 = getelementptr i64, ptr %t6329, i64 2
  %t6331 = load i64, ptr %t6330
  %t6332 = or i64 %t6327, %t6331
  %t6333 = and i64 %t6332, 7
  %t6334 = icmp eq i64 %t6333, 0
  br i1 %t6334, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t6335 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6327, i64 %t6331)
  %t6336 = extractvalue {i64, i1} %t6335, 0
  %t6337 = extractvalue {i64, i1} %t6335, 1
  br i1 %t6337, label %fixslow1306, label %fixmerge1307
fixslow1306:
  %t6338 = call i64 @rt_sub(i64 %t6327, i64 %t6331)
  br label %fixmerge1307
fixmerge1307:
  %t6339 = phi i64 [ %t6336, %fixfast1305 ], [ %t6338, %fixslow1306 ]
  %t6340 = or i64 %a0, %t6339
  %t6341 = and i64 %t6340, 7
  %t6342 = icmp eq i64 %t6341, 0
  br i1 %t6342, label %fixfast1308, label %fixslow1309
fixfast1308:
  %t6343 = icmp eq i64 %a0, %t6339
  %t6344 = select i1 %t6343, i64 257, i64 1
  br label %fixmerge1310
fixslow1309:
  %t6345 = call i64 @rt_num_eq(i64 %a0, i64 %t6339)
  br label %fixmerge1310
fixmerge1310:
  %t6346 = phi i64 [ %t6344, %fixfast1308 ], [ %t6345, %fixslow1309 ]
  %t6347 = icmp ne i64 %t6346, 1
  br i1 %t6347, label %then1311, label %else1312
then1311:
  %t6348 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6348)
  %t6349 = and i64 %t6348, -8
  %t6350 = inttoptr i64 %t6349 to ptr
  %t6351 = load i64, ptr %t6350
  %t6352 = inttoptr i64 %t6351 to ptr
  %t6353 = musttail call fastcc i64 %t6352(i64 %t6348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6353
else1312:
  %t6354 = and i64 %self, -8
  %t6355 = inttoptr i64 %t6354 to ptr
  %t6356 = getelementptr i64, ptr %t6355, i64 3
  %t6357 = load i64, ptr %t6356
  %t6358 = and i64 %self, -8
  %t6359 = inttoptr i64 %t6358 to ptr
  %t6360 = getelementptr i64, ptr %t6359, i64 4
  %t6361 = load i64, ptr %t6360
  %t6362 = or i64 %t6361, %a0
  %t6363 = and i64 %t6362, 7
  %t6364 = icmp eq i64 %t6363, 0
  br i1 %t6364, label %fixfast1313, label %fixslow1314
fixfast1313:
  %t6365 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6361, i64 %a0)
  %t6366 = extractvalue {i64, i1} %t6365, 0
  %t6367 = extractvalue {i64, i1} %t6365, 1
  br i1 %t6367, label %fixslow1314, label %fixmerge1315
fixslow1314:
  %t6368 = call i64 @rt_add(i64 %t6361, i64 %a0)
  br label %fixmerge1315
fixmerge1315:
  %t6369 = phi i64 [ %t6366, %fixfast1313 ], [ %t6368, %fixslow1314 ]
  %t6370 = and i64 %self, -8
  %t6371 = inttoptr i64 %t6370 to ptr
  %t6372 = getelementptr i64, ptr %t6371, i64 5
  %t6373 = load i64, ptr %t6372
  %t6374 = and i64 %self, -8
  %t6375 = inttoptr i64 %t6374 to ptr
  %t6376 = getelementptr i64, ptr %t6375, i64 2
  %t6377 = load i64, ptr %t6376
  %t6378 = or i64 %t6377, %a0
  %t6379 = and i64 %t6378, 7
  %t6380 = icmp eq i64 %t6379, 0
  br i1 %t6380, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t6381 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6377, i64 %a0)
  %t6382 = extractvalue {i64, i1} %t6381, 0
  %t6383 = extractvalue {i64, i1} %t6381, 1
  br i1 %t6383, label %fixslow1317, label %fixmerge1318
fixslow1317:
  %t6384 = call i64 @rt_add(i64 %t6377, i64 %a0)
  br label %fixmerge1318
fixmerge1318:
  %t6385 = phi i64 [ %t6382, %fixfast1316 ], [ %t6384, %fixslow1317 ]
  %t6386 = call i64 @rt_bytevector_u8_ref(i64 %t6373, i64 %t6385)
  %t6387 = call i64 @rt_bytevector_u8_set(i64 %t6357, i64 %t6369, i64 %t6386)
  %t6388 = or i64 %a0, 8
  %t6389 = and i64 %t6388, 7
  %t6390 = icmp eq i64 %t6389, 0
  br i1 %t6390, label %fixfast1319, label %fixslow1320
fixfast1319:
  %t6391 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6392 = extractvalue {i64, i1} %t6391, 0
  %t6393 = extractvalue {i64, i1} %t6391, 1
  br i1 %t6393, label %fixslow1320, label %fixmerge1321
fixslow1320:
  %t6394 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1321
fixmerge1321:
  %t6395 = phi i64 [ %t6392, %fixfast1319 ], [ %t6394, %fixslow1320 ]
  %t6396 = musttail call fastcc i64 @"scheme.base:code_1122"(i64 %self, i64 1, i64 %t6395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6396
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6397 = icmp sge i64 %argc, 3
  br i1 %t6397, label %argok1323, label %arityerr1322
arityerr1322:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1323:
  %t6398 = call ptr @rt_alloc_words(i64 8)
  %t6399 = getelementptr i64, ptr %t6398, i64 0
  store i64 %a0, ptr %t6399
  %t6400 = getelementptr i64, ptr %t6398, i64 1
  store i64 %a1, ptr %t6400
  %t6401 = getelementptr i64, ptr %t6398, i64 2
  store i64 %a2, ptr %t6401
  %t6402 = getelementptr i64, ptr %t6398, i64 3
  store i64 %a3, ptr %t6402
  %t6403 = getelementptr i64, ptr %t6398, i64 4
  store i64 %a4, ptr %t6403
  %t6404 = getelementptr i64, ptr %t6398, i64 5
  store i64 %a5, ptr %t6404
  %t6405 = getelementptr i64, ptr %t6398, i64 6
  store i64 %a6, ptr %t6405
  %t6406 = getelementptr i64, ptr %t6398, i64 7
  store i64 %a7, ptr %t6406
  %t6407 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6398, ptr %overflow)
  %t6408 = call i64 @rt_bytevector_length(i64 %a2)
  %t6409 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6409)
  %t6410 = and i64 %t6409, -8
  %t6411 = inttoptr i64 %t6410 to ptr
  %t6412 = load i64, ptr %t6411
  %t6413 = inttoptr i64 %t6412 to ptr
  %t6414 = call fastcc i64%t6413(i64 %t6409, i64 1, i64 %t6407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6415 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6415)
  %t6416 = and i64 %t6415, -8
  %t6417 = inttoptr i64 %t6416 to ptr
  %t6418 = load i64, ptr %t6417
  %t6419 = inttoptr i64 %t6418 to ptr
  %t6420 = call fastcc i64%t6419(i64 %t6415, i64 2, i64 %t6407, i64 %t6408, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6421 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6422 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6422)
  %t6423 = and i64 %t6422, -8
  %t6424 = inttoptr i64 %t6423 to ptr
  %t6425 = load i64, ptr %t6424
  %t6426 = inttoptr i64 %t6425 to ptr
  %t6427 = call fastcc i64%t6426(i64 %t6422, i64 4, i64 %t6421, i64 %t6414, i64 %t6420, i64 %t6408, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6428 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6429 = or i64 %t6420, %t6414
  %t6430 = and i64 %t6429, 7
  %t6431 = icmp eq i64 %t6430, 0
  br i1 %t6431, label %fixfast1324, label %fixslow1325
fixfast1324:
  %t6432 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6420, i64 %t6414)
  %t6433 = extractvalue {i64, i1} %t6432, 0
  %t6434 = extractvalue {i64, i1} %t6432, 1
  br i1 %t6434, label %fixslow1325, label %fixmerge1326
fixslow1325:
  %t6435 = call i64 @rt_sub(i64 %t6420, i64 %t6414)
  br label %fixmerge1326
fixmerge1326:
  %t6436 = phi i64 [ %t6433, %fixfast1324 ], [ %t6435, %fixslow1325 ]
  %t6437 = or i64 %a1, %t6436
  %t6438 = and i64 %t6437, 7
  %t6439 = icmp eq i64 %t6438, 0
  br i1 %t6439, label %fixfast1327, label %fixslow1328
fixfast1327:
  %t6440 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6436)
  %t6441 = extractvalue {i64, i1} %t6440, 0
  %t6442 = extractvalue {i64, i1} %t6440, 1
  br i1 %t6442, label %fixslow1328, label %fixmerge1329
fixslow1328:
  %t6443 = call i64 @rt_add(i64 %a1, i64 %t6436)
  br label %fixmerge1329
fixmerge1329:
  %t6444 = phi i64 [ %t6441, %fixfast1327 ], [ %t6443, %fixslow1328 ]
  %t6445 = call i64 @rt_bytevector_length(i64 %a0)
  %t6446 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6446)
  %t6447 = and i64 %t6446, -8
  %t6448 = inttoptr i64 %t6447 to ptr
  %t6449 = load i64, ptr %t6448
  %t6450 = inttoptr i64 %t6449 to ptr
  %t6451 = call fastcc i64%t6450(i64 %t6446, i64 4, i64 %t6428, i64 %a1, i64 %t6444, i64 %t6445, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6452 = or i64 %t6414, %a1
  %t6453 = and i64 %t6452, 7
  %t6454 = icmp eq i64 %t6453, 0
  br i1 %t6454, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t6455 = icmp slt i64 %t6414, %a1
  %t6456 = select i1 %t6455, i64 257, i64 1
  br label %fixmerge1332
fixslow1331:
  %t6457 = call i64 @rt_lt(i64 %t6414, i64 %a1)
  br label %fixmerge1332
fixmerge1332:
  %t6458 = phi i64 [ %t6456, %fixfast1330 ], [ %t6457, %fixslow1331 ]
  %t6459 = icmp ne i64 %t6458, 1
  br i1 %t6459, label %then1333, label %else1334
then1333:
  %t6460 = call ptr @rt_alloc_words(i64 6)
  %t6461 = ptrtoint ptr %t6460 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1120" to i64), ptr %t6460
  %t6462 = or i64 %t6461, 4
  %t6463 = getelementptr i64, ptr %t6460, i64 1
  store i64 %a0, ptr %t6463
  %t6464 = getelementptr i64, ptr %t6460, i64 2
  store i64 %a1, ptr %t6464
  %t6465 = getelementptr i64, ptr %t6460, i64 3
  store i64 %a2, ptr %t6465
  %t6466 = getelementptr i64, ptr %t6460, i64 4
  store i64 %t6414, ptr %t6466
  %t6467 = getelementptr i64, ptr %t6460, i64 5
  store i64 %t6462, ptr %t6467
  %t6468 = or i64 %t6420, %t6414
  %t6469 = and i64 %t6468, 7
  %t6470 = icmp eq i64 %t6469, 0
  br i1 %t6470, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t6471 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6420, i64 %t6414)
  %t6472 = extractvalue {i64, i1} %t6471, 0
  %t6473 = extractvalue {i64, i1} %t6471, 1
  br i1 %t6473, label %fixslow1336, label %fixmerge1337
fixslow1336:
  %t6474 = call i64 @rt_sub(i64 %t6420, i64 %t6414)
  br label %fixmerge1337
fixmerge1337:
  %t6475 = phi i64 [ %t6472, %fixfast1335 ], [ %t6474, %fixslow1336 ]
  %t6476 = or i64 %t6475, 8
  %t6477 = and i64 %t6476, 7
  %t6478 = icmp eq i64 %t6477, 0
  br i1 %t6478, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t6479 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6475, i64 8)
  %t6480 = extractvalue {i64, i1} %t6479, 0
  %t6481 = extractvalue {i64, i1} %t6479, 1
  br i1 %t6481, label %fixslow1339, label %fixmerge1340
fixslow1339:
  %t6482 = call i64 @rt_sub(i64 %t6475, i64 8)
  br label %fixmerge1340
fixmerge1340:
  %t6483 = phi i64 [ %t6480, %fixfast1338 ], [ %t6482, %fixslow1339 ]
  %t6484 = musttail call fastcc i64 @"scheme.base:code_1120"(i64 %t6462, i64 1, i64 %t6483, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6484
else1334:
  %t6485 = call ptr @rt_alloc_words(i64 7)
  %t6486 = ptrtoint ptr %t6485 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1122" to i64), ptr %t6485
  %t6487 = or i64 %t6486, 4
  %t6488 = getelementptr i64, ptr %t6485, i64 1
  store i64 %t6420, ptr %t6488
  %t6489 = getelementptr i64, ptr %t6485, i64 2
  store i64 %t6414, ptr %t6489
  %t6490 = getelementptr i64, ptr %t6485, i64 3
  store i64 %a0, ptr %t6490
  %t6491 = getelementptr i64, ptr %t6485, i64 4
  store i64 %a1, ptr %t6491
  %t6492 = getelementptr i64, ptr %t6485, i64 5
  store i64 %a2, ptr %t6492
  %t6493 = getelementptr i64, ptr %t6485, i64 6
  store i64 %t6487, ptr %t6493
  %t6494 = musttail call fastcc i64 @"scheme.base:code_1122"(i64 %t6487, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6494
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6495 = call i64 @rt_bytevector_length(i64 %a2)
  %t6496 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6496)
  %t6497 = and i64 %t6496, -8
  %t6498 = inttoptr i64 %t6497 to ptr
  %t6499 = load i64, ptr %t6498
  %t6500 = inttoptr i64 %t6499 to ptr
  %t6501 = call fastcc i64%t6500(i64 %t6496, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6502 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6502)
  %t6503 = and i64 %t6502, -8
  %t6504 = inttoptr i64 %t6503 to ptr
  %t6505 = load i64, ptr %t6504
  %t6506 = inttoptr i64 %t6505 to ptr
  %t6507 = call fastcc i64%t6506(i64 %t6502, i64 2, i64 2, i64 %t6495, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6508 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6509 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6509)
  %t6510 = and i64 %t6509, -8
  %t6511 = inttoptr i64 %t6510 to ptr
  %t6512 = load i64, ptr %t6511
  %t6513 = inttoptr i64 %t6512 to ptr
  %t6514 = call fastcc i64%t6513(i64 %t6509, i64 4, i64 %t6508, i64 %t6501, i64 %t6507, i64 %t6495, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6515 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6516 = or i64 %t6507, %t6501
  %t6517 = and i64 %t6516, 7
  %t6518 = icmp eq i64 %t6517, 0
  br i1 %t6518, label %fixfast1341, label %fixslow1342
fixfast1341:
  %t6519 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6507, i64 %t6501)
  %t6520 = extractvalue {i64, i1} %t6519, 0
  %t6521 = extractvalue {i64, i1} %t6519, 1
  br i1 %t6521, label %fixslow1342, label %fixmerge1343
fixslow1342:
  %t6522 = call i64 @rt_sub(i64 %t6507, i64 %t6501)
  br label %fixmerge1343
fixmerge1343:
  %t6523 = phi i64 [ %t6520, %fixfast1341 ], [ %t6522, %fixslow1342 ]
  %t6524 = or i64 %a1, %t6523
  %t6525 = and i64 %t6524, 7
  %t6526 = icmp eq i64 %t6525, 0
  br i1 %t6526, label %fixfast1344, label %fixslow1345
fixfast1344:
  %t6527 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6523)
  %t6528 = extractvalue {i64, i1} %t6527, 0
  %t6529 = extractvalue {i64, i1} %t6527, 1
  br i1 %t6529, label %fixslow1345, label %fixmerge1346
fixslow1345:
  %t6530 = call i64 @rt_add(i64 %a1, i64 %t6523)
  br label %fixmerge1346
fixmerge1346:
  %t6531 = phi i64 [ %t6528, %fixfast1344 ], [ %t6530, %fixslow1345 ]
  %t6532 = call i64 @rt_bytevector_length(i64 %a0)
  %t6533 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6533)
  %t6534 = and i64 %t6533, -8
  %t6535 = inttoptr i64 %t6534 to ptr
  %t6536 = load i64, ptr %t6535
  %t6537 = inttoptr i64 %t6536 to ptr
  %t6538 = call fastcc i64%t6537(i64 %t6533, i64 4, i64 %t6515, i64 %a1, i64 %t6531, i64 %t6532, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6539 = or i64 %t6501, %a1
  %t6540 = and i64 %t6539, 7
  %t6541 = icmp eq i64 %t6540, 0
  br i1 %t6541, label %fixfast1347, label %fixslow1348
fixfast1347:
  %t6542 = icmp slt i64 %t6501, %a1
  %t6543 = select i1 %t6542, i64 257, i64 1
  br label %fixmerge1349
fixslow1348:
  %t6544 = call i64 @rt_lt(i64 %t6501, i64 %a1)
  br label %fixmerge1349
fixmerge1349:
  %t6545 = phi i64 [ %t6543, %fixfast1347 ], [ %t6544, %fixslow1348 ]
  %t6546 = icmp ne i64 %t6545, 1
  br i1 %t6546, label %then1350, label %else1351
then1350:
  %t6547 = call ptr @rt_alloc_words(i64 6)
  %t6548 = ptrtoint ptr %t6547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1120" to i64), ptr %t6547
  %t6549 = or i64 %t6548, 4
  %t6550 = getelementptr i64, ptr %t6547, i64 1
  store i64 %a0, ptr %t6550
  %t6551 = getelementptr i64, ptr %t6547, i64 2
  store i64 %a1, ptr %t6551
  %t6552 = getelementptr i64, ptr %t6547, i64 3
  store i64 %a2, ptr %t6552
  %t6553 = getelementptr i64, ptr %t6547, i64 4
  store i64 %t6501, ptr %t6553
  %t6554 = getelementptr i64, ptr %t6547, i64 5
  store i64 %t6549, ptr %t6554
  %t6555 = or i64 %t6507, %t6501
  %t6556 = and i64 %t6555, 7
  %t6557 = icmp eq i64 %t6556, 0
  br i1 %t6557, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t6558 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6507, i64 %t6501)
  %t6559 = extractvalue {i64, i1} %t6558, 0
  %t6560 = extractvalue {i64, i1} %t6558, 1
  br i1 %t6560, label %fixslow1353, label %fixmerge1354
fixslow1353:
  %t6561 = call i64 @rt_sub(i64 %t6507, i64 %t6501)
  br label %fixmerge1354
fixmerge1354:
  %t6562 = phi i64 [ %t6559, %fixfast1352 ], [ %t6561, %fixslow1353 ]
  %t6563 = or i64 %t6562, 8
  %t6564 = and i64 %t6563, 7
  %t6565 = icmp eq i64 %t6564, 0
  br i1 %t6565, label %fixfast1355, label %fixslow1356
fixfast1355:
  %t6566 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6562, i64 8)
  %t6567 = extractvalue {i64, i1} %t6566, 0
  %t6568 = extractvalue {i64, i1} %t6566, 1
  br i1 %t6568, label %fixslow1356, label %fixmerge1357
fixslow1356:
  %t6569 = call i64 @rt_sub(i64 %t6562, i64 8)
  br label %fixmerge1357
fixmerge1357:
  %t6570 = phi i64 [ %t6567, %fixfast1355 ], [ %t6569, %fixslow1356 ]
  %t6571 = musttail call fastcc i64 @"scheme.base:code_1120"(i64 %t6549, i64 1, i64 %t6570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6571
else1351:
  %t6572 = call ptr @rt_alloc_words(i64 7)
  %t6573 = ptrtoint ptr %t6572 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1122" to i64), ptr %t6572
  %t6574 = or i64 %t6573, 4
  %t6575 = getelementptr i64, ptr %t6572, i64 1
  store i64 %t6507, ptr %t6575
  %t6576 = getelementptr i64, ptr %t6572, i64 2
  store i64 %t6501, ptr %t6576
  %t6577 = getelementptr i64, ptr %t6572, i64 3
  store i64 %a0, ptr %t6577
  %t6578 = getelementptr i64, ptr %t6572, i64 4
  store i64 %a1, ptr %t6578
  %t6579 = getelementptr i64, ptr %t6572, i64 5
  store i64 %a2, ptr %t6579
  %t6580 = getelementptr i64, ptr %t6572, i64 6
  store i64 %t6574, ptr %t6580
  %t6581 = musttail call fastcc i64 @"scheme.base:code_1122"(i64 %t6574, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6581
}

define fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6586 = icmp eq i64 %argc, 1
  br i1 %t6586, label %argok1359, label %arityerr1358
arityerr1358:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1359:
  %t6587 = and i64 %self, -8
  %t6588 = inttoptr i64 %t6587 to ptr
  %t6589 = getelementptr i64, ptr %t6588, i64 1
  %t6590 = load i64, ptr %t6589
  %t6591 = or i64 %a0, %t6590
  %t6592 = and i64 %t6591, 7
  %t6593 = icmp eq i64 %t6592, 0
  br i1 %t6593, label %fixfast1360, label %fixslow1361
fixfast1360:
  %t6594 = icmp eq i64 %a0, %t6590
  %t6595 = select i1 %t6594, i64 257, i64 1
  br label %fixmerge1362
fixslow1361:
  %t6596 = call i64 @rt_num_eq(i64 %a0, i64 %t6590)
  br label %fixmerge1362
fixmerge1362:
  %t6597 = phi i64 [ %t6595, %fixfast1360 ], [ %t6596, %fixslow1361 ]
  %t6598 = icmp ne i64 %t6597, 1
  br i1 %t6598, label %then1363, label %else1364
then1363:
  %t6599 = and i64 %self, -8
  %t6600 = inttoptr i64 %t6599 to ptr
  %t6601 = getelementptr i64, ptr %t6600, i64 3
  %t6602 = load i64, ptr %t6601
  %t6603 = call i64 @rt_cdr(i64 %t6602)
  %t6604 = and i64 %self, -8
  %t6605 = inttoptr i64 %t6604 to ptr
  %t6606 = getelementptr i64, ptr %t6605, i64 4
  %t6607 = load i64, ptr %t6606
  %t6608 = and i64 %self, -8
  %t6609 = inttoptr i64 %t6608 to ptr
  %t6610 = getelementptr i64, ptr %t6609, i64 1
  %t6611 = load i64, ptr %t6610
  %t6612 = or i64 %t6607, %t6611
  %t6613 = and i64 %t6612, 7
  %t6614 = icmp eq i64 %t6613, 0
  br i1 %t6614, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t6615 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6607, i64 %t6611)
  %t6616 = extractvalue {i64, i1} %t6615, 0
  %t6617 = extractvalue {i64, i1} %t6615, 1
  br i1 %t6617, label %fixslow1366, label %fixmerge1367
fixslow1366:
  %t6618 = call i64 @rt_add(i64 %t6607, i64 %t6611)
  br label %fixmerge1367
fixmerge1367:
  %t6619 = phi i64 [ %t6616, %fixfast1365 ], [ %t6618, %fixslow1366 ]
  %t6620 = and i64 %self, -8
  %t6621 = inttoptr i64 %t6620 to ptr
  %t6622 = getelementptr i64, ptr %t6621, i64 2
  %t6623 = load i64, ptr %t6622
  %t6624 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6623, i64 2, i64 %t6603, i64 %t6619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6624
else1364:
  %t6625 = and i64 %self, -8
  %t6626 = inttoptr i64 %t6625 to ptr
  %t6627 = getelementptr i64, ptr %t6626, i64 5
  %t6628 = load i64, ptr %t6627
  %t6629 = and i64 %self, -8
  %t6630 = inttoptr i64 %t6629 to ptr
  %t6631 = getelementptr i64, ptr %t6630, i64 4
  %t6632 = load i64, ptr %t6631
  %t6633 = or i64 %t6632, %a0
  %t6634 = and i64 %t6633, 7
  %t6635 = icmp eq i64 %t6634, 0
  br i1 %t6635, label %fixfast1368, label %fixslow1369
fixfast1368:
  %t6636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6632, i64 %a0)
  %t6637 = extractvalue {i64, i1} %t6636, 0
  %t6638 = extractvalue {i64, i1} %t6636, 1
  br i1 %t6638, label %fixslow1369, label %fixmerge1370
fixslow1369:
  %t6639 = call i64 @rt_add(i64 %t6632, i64 %a0)
  br label %fixmerge1370
fixmerge1370:
  %t6640 = phi i64 [ %t6637, %fixfast1368 ], [ %t6639, %fixslow1369 ]
  %t6641 = and i64 %self, -8
  %t6642 = inttoptr i64 %t6641 to ptr
  %t6643 = getelementptr i64, ptr %t6642, i64 6
  %t6644 = load i64, ptr %t6643
  %t6645 = call i64 @rt_bytevector_u8_ref(i64 %t6644, i64 %a0)
  %t6646 = call i64 @rt_bytevector_u8_set(i64 %t6628, i64 %t6640, i64 %t6645)
  %t6647 = or i64 %a0, 8
  %t6648 = and i64 %t6647, 7
  %t6649 = icmp eq i64 %t6648, 0
  br i1 %t6649, label %fixfast1371, label %fixslow1372
fixfast1371:
  %t6650 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6651 = extractvalue {i64, i1} %t6650, 0
  %t6652 = extractvalue {i64, i1} %t6650, 1
  br i1 %t6652, label %fixslow1372, label %fixmerge1373
fixslow1372:
  %t6653 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1373
fixmerge1373:
  %t6654 = phi i64 [ %t6651, %fixfast1371 ], [ %t6653, %fixslow1372 ]
  %t6655 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 1, i64 %t6654, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6655
}

define fastcc i64 @"scheme.base:code_1136"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6656 = icmp eq i64 %argc, 2
  br i1 %t6656, label %argok1375, label %arityerr1374
arityerr1374:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1375:
  %t6657 = call i64 @rt_null_p(i64 %a0)
  %t6658 = icmp ne i64 %t6657, 1
  br i1 %t6658, label %then1376, label %else1377
then1376:
  %t6659 = and i64 %self, -8
  %t6660 = inttoptr i64 %t6659 to ptr
  %t6661 = getelementptr i64, ptr %t6660, i64 1
  %t6662 = load i64, ptr %t6661
  ret i64 %t6662
else1377:
  %t6663 = call i64 @rt_car(i64 %a0)
  %t6664 = call i64 @rt_bytevector_length(i64 %t6663)
  %t6665 = call ptr @rt_alloc_words(i64 8)
  %t6666 = ptrtoint ptr %t6665 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1138" to i64), ptr %t6665
  %t6667 = or i64 %t6666, 4
  %t6668 = getelementptr i64, ptr %t6665, i64 1
  store i64 %t6664, ptr %t6668
  %t6669 = and i64 %self, -8
  %t6670 = inttoptr i64 %t6669 to ptr
  %t6671 = getelementptr i64, ptr %t6670, i64 2
  %t6672 = load i64, ptr %t6671
  %t6673 = getelementptr i64, ptr %t6665, i64 2
  store i64 %t6672, ptr %t6673
  %t6674 = getelementptr i64, ptr %t6665, i64 3
  store i64 %a0, ptr %t6674
  %t6675 = getelementptr i64, ptr %t6665, i64 4
  store i64 %a1, ptr %t6675
  %t6676 = and i64 %self, -8
  %t6677 = inttoptr i64 %t6676 to ptr
  %t6678 = getelementptr i64, ptr %t6677, i64 1
  %t6679 = load i64, ptr %t6678
  %t6680 = getelementptr i64, ptr %t6665, i64 5
  store i64 %t6679, ptr %t6680
  %t6681 = getelementptr i64, ptr %t6665, i64 6
  store i64 %t6663, ptr %t6681
  %t6682 = getelementptr i64, ptr %t6665, i64 7
  store i64 %t6667, ptr %t6682
  %t6683 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %t6667, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6683
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6684 = icmp sge i64 %argc, 0
  br i1 %t6684, label %argok1379, label %arityerr1378
arityerr1378:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1379:
  %t6685 = call ptr @rt_alloc_words(i64 8)
  %t6686 = getelementptr i64, ptr %t6685, i64 0
  store i64 %a0, ptr %t6686
  %t6687 = getelementptr i64, ptr %t6685, i64 1
  store i64 %a1, ptr %t6687
  %t6688 = getelementptr i64, ptr %t6685, i64 2
  store i64 %a2, ptr %t6688
  %t6689 = getelementptr i64, ptr %t6685, i64 3
  store i64 %a3, ptr %t6689
  %t6690 = getelementptr i64, ptr %t6685, i64 4
  store i64 %a4, ptr %t6690
  %t6691 = getelementptr i64, ptr %t6685, i64 5
  store i64 %a5, ptr %t6691
  %t6692 = getelementptr i64, ptr %t6685, i64 6
  store i64 %a6, ptr %t6692
  %t6693 = getelementptr i64, ptr %t6685, i64 7
  store i64 %a7, ptr %t6693
  %t6694 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6685, ptr %overflow)
  %t6695 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6695)
  %t6696 = and i64 %t6695, -8
  %t6697 = inttoptr i64 %t6696 to ptr
  %t6698 = load i64, ptr %t6697
  %t6699 = inttoptr i64 %t6698 to ptr
  %t6700 = call fastcc i64%t6699(i64 %t6695, i64 1, i64 %t6694, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6701 = call i64 @rt_make_bytevector(i64 %t6700, i64 0)
  %t6702 = call ptr @rt_alloc_words(i64 3)
  %t6703 = ptrtoint ptr %t6702 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6702
  %t6704 = or i64 %t6703, 4
  %t6705 = getelementptr i64, ptr %t6702, i64 1
  store i64 %t6701, ptr %t6705
  %t6706 = getelementptr i64, ptr %t6702, i64 2
  store i64 %t6704, ptr %t6706
  %t6707 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6704, i64 2, i64 %t6694, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6707
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6708 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6708)
  %t6709 = and i64 %t6708, -8
  %t6710 = inttoptr i64 %t6709 to ptr
  %t6711 = load i64, ptr %t6710
  %t6712 = inttoptr i64 %t6711 to ptr
  %t6713 = call fastcc i64%t6712(i64 %t6708, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6714 = call i64 @rt_make_bytevector(i64 %t6713, i64 0)
  %t6715 = call ptr @rt_alloc_words(i64 3)
  %t6716 = ptrtoint ptr %t6715 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6715
  %t6717 = or i64 %t6716, 4
  %t6718 = getelementptr i64, ptr %t6715, i64 1
  store i64 %t6714, ptr %t6718
  %t6719 = getelementptr i64, ptr %t6715, i64 2
  store i64 %t6717, ptr %t6719
  %t6720 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6717, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6720
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6725 = icmp eq i64 %argc, 1
  br i1 %t6725, label %argok1381, label %arityerr1380
arityerr1380:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1381:
  %t6726 = call i64 @rt_null_p(i64 %a0)
  %t6727 = icmp ne i64 %t6726, 1
  br i1 %t6727, label %then1382, label %else1383
then1382:
  ret i64 0
else1383:
  %t6728 = call i64 @rt_car(i64 %a0)
  %t6729 = call i64 @rt_bytevector_length(i64 %t6728)
  %t6730 = call i64 @rt_cdr(i64 %a0)
  %t6731 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6731)
  %t6732 = and i64 %t6731, -8
  %t6733 = inttoptr i64 %t6732 to ptr
  %t6734 = load i64, ptr %t6733
  %t6735 = inttoptr i64 %t6734 to ptr
  %t6736 = call fastcc i64%t6735(i64 %t6731, i64 1, i64 %t6730, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6737 = or i64 %t6729, %t6736
  %t6738 = and i64 %t6737, 7
  %t6739 = icmp eq i64 %t6738, 0
  br i1 %t6739, label %fixfast1384, label %fixslow1385
fixfast1384:
  %t6740 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6729, i64 %t6736)
  %t6741 = extractvalue {i64, i1} %t6740, 0
  %t6742 = extractvalue {i64, i1} %t6740, 1
  br i1 %t6742, label %fixslow1385, label %fixmerge1386
fixslow1385:
  %t6743 = call i64 @rt_add(i64 %t6729, i64 %t6736)
  br label %fixmerge1386
fixmerge1386:
  %t6744 = phi i64 [ %t6741, %fixfast1384 ], [ %t6743, %fixslow1385 ]
  ret i64 %t6744
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6750 = icmp eq i64 %argc, 2
  br i1 %t6750, label %argok1388, label %arityerr1387
arityerr1387:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1388:
  %t6751 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6751)
  %t6752 = and i64 %t6751, -8
  %t6753 = inttoptr i64 %t6752 to ptr
  %t6754 = load i64, ptr %t6753
  %t6755 = inttoptr i64 %t6754 to ptr
  %t6756 = call fastcc i64%t6755(i64 %t6751, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6757 = or i64 %a0, %t6756
  %t6758 = and i64 %t6757, 7
  %t6759 = icmp eq i64 %t6758, 0
  br i1 %t6759, label %fixfast1389, label %fixslow1390
fixfast1389:
  %t6760 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6756)
  %t6761 = extractvalue {i64, i1} %t6760, 0
  %t6762 = extractvalue {i64, i1} %t6760, 1
  br i1 %t6762, label %fixslow1390, label %fixmerge1391
fixslow1390:
  %t6763 = call i64 @rt_sub(i64 %a0, i64 %t6756)
  br label %fixmerge1391
fixmerge1391:
  %t6764 = phi i64 [ %t6761, %fixfast1389 ], [ %t6763, %fixslow1390 ]
  %t6765 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6765)
  %t6766 = and i64 %t6765, -8
  %t6767 = inttoptr i64 %t6766 to ptr
  %t6768 = load i64, ptr %t6767
  %t6769 = inttoptr i64 %t6768 to ptr
  %t6770 = call fastcc i64%t6769(i64 %t6765, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6771 = or i64 %a0, %t6770
  %t6772 = and i64 %t6771, 7
  %t6773 = icmp eq i64 %t6772, 0
  br i1 %t6773, label %fixfast1392, label %fixslow1393
fixfast1392:
  %t6774 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6770)
  %t6775 = extractvalue {i64, i1} %t6774, 0
  %t6776 = extractvalue {i64, i1} %t6774, 1
  br i1 %t6776, label %fixslow1393, label %fixmerge1394
fixslow1393:
  %t6777 = call i64 @rt_add(i64 %a0, i64 %t6770)
  br label %fixmerge1394
fixmerge1394:
  %t6778 = phi i64 [ %t6775, %fixfast1392 ], [ %t6777, %fixslow1393 ]
  %t6779 = call i64 @rt_exact_p(i64 %a0)
  %t6780 = icmp ne i64 %t6779, 1
  br i1 %t6780, label %then1395, label %else1396
then1395:
  %t6781 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1397
else1396:
  br label %merge1397
merge1397:
  %t6782 = phi i64 [ %t6781, %then1395 ], [ 1, %else1396 ]
  %t6783 = icmp ne i64 %t6782, 1
  br i1 %t6783, label %then1398, label %else1399
then1398:
  %t6784 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6784)
  %t6785 = and i64 %t6784, -8
  %t6786 = inttoptr i64 %t6785 to ptr
  %t6787 = load i64, ptr %t6786
  %t6788 = inttoptr i64 %t6787 to ptr
  %t6789 = musttail call fastcc i64 %t6788(i64 %t6784, i64 2, i64 %t6764, i64 %t6778, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6789
else1399:
  %t6790 = call i64 @rt_exact_to_inexact(i64 %t6764)
  %t6791 = call i64 @rt_exact_to_inexact(i64 %t6778)
  %t6792 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6792)
  %t6793 = and i64 %t6792, -8
  %t6794 = inttoptr i64 %t6793 to ptr
  %t6795 = load i64, ptr %t6794
  %t6796 = inttoptr i64 %t6795 to ptr
  %t6797 = musttail call fastcc i64 %t6796(i64 %t6792, i64 2, i64 %t6790, i64 %t6791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6797
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6802 = icmp eq i64 %argc, 2
  br i1 %t6802, label %argok1401, label %arityerr1400
arityerr1400:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1401:
  %t6803 = or i64 %a0, 0
  %t6804 = and i64 %t6803, 7
  %t6805 = icmp eq i64 %t6804, 0
  br i1 %t6805, label %fixfast1402, label %fixslow1403
fixfast1402:
  %t6806 = icmp slt i64 %a0, 0
  %t6807 = select i1 %t6806, i64 257, i64 1
  br label %fixmerge1404
fixslow1403:
  %t6808 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1404
fixmerge1404:
  %t6809 = phi i64 [ %t6807, %fixfast1402 ], [ %t6808, %fixslow1403 ]
  %t6810 = icmp ne i64 %t6809, 1
  br i1 %t6810, label %then1405, label %else1406
then1405:
  br label %merge1407
else1406:
  %t6811 = or i64 %a0, 0
  %t6812 = and i64 %t6811, 7
  %t6813 = icmp eq i64 %t6812, 0
  br i1 %t6813, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6814 = icmp eq i64 %a0, 0
  %t6815 = select i1 %t6814, i64 257, i64 1
  br label %fixmerge1410
fixslow1409:
  %t6816 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1410
fixmerge1410:
  %t6817 = phi i64 [ %t6815, %fixfast1408 ], [ %t6816, %fixslow1409 ]
  br label %merge1407
merge1407:
  %t6818 = phi i64 [ 257, %then1405 ], [ %t6817, %fixmerge1410 ]
  %t6819 = icmp ne i64 %t6818, 1
  br i1 %t6819, label %then1411, label %else1412
then1411:
  %t6820 = or i64 0, %a1
  %t6821 = and i64 %t6820, 7
  %t6822 = icmp eq i64 %t6821, 0
  br i1 %t6822, label %fixfast1414, label %fixslow1415
fixfast1414:
  %t6823 = icmp slt i64 0, %a1
  %t6824 = select i1 %t6823, i64 257, i64 1
  br label %fixmerge1416
fixslow1415:
  %t6825 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1416
fixmerge1416:
  %t6826 = phi i64 [ %t6824, %fixfast1414 ], [ %t6825, %fixslow1415 ]
  %t6827 = icmp ne i64 %t6826, 1
  br i1 %t6827, label %then1417, label %else1418
then1417:
  br label %merge1419
else1418:
  %t6828 = or i64 0, %a1
  %t6829 = and i64 %t6828, 7
  %t6830 = icmp eq i64 %t6829, 0
  br i1 %t6830, label %fixfast1420, label %fixslow1421
fixfast1420:
  %t6831 = icmp eq i64 0, %a1
  %t6832 = select i1 %t6831, i64 257, i64 1
  br label %fixmerge1422
fixslow1421:
  %t6833 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1422
fixmerge1422:
  %t6834 = phi i64 [ %t6832, %fixfast1420 ], [ %t6833, %fixslow1421 ]
  br label %merge1419
merge1419:
  %t6835 = phi i64 [ 257, %then1417 ], [ %t6834, %fixmerge1422 ]
  br label %merge1413
else1412:
  br label %merge1413
merge1413:
  %t6836 = phi i64 [ %t6835, %merge1419 ], [ 1, %else1412 ]
  %t6837 = icmp ne i64 %t6836, 1
  br i1 %t6837, label %then1423, label %else1424
then1423:
  ret i64 0
else1424:
  %t6838 = or i64 0, %a0
  %t6839 = and i64 %t6838, 7
  %t6840 = icmp eq i64 %t6839, 0
  br i1 %t6840, label %fixfast1425, label %fixslow1426
fixfast1425:
  %t6841 = icmp slt i64 0, %a0
  %t6842 = select i1 %t6841, i64 257, i64 1
  br label %fixmerge1427
fixslow1426:
  %t6843 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1427
fixmerge1427:
  %t6844 = phi i64 [ %t6842, %fixfast1425 ], [ %t6843, %fixslow1426 ]
  %t6845 = icmp ne i64 %t6844, 1
  br i1 %t6845, label %then1428, label %else1429
then1428:
  %t6846 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6846)
  %t6847 = and i64 %t6846, -8
  %t6848 = inttoptr i64 %t6847 to ptr
  %t6849 = load i64, ptr %t6848
  %t6850 = inttoptr i64 %t6849 to ptr
  %t6851 = call fastcc i64%t6850(i64 %t6846, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6852 = or i64 %t6851, %a1
  %t6853 = and i64 %t6852, 7
  %t6854 = icmp eq i64 %t6853, 0
  br i1 %t6854, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t6855 = icmp slt i64 %t6851, %a1
  %t6856 = select i1 %t6855, i64 257, i64 1
  br label %fixmerge1432
fixslow1431:
  %t6857 = call i64 @rt_lt(i64 %t6851, i64 %a1)
  br label %fixmerge1432
fixmerge1432:
  %t6858 = phi i64 [ %t6856, %fixfast1430 ], [ %t6857, %fixslow1431 ]
  %t6859 = icmp ne i64 %t6858, 1
  br i1 %t6859, label %then1433, label %else1434
then1433:
  br label %merge1435
else1434:
  %t6860 = or i64 %t6851, %a1
  %t6861 = and i64 %t6860, 7
  %t6862 = icmp eq i64 %t6861, 0
  br i1 %t6862, label %fixfast1436, label %fixslow1437
fixfast1436:
  %t6863 = icmp eq i64 %t6851, %a1
  %t6864 = select i1 %t6863, i64 257, i64 1
  br label %fixmerge1438
fixslow1437:
  %t6865 = call i64 @rt_num_eq(i64 %t6851, i64 %a1)
  br label %fixmerge1438
fixmerge1438:
  %t6866 = phi i64 [ %t6864, %fixfast1436 ], [ %t6865, %fixslow1437 ]
  br label %merge1435
merge1435:
  %t6867 = phi i64 [ 257, %then1433 ], [ %t6866, %fixmerge1438 ]
  %t6868 = icmp ne i64 %t6867, 1
  br i1 %t6868, label %then1439, label %else1440
then1439:
  %t6869 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6869)
  %t6870 = and i64 %t6869, -8
  %t6871 = inttoptr i64 %t6870 to ptr
  %t6872 = load i64, ptr %t6871
  %t6873 = inttoptr i64 %t6872 to ptr
  %t6874 = musttail call fastcc i64 %t6873(i64 %t6869, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6874
else1440:
  %t6875 = call i64 @rt_make_string(ptr @.str.lit.44, i64 69)
  %t6876 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6876)
  %t6877 = and i64 %t6876, -8
  %t6878 = inttoptr i64 %t6877 to ptr
  %t6879 = load i64, ptr %t6878
  %t6880 = inttoptr i64 %t6879 to ptr
  %t6881 = musttail call fastcc i64 %t6880(i64 %t6876, i64 3, i64 %t6875, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6881
else1429:
  %t6882 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6882)
  %t6883 = and i64 %t6882, -8
  %t6884 = inttoptr i64 %t6883 to ptr
  %t6885 = load i64, ptr %t6884
  %t6886 = inttoptr i64 %t6885 to ptr
  %t6887 = call fastcc i64%t6886(i64 %t6882, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6888 = or i64 %a0, %t6887
  %t6889 = and i64 %t6888, 7
  %t6890 = icmp eq i64 %t6889, 0
  br i1 %t6890, label %fixfast1441, label %fixslow1442
fixfast1441:
  %t6891 = icmp slt i64 %a0, %t6887
  %t6892 = select i1 %t6891, i64 257, i64 1
  br label %fixmerge1443
fixslow1442:
  %t6893 = call i64 @rt_lt(i64 %a0, i64 %t6887)
  br label %fixmerge1443
fixmerge1443:
  %t6894 = phi i64 [ %t6892, %fixfast1441 ], [ %t6893, %fixslow1442 ]
  %t6895 = icmp ne i64 %t6894, 1
  br i1 %t6895, label %then1444, label %else1445
then1444:
  br label %merge1446
else1445:
  %t6896 = or i64 %a0, %t6887
  %t6897 = and i64 %t6896, 7
  %t6898 = icmp eq i64 %t6897, 0
  br i1 %t6898, label %fixfast1447, label %fixslow1448
fixfast1447:
  %t6899 = icmp eq i64 %a0, %t6887
  %t6900 = select i1 %t6899, i64 257, i64 1
  br label %fixmerge1449
fixslow1448:
  %t6901 = call i64 @rt_num_eq(i64 %a0, i64 %t6887)
  br label %fixmerge1449
fixmerge1449:
  %t6902 = phi i64 [ %t6900, %fixfast1447 ], [ %t6901, %fixslow1448 ]
  br label %merge1446
merge1446:
  %t6903 = phi i64 [ 257, %then1444 ], [ %t6902, %fixmerge1449 ]
  %t6904 = icmp ne i64 %t6903, 1
  br i1 %t6904, label %then1450, label %else1451
then1450:
  %t6905 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6905)
  %t6906 = and i64 %t6905, -8
  %t6907 = inttoptr i64 %t6906 to ptr
  %t6908 = load i64, ptr %t6907
  %t6909 = inttoptr i64 %t6908 to ptr
  %t6910 = musttail call fastcc i64 %t6909(i64 %t6905, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6910
else1451:
  %t6911 = call i64 @rt_make_string(ptr @.str.lit.45, i64 69)
  %t6912 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6912)
  %t6913 = and i64 %t6912, -8
  %t6914 = inttoptr i64 %t6913 to ptr
  %t6915 = load i64, ptr %t6914
  %t6916 = inttoptr i64 %t6915 to ptr
  %t6917 = musttail call fastcc i64 %t6916(i64 %t6912, i64 3, i64 %t6911, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6917
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6922 = icmp eq i64 %argc, 1
  br i1 %t6922, label %argok1453, label %arityerr1452
arityerr1452:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1453:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6927 = icmp eq i64 %argc, 1
  br i1 %t6927, label %argok1455, label %arityerr1454
arityerr1454:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1455:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6932 = icmp eq i64 %argc, 1
  br i1 %t6932, label %argok1457, label %arityerr1456
arityerr1456:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1457:
  %t6933 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6934 = or i64 %t6933, %a0
  %t6935 = and i64 %t6934, 7
  %t6936 = icmp eq i64 %t6935, 0
  br i1 %t6936, label %fixfast1458, label %fixslow1459
fixfast1458:
  %t6937 = icmp slt i64 %t6933, %a0
  %t6938 = select i1 %t6937, i64 257, i64 1
  br label %fixmerge1460
fixslow1459:
  %t6939 = call i64 @rt_lt(i64 %t6933, i64 %a0)
  br label %fixmerge1460
fixmerge1460:
  %t6940 = phi i64 [ %t6938, %fixfast1458 ], [ %t6939, %fixslow1459 ]
  %t6941 = icmp ne i64 %t6940, 1
  br i1 %t6941, label %then1461, label %else1462
then1461:
  %t6942 = call i64 @rt_make_string(ptr @.str.lit.46, i64 59)
  %t6943 = and i64 %self, -8
  %t6944 = inttoptr i64 %t6943 to ptr
  %t6945 = getelementptr i64, ptr %t6944, i64 1
  %t6946 = load i64, ptr %t6945
  %t6947 = and i64 %self, -8
  %t6948 = inttoptr i64 %t6947 to ptr
  %t6949 = getelementptr i64, ptr %t6948, i64 2
  %t6950 = load i64, ptr %t6949
  %t6951 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6951)
  %t6952 = and i64 %t6951, -8
  %t6953 = inttoptr i64 %t6952 to ptr
  %t6954 = load i64, ptr %t6953
  %t6955 = inttoptr i64 %t6954 to ptr
  %t6956 = musttail call fastcc i64 %t6955(i64 %t6951, i64 3, i64 %t6942, i64 %t6946, i64 %t6950, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6956
else1462:
  %t6957 = and i64 %self, -8
  %t6958 = inttoptr i64 %t6957 to ptr
  %t6959 = getelementptr i64, ptr %t6958, i64 1
  %t6960 = load i64, ptr %t6959
  %t6961 = or i64 %t6960, %a0
  %t6962 = and i64 %t6961, 7
  %t6963 = icmp eq i64 %t6962, 0
  br i1 %t6963, label %fixfast1463, label %fixslow1464
fixfast1463:
  %t6964 = ashr i64 %t6960, 3
  %t6965 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6964, i64 %a0)
  %t6966 = extractvalue {i64, i1} %t6965, 0
  %t6967 = extractvalue {i64, i1} %t6965, 1
  br i1 %t6967, label %fixslow1464, label %fixmerge1465
fixslow1464:
  %t6968 = call i64 @rt_mul(i64 %t6960, i64 %a0)
  br label %fixmerge1465
fixmerge1465:
  %t6969 = phi i64 [ %t6966, %fixfast1463 ], [ %t6968, %fixslow1464 ]
  %t6970 = and i64 %self, -8
  %t6971 = inttoptr i64 %t6970 to ptr
  %t6972 = getelementptr i64, ptr %t6971, i64 2
  %t6973 = load i64, ptr %t6972
  %t6974 = or i64 %t6973, %a0
  %t6975 = and i64 %t6974, 7
  %t6976 = icmp eq i64 %t6975, 0
  br i1 %t6976, label %fixfast1466, label %fixslow1467
fixfast1466:
  %t6977 = ashr i64 %t6973, 3
  %t6978 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6977, i64 %a0)
  %t6979 = extractvalue {i64, i1} %t6978, 0
  %t6980 = extractvalue {i64, i1} %t6978, 1
  br i1 %t6980, label %fixslow1467, label %fixmerge1468
fixslow1467:
  %t6981 = call i64 @rt_mul(i64 %t6973, i64 %a0)
  br label %fixmerge1468
fixmerge1468:
  %t6982 = phi i64 [ %t6979, %fixfast1466 ], [ %t6981, %fixslow1467 ]
  %t6983 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6983)
  %t6984 = and i64 %t6983, -8
  %t6985 = inttoptr i64 %t6984 to ptr
  %t6986 = load i64, ptr %t6985
  %t6987 = inttoptr i64 %t6986 to ptr
  %t6988 = call fastcc i64%t6987(i64 %t6983, i64 2, i64 %t6969, i64 %t6982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6989 = icmp ne i64 %t6988, 1
  br i1 %t6989, label %then1469, label %else1470
then1469:
  %t6990 = call i64 @rt_exact_to_inexact(i64 %t6988)
  %t6991 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6992 = call i64 @rt_div(i64 %t6990, i64 %t6991)
  ret i64 %t6992
else1470:
  %t6993 = or i64 %a0, 8
  %t6994 = and i64 %t6993, 7
  %t6995 = icmp eq i64 %t6994, 0
  br i1 %t6995, label %fixfast1471, label %fixslow1472
fixfast1471:
  %t6996 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6997 = extractvalue {i64, i1} %t6996, 0
  %t6998 = extractvalue {i64, i1} %t6996, 1
  br i1 %t6998, label %fixslow1472, label %fixmerge1473
fixslow1472:
  %t6999 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1473
fixmerge1473:
  %t7000 = phi i64 [ %t6997, %fixfast1471 ], [ %t6999, %fixslow1472 ]
  %t7001 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 1, i64 %t7000, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7001
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7002 = icmp eq i64 %argc, 2
  br i1 %t7002, label %argok1475, label %arityerr1474
arityerr1474:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1475:
  %t7003 = call i64 @rt_flonum_lit(ptr @.flo.lit.47)
  %t7004 = or i64 %a0, %t7003
  %t7005 = and i64 %t7004, 7
  %t7006 = icmp eq i64 %t7005, 0
  br i1 %t7006, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t7007 = icmp slt i64 %a0, %t7003
  %t7008 = select i1 %t7007, i64 257, i64 1
  br label %fixmerge1478
fixslow1477:
  %t7009 = call i64 @rt_lt(i64 %a0, i64 %t7003)
  br label %fixmerge1478
fixmerge1478:
  %t7010 = phi i64 [ %t7008, %fixfast1476 ], [ %t7009, %fixslow1477 ]
  %t7011 = icmp ne i64 %t7010, 1
  br i1 %t7011, label %then1479, label %else1480
then1479:
  br label %merge1481
else1480:
  %t7012 = or i64 %a0, %t7003
  %t7013 = and i64 %t7012, 7
  %t7014 = icmp eq i64 %t7013, 0
  br i1 %t7014, label %fixfast1482, label %fixslow1483
fixfast1482:
  %t7015 = icmp eq i64 %a0, %t7003
  %t7016 = select i1 %t7015, i64 257, i64 1
  br label %fixmerge1484
fixslow1483:
  %t7017 = call i64 @rt_num_eq(i64 %a0, i64 %t7003)
  br label %fixmerge1484
fixmerge1484:
  %t7018 = phi i64 [ %t7016, %fixfast1482 ], [ %t7017, %fixslow1483 ]
  br label %merge1481
merge1481:
  %t7019 = phi i64 [ 257, %then1479 ], [ %t7018, %fixmerge1484 ]
  %t7020 = icmp ne i64 %t7019, 1
  br i1 %t7020, label %then1485, label %else1486
then1485:
  %t7021 = call i64 @rt_flonum_lit(ptr @.flo.lit.48)
  %t7022 = or i64 %t7021, %a1
  %t7023 = and i64 %t7022, 7
  %t7024 = icmp eq i64 %t7023, 0
  br i1 %t7024, label %fixfast1488, label %fixslow1489
fixfast1488:
  %t7025 = icmp slt i64 %t7021, %a1
  %t7026 = select i1 %t7025, i64 257, i64 1
  br label %fixmerge1490
fixslow1489:
  %t7027 = call i64 @rt_lt(i64 %t7021, i64 %a1)
  br label %fixmerge1490
fixmerge1490:
  %t7028 = phi i64 [ %t7026, %fixfast1488 ], [ %t7027, %fixslow1489 ]
  %t7029 = icmp ne i64 %t7028, 1
  br i1 %t7029, label %then1491, label %else1492
then1491:
  br label %merge1493
else1492:
  %t7030 = or i64 %t7021, %a1
  %t7031 = and i64 %t7030, 7
  %t7032 = icmp eq i64 %t7031, 0
  br i1 %t7032, label %fixfast1494, label %fixslow1495
fixfast1494:
  %t7033 = icmp eq i64 %t7021, %a1
  %t7034 = select i1 %t7033, i64 257, i64 1
  br label %fixmerge1496
fixslow1495:
  %t7035 = call i64 @rt_num_eq(i64 %t7021, i64 %a1)
  br label %fixmerge1496
fixmerge1496:
  %t7036 = phi i64 [ %t7034, %fixfast1494 ], [ %t7035, %fixslow1495 ]
  br label %merge1493
merge1493:
  %t7037 = phi i64 [ 257, %then1491 ], [ %t7036, %fixmerge1496 ]
  br label %merge1487
else1486:
  br label %merge1487
merge1487:
  %t7038 = phi i64 [ %t7037, %merge1493 ], [ 1, %else1486 ]
  %t7039 = icmp ne i64 %t7038, 1
  br i1 %t7039, label %then1497, label %else1498
then1497:
  %t7040 = call i64 @rt_flonum_lit(ptr @.flo.lit.49)
  ret i64 %t7040
else1498:
  %t7041 = call ptr @rt_alloc_words(i64 4)
  %t7042 = ptrtoint ptr %t7041 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t7041
  %t7043 = or i64 %t7042, 4
  %t7044 = getelementptr i64, ptr %t7041, i64 1
  store i64 %a0, ptr %t7044
  %t7045 = getelementptr i64, ptr %t7041, i64 2
  store i64 %a1, ptr %t7045
  %t7046 = getelementptr i64, ptr %t7041, i64 3
  store i64 %t7043, ptr %t7046
  %t7047 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t7043, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7047
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7052 = icmp eq i64 %argc, 2
  br i1 %t7052, label %argok1500, label %arityerr1499
arityerr1499:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1500:
  %t7053 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7053)
  %t7054 = and i64 %t7053, -8
  %t7055 = inttoptr i64 %t7054 to ptr
  %t7056 = load i64, ptr %t7055
  %t7057 = inttoptr i64 %t7056 to ptr
  %t7058 = call fastcc i64%t7057(i64 %t7053, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7059 = call i64 @rt_exact_to_inexact(i64 %t7058)
  %t7060 = or i64 %t7059, %a1
  %t7061 = and i64 %t7060, 7
  %t7062 = icmp eq i64 %t7061, 0
  br i1 %t7062, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t7063 = icmp slt i64 %t7059, %a1
  %t7064 = select i1 %t7063, i64 257, i64 1
  br label %fixmerge1503
fixslow1502:
  %t7065 = call i64 @rt_lt(i64 %t7059, i64 %a1)
  br label %fixmerge1503
fixmerge1503:
  %t7066 = phi i64 [ %t7064, %fixfast1501 ], [ %t7065, %fixslow1502 ]
  %t7067 = icmp ne i64 %t7066, 1
  br i1 %t7067, label %then1504, label %else1505
then1504:
  br label %merge1506
else1505:
  %t7068 = or i64 %t7059, %a1
  %t7069 = and i64 %t7068, 7
  %t7070 = icmp eq i64 %t7069, 0
  br i1 %t7070, label %fixfast1507, label %fixslow1508
fixfast1507:
  %t7071 = icmp eq i64 %t7059, %a1
  %t7072 = select i1 %t7071, i64 257, i64 1
  br label %fixmerge1509
fixslow1508:
  %t7073 = call i64 @rt_num_eq(i64 %t7059, i64 %a1)
  br label %fixmerge1509
fixmerge1509:
  %t7074 = phi i64 [ %t7072, %fixfast1507 ], [ %t7073, %fixslow1508 ]
  br label %merge1506
merge1506:
  %t7075 = phi i64 [ 257, %then1504 ], [ %t7074, %fixmerge1509 ]
  %t7076 = icmp ne i64 %t7075, 1
  br i1 %t7076, label %then1510, label %else1511
then1510:
  ret i64 %t7058
else1511:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7081 = icmp eq i64 %argc, 1
  br i1 %t7081, label %argok1513, label %arityerr1512
arityerr1512:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1513:
  %t7082 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7082)
  %t7083 = and i64 %t7082, -8
  %t7084 = inttoptr i64 %t7083 to ptr
  %t7085 = load i64, ptr %t7084
  %t7086 = inttoptr i64 %t7085 to ptr
  %t7087 = call fastcc i64%t7086(i64 %t7082, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7088 = call i64 @rt_inexact_to_exact(i64 %t7087)
  %t7089 = call i64 @rt_exact_to_inexact(i64 %t7088)
  %t7090 = or i64 %t7089, %a0
  %t7091 = and i64 %t7090, 7
  %t7092 = icmp eq i64 %t7091, 0
  br i1 %t7092, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t7093 = icmp slt i64 %t7089, %a0
  %t7094 = select i1 %t7093, i64 257, i64 1
  br label %fixmerge1516
fixslow1515:
  %t7095 = call i64 @rt_lt(i64 %t7089, i64 %a0)
  br label %fixmerge1516
fixmerge1516:
  %t7096 = phi i64 [ %t7094, %fixfast1514 ], [ %t7095, %fixslow1515 ]
  %t7097 = icmp ne i64 %t7096, 1
  br i1 %t7097, label %then1517, label %else1518
then1517:
  %t7098 = or i64 %t7088, 8
  %t7099 = and i64 %t7098, 7
  %t7100 = icmp eq i64 %t7099, 0
  br i1 %t7100, label %fixfast1519, label %fixslow1520
fixfast1519:
  %t7101 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7088, i64 8)
  %t7102 = extractvalue {i64, i1} %t7101, 0
  %t7103 = extractvalue {i64, i1} %t7101, 1
  br i1 %t7103, label %fixslow1520, label %fixmerge1521
fixslow1520:
  %t7104 = call i64 @rt_add(i64 %t7088, i64 8)
  br label %fixmerge1521
fixmerge1521:
  %t7105 = phi i64 [ %t7102, %fixfast1519 ], [ %t7104, %fixslow1520 ]
  ret i64 %t7105
else1518:
  ret i64 %t7088
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7110 = icmp sge i64 %argc, 0
  br i1 %t7110, label %argok1523, label %arityerr1522
arityerr1522:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1523:
  %t7111 = call ptr @rt_alloc_words(i64 8)
  %t7112 = getelementptr i64, ptr %t7111, i64 0
  store i64 %a0, ptr %t7112
  %t7113 = getelementptr i64, ptr %t7111, i64 1
  store i64 %a1, ptr %t7113
  %t7114 = getelementptr i64, ptr %t7111, i64 2
  store i64 %a2, ptr %t7114
  %t7115 = getelementptr i64, ptr %t7111, i64 3
  store i64 %a3, ptr %t7115
  %t7116 = getelementptr i64, ptr %t7111, i64 4
  store i64 %a4, ptr %t7116
  %t7117 = getelementptr i64, ptr %t7111, i64 5
  store i64 %a5, ptr %t7117
  %t7118 = getelementptr i64, ptr %t7111, i64 6
  store i64 %a6, ptr %t7118
  %t7119 = getelementptr i64, ptr %t7111, i64 7
  store i64 %a7, ptr %t7119
  %t7120 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7111, ptr %overflow)
  %t7121 = call i64 @rt_pair_p(i64 %t7120)
  %t7122 = icmp ne i64 %t7121, 1
  br i1 %t7122, label %then1524, label %else1525
then1524:
  %t7123 = call i64 @rt_cdr(i64 %t7120)
  %t7124 = call i64 @rt_null_p(i64 %t7123)
  br label %merge1526
else1525:
  br label %merge1526
merge1526:
  %t7125 = phi i64 [ %t7124, %then1524 ], [ 1, %else1525 ]
  %t7126 = icmp ne i64 %t7125, 1
  br i1 %t7126, label %then1527, label %else1528
then1527:
  %t7127 = call i64 @rt_car(i64 %t7120)
  ret i64 %t7127
else1528:
  %t7128 = call i64 @rt_list_to_mv(i64 %t7120)
  ret i64 %t7128
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7129 = call i64 @rt_pair_p(i64 2)
  %t7130 = icmp ne i64 %t7129, 1
  br i1 %t7130, label %then1529, label %else1530
then1529:
  %t7131 = call i64 @rt_cdr(i64 2)
  %t7132 = call i64 @rt_null_p(i64 %t7131)
  br label %merge1531
else1530:
  br label %merge1531
merge1531:
  %t7133 = phi i64 [ %t7132, %then1529 ], [ 1, %else1530 ]
  %t7134 = icmp ne i64 %t7133, 1
  br i1 %t7134, label %then1532, label %else1533
then1532:
  %t7135 = call i64 @rt_car(i64 2)
  ret i64 %t7135
else1533:
  %t7136 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7136
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7141 = icmp eq i64 %argc, 2
  br i1 %t7141, label %argok1535, label %arityerr1534
arityerr1534:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1535:
  call void @rt_check_callable(i64 %a0)
  %t7142 = and i64 %a0, -8
  %t7143 = inttoptr i64 %t7142 to ptr
  %t7144 = load i64, ptr %t7143
  %t7145 = inttoptr i64 %t7144 to ptr
  %t7146 = call fastcc i64%t7145(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7147 = call i64 @rt_mv_p(i64 %t7146)
  %t7148 = icmp ne i64 %t7147, 1
  br i1 %t7148, label %then1536, label %else1537
then1536:
  %t7149 = call i64 @rt_mv_to_list(i64 %t7146)
  call void @rt_check_callable(i64 %a1)
  %t7150 = and i64 %a1, -8
  %t7151 = inttoptr i64 %t7150 to ptr
  %t7152 = load i64, ptr %t7151
  %t7153 = inttoptr i64 %t7152 to ptr
  %t7154 = call i64 @rt_list_length(i64 %t7149)
  %t7155 = add i64 0, %t7154
  %t7156 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7149, i64 8)
  %t7168 = getelementptr i64, ptr %t7156, i64 0
  %t7160 = load i64, ptr %t7168
  %t7169 = getelementptr i64, ptr %t7156, i64 1
  %t7161 = load i64, ptr %t7169
  %t7170 = getelementptr i64, ptr %t7156, i64 2
  %t7162 = load i64, ptr %t7170
  %t7171 = getelementptr i64, ptr %t7156, i64 3
  %t7163 = load i64, ptr %t7171
  %t7172 = getelementptr i64, ptr %t7156, i64 4
  %t7164 = load i64, ptr %t7172
  %t7173 = getelementptr i64, ptr %t7156, i64 5
  %t7165 = load i64, ptr %t7173
  %t7174 = getelementptr i64, ptr %t7156, i64 6
  %t7166 = load i64, ptr %t7174
  %t7175 = getelementptr i64, ptr %t7156, i64 7
  %t7167 = load i64, ptr %t7175
  %t7157 = icmp sgt i64 %t7155, 8
  %t7158 = getelementptr i64, ptr %t7156, i64 8
  %t7159 = select i1 %t7157, ptr %t7158, ptr null
  %t7176 = musttail call fastcc i64 %t7153(i64 %a1, i64 %t7155, i64 %t7160, i64 %t7161, i64 %t7162, i64 %t7163, i64 %t7164, i64 %t7165, i64 %t7166, i64 %t7167, ptr %t7159)
  ret i64 %t7176
else1537:
  call void @rt_check_callable(i64 %a1)
  %t7177 = and i64 %a1, -8
  %t7178 = inttoptr i64 %t7177 to ptr
  %t7179 = load i64, ptr %t7178
  %t7180 = inttoptr i64 %t7179 to ptr
  %t7181 = musttail call fastcc i64 %t7180(i64 %a1, i64 1, i64 %t7146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7181
}

define fastcc i64 @"scheme.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7188 = icmp eq i64 %argc, 0
  br i1 %t7188, label %argok1539, label %arityerr1538
arityerr1538:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1539:
  %t7189 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7190 = call i64 @rt_make_vector(i64 %t7189, i64 2)
  %t7191 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7191)
  %t7192 = and i64 %t7191, -8
  %t7193 = inttoptr i64 %t7192 to ptr
  %t7194 = load i64, ptr %t7193
  %t7195 = inttoptr i64 %t7194 to ptr
  %t7196 = call fastcc i64%t7195(i64 %t7191, i64 3, i64 0, i64 %t7190, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7197 = call i64 @rt_make_hash_table(i64 %t7196)
  ret i64 %t7197
}

define fastcc i64 @"scheme.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7202 = icmp eq i64 %argc, 0
  br i1 %t7202, label %argok1541, label %arityerr1540
arityerr1540:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1541:
  %t7203 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7204 = call i64 @rt_make_vector(i64 %t7203, i64 2)
  %t7205 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7205)
  %t7206 = and i64 %t7205, -8
  %t7207 = inttoptr i64 %t7206 to ptr
  %t7208 = load i64, ptr %t7207
  %t7209 = inttoptr i64 %t7208 to ptr
  %t7210 = call fastcc i64%t7209(i64 %t7205, i64 3, i64 0, i64 %t7204, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7211 = call i64 @rt_make_hash_table(i64 %t7210)
  ret i64 %t7211
}

define fastcc i64 @"scheme.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7216 = icmp eq i64 %argc, 1
  br i1 %t7216, label %argok1543, label %arityerr1542
arityerr1542:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1543:
  %t7217 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t7217
}

define fastcc i64 @"scheme.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7222 = icmp eq i64 %argc, 1
  br i1 %t7222, label %argok1545, label %arityerr1544
arityerr1544:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1545:
  %t7223 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7224 = call i64 @rt_vector_ref(i64 %t7223, i64 0)
  ret i64 %t7224
}

define fastcc i64 @"scheme.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7229 = icmp eq i64 %argc, 1
  br i1 %t7229, label %argok1547, label %arityerr1546
arityerr1546:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1547:
  %t7230 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7231 = call i64 @rt_vector_ref(i64 %t7230, i64 8)
  ret i64 %t7231
}

define fastcc i64 @"scheme.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7236 = icmp eq i64 %argc, 1
  br i1 %t7236, label %argok1549, label %arityerr1548
arityerr1548:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1549:
  %t7237 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7238 = call i64 @rt_vector_ref(i64 %t7237, i64 16)
  ret i64 %t7238
}

define fastcc i64 @"scheme.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7243 = icmp eq i64 %argc, 2
  br i1 %t7243, label %argok1551, label %arityerr1550
arityerr1550:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1551:
  %t7244 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7245 = call i64 @rt_vector_set(i64 %t7244, i64 0, i64 %a1)
  ret i64 %t7245
}

define fastcc i64 @"scheme.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7250 = icmp eq i64 %argc, 2
  br i1 %t7250, label %argok1553, label %arityerr1552
arityerr1552:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1553:
  %t7251 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7252 = call i64 @rt_vector_set(i64 %t7251, i64 8, i64 %a1)
  ret i64 %t7252
}

define fastcc i64 @"scheme.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7257 = icmp eq i64 %argc, 2
  br i1 %t7257, label %argok1555, label %arityerr1554
arityerr1554:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1555:
  %t7258 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7258)
  %t7259 = and i64 %t7258, -8
  %t7260 = inttoptr i64 %t7259 to ptr
  %t7261 = load i64, ptr %t7260
  %t7262 = inttoptr i64 %t7261 to ptr
  %t7263 = call fastcc i64%t7262(i64 %t7258, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7264 = icmp ne i64 %t7263, 1
  br i1 %t7264, label %then1556, label %else1557
then1556:
  %t7265 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t7265
else1557:
  %t7266 = call i64 @rt_hash(i64 %a1)
  ret i64 %t7266
}

define fastcc i64 @"scheme.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7271 = icmp eq i64 %argc, 3
  br i1 %t7271, label %argok1559, label %arityerr1558
arityerr1558:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1559:
  %t7272 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7272)
  %t7273 = and i64 %t7272, -8
  %t7274 = inttoptr i64 %t7273 to ptr
  %t7275 = load i64, ptr %t7274
  %t7276 = inttoptr i64 %t7275 to ptr
  %t7277 = call fastcc i64%t7276(i64 %t7272, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7278 = icmp ne i64 %t7277, 1
  br i1 %t7278, label %then1560, label %else1561
then1560:
  %t7279 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t7279
else1561:
  %t7280 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t7280
}

define fastcc i64 @"scheme.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7285 = icmp eq i64 %argc, 3
  br i1 %t7285, label %argok1563, label %arityerr1562
arityerr1562:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1563:
  %t7286 = load i64, ptr @"scheme.base:%ht-hash"
  call void @rt_check_callable(i64 %t7286)
  %t7287 = and i64 %t7286, -8
  %t7288 = inttoptr i64 %t7287 to ptr
  %t7289 = load i64, ptr %t7288
  %t7290 = inttoptr i64 %t7289 to ptr
  %t7291 = call fastcc i64%t7290(i64 %t7286, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7292 = call i64 @rt_remainder(i64 %t7291, i64 %a2)
  ret i64 %t7292
}

define fastcc i64 @"scheme.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7297 = icmp eq i64 %argc, 3
  br i1 %t7297, label %argok1565, label %arityerr1564
arityerr1564:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1565:
  %t7298 = call i64 @rt_null_p(i64 %a2)
  %t7299 = icmp ne i64 %t7298, 1
  br i1 %t7299, label %then1566, label %else1567
then1566:
  ret i64 1
else1567:
  %t7300 = call i64 @rt_car(i64 %a2)
  %t7301 = call i64 @rt_car(i64 %t7300)
  %t7302 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7302)
  %t7303 = and i64 %t7302, -8
  %t7304 = inttoptr i64 %t7303 to ptr
  %t7305 = load i64, ptr %t7304
  %t7306 = inttoptr i64 %t7305 to ptr
  %t7307 = call fastcc i64%t7306(i64 %t7302, i64 3, i64 %a0, i64 %a1, i64 %t7301, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7308 = icmp ne i64 %t7307, 1
  br i1 %t7308, label %then1568, label %else1569
then1568:
  %t7309 = call i64 @rt_car(i64 %a2)
  ret i64 %t7309
else1569:
  %t7310 = call i64 @rt_cdr(i64 %a2)
  %t7311 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7311)
  %t7312 = and i64 %t7311, -8
  %t7313 = inttoptr i64 %t7312 to ptr
  %t7314 = load i64, ptr %t7313
  %t7315 = inttoptr i64 %t7314 to ptr
  %t7316 = musttail call fastcc i64 %t7315(i64 %t7311, i64 3, i64 %a0, i64 %a1, i64 %t7310, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7316
}

define fastcc i64 @"scheme.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7321 = icmp eq i64 %argc, 3
  br i1 %t7321, label %argok1571, label %arityerr1570
arityerr1570:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1571:
  %t7322 = call i64 @rt_null_p(i64 %a2)
  %t7323 = icmp ne i64 %t7322, 1
  br i1 %t7323, label %then1572, label %else1573
then1572:
  ret i64 2
else1573:
  %t7324 = call i64 @rt_car(i64 %a2)
  %t7325 = call i64 @rt_car(i64 %t7324)
  %t7326 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7326)
  %t7327 = and i64 %t7326, -8
  %t7328 = inttoptr i64 %t7327 to ptr
  %t7329 = load i64, ptr %t7328
  %t7330 = inttoptr i64 %t7329 to ptr
  %t7331 = call fastcc i64%t7330(i64 %t7326, i64 3, i64 %a0, i64 %a1, i64 %t7325, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7332 = icmp ne i64 %t7331, 1
  br i1 %t7332, label %then1574, label %else1575
then1574:
  %t7333 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t7333
else1575:
  %t7334 = call i64 @rt_car(i64 %a2)
  %t7335 = call i64 @rt_cdr(i64 %a2)
  %t7336 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7336)
  %t7337 = and i64 %t7336, -8
  %t7338 = inttoptr i64 %t7337 to ptr
  %t7339 = load i64, ptr %t7338
  %t7340 = inttoptr i64 %t7339 to ptr
  %t7341 = call fastcc i64%t7340(i64 %t7336, i64 3, i64 %a0, i64 %a1, i64 %t7335, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7342 = call i64 @rt_cons(i64 %t7334, i64 %t7341)
  ret i64 %t7342
}

define fastcc i64 @"scheme.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7347 = icmp eq i64 %argc, 3
  br i1 %t7347, label %argok1577, label %arityerr1576
arityerr1576:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1577:
  %t7348 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7348)
  %t7349 = and i64 %t7348, -8
  %t7350 = inttoptr i64 %t7349 to ptr
  %t7351 = load i64, ptr %t7350
  %t7352 = inttoptr i64 %t7351 to ptr
  %t7353 = call fastcc i64%t7352(i64 %t7348, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7354 = call i64 @rt_vector_length(i64 %t7353)
  %t7355 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7355)
  %t7356 = and i64 %t7355, -8
  %t7357 = inttoptr i64 %t7356 to ptr
  %t7358 = load i64, ptr %t7357
  %t7359 = inttoptr i64 %t7358 to ptr
  %t7360 = call fastcc i64%t7359(i64 %t7355, i64 3, i64 %a0, i64 %a1, i64 %t7354, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7361 = call i64 @rt_vector_ref(i64 %t7353, i64 %t7360)
  %t7362 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7362)
  %t7363 = and i64 %t7362, -8
  %t7364 = inttoptr i64 %t7363 to ptr
  %t7365 = load i64, ptr %t7364
  %t7366 = inttoptr i64 %t7365 to ptr
  %t7367 = call fastcc i64%t7366(i64 %t7362, i64 3, i64 %a0, i64 %a1, i64 %t7361, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7368 = icmp ne i64 %t7367, 1
  br i1 %t7368, label %then1578, label %else1579
then1578:
  %t7369 = call i64 @rt_cdr(i64 %t7367)
  ret i64 %t7369
else1579:
  ret i64 %a2
}

define fastcc i64 @"scheme.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7374 = icmp eq i64 %argc, 2
  br i1 %t7374, label %argok1581, label %arityerr1580
arityerr1580:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1581:
  %t7375 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7375)
  %t7376 = and i64 %t7375, -8
  %t7377 = inttoptr i64 %t7376 to ptr
  %t7378 = load i64, ptr %t7377
  %t7379 = inttoptr i64 %t7378 to ptr
  %t7380 = call fastcc i64%t7379(i64 %t7375, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7381 = call i64 @rt_vector_length(i64 %t7380)
  %t7382 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7382)
  %t7383 = and i64 %t7382, -8
  %t7384 = inttoptr i64 %t7383 to ptr
  %t7385 = load i64, ptr %t7384
  %t7386 = inttoptr i64 %t7385 to ptr
  %t7387 = call fastcc i64%t7386(i64 %t7382, i64 3, i64 %a0, i64 %a1, i64 %t7381, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7388 = call i64 @rt_vector_ref(i64 %t7380, i64 %t7387)
  %t7389 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7389)
  %t7390 = and i64 %t7389, -8
  %t7391 = inttoptr i64 %t7390 to ptr
  %t7392 = load i64, ptr %t7391
  %t7393 = inttoptr i64 %t7392 to ptr
  %t7394 = call fastcc i64%t7393(i64 %t7389, i64 3, i64 %a0, i64 %a1, i64 %t7388, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7395 = icmp ne i64 %t7394, 1
  br i1 %t7395, label %then1582, label %else1583
then1582:
  ret i64 257
else1583:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7400 = icmp eq i64 %argc, 2
  br i1 %t7400, label %argok1585, label %arityerr1584
arityerr1584:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1585:
  %t7401 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7401)
  %t7402 = and i64 %t7401, -8
  %t7403 = inttoptr i64 %t7402 to ptr
  %t7404 = load i64, ptr %t7403
  %t7405 = inttoptr i64 %t7404 to ptr
  %t7406 = call fastcc i64%t7405(i64 %t7401, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7407 = call i64 @rt_vector_length(i64 %t7406)
  %t7408 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7408)
  %t7409 = and i64 %t7408, -8
  %t7410 = inttoptr i64 %t7409 to ptr
  %t7411 = load i64, ptr %t7410
  %t7412 = inttoptr i64 %t7411 to ptr
  %t7413 = call fastcc i64%t7412(i64 %t7408, i64 3, i64 %a0, i64 %a1, i64 %t7407, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7414 = call i64 @rt_vector_ref(i64 %t7406, i64 %t7413)
  %t7415 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7415)
  %t7416 = and i64 %t7415, -8
  %t7417 = inttoptr i64 %t7416 to ptr
  %t7418 = load i64, ptr %t7417
  %t7419 = inttoptr i64 %t7418 to ptr
  %t7420 = call fastcc i64%t7419(i64 %t7415, i64 3, i64 %a0, i64 %a1, i64 %t7414, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7421 = icmp ne i64 %t7420, 1
  br i1 %t7421, label %then1586, label %else1587
then1586:
  %t7422 = call i64 @rt_cdr(i64 %t7420)
  ret i64 %t7422
else1587:
  %t7423 = call i64 @rt_make_string(ptr @.str.lit.50, i64 29)
  %t7424 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7424)
  %t7425 = and i64 %t7424, -8
  %t7426 = inttoptr i64 %t7425 to ptr
  %t7427 = load i64, ptr %t7426
  %t7428 = inttoptr i64 %t7427 to ptr
  %t7429 = musttail call fastcc i64 %t7428(i64 %t7424, i64 2, i64 %t7423, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7429
}

define fastcc i64 @"scheme.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7434 = icmp eq i64 %argc, 3
  br i1 %t7434, label %argok1589, label %arityerr1588
arityerr1588:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1589:
  %t7435 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7435)
  %t7436 = and i64 %t7435, -8
  %t7437 = inttoptr i64 %t7436 to ptr
  %t7438 = load i64, ptr %t7437
  %t7439 = inttoptr i64 %t7438 to ptr
  %t7440 = call fastcc i64%t7439(i64 %t7435, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7441 = call i64 @rt_vector_length(i64 %t7440)
  %t7442 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7442)
  %t7443 = and i64 %t7442, -8
  %t7444 = inttoptr i64 %t7443 to ptr
  %t7445 = load i64, ptr %t7444
  %t7446 = inttoptr i64 %t7445 to ptr
  %t7447 = call fastcc i64%t7446(i64 %t7442, i64 3, i64 %a0, i64 %a1, i64 %t7441, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7448 = call i64 @rt_vector_ref(i64 %t7440, i64 %t7447)
  %t7449 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7449)
  %t7450 = and i64 %t7449, -8
  %t7451 = inttoptr i64 %t7450 to ptr
  %t7452 = load i64, ptr %t7451
  %t7453 = inttoptr i64 %t7452 to ptr
  %t7454 = call fastcc i64%t7453(i64 %t7449, i64 3, i64 %a0, i64 %a1, i64 %t7448, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7455 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t7456 = icmp ne i64 %t7454, 1
  br i1 %t7456, label %then1590, label %else1591
then1590:
  %t7457 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7457)
  %t7458 = and i64 %t7457, -8
  %t7459 = inttoptr i64 %t7458 to ptr
  %t7460 = load i64, ptr %t7459
  %t7461 = inttoptr i64 %t7460 to ptr
  %t7462 = call fastcc i64%t7461(i64 %t7457, i64 3, i64 %a0, i64 %a1, i64 %t7448, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1592
else1591:
  br label %merge1592
merge1592:
  %t7463 = phi i64 [ %t7462, %then1590 ], [ %t7448, %else1591 ]
  %t7464 = call i64 @rt_cons(i64 %t7455, i64 %t7463)
  %t7465 = call i64 @rt_vector_set(i64 %t7440, i64 %t7447, i64 %t7464)
  %t7466 = icmp ne i64 %t7454, 1
  br i1 %t7466, label %then1593, label %else1594
then1593:
  ret i64 1
else1594:
  %t7467 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7467)
  %t7468 = and i64 %t7467, -8
  %t7469 = inttoptr i64 %t7468 to ptr
  %t7470 = load i64, ptr %t7469
  %t7471 = inttoptr i64 %t7470 to ptr
  %t7472 = call fastcc i64%t7471(i64 %t7467, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7473 = or i64 %t7472, 8
  %t7474 = and i64 %t7473, 7
  %t7475 = icmp eq i64 %t7474, 0
  br i1 %t7475, label %fixfast1595, label %fixslow1596
fixfast1595:
  %t7476 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7472, i64 8)
  %t7477 = extractvalue {i64, i1} %t7476, 0
  %t7478 = extractvalue {i64, i1} %t7476, 1
  br i1 %t7478, label %fixslow1596, label %fixmerge1597
fixslow1596:
  %t7479 = call i64 @rt_add(i64 %t7472, i64 8)
  br label %fixmerge1597
fixmerge1597:
  %t7480 = phi i64 [ %t7477, %fixfast1595 ], [ %t7479, %fixslow1596 ]
  %t7481 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7481)
  %t7482 = and i64 %t7481, -8
  %t7483 = inttoptr i64 %t7482 to ptr
  %t7484 = load i64, ptr %t7483
  %t7485 = inttoptr i64 %t7484 to ptr
  %t7486 = call fastcc i64%t7485(i64 %t7481, i64 2, i64 %a0, i64 %t7480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7487 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7487)
  %t7488 = and i64 %t7487, -8
  %t7489 = inttoptr i64 %t7488 to ptr
  %t7490 = load i64, ptr %t7489
  %t7491 = inttoptr i64 %t7490 to ptr
  %t7492 = call fastcc i64%t7491(i64 %t7487, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7493 = load i64, ptr @"scheme.base:%ht-load-factor"
  %t7494 = or i64 %t7493, %t7441
  %t7495 = and i64 %t7494, 7
  %t7496 = icmp eq i64 %t7495, 0
  br i1 %t7496, label %fixfast1598, label %fixslow1599
fixfast1598:
  %t7497 = ashr i64 %t7493, 3
  %t7498 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7497, i64 %t7441)
  %t7499 = extractvalue {i64, i1} %t7498, 0
  %t7500 = extractvalue {i64, i1} %t7498, 1
  br i1 %t7500, label %fixslow1599, label %fixmerge1600
fixslow1599:
  %t7501 = call i64 @rt_mul(i64 %t7493, i64 %t7441)
  br label %fixmerge1600
fixmerge1600:
  %t7502 = phi i64 [ %t7499, %fixfast1598 ], [ %t7501, %fixslow1599 ]
  %t7503 = or i64 %t7502, %t7492
  %t7504 = and i64 %t7503, 7
  %t7505 = icmp eq i64 %t7504, 0
  br i1 %t7505, label %fixfast1601, label %fixslow1602
fixfast1601:
  %t7506 = icmp slt i64 %t7502, %t7492
  %t7507 = select i1 %t7506, i64 257, i64 1
  br label %fixmerge1603
fixslow1602:
  %t7508 = call i64 @rt_lt(i64 %t7502, i64 %t7492)
  br label %fixmerge1603
fixmerge1603:
  %t7509 = phi i64 [ %t7507, %fixfast1601 ], [ %t7508, %fixslow1602 ]
  %t7510 = icmp ne i64 %t7509, 1
  br i1 %t7510, label %then1604, label %else1605
then1604:
  %t7511 = load i64, ptr @"scheme.base:%ht-grow!"
  call void @rt_check_callable(i64 %t7511)
  %t7512 = and i64 %t7511, -8
  %t7513 = inttoptr i64 %t7512 to ptr
  %t7514 = load i64, ptr %t7513
  %t7515 = inttoptr i64 %t7514 to ptr
  %t7516 = musttail call fastcc i64 %t7515(i64 %t7511, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7516
else1605:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7521 = icmp eq i64 %argc, 2
  br i1 %t7521, label %argok1607, label %arityerr1606
arityerr1606:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1607:
  %t7522 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7522)
  %t7523 = and i64 %t7522, -8
  %t7524 = inttoptr i64 %t7523 to ptr
  %t7525 = load i64, ptr %t7524
  %t7526 = inttoptr i64 %t7525 to ptr
  %t7527 = call fastcc i64%t7526(i64 %t7522, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7528 = call i64 @rt_vector_length(i64 %t7527)
  %t7529 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7529)
  %t7530 = and i64 %t7529, -8
  %t7531 = inttoptr i64 %t7530 to ptr
  %t7532 = load i64, ptr %t7531
  %t7533 = inttoptr i64 %t7532 to ptr
  %t7534 = call fastcc i64%t7533(i64 %t7529, i64 3, i64 %a0, i64 %a1, i64 %t7528, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7535 = call i64 @rt_vector_ref(i64 %t7527, i64 %t7534)
  %t7536 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7536)
  %t7537 = and i64 %t7536, -8
  %t7538 = inttoptr i64 %t7537 to ptr
  %t7539 = load i64, ptr %t7538
  %t7540 = inttoptr i64 %t7539 to ptr
  %t7541 = call fastcc i64%t7540(i64 %t7536, i64 3, i64 %a0, i64 %a1, i64 %t7535, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7542 = icmp ne i64 %t7541, 1
  br i1 %t7542, label %then1608, label %else1609
then1608:
  %t7543 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7543)
  %t7544 = and i64 %t7543, -8
  %t7545 = inttoptr i64 %t7544 to ptr
  %t7546 = load i64, ptr %t7545
  %t7547 = inttoptr i64 %t7546 to ptr
  %t7548 = call fastcc i64%t7547(i64 %t7543, i64 3, i64 %a0, i64 %a1, i64 %t7535, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7549 = call i64 @rt_vector_set(i64 %t7527, i64 %t7534, i64 %t7548)
  %t7550 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7550)
  %t7551 = and i64 %t7550, -8
  %t7552 = inttoptr i64 %t7551 to ptr
  %t7553 = load i64, ptr %t7552
  %t7554 = inttoptr i64 %t7553 to ptr
  %t7555 = call fastcc i64%t7554(i64 %t7550, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7556 = or i64 %t7555, 8
  %t7557 = and i64 %t7556, 7
  %t7558 = icmp eq i64 %t7557, 0
  br i1 %t7558, label %fixfast1610, label %fixslow1611
fixfast1610:
  %t7559 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7555, i64 8)
  %t7560 = extractvalue {i64, i1} %t7559, 0
  %t7561 = extractvalue {i64, i1} %t7559, 1
  br i1 %t7561, label %fixslow1611, label %fixmerge1612
fixslow1611:
  %t7562 = call i64 @rt_sub(i64 %t7555, i64 8)
  br label %fixmerge1612
fixmerge1612:
  %t7563 = phi i64 [ %t7560, %fixfast1610 ], [ %t7562, %fixslow1611 ]
  %t7564 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7564)
  %t7565 = and i64 %t7564, -8
  %t7566 = inttoptr i64 %t7565 to ptr
  %t7567 = load i64, ptr %t7566
  %t7568 = inttoptr i64 %t7567 to ptr
  %t7569 = musttail call fastcc i64 %t7568(i64 %t7564, i64 2, i64 %a0, i64 %t7563, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7569
else1609:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1279"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7574 = icmp eq i64 %argc, 1
  br i1 %t7574, label %argok1614, label %arityerr1613
arityerr1613:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1614:
  %t7575 = call i64 @rt_null_p(i64 %a0)
  %t7576 = icmp ne i64 %t7575, 1
  br i1 %t7576, label %then1615, label %else1616
then1615:
  ret i64 1
else1616:
  %t7577 = call i64 @rt_car(i64 %a0)
  %t7578 = and i64 %self, -8
  %t7579 = inttoptr i64 %t7578 to ptr
  %t7580 = getelementptr i64, ptr %t7579, i64 1
  %t7581 = load i64, ptr %t7580
  %t7582 = call i64 @rt_car(i64 %t7577)
  %t7583 = and i64 %self, -8
  %t7584 = inttoptr i64 %t7583 to ptr
  %t7585 = getelementptr i64, ptr %t7584, i64 2
  %t7586 = load i64, ptr %t7585
  %t7587 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7587)
  %t7588 = and i64 %t7587, -8
  %t7589 = inttoptr i64 %t7588 to ptr
  %t7590 = load i64, ptr %t7589
  %t7591 = inttoptr i64 %t7590 to ptr
  %t7592 = call fastcc i64%t7591(i64 %t7587, i64 3, i64 %t7581, i64 %t7582, i64 %t7586, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7593 = and i64 %self, -8
  %t7594 = inttoptr i64 %t7593 to ptr
  %t7595 = getelementptr i64, ptr %t7594, i64 3
  %t7596 = load i64, ptr %t7595
  %t7597 = and i64 %self, -8
  %t7598 = inttoptr i64 %t7597 to ptr
  %t7599 = getelementptr i64, ptr %t7598, i64 3
  %t7600 = load i64, ptr %t7599
  %t7601 = call i64 @rt_vector_ref(i64 %t7600, i64 %t7592)
  %t7602 = call i64 @rt_cons(i64 %t7577, i64 %t7601)
  %t7603 = call i64 @rt_vector_set(i64 %t7596, i64 %t7592, i64 %t7602)
  %t7604 = call i64 @rt_cdr(i64 %a0)
  %t7605 = musttail call fastcc i64 @"scheme.base:code_1279"(i64 %self, i64 1, i64 %t7604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7605
}

define fastcc i64 @"scheme.base:code_1277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7606 = icmp eq i64 %argc, 1
  br i1 %t7606, label %argok1618, label %arityerr1617
arityerr1617:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1618:
  %t7607 = and i64 %self, -8
  %t7608 = inttoptr i64 %t7607 to ptr
  %t7609 = getelementptr i64, ptr %t7608, i64 1
  %t7610 = load i64, ptr %t7609
  %t7611 = call i64 @rt_vector_length(i64 %t7610)
  %t7612 = or i64 %a0, %t7611
  %t7613 = and i64 %t7612, 7
  %t7614 = icmp eq i64 %t7613, 0
  br i1 %t7614, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t7615 = icmp slt i64 %a0, %t7611
  %t7616 = select i1 %t7615, i64 257, i64 1
  br label %fixmerge1621
fixslow1620:
  %t7617 = call i64 @rt_lt(i64 %a0, i64 %t7611)
  br label %fixmerge1621
fixmerge1621:
  %t7618 = phi i64 [ %t7616, %fixfast1619 ], [ %t7617, %fixslow1620 ]
  %t7619 = icmp ne i64 %t7618, 1
  br i1 %t7619, label %then1622, label %else1623
then1622:
  %t7620 = call ptr @rt_alloc_words(i64 5)
  %t7621 = ptrtoint ptr %t7620 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1279" to i64), ptr %t7620
  %t7622 = or i64 %t7621, 4
  %t7623 = and i64 %self, -8
  %t7624 = inttoptr i64 %t7623 to ptr
  %t7625 = getelementptr i64, ptr %t7624, i64 2
  %t7626 = load i64, ptr %t7625
  %t7627 = getelementptr i64, ptr %t7620, i64 1
  store i64 %t7626, ptr %t7627
  %t7628 = and i64 %self, -8
  %t7629 = inttoptr i64 %t7628 to ptr
  %t7630 = getelementptr i64, ptr %t7629, i64 3
  %t7631 = load i64, ptr %t7630
  %t7632 = getelementptr i64, ptr %t7620, i64 2
  store i64 %t7631, ptr %t7632
  %t7633 = and i64 %self, -8
  %t7634 = inttoptr i64 %t7633 to ptr
  %t7635 = getelementptr i64, ptr %t7634, i64 4
  %t7636 = load i64, ptr %t7635
  %t7637 = getelementptr i64, ptr %t7620, i64 3
  store i64 %t7636, ptr %t7637
  %t7638 = getelementptr i64, ptr %t7620, i64 4
  store i64 %t7622, ptr %t7638
  %t7639 = and i64 %self, -8
  %t7640 = inttoptr i64 %t7639 to ptr
  %t7641 = getelementptr i64, ptr %t7640, i64 1
  %t7642 = load i64, ptr %t7641
  %t7643 = call i64 @rt_vector_ref(i64 %t7642, i64 %a0)
  %t7644 = call fastcc i64 @"scheme.base:code_1279"(i64 %t7622, i64 1, i64 %t7643, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7645 = or i64 %a0, 8
  %t7646 = and i64 %t7645, 7
  %t7647 = icmp eq i64 %t7646, 0
  br i1 %t7647, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t7648 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7649 = extractvalue {i64, i1} %t7648, 0
  %t7650 = extractvalue {i64, i1} %t7648, 1
  br i1 %t7650, label %fixslow1625, label %fixmerge1626
fixslow1625:
  %t7651 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1626
fixmerge1626:
  %t7652 = phi i64 [ %t7649, %fixfast1624 ], [ %t7651, %fixslow1625 ]
  %t7653 = musttail call fastcc i64 @"scheme.base:code_1277"(i64 %self, i64 1, i64 %t7652, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7653
else1623:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7654 = icmp eq i64 %argc, 1
  br i1 %t7654, label %argok1628, label %arityerr1627
arityerr1627:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1628:
  %t7655 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7655)
  %t7656 = and i64 %t7655, -8
  %t7657 = inttoptr i64 %t7656 to ptr
  %t7658 = load i64, ptr %t7657
  %t7659 = inttoptr i64 %t7658 to ptr
  %t7660 = call fastcc i64%t7659(i64 %t7655, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7661 = call i64 @rt_vector_length(i64 %t7660)
  %t7662 = or i64 16, %t7661
  %t7663 = and i64 %t7662, 7
  %t7664 = icmp eq i64 %t7663, 0
  br i1 %t7664, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t7665 = ashr i64 16, 3
  %t7666 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7665, i64 %t7661)
  %t7667 = extractvalue {i64, i1} %t7666, 0
  %t7668 = extractvalue {i64, i1} %t7666, 1
  br i1 %t7668, label %fixslow1630, label %fixmerge1631
fixslow1630:
  %t7669 = call i64 @rt_mul(i64 16, i64 %t7661)
  br label %fixmerge1631
fixmerge1631:
  %t7670 = phi i64 [ %t7667, %fixfast1629 ], [ %t7669, %fixslow1630 ]
  %t7671 = call i64 @rt_make_vector(i64 %t7670, i64 2)
  %t7672 = call ptr @rt_alloc_words(i64 6)
  %t7673 = ptrtoint ptr %t7672 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1277" to i64), ptr %t7672
  %t7674 = or i64 %t7673, 4
  %t7675 = getelementptr i64, ptr %t7672, i64 1
  store i64 %t7660, ptr %t7675
  %t7676 = getelementptr i64, ptr %t7672, i64 2
  store i64 %a0, ptr %t7676
  %t7677 = getelementptr i64, ptr %t7672, i64 3
  store i64 %t7670, ptr %t7677
  %t7678 = getelementptr i64, ptr %t7672, i64 4
  store i64 %t7671, ptr %t7678
  %t7679 = getelementptr i64, ptr %t7672, i64 5
  store i64 %t7674, ptr %t7679
  %t7680 = call fastcc i64 @"scheme.base:code_1277"(i64 %t7674, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7681 = load i64, ptr @"scheme.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t7681)
  %t7682 = and i64 %t7681, -8
  %t7683 = inttoptr i64 %t7682 to ptr
  %t7684 = load i64, ptr %t7683
  %t7685 = inttoptr i64 %t7684 to ptr
  %t7686 = musttail call fastcc i64 %t7685(i64 %t7681, i64 2, i64 %a0, i64 %t7671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7686
}

define fastcc i64 @"scheme.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7691 = icmp eq i64 %argc, 1
  br i1 %t7691, label %argok1633, label %arityerr1632
arityerr1632:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1633:
  %t7692 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7692)
  %t7693 = and i64 %t7692, -8
  %t7694 = inttoptr i64 %t7693 to ptr
  %t7695 = load i64, ptr %t7694
  %t7696 = inttoptr i64 %t7695 to ptr
  %t7697 = musttail call fastcc i64 %t7696(i64 %t7692, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7697
}

define fastcc i64 @"scheme.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7702 = icmp eq i64 %argc, 2
  br i1 %t7702, label %argok1635, label %arityerr1634
arityerr1634:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1635:
  %t7703 = call i64 @rt_null_p(i64 %a0)
  %t7704 = icmp ne i64 %t7703, 1
  br i1 %t7704, label %then1636, label %else1637
then1636:
  ret i64 %a1
else1637:
  %t7705 = call i64 @rt_car(i64 %a0)
  %t7706 = call i64 @rt_car(i64 %t7705)
  %t7707 = call i64 @rt_car(i64 %a0)
  %t7708 = call i64 @rt_cdr(i64 %t7707)
  %t7709 = call i64 @rt_cons(i64 %t7706, i64 %t7708)
  %t7710 = call i64 @rt_cdr(i64 %a0)
  %t7711 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7711)
  %t7712 = and i64 %t7711, -8
  %t7713 = inttoptr i64 %t7712 to ptr
  %t7714 = load i64, ptr %t7713
  %t7715 = inttoptr i64 %t7714 to ptr
  %t7716 = call fastcc i64%t7715(i64 %t7711, i64 2, i64 %t7710, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7717 = call i64 @rt_cons(i64 %t7709, i64 %t7716)
  ret i64 %t7717
}

define fastcc i64 @"scheme.base:code_1294"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7722 = icmp eq i64 %argc, 2
  br i1 %t7722, label %argok1639, label %arityerr1638
arityerr1638:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1639:
  %t7723 = and i64 %self, -8
  %t7724 = inttoptr i64 %t7723 to ptr
  %t7725 = getelementptr i64, ptr %t7724, i64 1
  %t7726 = load i64, ptr %t7725
  %t7727 = call i64 @rt_vector_length(i64 %t7726)
  %t7728 = or i64 %a0, %t7727
  %t7729 = and i64 %t7728, 7
  %t7730 = icmp eq i64 %t7729, 0
  br i1 %t7730, label %fixfast1640, label %fixslow1641
fixfast1640:
  %t7731 = icmp slt i64 %a0, %t7727
  %t7732 = select i1 %t7731, i64 257, i64 1
  br label %fixmerge1642
fixslow1641:
  %t7733 = call i64 @rt_lt(i64 %a0, i64 %t7727)
  br label %fixmerge1642
fixmerge1642:
  %t7734 = phi i64 [ %t7732, %fixfast1640 ], [ %t7733, %fixslow1641 ]
  %t7735 = icmp ne i64 %t7734, 1
  br i1 %t7735, label %then1643, label %else1644
then1643:
  %t7736 = or i64 %a0, 8
  %t7737 = and i64 %t7736, 7
  %t7738 = icmp eq i64 %t7737, 0
  br i1 %t7738, label %fixfast1645, label %fixslow1646
fixfast1645:
  %t7739 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7740 = extractvalue {i64, i1} %t7739, 0
  %t7741 = extractvalue {i64, i1} %t7739, 1
  br i1 %t7741, label %fixslow1646, label %fixmerge1647
fixslow1646:
  %t7742 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1647
fixmerge1647:
  %t7743 = phi i64 [ %t7740, %fixfast1645 ], [ %t7742, %fixslow1646 ]
  %t7744 = and i64 %self, -8
  %t7745 = inttoptr i64 %t7744 to ptr
  %t7746 = getelementptr i64, ptr %t7745, i64 1
  %t7747 = load i64, ptr %t7746
  %t7748 = call i64 @rt_vector_ref(i64 %t7747, i64 %a0)
  %t7749 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t7749)
  %t7750 = and i64 %t7749, -8
  %t7751 = inttoptr i64 %t7750 to ptr
  %t7752 = load i64, ptr %t7751
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = call fastcc i64%t7753(i64 %t7749, i64 2, i64 %t7748, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7755 = musttail call fastcc i64 @"scheme.base:code_1294"(i64 %self, i64 2, i64 %t7743, i64 %t7754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7755
else1644:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7756 = icmp eq i64 %argc, 1
  br i1 %t7756, label %argok1649, label %arityerr1648
arityerr1648:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1649:
  %t7757 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7757)
  %t7758 = and i64 %t7757, -8
  %t7759 = inttoptr i64 %t7758 to ptr
  %t7760 = load i64, ptr %t7759
  %t7761 = inttoptr i64 %t7760 to ptr
  %t7762 = call fastcc i64%t7761(i64 %t7757, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7763 = call ptr @rt_alloc_words(i64 3)
  %t7764 = ptrtoint ptr %t7763 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1294" to i64), ptr %t7763
  %t7765 = or i64 %t7764, 4
  %t7766 = getelementptr i64, ptr %t7763, i64 1
  store i64 %t7762, ptr %t7766
  %t7767 = getelementptr i64, ptr %t7763, i64 2
  store i64 %t7765, ptr %t7767
  %t7768 = musttail call fastcc i64 @"scheme.base:code_1294"(i64 %t7765, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7768
}

define fastcc i64 @"scheme.base:code_1299"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7773 = icmp eq i64 %argc, 1
  br i1 %t7773, label %argok1651, label %arityerr1650
arityerr1650:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1651:
  %t7774 = call i64 @rt_car(i64 %a0)
  ret i64 %t7774
}

define fastcc i64 @"scheme.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7775 = icmp eq i64 %argc, 1
  br i1 %t7775, label %argok1653, label %arityerr1652
arityerr1652:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1653:
  %t7776 = call ptr @rt_alloc_words(i64 1)
  %t7777 = ptrtoint ptr %t7776 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1299" to i64), ptr %t7776
  %t7778 = or i64 %t7777, 4
  %t7779 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t7779)
  %t7780 = and i64 %t7779, -8
  %t7781 = inttoptr i64 %t7780 to ptr
  %t7782 = load i64, ptr %t7781
  %t7783 = inttoptr i64 %t7782 to ptr
  %t7784 = call fastcc i64%t7783(i64 %t7779, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7785 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t7785)
  %t7786 = and i64 %t7785, -8
  %t7787 = inttoptr i64 %t7786 to ptr
  %t7788 = load i64, ptr %t7787
  %t7789 = inttoptr i64 %t7788 to ptr
  %t7790 = musttail call fastcc i64 %t7789(i64 %t7785, i64 2, i64 %t7778, i64 %t7784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7790
}

define fastcc i64 @"scheme.base:code_1304"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7795 = icmp eq i64 %argc, 1
  br i1 %t7795, label %argok1655, label %arityerr1654
arityerr1654:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1655:
  %t7796 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t7796
}

define fastcc i64 @"scheme.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7797 = icmp eq i64 %argc, 1
  br i1 %t7797, label %argok1657, label %arityerr1656
arityerr1656:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1657:
  %t7798 = call ptr @rt_alloc_words(i64 1)
  %t7799 = ptrtoint ptr %t7798 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1304" to i64), ptr %t7798
  %t7800 = or i64 %t7799, 4
  %t7801 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t7801)
  %t7802 = and i64 %t7801, -8
  %t7803 = inttoptr i64 %t7802 to ptr
  %t7804 = load i64, ptr %t7803
  %t7805 = inttoptr i64 %t7804 to ptr
  %t7806 = call fastcc i64%t7805(i64 %t7801, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7807 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t7807)
  %t7808 = and i64 %t7807, -8
  %t7809 = inttoptr i64 %t7808 to ptr
  %t7810 = load i64, ptr %t7809
  %t7811 = inttoptr i64 %t7810 to ptr
  %t7812 = musttail call fastcc i64 %t7811(i64 %t7807, i64 2, i64 %t7800, i64 %t7806, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7812
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7817 = icmp eq i64 %argc, 3
  br i1 %t7817, label %argok1659, label %arityerr1658
arityerr1658:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1659:
  %t7818 = call i64 @rt_car(i64 %a2)
  %t7819 = call i64 @rt_cdr(i64 %a2)
  %t7820 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7821 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7820, i64 1, i64 %t7819, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7822 = call i64 @rt_intern(ptr @.str.sym.51)
  %t7823 = call i64 @rt_eq_p(i64 %t7818, i64 %t7822)
  %t7824 = icmp ne i64 %t7823, 1
  br i1 %t7824, label %then1660, label %else1661
then1660:
  %t7825 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7826 = call i64 @rt_make_string(ptr @.str.lit.52, i64 45)
  %t7827 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7827)
  %t7828 = and i64 %t7827, -8
  %t7829 = inttoptr i64 %t7828 to ptr
  %t7830 = load i64, ptr %t7829
  %t7831 = inttoptr i64 %t7830 to ptr
  %t7832 = musttail call fastcc i64 %t7831(i64 %t7827, i64 3, i64 %t7825, i64 %t7826, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7832
else1661:
  %t7833 = call i64 @rt_intern(ptr @.str.sym.53)
  %t7834 = call i64 @rt_eq_p(i64 %t7818, i64 %t7833)
  %t7835 = icmp ne i64 %t7834, 1
  br i1 %t7835, label %then1662, label %else1663
then1662:
  %t7836 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7837 = call i64 @rt_make_string(ptr @.str.lit.54, i64 41)
  %t7838 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7838)
  %t7839 = and i64 %t7838, -8
  %t7840 = inttoptr i64 %t7839 to ptr
  %t7841 = load i64, ptr %t7840
  %t7842 = inttoptr i64 %t7841 to ptr
  %t7843 = musttail call fastcc i64 %t7842(i64 %t7838, i64 3, i64 %t7836, i64 %t7837, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7843
else1663:
  %t7844 = call i64 @rt_intern(ptr @.str.sym.55)
  %t7845 = call i64 @rt_eq_p(i64 %t7818, i64 %t7844)
  %t7846 = icmp ne i64 %t7845, 1
  br i1 %t7846, label %then1664, label %else1665
then1664:
  %t7847 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7848 = call i64 @rt_make_string(ptr @.str.lit.56, i64 13)
  %t7849 = call i64 @rt_string_ref(i64 %a0, i64 %t7821)
  %t7850 = call i64 @rt_char_to_integer(i64 %t7849)
  %t7851 = or i64 %t7850, 728
  %t7852 = and i64 %t7851, 7
  %t7853 = icmp eq i64 %t7852, 0
  br i1 %t7853, label %fixfast1666, label %fixslow1667
fixfast1666:
  %t7854 = icmp eq i64 %t7850, 728
  %t7855 = select i1 %t7854, i64 257, i64 1
  br label %fixmerge1668
fixslow1667:
  %t7856 = call i64 @rt_num_eq(i64 %t7850, i64 728)
  br label %fixmerge1668
fixmerge1668:
  %t7857 = phi i64 [ %t7855, %fixfast1666 ], [ %t7856, %fixslow1667 ]
  %t7858 = icmp ne i64 %t7857, 1
  br i1 %t7858, label %then1669, label %else1670
then1669:
  %t7859 = call i64 @rt_make_string(ptr @.str.lit.57, i64 6)
  br label %merge1671
else1670:
  %t7860 = or i64 %t7850, 280
  %t7861 = and i64 %t7860, 7
  %t7862 = icmp eq i64 %t7861, 0
  br i1 %t7862, label %fixfast1672, label %fixslow1673
fixfast1672:
  %t7863 = icmp eq i64 %t7850, 280
  %t7864 = select i1 %t7863, i64 257, i64 1
  br label %fixmerge1674
fixslow1673:
  %t7865 = call i64 @rt_num_eq(i64 %t7850, i64 280)
  br label %fixmerge1674
fixmerge1674:
  %t7866 = phi i64 [ %t7864, %fixfast1672 ], [ %t7865, %fixslow1673 ]
  %t7867 = icmp ne i64 %t7866, 1
  br i1 %t7867, label %then1675, label %else1676
then1675:
  %t7868 = or i64 %t7821, 8
  %t7869 = and i64 %t7868, 7
  %t7870 = icmp eq i64 %t7869, 0
  br i1 %t7870, label %fixfast1678, label %fixslow1679
fixfast1678:
  %t7871 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7821, i64 8)
  %t7872 = extractvalue {i64, i1} %t7871, 0
  %t7873 = extractvalue {i64, i1} %t7871, 1
  br i1 %t7873, label %fixslow1679, label %fixmerge1680
fixslow1679:
  %t7874 = call i64 @rt_add(i64 %t7821, i64 8)
  br label %fixmerge1680
fixmerge1680:
  %t7875 = phi i64 [ %t7872, %fixfast1678 ], [ %t7874, %fixslow1679 ]
  %t7876 = or i64 %t7875, %a1
  %t7877 = and i64 %t7876, 7
  %t7878 = icmp eq i64 %t7877, 0
  br i1 %t7878, label %fixfast1681, label %fixslow1682
fixfast1681:
  %t7879 = icmp slt i64 %t7875, %a1
  %t7880 = select i1 %t7879, i64 257, i64 1
  br label %fixmerge1683
fixslow1682:
  %t7881 = call i64 @rt_lt(i64 %t7875, i64 %a1)
  br label %fixmerge1683
fixmerge1683:
  %t7882 = phi i64 [ %t7880, %fixfast1681 ], [ %t7881, %fixslow1682 ]
  %t7883 = icmp ne i64 %t7882, 1
  br i1 %t7883, label %then1684, label %else1685
then1684:
  %t7884 = or i64 %t7821, 8
  %t7885 = and i64 %t7884, 7
  %t7886 = icmp eq i64 %t7885, 0
  br i1 %t7886, label %fixfast1687, label %fixslow1688
fixfast1687:
  %t7887 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7821, i64 8)
  %t7888 = extractvalue {i64, i1} %t7887, 0
  %t7889 = extractvalue {i64, i1} %t7887, 1
  br i1 %t7889, label %fixslow1688, label %fixmerge1689
fixslow1688:
  %t7890 = call i64 @rt_add(i64 %t7821, i64 8)
  br label %fixmerge1689
fixmerge1689:
  %t7891 = phi i64 [ %t7888, %fixfast1687 ], [ %t7890, %fixslow1688 ]
  %t7892 = call i64 @rt_string_ref(i64 %a0, i64 %t7891)
  %t7893 = call i64 @rt_char_to_integer(i64 %t7892)
  %t7894 = or i64 %t7893, 936
  %t7895 = and i64 %t7894, 7
  %t7896 = icmp eq i64 %t7895, 0
  br i1 %t7896, label %fixfast1690, label %fixslow1691
fixfast1690:
  %t7897 = icmp eq i64 %t7893, 936
  %t7898 = select i1 %t7897, i64 257, i64 1
  br label %fixmerge1692
fixslow1691:
  %t7899 = call i64 @rt_num_eq(i64 %t7893, i64 936)
  br label %fixmerge1692
fixmerge1692:
  %t7900 = phi i64 [ %t7898, %fixfast1690 ], [ %t7899, %fixslow1691 ]
  br label %merge1686
else1685:
  br label %merge1686
merge1686:
  %t7901 = phi i64 [ %t7900, %fixmerge1692 ], [ 1, %else1685 ]
  br label %merge1677
else1676:
  br label %merge1677
merge1677:
  %t7902 = phi i64 [ %t7901, %merge1686 ], [ 1, %else1676 ]
  %t7903 = icmp ne i64 %t7902, 1
  br i1 %t7903, label %then1693, label %else1694
then1693:
  %t7904 = call i64 @rt_make_string(ptr @.str.lit.58, i64 15)
  br label %merge1695
else1694:
  %t7905 = or i64 %t7850, 280
  %t7906 = and i64 %t7905, 7
  %t7907 = icmp eq i64 %t7906, 0
  br i1 %t7907, label %fixfast1696, label %fixslow1697
fixfast1696:
  %t7908 = icmp eq i64 %t7850, 280
  %t7909 = select i1 %t7908, i64 257, i64 1
  br label %fixmerge1698
fixslow1697:
  %t7910 = call i64 @rt_num_eq(i64 %t7850, i64 280)
  br label %fixmerge1698
fixmerge1698:
  %t7911 = phi i64 [ %t7909, %fixfast1696 ], [ %t7910, %fixslow1697 ]
  %t7912 = icmp ne i64 %t7911, 1
  br i1 %t7912, label %then1699, label %else1700
then1699:
  %t7913 = call i64 @rt_make_string(ptr @.str.lit.59, i64 9)
  br label %merge1701
else1700:
  %t7914 = call i64 @rt_make_string(ptr @.str.lit.60, i64 6)
  br label %merge1701
merge1701:
  %t7915 = phi i64 [ %t7913, %then1699 ], [ %t7914, %else1700 ]
  br label %merge1695
merge1695:
  %t7916 = phi i64 [ %t7904, %then1693 ], [ %t7915, %merge1701 ]
  br label %merge1671
merge1671:
  %t7917 = phi i64 [ %t7859, %then1669 ], [ %t7916, %merge1695 ]
  %t7918 = call i64 @rt_string_append(i64 %t7848, i64 %t7917)
  %t7919 = call i64 @rt_make_string(ptr @.str.lit.61, i64 16)
  %t7920 = call i64 @rt_string_append(i64 %t7918, i64 %t7919)
  %t7921 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7921)
  %t7922 = and i64 %t7921, -8
  %t7923 = inttoptr i64 %t7922 to ptr
  %t7924 = load i64, ptr %t7923
  %t7925 = inttoptr i64 %t7924 to ptr
  %t7926 = musttail call fastcc i64 %t7925(i64 %t7921, i64 3, i64 %t7847, i64 %t7920, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7926
else1665:
  %t7927 = call i64 @rt_intern(ptr @.str.sym.62)
  %t7928 = call i64 @rt_eq_p(i64 %t7818, i64 %t7927)
  %t7929 = icmp ne i64 %t7928, 1
  br i1 %t7929, label %then1702, label %else1703
then1702:
  %t7930 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7931 = call i64 @rt_make_string(ptr @.str.lit.63, i64 37)
  %t7932 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7932)
  %t7933 = and i64 %t7932, -8
  %t7934 = inttoptr i64 %t7933 to ptr
  %t7935 = load i64, ptr %t7934
  %t7936 = inttoptr i64 %t7935 to ptr
  %t7937 = musttail call fastcc i64 %t7936(i64 %t7932, i64 3, i64 %t7930, i64 %t7931, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7937
else1703:
  %t7938 = call i64 @rt_intern(ptr @.str.sym.64)
  %t7939 = call i64 @rt_eq_p(i64 %t7818, i64 %t7938)
  %t7940 = icmp ne i64 %t7939, 1
  br i1 %t7940, label %then1704, label %else1705
then1704:
  %t7941 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7942 = call i64 @rt_make_string(ptr @.str.lit.65, i64 22)
  %t7943 = load i64, ptr @"emit.internal:rd-token-at"
  %t7944 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7943, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7945 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7945)
  %t7946 = and i64 %t7945, -8
  %t7947 = inttoptr i64 %t7946 to ptr
  %t7948 = load i64, ptr %t7947
  %t7949 = inttoptr i64 %t7948 to ptr
  %t7950 = musttail call fastcc i64 %t7949(i64 %t7945, i64 3, i64 %t7941, i64 %t7942, i64 %t7944, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7950
else1705:
  %t7951 = call i64 @rt_intern(ptr @.str.sym.66)
  %t7952 = call i64 @rt_eq_p(i64 %t7818, i64 %t7951)
  %t7953 = icmp ne i64 %t7952, 1
  br i1 %t7953, label %then1706, label %else1707
then1706:
  %t7954 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7955 = call i64 @rt_make_string(ptr @.str.lit.67, i64 44)
  %t7956 = load i64, ptr @"emit.internal:rd-token-at"
  %t7957 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7956, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7958 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7958)
  %t7959 = and i64 %t7958, -8
  %t7960 = inttoptr i64 %t7959 to ptr
  %t7961 = load i64, ptr %t7960
  %t7962 = inttoptr i64 %t7961 to ptr
  %t7963 = musttail call fastcc i64 %t7962(i64 %t7958, i64 3, i64 %t7954, i64 %t7955, i64 %t7957, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7963
else1707:
  %t7964 = call i64 @rt_intern(ptr @.str.sym.68)
  %t7965 = call i64 @rt_eq_p(i64 %t7818, i64 %t7964)
  %t7966 = icmp ne i64 %t7965, 1
  br i1 %t7966, label %then1708, label %else1709
then1708:
  %t7967 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7968 = call i64 @rt_make_string(ptr @.str.lit.69, i64 21)
  %t7969 = load i64, ptr @"emit.internal:rd-token-at"
  %t7970 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7969, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7971 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7971)
  %t7972 = and i64 %t7971, -8
  %t7973 = inttoptr i64 %t7972 to ptr
  %t7974 = load i64, ptr %t7973
  %t7975 = inttoptr i64 %t7974 to ptr
  %t7976 = musttail call fastcc i64 %t7975(i64 %t7971, i64 3, i64 %t7967, i64 %t7968, i64 %t7970, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7976
else1709:
  %t7977 = call i64 @rt_intern(ptr @.str.sym.70)
  %t7978 = call i64 @rt_eq_p(i64 %t7818, i64 %t7977)
  %t7979 = icmp ne i64 %t7978, 1
  br i1 %t7979, label %then1710, label %else1711
then1710:
  %t7980 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7981 = call i64 @rt_make_string(ptr @.str.lit.71, i64 47)
  %t7982 = load i64, ptr @"emit.internal:rd-token-at"
  %t7983 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7982, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7984 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7984)
  %t7985 = and i64 %t7984, -8
  %t7986 = inttoptr i64 %t7985 to ptr
  %t7987 = load i64, ptr %t7986
  %t7988 = inttoptr i64 %t7987 to ptr
  %t7989 = musttail call fastcc i64 %t7988(i64 %t7984, i64 3, i64 %t7980, i64 %t7981, i64 %t7983, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7989
else1711:
  %t7990 = call i64 @rt_intern(ptr @.str.sym.72)
  %t7991 = call i64 @rt_eq_p(i64 %t7818, i64 %t7990)
  %t7992 = icmp ne i64 %t7991, 1
  br i1 %t7992, label %then1712, label %else1713
then1712:
  %t7993 = call i64 @rt_intern(ptr @.str.sym.16)
  %t7994 = call i64 @rt_make_string(ptr @.str.lit.73, i64 55)
  %t7995 = load i64, ptr @"emit.internal:rd-token-at"
  %t7996 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7995, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7997 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7997)
  %t7998 = and i64 %t7997, -8
  %t7999 = inttoptr i64 %t7998 to ptr
  %t8000 = load i64, ptr %t7999
  %t8001 = inttoptr i64 %t8000 to ptr
  %t8002 = musttail call fastcc i64 %t8001(i64 %t7997, i64 3, i64 %t7993, i64 %t7994, i64 %t7996, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8002
else1713:
  %t8003 = call i64 @rt_intern(ptr @.str.sym.74)
  %t8004 = call i64 @rt_eq_p(i64 %t7818, i64 %t8003)
  %t8005 = icmp ne i64 %t8004, 1
  br i1 %t8005, label %then1714, label %else1715
then1714:
  %t8006 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8007 = call i64 @rt_make_string(ptr @.str.lit.75, i64 21)
  %t8008 = load i64, ptr @"emit.internal:rd-token-at"
  %t8009 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8008, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8010 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8010)
  %t8011 = and i64 %t8010, -8
  %t8012 = inttoptr i64 %t8011 to ptr
  %t8013 = load i64, ptr %t8012
  %t8014 = inttoptr i64 %t8013 to ptr
  %t8015 = musttail call fastcc i64 %t8014(i64 %t8010, i64 3, i64 %t8006, i64 %t8007, i64 %t8009, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8015
else1715:
  %t8016 = call i64 @rt_intern(ptr @.str.sym.76)
  %t8017 = call i64 @rt_eq_p(i64 %t7818, i64 %t8016)
  %t8018 = icmp ne i64 %t8017, 1
  br i1 %t8018, label %then1716, label %else1717
then1716:
  %t8019 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8020 = call i64 @rt_make_string(ptr @.str.lit.77, i64 49)
  %t8021 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8021)
  %t8022 = and i64 %t8021, -8
  %t8023 = inttoptr i64 %t8022 to ptr
  %t8024 = load i64, ptr %t8023
  %t8025 = inttoptr i64 %t8024 to ptr
  %t8026 = musttail call fastcc i64 %t8025(i64 %t8021, i64 3, i64 %t8019, i64 %t8020, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8026
else1717:
  %t8027 = call i64 @rt_intern(ptr @.str.sym.78)
  %t8028 = call i64 @rt_eq_p(i64 %t7818, i64 %t8027)
  %t8029 = icmp ne i64 %t8028, 1
  br i1 %t8029, label %then1718, label %else1719
then1718:
  %t8030 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8031 = call i64 @rt_make_string(ptr @.str.lit.79, i64 23)
  %t8032 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8032)
  %t8033 = and i64 %t8032, -8
  %t8034 = inttoptr i64 %t8033 to ptr
  %t8035 = load i64, ptr %t8034
  %t8036 = inttoptr i64 %t8035 to ptr
  %t8037 = musttail call fastcc i64 %t8036(i64 %t8032, i64 3, i64 %t8030, i64 %t8031, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8037
else1719:
  %t8038 = call i64 @rt_intern(ptr @.str.sym.80)
  %t8039 = call i64 @rt_eq_p(i64 %t7818, i64 %t8038)
  %t8040 = icmp ne i64 %t8039, 1
  br i1 %t8040, label %then1720, label %else1721
then1720:
  %t8041 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8042 = call i64 @rt_make_string(ptr @.str.lit.81, i64 56)
  %t8043 = call i64 @rt_make_string(ptr @.str.lit.82, i64 38)
  %t8044 = call i64 @rt_string_append(i64 %t8042, i64 %t8043)
  %t8045 = load i64, ptr @"emit.internal:rd-token-at"
  %t8046 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8045, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8047 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8047)
  %t8048 = and i64 %t8047, -8
  %t8049 = inttoptr i64 %t8048 to ptr
  %t8050 = load i64, ptr %t8049
  %t8051 = inttoptr i64 %t8050 to ptr
  %t8052 = musttail call fastcc i64 %t8051(i64 %t8047, i64 3, i64 %t8041, i64 %t8044, i64 %t8046, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8052
else1721:
  %t8053 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8054 = call i64 @rt_make_string(ptr @.str.lit.83, i64 19)
  %t8055 = load i64, ptr @"emit.internal:rd-token-at"
  %t8056 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8055, i64 3, i64 %a0, i64 %a1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8057 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8057)
  %t8058 = and i64 %t8057, -8
  %t8059 = inttoptr i64 %t8058 to ptr
  %t8060 = load i64, ptr %t8059
  %t8061 = inttoptr i64 %t8060 to ptr
  %t8062 = musttail call fastcc i64 %t8061(i64 %t8057, i64 3, i64 %t8053, i64 %t8054, i64 %t8056, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8062
}

define fastcc i64 @"scheme.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8067 = icmp eq i64 %argc, 1
  br i1 %t8067, label %argok1723, label %arityerr1722
arityerr1722:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1723:
  %t8068 = call i64 @rt_string_length(i64 %a0)
  %t8069 = load i64, ptr @"emit.internal:rd-state"
  %t8070 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8069, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8071 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8072 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8071, i64 4, i64 %a0, i64 %t8068, i64 0, i64 %t8070, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8073 = load i64, ptr @"emit.internal:rd-datum"
  %t8074 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8073, i64 4, i64 %a0, i64 %t8068, i64 %t8072, i64 %t8070, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8075 = load i64, ptr @"emit.internal:rd-finish"
  %t8076 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8075, i64 2, i64 %t8070, i64 %t8074, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8077 = call i64 @rt_cdr(i64 %t8076)
  %t8078 = load i64, ptr @"emit.internal:rd-fail?"
  %t8079 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8078, i64 1, i64 %t8077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8080 = icmp ne i64 %t8079, 1
  br i1 %t8080, label %then1724, label %else1725
then1724:
  %t8081 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8081)
  %t8082 = and i64 %t8081, -8
  %t8083 = inttoptr i64 %t8082 to ptr
  %t8084 = load i64, ptr %t8083
  %t8085 = inttoptr i64 %t8084 to ptr
  %t8086 = musttail call fastcc i64 %t8085(i64 %t8081, i64 3, i64 %a0, i64 %t8068, i64 %t8076, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8086
else1725:
  %t8087 = call i64 @rt_car(i64 %t8076)
  ret i64 %t8087
}

define fastcc i64 @"scheme.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8092 = icmp eq i64 %argc, 1
  br i1 %t8092, label %argok1727, label %arityerr1726
arityerr1726:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1727:
  %t8093 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8093)
  %t8094 = and i64 %t8093, -8
  %t8095 = inttoptr i64 %t8094 to ptr
  %t8096 = load i64, ptr %t8095
  %t8097 = inttoptr i64 %t8096 to ptr
  %t8098 = musttail call fastcc i64 %t8097(i64 %t8093, i64 2, i64 %a0, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8098
}

define fastcc i64 @"scheme.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8103 = icmp eq i64 %argc, 1
  br i1 %t8103, label %argok1729, label %arityerr1728
arityerr1728:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1729:
  %t8104 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8104)
  %t8105 = and i64 %t8104, -8
  %t8106 = inttoptr i64 %t8105 to ptr
  %t8107 = load i64, ptr %t8106
  %t8108 = inttoptr i64 %t8107 to ptr
  %t8109 = musttail call fastcc i64 %t8108(i64 %t8104, i64 2, i64 %a0, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8109
}

define fastcc i64 @"scheme.base:code_1370"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8114 = icmp eq i64 %argc, 2
  br i1 %t8114, label %argok1731, label %arityerr1730
arityerr1730:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1731:
  %t8115 = load i64, ptr @"emit.internal:rd-fail?"
  %t8116 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8115, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8117 = icmp ne i64 %t8116, 1
  br i1 %t8117, label %then1732, label %else1733
then1732:
  %t8118 = and i64 %self, -8
  %t8119 = inttoptr i64 %t8118 to ptr
  %t8120 = getelementptr i64, ptr %t8119, i64 1
  %t8121 = load i64, ptr %t8120
  %t8122 = and i64 %self, -8
  %t8123 = inttoptr i64 %t8122 to ptr
  %t8124 = getelementptr i64, ptr %t8123, i64 2
  %t8125 = load i64, ptr %t8124
  %t8126 = call i64 @rt_intern(ptr @.str.sym.51)
  %t8127 = call i64 @rt_cons(i64 %t8126, i64 %a0)
  %t8128 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8128)
  %t8129 = and i64 %t8128, -8
  %t8130 = inttoptr i64 %t8129 to ptr
  %t8131 = load i64, ptr %t8130
  %t8132 = inttoptr i64 %t8131 to ptr
  %t8133 = musttail call fastcc i64 %t8132(i64 %t8128, i64 3, i64 %t8121, i64 %t8125, i64 %t8127, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8133
else1733:
  %t8134 = and i64 %self, -8
  %t8135 = inttoptr i64 %t8134 to ptr
  %t8136 = getelementptr i64, ptr %t8135, i64 2
  %t8137 = load i64, ptr %t8136
  %t8138 = or i64 %a0, %t8137
  %t8139 = and i64 %t8138, 7
  %t8140 = icmp eq i64 %t8139, 0
  br i1 %t8140, label %fixfast1734, label %fixslow1735
fixfast1734:
  %t8141 = icmp slt i64 %a0, %t8137
  %t8142 = select i1 %t8141, i64 257, i64 1
  br label %fixmerge1736
fixslow1735:
  %t8143 = call i64 @rt_lt(i64 %a0, i64 %t8137)
  br label %fixmerge1736
fixmerge1736:
  %t8144 = phi i64 [ %t8142, %fixfast1734 ], [ %t8143, %fixslow1735 ]
  %t8145 = icmp ne i64 %t8144, 1
  br i1 %t8145, label %then1737, label %else1738
then1737:
  %t8146 = and i64 %self, -8
  %t8147 = inttoptr i64 %t8146 to ptr
  %t8148 = getelementptr i64, ptr %t8147, i64 3
  %t8149 = load i64, ptr %t8148
  %t8150 = load i64, ptr @"emit.internal:rd-state-child"
  %t8151 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t8150, i64 1, i64 %t8149, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8152 = and i64 %self, -8
  %t8153 = inttoptr i64 %t8152 to ptr
  %t8154 = getelementptr i64, ptr %t8153, i64 1
  %t8155 = load i64, ptr %t8154
  %t8156 = and i64 %self, -8
  %t8157 = inttoptr i64 %t8156 to ptr
  %t8158 = getelementptr i64, ptr %t8157, i64 2
  %t8159 = load i64, ptr %t8158
  %t8160 = load i64, ptr @"emit.internal:rd-datum"
  %t8161 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8160, i64 4, i64 %t8155, i64 %t8159, i64 %a0, i64 %t8151, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8162 = load i64, ptr @"emit.internal:rd-finish"
  %t8163 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8162, i64 2, i64 %t8151, i64 %t8161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8164 = call i64 @rt_cdr(i64 %t8163)
  %t8165 = load i64, ptr @"emit.internal:rd-fail?"
  %t8166 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8165, i64 1, i64 %t8164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8167 = icmp ne i64 %t8166, 1
  br i1 %t8167, label %then1739, label %else1740
then1739:
  %t8168 = and i64 %self, -8
  %t8169 = inttoptr i64 %t8168 to ptr
  %t8170 = getelementptr i64, ptr %t8169, i64 1
  %t8171 = load i64, ptr %t8170
  %t8172 = and i64 %self, -8
  %t8173 = inttoptr i64 %t8172 to ptr
  %t8174 = getelementptr i64, ptr %t8173, i64 2
  %t8175 = load i64, ptr %t8174
  %t8176 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8176)
  %t8177 = and i64 %t8176, -8
  %t8178 = inttoptr i64 %t8177 to ptr
  %t8179 = load i64, ptr %t8178
  %t8180 = inttoptr i64 %t8179 to ptr
  %t8181 = musttail call fastcc i64 %t8180(i64 %t8176, i64 3, i64 %t8171, i64 %t8175, i64 %t8163, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8181
else1740:
  %t8182 = and i64 %self, -8
  %t8183 = inttoptr i64 %t8182 to ptr
  %t8184 = getelementptr i64, ptr %t8183, i64 1
  %t8185 = load i64, ptr %t8184
  %t8186 = and i64 %self, -8
  %t8187 = inttoptr i64 %t8186 to ptr
  %t8188 = getelementptr i64, ptr %t8187, i64 2
  %t8189 = load i64, ptr %t8188
  %t8190 = call i64 @rt_cdr(i64 %t8163)
  %t8191 = and i64 %self, -8
  %t8192 = inttoptr i64 %t8191 to ptr
  %t8193 = getelementptr i64, ptr %t8192, i64 3
  %t8194 = load i64, ptr %t8193
  %t8195 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8196 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8195, i64 4, i64 %t8185, i64 %t8189, i64 %t8190, i64 %t8194, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8197 = call i64 @rt_car(i64 %t8163)
  %t8198 = call i64 @rt_cons(i64 %t8197, i64 %a1)
  %t8199 = musttail call fastcc i64 @"scheme.base:code_1370"(i64 %self, i64 2, i64 %t8196, i64 %t8198, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8199
else1738:
  %t8200 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t8200)
  %t8201 = and i64 %t8200, -8
  %t8202 = inttoptr i64 %t8201 to ptr
  %t8203 = load i64, ptr %t8202
  %t8204 = inttoptr i64 %t8203 to ptr
  %t8205 = musttail call fastcc i64 %t8204(i64 %t8200, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8205
}

define fastcc i64 @"scheme.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8206 = icmp eq i64 %argc, 2
  br i1 %t8206, label %argok1742, label %arityerr1741
arityerr1741:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1742:
  %t8207 = call i64 @rt_string_length(i64 %a0)
  %t8208 = load i64, ptr @"emit.internal:rd-state"
  %t8209 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8208, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8210 = call ptr @rt_alloc_words(i64 5)
  %t8211 = ptrtoint ptr %t8210 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1370" to i64), ptr %t8210
  %t8212 = or i64 %t8211, 4
  %t8213 = getelementptr i64, ptr %t8210, i64 1
  store i64 %a0, ptr %t8213
  %t8214 = getelementptr i64, ptr %t8210, i64 2
  store i64 %t8207, ptr %t8214
  %t8215 = getelementptr i64, ptr %t8210, i64 3
  store i64 %t8209, ptr %t8215
  %t8216 = getelementptr i64, ptr %t8210, i64 4
  store i64 %t8212, ptr %t8216
  %t8217 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8218 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8217, i64 4, i64 %a0, i64 %t8207, i64 0, i64 %t8209, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8219 = musttail call fastcc i64 @"scheme.base:code_1370"(i64 %t8212, i64 2, i64 %t8218, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8219
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8224 = icmp eq i64 %argc, 1
  br i1 %t8224, label %argok1744, label %arityerr1743
arityerr1743:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1744:
  %t8225 = load i64, ptr @"emit.internal:%port-rtd"
  %t8226 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t8225, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8227 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t8226)
  ret i64 %t8227
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8232 = icmp eq i64 %argc, 1
  br i1 %t8232, label %argok1746, label %arityerr1745
arityerr1745:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1746:
  %t8233 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8233)
  %t8234 = and i64 %t8233, -8
  %t8235 = inttoptr i64 %t8234 to ptr
  %t8236 = load i64, ptr %t8235
  %t8237 = inttoptr i64 %t8236 to ptr
  %t8238 = call fastcc i64%t8237(i64 %t8233, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8239 = icmp ne i64 %t8238, 1
  br i1 %t8239, label %then1747, label %else1748
then1747:
  %t8240 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t8240
else1748:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8245 = icmp eq i64 %argc, 1
  br i1 %t8245, label %argok1750, label %arityerr1749
arityerr1749:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1750:
  %t8246 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8246)
  %t8247 = and i64 %t8246, -8
  %t8248 = inttoptr i64 %t8247 to ptr
  %t8249 = load i64, ptr %t8248
  %t8250 = inttoptr i64 %t8249 to ptr
  %t8251 = call fastcc i64%t8250(i64 %t8246, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8252 = icmp ne i64 %t8251, 1
  br i1 %t8252, label %then1751, label %else1752
then1751:
  %t8253 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8254 = call i64 @rt_not(i64 %t8253)
  ret i64 %t8254
else1752:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8259 = icmp eq i64 %argc, 1
  br i1 %t8259, label %argok1754, label %arityerr1753
arityerr1753:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1754:
  %t8260 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8260)
  %t8261 = and i64 %t8260, -8
  %t8262 = inttoptr i64 %t8261 to ptr
  %t8263 = load i64, ptr %t8262
  %t8264 = inttoptr i64 %t8263 to ptr
  %t8265 = musttail call fastcc i64 %t8264(i64 %t8260, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8265
}

define fastcc i64 @"scheme.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8270 = icmp eq i64 %argc, 1
  br i1 %t8270, label %argok1756, label %arityerr1755
arityerr1755:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1756:
  %t8271 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t8271
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8276 = icmp eq i64 %argc, 1
  br i1 %t8276, label %argok1758, label %arityerr1757
arityerr1757:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1758:
  %t8277 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8277)
  %t8278 = and i64 %t8277, -8
  %t8279 = inttoptr i64 %t8278 to ptr
  %t8280 = load i64, ptr %t8279
  %t8281 = inttoptr i64 %t8280 to ptr
  %t8282 = call fastcc i64%t8281(i64 %t8277, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8283 = icmp ne i64 %t8282, 1
  br i1 %t8283, label %then1759, label %else1760
then1759:
  %t8284 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8285 = call i64 @rt_not(i64 %t8284)
  ret i64 %t8285
else1760:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8290 = icmp eq i64 %argc, 1
  br i1 %t8290, label %argok1762, label %arityerr1761
arityerr1761:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1762:
  %t8291 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8291)
  %t8292 = and i64 %t8291, -8
  %t8293 = inttoptr i64 %t8292 to ptr
  %t8294 = load i64, ptr %t8293
  %t8295 = inttoptr i64 %t8294 to ptr
  %t8296 = call fastcc i64%t8295(i64 %t8291, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8297 = icmp ne i64 %t8296, 1
  br i1 %t8297, label %then1763, label %else1764
then1763:
  %t8298 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8299 = call i64 @rt_not(i64 %t8298)
  ret i64 %t8299
else1764:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8304 = icmp eq i64 %argc, 2
  br i1 %t8304, label %argok1766, label %arityerr1765
arityerr1765:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1766:
  %t8305 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8305)
  %t8306 = and i64 %t8305, -8
  %t8307 = inttoptr i64 %t8306 to ptr
  %t8308 = load i64, ptr %t8307
  %t8309 = inttoptr i64 %t8308 to ptr
  %t8310 = call fastcc i64%t8309(i64 %t8305, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8311 = call i64 @rt_not(i64 %t8310)
  %t8312 = icmp ne i64 %t8311, 1
  br i1 %t8312, label %then1767, label %else1768
then1767:
  %t8313 = call i64 @rt_make_string(ptr @.str.lit.84, i64 17)
  %t8314 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8314)
  %t8315 = and i64 %t8314, -8
  %t8316 = inttoptr i64 %t8315 to ptr
  %t8317 = load i64, ptr %t8316
  %t8318 = inttoptr i64 %t8317 to ptr
  %t8319 = musttail call fastcc i64 %t8318(i64 %t8314, i64 3, i64 %a1, i64 %t8313, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8319
else1768:
  %t8320 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8321 = icmp ne i64 %t8320, 1
  br i1 %t8321, label %then1769, label %else1770
then1769:
  %t8322 = call i64 @rt_make_string(ptr @.str.lit.85, i64 14)
  %t8323 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8323)
  %t8324 = and i64 %t8323, -8
  %t8325 = inttoptr i64 %t8324 to ptr
  %t8326 = load i64, ptr %t8325
  %t8327 = inttoptr i64 %t8326 to ptr
  %t8328 = musttail call fastcc i64 %t8327(i64 %t8323, i64 3, i64 %a1, i64 %t8322, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8328
else1770:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8333 = icmp eq i64 %argc, 2
  br i1 %t8333, label %argok1772, label %arityerr1771
arityerr1771:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1772:
  %t8334 = call i64 @rt_null_p(i64 %a0)
  %t8335 = icmp ne i64 %t8334, 1
  br i1 %t8335, label %then1773, label %else1774
then1773:
  %t8336 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8336)
  %t8337 = and i64 %t8336, -8
  %t8338 = inttoptr i64 %t8337 to ptr
  %t8339 = load i64, ptr %t8338
  %t8340 = inttoptr i64 %t8339 to ptr
  %t8341 = call fastcc i64%t8340(i64 %t8336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8342 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8342)
  %t8343 = and i64 %t8342, -8
  %t8344 = inttoptr i64 %t8343 to ptr
  %t8345 = load i64, ptr %t8344
  %t8346 = inttoptr i64 %t8345 to ptr
  %t8347 = musttail call fastcc i64 %t8346(i64 %t8342, i64 2, i64 %t8341, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8347
else1774:
  %t8348 = call i64 @rt_cdr(i64 %a0)
  %t8349 = call i64 @rt_null_p(i64 %t8348)
  %t8350 = icmp ne i64 %t8349, 1
  br i1 %t8350, label %then1775, label %else1776
then1775:
  %t8351 = call i64 @rt_car(i64 %a0)
  %t8352 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8352)
  %t8353 = and i64 %t8352, -8
  %t8354 = inttoptr i64 %t8353 to ptr
  %t8355 = load i64, ptr %t8354
  %t8356 = inttoptr i64 %t8355 to ptr
  %t8357 = musttail call fastcc i64 %t8356(i64 %t8352, i64 2, i64 %t8351, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8357
else1776:
  %t8358 = call i64 @rt_make_string(ptr @.str.lit.86, i64 18)
  %t8359 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8359)
  %t8360 = and i64 %t8359, -8
  %t8361 = inttoptr i64 %t8360 to ptr
  %t8362 = load i64, ptr %t8361
  %t8363 = inttoptr i64 %t8362 to ptr
  %t8364 = musttail call fastcc i64 %t8363(i64 %t8359, i64 3, i64 %a1, i64 %t8358, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8364
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8369 = icmp eq i64 %argc, 2
  br i1 %t8369, label %argok1778, label %arityerr1777
arityerr1777:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1778:
  %t8370 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8370)
  %t8371 = and i64 %t8370, -8
  %t8372 = inttoptr i64 %t8371 to ptr
  %t8373 = load i64, ptr %t8372
  %t8374 = inttoptr i64 %t8373 to ptr
  %t8375 = call fastcc i64%t8374(i64 %t8370, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8376 = call i64 @rt_not(i64 %t8375)
  %t8377 = icmp ne i64 %t8376, 1
  br i1 %t8377, label %then1779, label %else1780
then1779:
  %t8378 = call i64 @rt_make_string(ptr @.str.lit.87, i64 18)
  %t8379 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8379)
  %t8380 = and i64 %t8379, -8
  %t8381 = inttoptr i64 %t8380 to ptr
  %t8382 = load i64, ptr %t8381
  %t8383 = inttoptr i64 %t8382 to ptr
  %t8384 = musttail call fastcc i64 %t8383(i64 %t8379, i64 3, i64 %a1, i64 %t8378, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8384
else1780:
  %t8385 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8386 = icmp ne i64 %t8385, 1
  br i1 %t8386, label %then1781, label %else1782
then1781:
  %t8387 = call i64 @rt_make_string(ptr @.str.lit.88, i64 14)
  %t8388 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8388)
  %t8389 = and i64 %t8388, -8
  %t8390 = inttoptr i64 %t8389 to ptr
  %t8391 = load i64, ptr %t8390
  %t8392 = inttoptr i64 %t8391 to ptr
  %t8393 = musttail call fastcc i64 %t8392(i64 %t8388, i64 3, i64 %a1, i64 %t8387, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8393
else1782:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8398 = icmp eq i64 %argc, 1
  br i1 %t8398, label %argok1784, label %arityerr1783
arityerr1783:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1784:
  %t8399 = load i64, ptr @"emit.internal:%make-port"
  %t8400 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8399, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8400
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8405 = icmp eq i64 %argc, 1
  br i1 %t8405, label %argok1786, label %arityerr1785
arityerr1785:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1786:
  %t8406 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8407 = load i64, ptr @"emit.internal:%port-buf"
  %t8408 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8407, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8409 = call i64 @rt_string_length(i64 %t8408)
  %t8410 = or i64 %t8409, %t8406
  %t8411 = and i64 %t8410, 7
  %t8412 = icmp eq i64 %t8411, 0
  br i1 %t8412, label %fixfast1787, label %fixslow1788
fixfast1787:
  %t8413 = icmp slt i64 %t8409, %t8406
  %t8414 = select i1 %t8413, i64 257, i64 1
  br label %fixmerge1789
fixslow1788:
  %t8415 = call i64 @rt_lt(i64 %t8409, i64 %t8406)
  br label %fixmerge1789
fixmerge1789:
  %t8416 = phi i64 [ %t8414, %fixfast1787 ], [ %t8415, %fixslow1788 ]
  %t8417 = icmp ne i64 %t8416, 1
  br i1 %t8417, label %then1790, label %else1791
then1790:
  ret i64 257
else1791:
  %t8418 = or i64 %t8406, %t8409
  %t8419 = and i64 %t8418, 7
  %t8420 = icmp eq i64 %t8419, 0
  br i1 %t8420, label %fixfast1792, label %fixslow1793
fixfast1792:
  %t8421 = icmp eq i64 %t8406, %t8409
  %t8422 = select i1 %t8421, i64 257, i64 1
  br label %fixmerge1794
fixslow1793:
  %t8423 = call i64 @rt_num_eq(i64 %t8406, i64 %t8409)
  br label %fixmerge1794
fixmerge1794:
  %t8424 = phi i64 [ %t8422, %fixfast1792 ], [ %t8423, %fixslow1793 ]
  ret i64 %t8424
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8429 = icmp sge i64 %argc, 0
  br i1 %t8429, label %argok1796, label %arityerr1795
arityerr1795:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1796:
  %t8430 = call ptr @rt_alloc_words(i64 8)
  %t8431 = getelementptr i64, ptr %t8430, i64 0
  store i64 %a0, ptr %t8431
  %t8432 = getelementptr i64, ptr %t8430, i64 1
  store i64 %a1, ptr %t8432
  %t8433 = getelementptr i64, ptr %t8430, i64 2
  store i64 %a2, ptr %t8433
  %t8434 = getelementptr i64, ptr %t8430, i64 3
  store i64 %a3, ptr %t8434
  %t8435 = getelementptr i64, ptr %t8430, i64 4
  store i64 %a4, ptr %t8435
  %t8436 = getelementptr i64, ptr %t8430, i64 5
  store i64 %a5, ptr %t8436
  %t8437 = getelementptr i64, ptr %t8430, i64 6
  store i64 %a6, ptr %t8437
  %t8438 = getelementptr i64, ptr %t8430, i64 7
  store i64 %a7, ptr %t8438
  %t8439 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8430, ptr %overflow)
  %t8440 = call i64 @rt_intern(ptr @.str.sym.89)
  %t8441 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8441)
  %t8442 = and i64 %t8441, -8
  %t8443 = inttoptr i64 %t8442 to ptr
  %t8444 = load i64, ptr %t8443
  %t8445 = inttoptr i64 %t8444 to ptr
  %t8446 = call fastcc i64%t8445(i64 %t8441, i64 2, i64 %t8439, i64 %t8440, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8447 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8447)
  %t8448 = and i64 %t8447, -8
  %t8449 = inttoptr i64 %t8448 to ptr
  %t8450 = load i64, ptr %t8449
  %t8451 = inttoptr i64 %t8450 to ptr
  %t8452 = call fastcc i64%t8451(i64 %t8447, i64 1, i64 %t8446, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8453 = icmp ne i64 %t8452, 1
  br i1 %t8453, label %then1797, label %else1798
then1797:
  %t8454 = call i64 @rt_eof_object()
  ret i64 %t8454
else1798:
  %t8455 = call i64 @rt_record_ref(i64 %t8446, i64 24)
  %t8456 = or i64 %t8455, 8
  %t8457 = and i64 %t8456, 7
  %t8458 = icmp eq i64 %t8457, 0
  br i1 %t8458, label %fixfast1799, label %fixslow1800
fixfast1799:
  %t8459 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8455, i64 8)
  %t8460 = extractvalue {i64, i1} %t8459, 0
  %t8461 = extractvalue {i64, i1} %t8459, 1
  br i1 %t8461, label %fixslow1800, label %fixmerge1801
fixslow1800:
  %t8462 = call i64 @rt_add(i64 %t8455, i64 8)
  br label %fixmerge1801
fixmerge1801:
  %t8463 = phi i64 [ %t8460, %fixfast1799 ], [ %t8462, %fixslow1800 ]
  %t8464 = call i64 @rt_record_set(i64 %t8446, i64 24, i64 %t8463)
  %t8465 = load i64, ptr @"emit.internal:%port-buf"
  %t8466 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8465, i64 1, i64 %t8446, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8467 = call i64 @rt_string_ref(i64 %t8466, i64 %t8455)
  ret i64 %t8467
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8468 = call i64 @rt_intern(ptr @.str.sym.89)
  %t8469 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8469)
  %t8470 = and i64 %t8469, -8
  %t8471 = inttoptr i64 %t8470 to ptr
  %t8472 = load i64, ptr %t8471
  %t8473 = inttoptr i64 %t8472 to ptr
  %t8474 = call fastcc i64%t8473(i64 %t8469, i64 2, i64 2, i64 %t8468, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8475 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8475)
  %t8476 = and i64 %t8475, -8
  %t8477 = inttoptr i64 %t8476 to ptr
  %t8478 = load i64, ptr %t8477
  %t8479 = inttoptr i64 %t8478 to ptr
  %t8480 = call fastcc i64%t8479(i64 %t8475, i64 1, i64 %t8474, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8481 = icmp ne i64 %t8480, 1
  br i1 %t8481, label %then1802, label %else1803
then1802:
  %t8482 = call i64 @rt_eof_object()
  ret i64 %t8482
else1803:
  %t8483 = call i64 @rt_record_ref(i64 %t8474, i64 24)
  %t8484 = or i64 %t8483, 8
  %t8485 = and i64 %t8484, 7
  %t8486 = icmp eq i64 %t8485, 0
  br i1 %t8486, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t8487 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8483, i64 8)
  %t8488 = extractvalue {i64, i1} %t8487, 0
  %t8489 = extractvalue {i64, i1} %t8487, 1
  br i1 %t8489, label %fixslow1805, label %fixmerge1806
fixslow1805:
  %t8490 = call i64 @rt_add(i64 %t8483, i64 8)
  br label %fixmerge1806
fixmerge1806:
  %t8491 = phi i64 [ %t8488, %fixfast1804 ], [ %t8490, %fixslow1805 ]
  %t8492 = call i64 @rt_record_set(i64 %t8474, i64 24, i64 %t8491)
  %t8493 = load i64, ptr @"emit.internal:%port-buf"
  %t8494 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8493, i64 1, i64 %t8474, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8495 = call i64 @rt_string_ref(i64 %t8494, i64 %t8483)
  ret i64 %t8495
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8500 = icmp sge i64 %argc, 0
  br i1 %t8500, label %argok1808, label %arityerr1807
arityerr1807:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1808:
  %t8501 = call ptr @rt_alloc_words(i64 8)
  %t8502 = getelementptr i64, ptr %t8501, i64 0
  store i64 %a0, ptr %t8502
  %t8503 = getelementptr i64, ptr %t8501, i64 1
  store i64 %a1, ptr %t8503
  %t8504 = getelementptr i64, ptr %t8501, i64 2
  store i64 %a2, ptr %t8504
  %t8505 = getelementptr i64, ptr %t8501, i64 3
  store i64 %a3, ptr %t8505
  %t8506 = getelementptr i64, ptr %t8501, i64 4
  store i64 %a4, ptr %t8506
  %t8507 = getelementptr i64, ptr %t8501, i64 5
  store i64 %a5, ptr %t8507
  %t8508 = getelementptr i64, ptr %t8501, i64 6
  store i64 %a6, ptr %t8508
  %t8509 = getelementptr i64, ptr %t8501, i64 7
  store i64 %a7, ptr %t8509
  %t8510 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8501, ptr %overflow)
  %t8511 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8512 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8512)
  %t8513 = and i64 %t8512, -8
  %t8514 = inttoptr i64 %t8513 to ptr
  %t8515 = load i64, ptr %t8514
  %t8516 = inttoptr i64 %t8515 to ptr
  %t8517 = call fastcc i64%t8516(i64 %t8512, i64 2, i64 %t8510, i64 %t8511, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8518 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8518)
  %t8519 = and i64 %t8518, -8
  %t8520 = inttoptr i64 %t8519 to ptr
  %t8521 = load i64, ptr %t8520
  %t8522 = inttoptr i64 %t8521 to ptr
  %t8523 = call fastcc i64%t8522(i64 %t8518, i64 1, i64 %t8517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8524 = icmp ne i64 %t8523, 1
  br i1 %t8524, label %then1809, label %else1810
then1809:
  %t8525 = call i64 @rt_eof_object()
  ret i64 %t8525
else1810:
  %t8526 = load i64, ptr @"emit.internal:%port-buf"
  %t8527 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8526, i64 1, i64 %t8517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8528 = call i64 @rt_record_ref(i64 %t8517, i64 24)
  %t8529 = call i64 @rt_string_ref(i64 %t8527, i64 %t8528)
  ret i64 %t8529
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8530 = call i64 @rt_intern(ptr @.str.sym.90)
  %t8531 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8531)
  %t8532 = and i64 %t8531, -8
  %t8533 = inttoptr i64 %t8532 to ptr
  %t8534 = load i64, ptr %t8533
  %t8535 = inttoptr i64 %t8534 to ptr
  %t8536 = call fastcc i64%t8535(i64 %t8531, i64 2, i64 2, i64 %t8530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8537 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8537)
  %t8538 = and i64 %t8537, -8
  %t8539 = inttoptr i64 %t8538 to ptr
  %t8540 = load i64, ptr %t8539
  %t8541 = inttoptr i64 %t8540 to ptr
  %t8542 = call fastcc i64%t8541(i64 %t8537, i64 1, i64 %t8536, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8543 = icmp ne i64 %t8542, 1
  br i1 %t8543, label %then1811, label %else1812
then1811:
  %t8544 = call i64 @rt_eof_object()
  ret i64 %t8544
else1812:
  %t8545 = load i64, ptr @"emit.internal:%port-buf"
  %t8546 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8545, i64 1, i64 %t8536, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8547 = call i64 @rt_record_ref(i64 %t8536, i64 24)
  %t8548 = call i64 @rt_string_ref(i64 %t8546, i64 %t8547)
  ret i64 %t8548
}

define fastcc i64 @"scheme.base:code_1419"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8553 = icmp eq i64 %argc, 1
  br i1 %t8553, label %argok1814, label %arityerr1813
arityerr1813:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1814:
  %t8554 = and i64 %self, -8
  %t8555 = inttoptr i64 %t8554 to ptr
  %t8556 = getelementptr i64, ptr %t8555, i64 1
  %t8557 = load i64, ptr %t8556
  %t8558 = or i64 %t8557, %a0
  %t8559 = and i64 %t8558, 7
  %t8560 = icmp eq i64 %t8559, 0
  br i1 %t8560, label %fixfast1815, label %fixslow1816
fixfast1815:
  %t8561 = icmp slt i64 %t8557, %a0
  %t8562 = select i1 %t8561, i64 257, i64 1
  br label %fixmerge1817
fixslow1816:
  %t8563 = call i64 @rt_lt(i64 %t8557, i64 %a0)
  br label %fixmerge1817
fixmerge1817:
  %t8564 = phi i64 [ %t8562, %fixfast1815 ], [ %t8563, %fixslow1816 ]
  %t8565 = icmp ne i64 %t8564, 1
  br i1 %t8565, label %then1818, label %else1819
then1818:
  br label %merge1820
else1819:
  %t8566 = or i64 %a0, %t8557
  %t8567 = and i64 %t8566, 7
  %t8568 = icmp eq i64 %t8567, 0
  br i1 %t8568, label %fixfast1821, label %fixslow1822
fixfast1821:
  %t8569 = icmp eq i64 %a0, %t8557
  %t8570 = select i1 %t8569, i64 257, i64 1
  br label %fixmerge1823
fixslow1822:
  %t8571 = call i64 @rt_num_eq(i64 %a0, i64 %t8557)
  br label %fixmerge1823
fixmerge1823:
  %t8572 = phi i64 [ %t8570, %fixfast1821 ], [ %t8571, %fixslow1822 ]
  br label %merge1820
merge1820:
  %t8573 = phi i64 [ 257, %then1818 ], [ %t8572, %fixmerge1823 ]
  %t8574 = icmp ne i64 %t8573, 1
  br i1 %t8574, label %then1824, label %else1825
then1824:
  %t8575 = and i64 %self, -8
  %t8576 = inttoptr i64 %t8575 to ptr
  %t8577 = getelementptr i64, ptr %t8576, i64 2
  %t8578 = load i64, ptr %t8577
  %t8579 = call i64 @rt_record_ref(i64 %t8578, i64 24)
  %t8580 = and i64 %self, -8
  %t8581 = inttoptr i64 %t8580 to ptr
  %t8582 = getelementptr i64, ptr %t8581, i64 2
  %t8583 = load i64, ptr %t8582
  %t8584 = and i64 %self, -8
  %t8585 = inttoptr i64 %t8584 to ptr
  %t8586 = getelementptr i64, ptr %t8585, i64 1
  %t8587 = load i64, ptr %t8586
  %t8588 = call i64 @rt_record_set(i64 %t8583, i64 24, i64 %t8587)
  %t8589 = and i64 %self, -8
  %t8590 = inttoptr i64 %t8589 to ptr
  %t8591 = getelementptr i64, ptr %t8590, i64 3
  %t8592 = load i64, ptr %t8591
  %t8593 = and i64 %self, -8
  %t8594 = inttoptr i64 %t8593 to ptr
  %t8595 = getelementptr i64, ptr %t8594, i64 1
  %t8596 = load i64, ptr %t8595
  %t8597 = call i64 @rt_substring(i64 %t8592, i64 %t8579, i64 %t8596)
  ret i64 %t8597
else1825:
  %t8598 = and i64 %self, -8
  %t8599 = inttoptr i64 %t8598 to ptr
  %t8600 = getelementptr i64, ptr %t8599, i64 3
  %t8601 = load i64, ptr %t8600
  %t8602 = call i64 @rt_string_ref(i64 %t8601, i64 %a0)
  %t8603 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8603)
  %t8604 = and i64 %t8603, -8
  %t8605 = inttoptr i64 %t8604 to ptr
  %t8606 = load i64, ptr %t8605
  %t8607 = inttoptr i64 %t8606 to ptr
  %t8608 = call fastcc i64%t8607(i64 %t8603, i64 2, i64 %t8602, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8609 = icmp ne i64 %t8608, 1
  br i1 %t8609, label %then1826, label %else1827
then1826:
  %t8610 = and i64 %self, -8
  %t8611 = inttoptr i64 %t8610 to ptr
  %t8612 = getelementptr i64, ptr %t8611, i64 2
  %t8613 = load i64, ptr %t8612
  %t8614 = call i64 @rt_record_ref(i64 %t8613, i64 24)
  %t8615 = and i64 %self, -8
  %t8616 = inttoptr i64 %t8615 to ptr
  %t8617 = getelementptr i64, ptr %t8616, i64 2
  %t8618 = load i64, ptr %t8617
  %t8619 = or i64 %a0, 8
  %t8620 = and i64 %t8619, 7
  %t8621 = icmp eq i64 %t8620, 0
  br i1 %t8621, label %fixfast1828, label %fixslow1829
fixfast1828:
  %t8622 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8623 = extractvalue {i64, i1} %t8622, 0
  %t8624 = extractvalue {i64, i1} %t8622, 1
  br i1 %t8624, label %fixslow1829, label %fixmerge1830
fixslow1829:
  %t8625 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1830
fixmerge1830:
  %t8626 = phi i64 [ %t8623, %fixfast1828 ], [ %t8625, %fixslow1829 ]
  %t8627 = call i64 @rt_record_set(i64 %t8618, i64 24, i64 %t8626)
  %t8628 = and i64 %self, -8
  %t8629 = inttoptr i64 %t8628 to ptr
  %t8630 = getelementptr i64, ptr %t8629, i64 3
  %t8631 = load i64, ptr %t8630
  %t8632 = call i64 @rt_substring(i64 %t8631, i64 %t8614, i64 %a0)
  ret i64 %t8632
else1827:
  %t8633 = or i64 %a0, 8
  %t8634 = and i64 %t8633, 7
  %t8635 = icmp eq i64 %t8634, 0
  br i1 %t8635, label %fixfast1831, label %fixslow1832
fixfast1831:
  %t8636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8637 = extractvalue {i64, i1} %t8636, 0
  %t8638 = extractvalue {i64, i1} %t8636, 1
  br i1 %t8638, label %fixslow1832, label %fixmerge1833
fixslow1832:
  %t8639 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1833
fixmerge1833:
  %t8640 = phi i64 [ %t8637, %fixfast1831 ], [ %t8639, %fixslow1832 ]
  %t8641 = musttail call fastcc i64 @"scheme.base:code_1419"(i64 %self, i64 1, i64 %t8640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8641
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8642 = icmp sge i64 %argc, 0
  br i1 %t8642, label %argok1835, label %arityerr1834
arityerr1834:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1835:
  %t8643 = call ptr @rt_alloc_words(i64 8)
  %t8644 = getelementptr i64, ptr %t8643, i64 0
  store i64 %a0, ptr %t8644
  %t8645 = getelementptr i64, ptr %t8643, i64 1
  store i64 %a1, ptr %t8645
  %t8646 = getelementptr i64, ptr %t8643, i64 2
  store i64 %a2, ptr %t8646
  %t8647 = getelementptr i64, ptr %t8643, i64 3
  store i64 %a3, ptr %t8647
  %t8648 = getelementptr i64, ptr %t8643, i64 4
  store i64 %a4, ptr %t8648
  %t8649 = getelementptr i64, ptr %t8643, i64 5
  store i64 %a5, ptr %t8649
  %t8650 = getelementptr i64, ptr %t8643, i64 6
  store i64 %a6, ptr %t8650
  %t8651 = getelementptr i64, ptr %t8643, i64 7
  store i64 %a7, ptr %t8651
  %t8652 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8643, ptr %overflow)
  %t8653 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8654 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8654)
  %t8655 = and i64 %t8654, -8
  %t8656 = inttoptr i64 %t8655 to ptr
  %t8657 = load i64, ptr %t8656
  %t8658 = inttoptr i64 %t8657 to ptr
  %t8659 = call fastcc i64%t8658(i64 %t8654, i64 2, i64 %t8652, i64 %t8653, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8660 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8660)
  %t8661 = and i64 %t8660, -8
  %t8662 = inttoptr i64 %t8661 to ptr
  %t8663 = load i64, ptr %t8662
  %t8664 = inttoptr i64 %t8663 to ptr
  %t8665 = call fastcc i64%t8664(i64 %t8660, i64 1, i64 %t8659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8666 = icmp ne i64 %t8665, 1
  br i1 %t8666, label %then1836, label %else1837
then1836:
  %t8667 = call i64 @rt_eof_object()
  ret i64 %t8667
else1837:
  %t8668 = load i64, ptr @"emit.internal:%port-buf"
  %t8669 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8668, i64 1, i64 %t8659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8670 = call i64 @rt_string_length(i64 %t8669)
  %t8671 = call ptr @rt_alloc_words(i64 5)
  %t8672 = ptrtoint ptr %t8671 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1419" to i64), ptr %t8671
  %t8673 = or i64 %t8672, 4
  %t8674 = getelementptr i64, ptr %t8671, i64 1
  store i64 %t8670, ptr %t8674
  %t8675 = getelementptr i64, ptr %t8671, i64 2
  store i64 %t8659, ptr %t8675
  %t8676 = getelementptr i64, ptr %t8671, i64 3
  store i64 %t8669, ptr %t8676
  %t8677 = getelementptr i64, ptr %t8671, i64 4
  store i64 %t8673, ptr %t8677
  %t8678 = call i64 @rt_record_ref(i64 %t8659, i64 24)
  %t8679 = musttail call fastcc i64 @"scheme.base:code_1419"(i64 %t8673, i64 1, i64 %t8678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8679
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8680 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8681 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8681)
  %t8682 = and i64 %t8681, -8
  %t8683 = inttoptr i64 %t8682 to ptr
  %t8684 = load i64, ptr %t8683
  %t8685 = inttoptr i64 %t8684 to ptr
  %t8686 = call fastcc i64%t8685(i64 %t8681, i64 2, i64 2, i64 %t8680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8687 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8687)
  %t8688 = and i64 %t8687, -8
  %t8689 = inttoptr i64 %t8688 to ptr
  %t8690 = load i64, ptr %t8689
  %t8691 = inttoptr i64 %t8690 to ptr
  %t8692 = call fastcc i64%t8691(i64 %t8687, i64 1, i64 %t8686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8693 = icmp ne i64 %t8692, 1
  br i1 %t8693, label %then1838, label %else1839
then1838:
  %t8694 = call i64 @rt_eof_object()
  ret i64 %t8694
else1839:
  %t8695 = load i64, ptr @"emit.internal:%port-buf"
  %t8696 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8695, i64 1, i64 %t8686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8697 = call i64 @rt_string_length(i64 %t8696)
  %t8698 = call ptr @rt_alloc_words(i64 5)
  %t8699 = ptrtoint ptr %t8698 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1419" to i64), ptr %t8698
  %t8700 = or i64 %t8699, 4
  %t8701 = getelementptr i64, ptr %t8698, i64 1
  store i64 %t8697, ptr %t8701
  %t8702 = getelementptr i64, ptr %t8698, i64 2
  store i64 %t8686, ptr %t8702
  %t8703 = getelementptr i64, ptr %t8698, i64 3
  store i64 %t8696, ptr %t8703
  %t8704 = getelementptr i64, ptr %t8698, i64 4
  store i64 %t8700, ptr %t8704
  %t8705 = call i64 @rt_record_ref(i64 %t8686, i64 24)
  %t8706 = musttail call fastcc i64 @"scheme.base:code_1419"(i64 %t8700, i64 1, i64 %t8705, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8706
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8711 = icmp sge i64 %argc, 1
  br i1 %t8711, label %argok1841, label %arityerr1840
arityerr1840:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1841:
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
  %t8721 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8712, ptr %overflow)
  %t8722 = call i64 @rt_intern(ptr @.str.sym.92)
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
  br i1 %t8735, label %then1842, label %else1843
then1842:
  %t8736 = call i64 @rt_eof_object()
  ret i64 %t8736
else1843:
  %t8737 = load i64, ptr @"emit.internal:%port-buf"
  %t8738 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8737, i64 1, i64 %t8728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8739 = call i64 @rt_string_length(i64 %t8738)
  %t8740 = call i64 @rt_record_ref(i64 %t8728, i64 24)
  %t8741 = or i64 %t8740, %a0
  %t8742 = and i64 %t8741, 7
  %t8743 = icmp eq i64 %t8742, 0
  br i1 %t8743, label %fixfast1844, label %fixslow1845
fixfast1844:
  %t8744 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8740, i64 %a0)
  %t8745 = extractvalue {i64, i1} %t8744, 0
  %t8746 = extractvalue {i64, i1} %t8744, 1
  br i1 %t8746, label %fixslow1845, label %fixmerge1846
fixslow1845:
  %t8747 = call i64 @rt_add(i64 %t8740, i64 %a0)
  br label %fixmerge1846
fixmerge1846:
  %t8748 = phi i64 [ %t8745, %fixfast1844 ], [ %t8747, %fixslow1845 ]
  %t8749 = or i64 %t8739, %t8748
  %t8750 = and i64 %t8749, 7
  %t8751 = icmp eq i64 %t8750, 0
  br i1 %t8751, label %fixfast1847, label %fixslow1848
fixfast1847:
  %t8752 = icmp slt i64 %t8739, %t8748
  %t8753 = select i1 %t8752, i64 257, i64 1
  br label %fixmerge1849
fixslow1848:
  %t8754 = call i64 @rt_lt(i64 %t8739, i64 %t8748)
  br label %fixmerge1849
fixmerge1849:
  %t8755 = phi i64 [ %t8753, %fixfast1847 ], [ %t8754, %fixslow1848 ]
  %t8756 = icmp ne i64 %t8755, 1
  br i1 %t8756, label %then1850, label %else1851
then1850:
  br label %merge1852
else1851:
  %t8757 = or i64 %t8740, %a0
  %t8758 = and i64 %t8757, 7
  %t8759 = icmp eq i64 %t8758, 0
  br i1 %t8759, label %fixfast1853, label %fixslow1854
fixfast1853:
  %t8760 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8740, i64 %a0)
  %t8761 = extractvalue {i64, i1} %t8760, 0
  %t8762 = extractvalue {i64, i1} %t8760, 1
  br i1 %t8762, label %fixslow1854, label %fixmerge1855
fixslow1854:
  %t8763 = call i64 @rt_add(i64 %t8740, i64 %a0)
  br label %fixmerge1855
fixmerge1855:
  %t8764 = phi i64 [ %t8761, %fixfast1853 ], [ %t8763, %fixslow1854 ]
  br label %merge1852
merge1852:
  %t8765 = phi i64 [ %t8739, %then1850 ], [ %t8764, %fixmerge1855 ]
  %t8766 = call i64 @rt_record_set(i64 %t8728, i64 24, i64 %t8765)
  %t8767 = call i64 @rt_substring(i64 %t8738, i64 %t8740, i64 %t8765)
  ret i64 %t8767
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8768 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8769 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8769)
  %t8770 = and i64 %t8769, -8
  %t8771 = inttoptr i64 %t8770 to ptr
  %t8772 = load i64, ptr %t8771
  %t8773 = inttoptr i64 %t8772 to ptr
  %t8774 = call fastcc i64%t8773(i64 %t8769, i64 2, i64 2, i64 %t8768, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8775 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8775)
  %t8776 = and i64 %t8775, -8
  %t8777 = inttoptr i64 %t8776 to ptr
  %t8778 = load i64, ptr %t8777
  %t8779 = inttoptr i64 %t8778 to ptr
  %t8780 = call fastcc i64%t8779(i64 %t8775, i64 1, i64 %t8774, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8781 = icmp ne i64 %t8780, 1
  br i1 %t8781, label %then1856, label %else1857
then1856:
  %t8782 = call i64 @rt_eof_object()
  ret i64 %t8782
else1857:
  %t8783 = load i64, ptr @"emit.internal:%port-buf"
  %t8784 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8783, i64 1, i64 %t8774, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8785 = call i64 @rt_string_length(i64 %t8784)
  %t8786 = call i64 @rt_record_ref(i64 %t8774, i64 24)
  %t8787 = or i64 %t8786, %a0
  %t8788 = and i64 %t8787, 7
  %t8789 = icmp eq i64 %t8788, 0
  br i1 %t8789, label %fixfast1858, label %fixslow1859
fixfast1858:
  %t8790 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8786, i64 %a0)
  %t8791 = extractvalue {i64, i1} %t8790, 0
  %t8792 = extractvalue {i64, i1} %t8790, 1
  br i1 %t8792, label %fixslow1859, label %fixmerge1860
fixslow1859:
  %t8793 = call i64 @rt_add(i64 %t8786, i64 %a0)
  br label %fixmerge1860
fixmerge1860:
  %t8794 = phi i64 [ %t8791, %fixfast1858 ], [ %t8793, %fixslow1859 ]
  %t8795 = or i64 %t8785, %t8794
  %t8796 = and i64 %t8795, 7
  %t8797 = icmp eq i64 %t8796, 0
  br i1 %t8797, label %fixfast1861, label %fixslow1862
fixfast1861:
  %t8798 = icmp slt i64 %t8785, %t8794
  %t8799 = select i1 %t8798, i64 257, i64 1
  br label %fixmerge1863
fixslow1862:
  %t8800 = call i64 @rt_lt(i64 %t8785, i64 %t8794)
  br label %fixmerge1863
fixmerge1863:
  %t8801 = phi i64 [ %t8799, %fixfast1861 ], [ %t8800, %fixslow1862 ]
  %t8802 = icmp ne i64 %t8801, 1
  br i1 %t8802, label %then1864, label %else1865
then1864:
  br label %merge1866
else1865:
  %t8803 = or i64 %t8786, %a0
  %t8804 = and i64 %t8803, 7
  %t8805 = icmp eq i64 %t8804, 0
  br i1 %t8805, label %fixfast1867, label %fixslow1868
fixfast1867:
  %t8806 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8786, i64 %a0)
  %t8807 = extractvalue {i64, i1} %t8806, 0
  %t8808 = extractvalue {i64, i1} %t8806, 1
  br i1 %t8808, label %fixslow1868, label %fixmerge1869
fixslow1868:
  %t8809 = call i64 @rt_add(i64 %t8786, i64 %a0)
  br label %fixmerge1869
fixmerge1869:
  %t8810 = phi i64 [ %t8807, %fixfast1867 ], [ %t8809, %fixslow1868 ]
  br label %merge1866
merge1866:
  %t8811 = phi i64 [ %t8785, %then1864 ], [ %t8810, %fixmerge1869 ]
  %t8812 = call i64 @rt_record_set(i64 %t8774, i64 24, i64 %t8811)
  %t8813 = call i64 @rt_substring(i64 %t8784, i64 %t8786, i64 %t8811)
  ret i64 %t8813
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8818 = icmp eq i64 %argc, 0
  br i1 %t8818, label %argok1871, label %arityerr1870
arityerr1870:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1871:
  %t8819 = call i64 @rt_port_open_output_string()
  %t8820 = icmp ne i64 %t8819, 1
  br i1 %t8820, label %then1872, label %else1873
then1872:
  %t8821 = load i64, ptr @"emit.internal:%make-port"
  %t8822 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8821, i64 6, i64 %t8819, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8822
else1873:
  %t8823 = call i64 @rt_intern(ptr @.str.sym.93)
  %t8824 = call i64 @rt_make_string(ptr @.str.lit.94, i64 33)
  %t8825 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8825)
  %t8826 = and i64 %t8825, -8
  %t8827 = inttoptr i64 %t8826 to ptr
  %t8828 = load i64, ptr %t8827
  %t8829 = inttoptr i64 %t8828 to ptr
  %t8830 = musttail call fastcc i64 %t8829(i64 %t8825, i64 2, i64 %t8823, i64 %t8824, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8830
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8835 = icmp eq i64 %argc, 1
  br i1 %t8835, label %argok1875, label %arityerr1874
arityerr1874:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1875:
  %t8836 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8836)
  %t8837 = and i64 %t8836, -8
  %t8838 = inttoptr i64 %t8837 to ptr
  %t8839 = load i64, ptr %t8838
  %t8840 = inttoptr i64 %t8839 to ptr
  %t8841 = call fastcc i64%t8840(i64 %t8836, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8842 = call i64 @rt_not(i64 %t8841)
  %t8843 = icmp ne i64 %t8842, 1
  br i1 %t8843, label %then1876, label %else1877
then1876:
  %t8844 = call i64 @rt_intern(ptr @.str.sym.95)
  %t8845 = call i64 @rt_make_string(ptr @.str.lit.96, i64 18)
  %t8846 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8846)
  %t8847 = and i64 %t8846, -8
  %t8848 = inttoptr i64 %t8847 to ptr
  %t8849 = load i64, ptr %t8848
  %t8850 = inttoptr i64 %t8849 to ptr
  %t8851 = musttail call fastcc i64 %t8850(i64 %t8846, i64 3, i64 %t8844, i64 %t8845, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8851
else1877:
  %t8852 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8853 = call i64 @rt_not(i64 %t8852)
  %t8854 = icmp ne i64 %t8853, 1
  br i1 %t8854, label %then1878, label %else1879
then1878:
  %t8855 = call i64 @rt_intern(ptr @.str.sym.95)
  %t8856 = call i64 @rt_make_string(ptr @.str.lit.97, i64 17)
  %t8857 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8857)
  %t8858 = and i64 %t8857, -8
  %t8859 = inttoptr i64 %t8858 to ptr
  %t8860 = load i64, ptr %t8859
  %t8861 = inttoptr i64 %t8860 to ptr
  %t8862 = musttail call fastcc i64 %t8861(i64 %t8857, i64 3, i64 %t8855, i64 %t8856, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8862
else1879:
  %t8863 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8864 = call i64 @rt_port_get_output_string(i64 %t8863)
  ret i64 %t8864
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8869 = icmp eq i64 %argc, 1
  br i1 %t8869, label %argok1881, label %arityerr1880
arityerr1880:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1881:
  %t8870 = call i64 @rt_intern(ptr @.str.sym.98)
  %t8871 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8871)
  %t8872 = and i64 %t8871, -8
  %t8873 = inttoptr i64 %t8872 to ptr
  %t8874 = load i64, ptr %t8873
  %t8875 = inttoptr i64 %t8874 to ptr
  %t8876 = call fastcc i64%t8875(i64 %t8871, i64 2, i64 %a0, i64 %t8870, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8877 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8878 = call i64 @rt_port_flush(i64 %t8877)
  ret i64 %t8878
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8883 = icmp eq i64 %argc, 1
  br i1 %t8883, label %argok1883, label %arityerr1882
arityerr1882:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1883:
  %t8884 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8884)
  %t8885 = and i64 %t8884, -8
  %t8886 = inttoptr i64 %t8885 to ptr
  %t8887 = load i64, ptr %t8886
  %t8888 = inttoptr i64 %t8887 to ptr
  %t8889 = call fastcc i64%t8888(i64 %t8884, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8890 = call i64 @rt_not(i64 %t8889)
  %t8891 = icmp ne i64 %t8890, 1
  br i1 %t8891, label %then1884, label %else1885
then1884:
  %t8892 = call i64 @rt_intern(ptr @.str.sym.99)
  %t8893 = call i64 @rt_make_string(ptr @.str.lit.100, i64 10)
  %t8894 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8894)
  %t8895 = and i64 %t8894, -8
  %t8896 = inttoptr i64 %t8895 to ptr
  %t8897 = load i64, ptr %t8896
  %t8898 = inttoptr i64 %t8897 to ptr
  %t8899 = musttail call fastcc i64 %t8898(i64 %t8894, i64 3, i64 %t8892, i64 %t8893, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8899
else1885:
  %t8900 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8901 = icmp ne i64 %t8900, 1
  br i1 %t8901, label %then1886, label %else1887
then1886:
  %t8902 = icmp ne i64 1, 1
  br i1 %t8902, label %then1888, label %else1889
then1888:
  ret i64 1
else1889:
  ret i64 17
else1887:
  %t8903 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8904 = call i64 @rt_not(i64 %t8903)
  %t8905 = icmp ne i64 %t8904, 1
  br i1 %t8905, label %then1890, label %else1891
then1890:
  %t8906 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8907 = call i64 @rt_port_close(i64 %t8906)
  br label %merge1892
else1891:
  br label %merge1892
merge1892:
  %t8908 = phi i64 [ %t8907, %then1890 ], [ 17, %else1891 ]
  %t8909 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8910 = icmp ne i64 1, 1
  br i1 %t8910, label %then1893, label %else1894
then1893:
  ret i64 1
else1894:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8915 = icmp eq i64 %argc, 1
  br i1 %t8915, label %argok1896, label %arityerr1895
arityerr1895:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1896:
  %t8916 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8916)
  %t8917 = and i64 %t8916, -8
  %t8918 = inttoptr i64 %t8917 to ptr
  %t8919 = load i64, ptr %t8918
  %t8920 = inttoptr i64 %t8919 to ptr
  %t8921 = call fastcc i64%t8920(i64 %t8916, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8922 = icmp ne i64 %t8921, 1
  br i1 %t8922, label %then1897, label %else1898
then1897:
  %t8923 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8923)
  %t8924 = and i64 %t8923, -8
  %t8925 = inttoptr i64 %t8924 to ptr
  %t8926 = load i64, ptr %t8925
  %t8927 = inttoptr i64 %t8926 to ptr
  %t8928 = musttail call fastcc i64 %t8927(i64 %t8923, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8928
else1898:
  %t8929 = call i64 @rt_intern(ptr @.str.sym.101)
  %t8930 = call i64 @rt_make_string(ptr @.str.lit.102, i64 17)
  %t8931 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8931)
  %t8932 = and i64 %t8931, -8
  %t8933 = inttoptr i64 %t8932 to ptr
  %t8934 = load i64, ptr %t8933
  %t8935 = inttoptr i64 %t8934 to ptr
  %t8936 = musttail call fastcc i64 %t8935(i64 %t8931, i64 3, i64 %t8929, i64 %t8930, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8936
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8941 = icmp eq i64 %argc, 1
  br i1 %t8941, label %argok1900, label %arityerr1899
arityerr1899:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1900:
  %t8942 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8942)
  %t8943 = and i64 %t8942, -8
  %t8944 = inttoptr i64 %t8943 to ptr
  %t8945 = load i64, ptr %t8944
  %t8946 = inttoptr i64 %t8945 to ptr
  %t8947 = call fastcc i64%t8946(i64 %t8942, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8948 = icmp ne i64 %t8947, 1
  br i1 %t8948, label %then1901, label %else1902
then1901:
  %t8949 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8949)
  %t8950 = and i64 %t8949, -8
  %t8951 = inttoptr i64 %t8950 to ptr
  %t8952 = load i64, ptr %t8951
  %t8953 = inttoptr i64 %t8952 to ptr
  %t8954 = musttail call fastcc i64 %t8953(i64 %t8949, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8954
else1902:
  %t8955 = call i64 @rt_intern(ptr @.str.sym.103)
  %t8956 = call i64 @rt_make_string(ptr @.str.lit.104, i64 18)
  %t8957 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8957)
  %t8958 = and i64 %t8957, -8
  %t8959 = inttoptr i64 %t8958 to ptr
  %t8960 = load i64, ptr %t8959
  %t8961 = inttoptr i64 %t8960 to ptr
  %t8962 = musttail call fastcc i64 %t8961(i64 %t8957, i64 3, i64 %t8955, i64 %t8956, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8962
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8970 = icmp sge i64 %argc, 0
  br i1 %t8970, label %argok1904, label %arityerr1903
arityerr1903:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1904:
  %t8971 = call ptr @rt_alloc_words(i64 8)
  %t8972 = getelementptr i64, ptr %t8971, i64 0
  store i64 %a0, ptr %t8972
  %t8973 = getelementptr i64, ptr %t8971, i64 1
  store i64 %a1, ptr %t8973
  %t8974 = getelementptr i64, ptr %t8971, i64 2
  store i64 %a2, ptr %t8974
  %t8975 = getelementptr i64, ptr %t8971, i64 3
  store i64 %a3, ptr %t8975
  %t8976 = getelementptr i64, ptr %t8971, i64 4
  store i64 %a4, ptr %t8976
  %t8977 = getelementptr i64, ptr %t8971, i64 5
  store i64 %a5, ptr %t8977
  %t8978 = getelementptr i64, ptr %t8971, i64 6
  store i64 %a6, ptr %t8978
  %t8979 = getelementptr i64, ptr %t8971, i64 7
  store i64 %a7, ptr %t8979
  %t8980 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8971, ptr %overflow)
  %t8981 = call i64 @rt_null_p(i64 %t8980)
  %t8982 = icmp ne i64 %t8981, 1
  br i1 %t8982, label %then1905, label %else1906
then1905:
  %t8983 = load i64, ptr @"scheme.base:%stdout-port"
  %t8984 = call i64 @rt_not(i64 %t8983)
  %t8985 = icmp ne i64 %t8984, 1
  br i1 %t8985, label %then1907, label %else1908
then1907:
  %t8986 = load i64, ptr @"emit.internal:%make-port"
  %t8987 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8986, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t8988 = call i64 @rt_root(i64 %t8987)
  store i64 %t8988, ptr @"scheme.base:%stdout-port"
  %t8989 = call i64 @rt_set_current_output(i64 0)
  br label %merge1909
else1908:
  br label %merge1909
merge1909:
  %t8990 = phi i64 [ %t8989, %then1907 ], [ 17, %else1908 ]
  %t8991 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t8991
else1906:
  %t8992 = call i64 @rt_car(i64 %t8980)
  %t8993 = call i64 @rt_root(i64 %t8992)
  store i64 %t8993, ptr @"scheme.base:%stdout-port"
  %t8994 = call i64 @rt_record_ref(i64 %t8992, i64 0)
  %t8995 = call i64 @rt_set_current_output(i64 %t8994)
  %t8996 = icmp ne i64 1, 1
  br i1 %t8996, label %then1910, label %else1911
then1910:
  ret i64 1
else1911:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8997 = call i64 @rt_null_p(i64 2)
  %t8998 = icmp ne i64 %t8997, 1
  br i1 %t8998, label %then1912, label %else1913
then1912:
  %t8999 = load i64, ptr @"scheme.base:%stdout-port"
  %t9000 = call i64 @rt_not(i64 %t8999)
  %t9001 = icmp ne i64 %t9000, 1
  br i1 %t9001, label %then1914, label %else1915
then1914:
  %t9002 = load i64, ptr @"emit.internal:%make-port"
  %t9003 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9002, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9004 = call i64 @rt_root(i64 %t9003)
  store i64 %t9004, ptr @"scheme.base:%stdout-port"
  %t9005 = call i64 @rt_set_current_output(i64 0)
  br label %merge1916
else1915:
  br label %merge1916
merge1916:
  %t9006 = phi i64 [ %t9005, %then1914 ], [ 17, %else1915 ]
  %t9007 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9007
else1913:
  %t9008 = call i64 @rt_car(i64 2)
  %t9009 = call i64 @rt_root(i64 %t9008)
  store i64 %t9009, ptr @"scheme.base:%stdout-port"
  %t9010 = call i64 @rt_record_ref(i64 %t9008, i64 0)
  %t9011 = call i64 @rt_set_current_output(i64 %t9010)
  %t9012 = icmp ne i64 1, 1
  br i1 %t9012, label %then1917, label %else1918
then1917:
  ret i64 1
else1918:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9017 = icmp sge i64 %argc, 0
  br i1 %t9017, label %argok1920, label %arityerr1919
arityerr1919:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1920:
  %t9018 = call ptr @rt_alloc_words(i64 8)
  %t9019 = getelementptr i64, ptr %t9018, i64 0
  store i64 %a0, ptr %t9019
  %t9020 = getelementptr i64, ptr %t9018, i64 1
  store i64 %a1, ptr %t9020
  %t9021 = getelementptr i64, ptr %t9018, i64 2
  store i64 %a2, ptr %t9021
  %t9022 = getelementptr i64, ptr %t9018, i64 3
  store i64 %a3, ptr %t9022
  %t9023 = getelementptr i64, ptr %t9018, i64 4
  store i64 %a4, ptr %t9023
  %t9024 = getelementptr i64, ptr %t9018, i64 5
  store i64 %a5, ptr %t9024
  %t9025 = getelementptr i64, ptr %t9018, i64 6
  store i64 %a6, ptr %t9025
  %t9026 = getelementptr i64, ptr %t9018, i64 7
  store i64 %a7, ptr %t9026
  %t9027 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9018, ptr %overflow)
  %t9028 = call i64 @rt_null_p(i64 %t9027)
  %t9029 = icmp ne i64 %t9028, 1
  br i1 %t9029, label %then1921, label %else1922
then1921:
  %t9030 = load i64, ptr @"scheme.base:%stderr-port"
  %t9031 = call i64 @rt_not(i64 %t9030)
  %t9032 = icmp ne i64 %t9031, 1
  br i1 %t9032, label %then1923, label %else1924
then1923:
  %t9033 = load i64, ptr @"emit.internal:%make-port"
  %t9034 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9033, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9035 = call i64 @rt_root(i64 %t9034)
  store i64 %t9035, ptr @"scheme.base:%stderr-port"
  br label %merge1925
else1924:
  br label %merge1925
merge1925:
  %t9036 = phi i64 [ 17, %then1923 ], [ 17, %else1924 ]
  %t9037 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9037
else1922:
  %t9038 = call i64 @rt_car(i64 %t9027)
  %t9039 = call i64 @rt_root(i64 %t9038)
  store i64 %t9039, ptr @"scheme.base:%stderr-port"
  %t9040 = icmp ne i64 1, 1
  br i1 %t9040, label %then1926, label %else1927
then1926:
  ret i64 1
else1927:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9041 = call i64 @rt_null_p(i64 2)
  %t9042 = icmp ne i64 %t9041, 1
  br i1 %t9042, label %then1928, label %else1929
then1928:
  %t9043 = load i64, ptr @"scheme.base:%stderr-port"
  %t9044 = call i64 @rt_not(i64 %t9043)
  %t9045 = icmp ne i64 %t9044, 1
  br i1 %t9045, label %then1930, label %else1931
then1930:
  %t9046 = load i64, ptr @"emit.internal:%make-port"
  %t9047 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9046, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9048 = call i64 @rt_root(i64 %t9047)
  store i64 %t9048, ptr @"scheme.base:%stderr-port"
  br label %merge1932
else1931:
  br label %merge1932
merge1932:
  %t9049 = phi i64 [ 17, %then1930 ], [ 17, %else1931 ]
  %t9050 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9050
else1929:
  %t9051 = call i64 @rt_car(i64 2)
  %t9052 = call i64 @rt_root(i64 %t9051)
  store i64 %t9052, ptr @"scheme.base:%stderr-port"
  %t9053 = icmp ne i64 1, 1
  br i1 %t9053, label %then1933, label %else1934
then1933:
  ret i64 1
else1934:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9058 = icmp sge i64 %argc, 0
  br i1 %t9058, label %argok1936, label %arityerr1935
arityerr1935:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1936:
  %t9059 = call ptr @rt_alloc_words(i64 8)
  %t9060 = getelementptr i64, ptr %t9059, i64 0
  store i64 %a0, ptr %t9060
  %t9061 = getelementptr i64, ptr %t9059, i64 1
  store i64 %a1, ptr %t9061
  %t9062 = getelementptr i64, ptr %t9059, i64 2
  store i64 %a2, ptr %t9062
  %t9063 = getelementptr i64, ptr %t9059, i64 3
  store i64 %a3, ptr %t9063
  %t9064 = getelementptr i64, ptr %t9059, i64 4
  store i64 %a4, ptr %t9064
  %t9065 = getelementptr i64, ptr %t9059, i64 5
  store i64 %a5, ptr %t9065
  %t9066 = getelementptr i64, ptr %t9059, i64 6
  store i64 %a6, ptr %t9066
  %t9067 = getelementptr i64, ptr %t9059, i64 7
  store i64 %a7, ptr %t9067
  %t9068 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9059, ptr %overflow)
  %t9069 = call i64 @rt_null_p(i64 %t9068)
  %t9070 = icmp ne i64 %t9069, 1
  br i1 %t9070, label %then1937, label %else1938
then1937:
  %t9071 = load i64, ptr @"scheme.base:%stdin-port"
  %t9072 = call i64 @rt_not(i64 %t9071)
  %t9073 = icmp ne i64 %t9072, 1
  br i1 %t9073, label %then1939, label %else1940
then1939:
  %t9074 = load i64, ptr @"emit.internal:%make-port"
  %t9075 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9074, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9076 = call i64 @rt_root(i64 %t9075)
  store i64 %t9076, ptr @"scheme.base:%stdin-port"
  br label %merge1941
else1940:
  br label %merge1941
merge1941:
  %t9077 = phi i64 [ 17, %then1939 ], [ 17, %else1940 ]
  %t9078 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9078
else1938:
  %t9079 = call i64 @rt_car(i64 %t9068)
  %t9080 = call i64 @rt_root(i64 %t9079)
  store i64 %t9080, ptr @"scheme.base:%stdin-port"
  %t9081 = icmp ne i64 1, 1
  br i1 %t9081, label %then1942, label %else1943
then1942:
  ret i64 1
else1943:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9082 = call i64 @rt_null_p(i64 2)
  %t9083 = icmp ne i64 %t9082, 1
  br i1 %t9083, label %then1944, label %else1945
then1944:
  %t9084 = load i64, ptr @"scheme.base:%stdin-port"
  %t9085 = call i64 @rt_not(i64 %t9084)
  %t9086 = icmp ne i64 %t9085, 1
  br i1 %t9086, label %then1946, label %else1947
then1946:
  %t9087 = load i64, ptr @"emit.internal:%make-port"
  %t9088 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9087, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9089 = call i64 @rt_root(i64 %t9088)
  store i64 %t9089, ptr @"scheme.base:%stdin-port"
  br label %merge1948
else1947:
  br label %merge1948
merge1948:
  %t9090 = phi i64 [ 17, %then1946 ], [ 17, %else1947 ]
  %t9091 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9091
else1945:
  %t9092 = call i64 @rt_car(i64 2)
  %t9093 = call i64 @rt_root(i64 %t9092)
  store i64 %t9093, ptr @"scheme.base:%stdin-port"
  %t9094 = icmp ne i64 1, 1
  br i1 %t9094, label %then1949, label %else1950
then1949:
  ret i64 1
else1950:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1453"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9099 = icmp eq i64 %argc, 0
  br i1 %t9099, label %argok1952, label %arityerr1951
arityerr1951:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1952:
  %t9100 = icmp ne i64 1, 1
  br i1 %t9100, label %then1953, label %else1954
then1953:
  ret i64 1
else1954:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1455"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9101 = icmp eq i64 %argc, 0
  br i1 %t9101, label %argok1956, label %arityerr1955
arityerr1955:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1956:
  %t9102 = and i64 %self, -8
  %t9103 = inttoptr i64 %t9102 to ptr
  %t9104 = getelementptr i64, ptr %t9103, i64 2
  %t9105 = load i64, ptr %t9104
  %t9106 = and i64 %self, -8
  %t9107 = inttoptr i64 %t9106 to ptr
  %t9108 = getelementptr i64, ptr %t9107, i64 1
  %t9109 = load i64, ptr %t9108
  call void @rt_check_callable(i64 %t9109)
  %t9110 = and i64 %t9109, -8
  %t9111 = inttoptr i64 %t9110 to ptr
  %t9112 = load i64, ptr %t9111
  %t9113 = inttoptr i64 %t9112 to ptr
  %t9114 = musttail call fastcc i64 %t9113(i64 %t9109, i64 1, i64 %t9105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9114
}

define fastcc i64 @"scheme.base:code_1457"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9115 = icmp eq i64 %argc, 0
  br i1 %t9115, label %argok1958, label %arityerr1957
arityerr1957:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1958:
  %t9116 = and i64 %self, -8
  %t9117 = inttoptr i64 %t9116 to ptr
  %t9118 = getelementptr i64, ptr %t9117, i64 1
  %t9119 = load i64, ptr %t9118
  %t9120 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9120)
  %t9121 = and i64 %t9120, -8
  %t9122 = inttoptr i64 %t9121 to ptr
  %t9123 = load i64, ptr %t9122
  %t9124 = inttoptr i64 %t9123 to ptr
  %t9125 = musttail call fastcc i64 %t9124(i64 %t9120, i64 1, i64 %t9119, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9125
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9126 = icmp eq i64 %argc, 2
  br i1 %t9126, label %argok1960, label %arityerr1959
arityerr1959:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1960:
  %t9127 = call ptr @rt_alloc_words(i64 1)
  %t9128 = ptrtoint ptr %t9127 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1453" to i64), ptr %t9127
  %t9129 = or i64 %t9128, 4
  %t9130 = call ptr @rt_alloc_words(i64 3)
  %t9131 = ptrtoint ptr %t9130 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1455" to i64), ptr %t9130
  %t9132 = getelementptr i64, ptr %t9130, i64 1
  store i64 %a1, ptr %t9132
  %t9133 = getelementptr i64, ptr %t9130, i64 2
  store i64 %a0, ptr %t9133
  %t9134 = or i64 %t9131, 4
  %t9135 = call ptr @rt_alloc_words(i64 2)
  %t9136 = ptrtoint ptr %t9135 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1457" to i64), ptr %t9135
  %t9137 = getelementptr i64, ptr %t9135, i64 1
  store i64 %a0, ptr %t9137
  %t9138 = or i64 %t9136, 4
  %t9139 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t9139)
  %t9140 = and i64 %t9139, -8
  %t9141 = inttoptr i64 %t9140 to ptr
  %t9142 = load i64, ptr %t9141
  %t9143 = inttoptr i64 %t9142 to ptr
  %t9144 = musttail call fastcc i64 %t9143(i64 %t9139, i64 3, i64 %t9129, i64 %t9134, i64 %t9138, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9144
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
  store i64 ptrtoint (ptr @"scheme.base:code_635" to i64), ptr %t2403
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
  %t3691 = call ptr @rt_alloc_words(i64 1)
  %t3692 = ptrtoint ptr %t3691 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3691
  %t3693 = or i64 %t3692, 4
  %t3694 = call i64 @rt_root(i64 %t3693)
  store i64 %t3694, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3740 = call ptr @rt_alloc_words(i64 1)
  %t3741 = ptrtoint ptr %t3740 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3740
  %t3742 = or i64 %t3741, 4
  %t3743 = call i64 @rt_root(i64 %t3742)
  store i64 %t3743, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t3790 = call ptr @rt_alloc_words(i64 1)
  %t3791 = ptrtoint ptr %t3790 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3790
  %t3792 = or i64 %t3791, 4
  %t3793 = call i64 @rt_root(i64 %t3792)
  store i64 %t3793, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t3840 = call ptr @rt_alloc_words(i64 1)
  %t3841 = ptrtoint ptr %t3840 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3840
  %t3842 = or i64 %t3841, 4
  %t3843 = call i64 @rt_root(i64 %t3842)
  store i64 %t3843, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t3953 = call ptr @rt_alloc_words(i64 1)
  %t3954 = ptrtoint ptr %t3953 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t3953
  %t3955 = or i64 %t3954, 4
  %t3956 = call i64 @rt_root(i64 %t3955)
  store i64 %t3956, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4092 = call ptr @rt_alloc_words(i64 1)
  %t4093 = ptrtoint ptr %t4092 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t4092
  %t4094 = or i64 %t4093, 4
  %t4095 = call i64 @rt_root(i64 %t4094)
  store i64 %t4095, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4231 = call ptr @rt_alloc_words(i64 1)
  %t4232 = ptrtoint ptr %t4231 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t4231
  %t4233 = or i64 %t4232, 4
  %t4234 = call i64 @rt_root(i64 %t4233)
  store i64 %t4234, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4255 = call ptr @rt_alloc_words(i64 1)
  %t4256 = ptrtoint ptr %t4255 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t4255
  %t4257 = or i64 %t4256, 4
  %t4258 = call i64 @rt_root(i64 %t4257)
  store i64 %t4258, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4363 = call ptr @rt_alloc_words(i64 1)
  %t4364 = ptrtoint ptr %t4363 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4363
  %t4365 = or i64 %t4364, 4
  %t4366 = call i64 @rt_root(i64 %t4365)
  store i64 %t4366, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4684 = call ptr @rt_alloc_words(i64 1)
  %t4685 = ptrtoint ptr %t4684 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4684
  %t4686 = or i64 %t4685, 4
  %t4687 = call i64 @rt_root(i64 %t4686)
  store i64 %t4687, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4876 = call ptr @rt_alloc_words(i64 1)
  %t4877 = ptrtoint ptr %t4876 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4876
  %t4878 = or i64 %t4877, 4
  %t4879 = call i64 @rt_root(i64 %t4878)
  store i64 %t4879, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5054 = call ptr @rt_alloc_words(i64 1)
  %t5055 = ptrtoint ptr %t5054 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t5054
  %t5056 = or i64 %t5055, 4
  %t5057 = call i64 @rt_root(i64 %t5056)
  store i64 %t5057, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5081 = call ptr @rt_alloc_words(i64 1)
  %t5082 = ptrtoint ptr %t5081 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t5081
  %t5083 = or i64 %t5082, 4
  %t5084 = call i64 @rt_root(i64 %t5083)
  store i64 %t5084, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5098 = call ptr @rt_alloc_words(i64 1)
  %t5099 = ptrtoint ptr %t5098 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t5098
  %t5100 = or i64 %t5099, 4
  %t5101 = call i64 @rt_root(i64 %t5100)
  store i64 %t5101, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5237 = call ptr @rt_alloc_words(i64 1)
  %t5238 = ptrtoint ptr %t5237 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t5237
  %t5239 = or i64 %t5238, 4
  %t5240 = call i64 @rt_root(i64 %t5239)
  store i64 %t5240, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5306 = call ptr @rt_alloc_words(i64 1)
  %t5307 = ptrtoint ptr %t5306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5306
  %t5308 = or i64 %t5307, 4
  %t5309 = call i64 @rt_root(i64 %t5308)
  store i64 %t5309, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5367 = call ptr @rt_alloc_words(i64 1)
  %t5368 = ptrtoint ptr %t5367 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5367
  %t5369 = or i64 %t5368, 4
  %t5370 = call i64 @rt_root(i64 %t5369)
  store i64 %t5370, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5388 = call ptr @rt_alloc_words(i64 1)
  %t5389 = ptrtoint ptr %t5388 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map1" to i64), ptr %t5388
  %t5390 = or i64 %t5389, 4
  %t5391 = call i64 @rt_root(i64 %t5390)
  store i64 %t5391, ptr @"scheme.base:str-map1"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5471 = call ptr @rt_alloc_words(i64 1)
  %t5472 = ptrtoint ptr %t5471 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-mapn" to i64), ptr %t5471
  %t5473 = or i64 %t5472, 4
  %t5474 = call i64 @rt_root(i64 %t5473)
  store i64 %t5474, ptr @"scheme.base:str-mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5649 = call ptr @rt_alloc_words(i64 1)
  %t5650 = ptrtoint ptr %t5649 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5649
  %t5651 = or i64 %t5650, 4
  %t5652 = call i64 @rt_root(i64 %t5651)
  store i64 %t5652, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5676 = call ptr @rt_alloc_words(i64 1)
  %t5677 = ptrtoint ptr %t5676 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5676
  %t5678 = or i64 %t5677, 4
  %t5679 = call i64 @rt_root(i64 %t5678)
  store i64 %t5679, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t5693 = call ptr @rt_alloc_words(i64 1)
  %t5694 = ptrtoint ptr %t5693 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5693
  %t5695 = or i64 %t5694, 4
  %t5696 = call i64 @rt_root(i64 %t5695)
  store i64 %t5696, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t5801 = call ptr @rt_alloc_words(i64 1)
  %t5802 = ptrtoint ptr %t5801 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t5801
  %t5803 = or i64 %t5802, 4
  %t5804 = call i64 @rt_root(i64 %t5803)
  store i64 %t5804, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6122 = call ptr @rt_alloc_words(i64 1)
  %t6123 = ptrtoint ptr %t6122 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6122
  %t6124 = or i64 %t6123, 4
  %t6125 = call i64 @rt_root(i64 %t6124)
  store i64 %t6125, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6261 = call ptr @rt_alloc_words(i64 1)
  %t6262 = ptrtoint ptr %t6261 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6261
  %t6263 = or i64 %t6262, 4
  %t6264 = call i64 @rt_root(i64 %t6263)
  store i64 %t6264, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6582 = call ptr @rt_alloc_words(i64 1)
  %t6583 = ptrtoint ptr %t6582 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6582
  %t6584 = or i64 %t6583, 4
  %t6585 = call i64 @rt_root(i64 %t6584)
  store i64 %t6585, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6721 = call ptr @rt_alloc_words(i64 1)
  %t6722 = ptrtoint ptr %t6721 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t6721
  %t6723 = or i64 %t6722, 4
  %t6724 = call i64 @rt_root(i64 %t6723)
  store i64 %t6724, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6745 = call ptr @rt_alloc_words(i64 1)
  %t6746 = ptrtoint ptr %t6745 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t6745
  %t6747 = or i64 %t6746, 4
  %t6748 = call i64 @rt_root(i64 %t6747)
  store i64 %t6748, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6749 = call i64 @rt_root(i64 8000000)
  store i64 %t6749, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6798 = call ptr @rt_alloc_words(i64 1)
  %t6799 = ptrtoint ptr %t6798 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t6798
  %t6800 = or i64 %t6799, 4
  %t6801 = call i64 @rt_root(i64 %t6800)
  store i64 %t6801, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t6918 = call ptr @rt_alloc_words(i64 1)
  %t6919 = ptrtoint ptr %t6918 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t6918
  %t6920 = or i64 %t6919, 4
  %t6921 = call i64 @rt_root(i64 %t6920)
  store i64 %t6921, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t6923 = call ptr @rt_alloc_words(i64 1)
  %t6924 = ptrtoint ptr %t6923 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t6923
  %t6925 = or i64 %t6924, 4
  %t6926 = call i64 @rt_root(i64 %t6925)
  store i64 %t6926, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t6928 = call ptr @rt_alloc_words(i64 1)
  %t6929 = ptrtoint ptr %t6928 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t6928
  %t6930 = or i64 %t6929, 4
  %t6931 = call i64 @rt_root(i64 %t6930)
  store i64 %t6931, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7048 = call ptr @rt_alloc_words(i64 1)
  %t7049 = ptrtoint ptr %t7048 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t7048
  %t7050 = or i64 %t7049, 4
  %t7051 = call i64 @rt_root(i64 %t7050)
  store i64 %t7051, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7077 = call ptr @rt_alloc_words(i64 1)
  %t7078 = ptrtoint ptr %t7077 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7077
  %t7079 = or i64 %t7078, 4
  %t7080 = call i64 @rt_root(i64 %t7079)
  store i64 %t7080, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7106 = call ptr @rt_alloc_words(i64 1)
  %t7107 = ptrtoint ptr %t7106 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7106
  %t7108 = or i64 %t7107, 4
  %t7109 = call i64 @rt_root(i64 %t7108)
  store i64 %t7109, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7137 = call ptr @rt_alloc_words(i64 1)
  %t7138 = ptrtoint ptr %t7137 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7137
  %t7139 = or i64 %t7138, 4
  %t7140 = call i64 @rt_root(i64 %t7139)
  store i64 %t7140, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7182 = call ptr @rt_alloc_words(i64 1)
  %t7183 = ptrtoint ptr %t7182 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7182
  %t7184 = or i64 %t7183, 4
  %t7185 = call i64 @rt_root(i64 %t7184)
  store i64 %t7185, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7186 = call i64 @rt_root(i64 64)
  store i64 %t7186, ptr @"scheme.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7187 = call i64 @rt_root(i64 24)
  store i64 %t7187, ptr @"scheme.base:%ht-load-factor"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7198 = call ptr @rt_alloc_words(i64 1)
  %t7199 = ptrtoint ptr %t7198 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-hash-table" to i64), ptr %t7198
  %t7200 = or i64 %t7199, 4
  %t7201 = call i64 @rt_root(i64 %t7200)
  store i64 %t7201, ptr @"scheme.base:make-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7212 = call ptr @rt_alloc_words(i64 1)
  %t7213 = ptrtoint ptr %t7212 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-eq-hash-table" to i64), ptr %t7212
  %t7214 = or i64 %t7213, 4
  %t7215 = call i64 @rt_root(i64 %t7214)
  store i64 %t7215, ptr @"scheme.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7218 = call ptr @rt_alloc_words(i64 1)
  %t7219 = ptrtoint ptr %t7218 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table?" to i64), ptr %t7218
  %t7220 = or i64 %t7219, 4
  %t7221 = call i64 @rt_root(i64 %t7220)
  store i64 %t7221, ptr @"scheme.base:hash-table?"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7225 = call ptr @rt_alloc_words(i64 1)
  %t7226 = ptrtoint ptr %t7225 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-count" to i64), ptr %t7225
  %t7227 = or i64 %t7226, 4
  %t7228 = call i64 @rt_root(i64 %t7227)
  store i64 %t7228, ptr @"scheme.base:%ht-count"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7232 = call ptr @rt_alloc_words(i64 1)
  %t7233 = ptrtoint ptr %t7232 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-buckets" to i64), ptr %t7232
  %t7234 = or i64 %t7233, 4
  %t7235 = call i64 @rt_root(i64 %t7234)
  store i64 %t7235, ptr @"scheme.base:%ht-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7239 = call ptr @rt_alloc_words(i64 1)
  %t7240 = ptrtoint ptr %t7239 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-identity?" to i64), ptr %t7239
  %t7241 = or i64 %t7240, 4
  %t7242 = call i64 @rt_root(i64 %t7241)
  store i64 %t7242, ptr @"scheme.base:%ht-identity?"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7246 = call ptr @rt_alloc_words(i64 1)
  %t7247 = ptrtoint ptr %t7246 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-count!" to i64), ptr %t7246
  %t7248 = or i64 %t7247, 4
  %t7249 = call i64 @rt_root(i64 %t7248)
  store i64 %t7249, ptr @"scheme.base:%ht-set-count!"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7253 = call ptr @rt_alloc_words(i64 1)
  %t7254 = ptrtoint ptr %t7253 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-buckets!" to i64), ptr %t7253
  %t7255 = or i64 %t7254, 4
  %t7256 = call i64 @rt_root(i64 %t7255)
  store i64 %t7256, ptr @"scheme.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7267 = call ptr @rt_alloc_words(i64 1)
  %t7268 = ptrtoint ptr %t7267 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-hash" to i64), ptr %t7267
  %t7269 = or i64 %t7268, 4
  %t7270 = call i64 @rt_root(i64 %t7269)
  store i64 %t7270, ptr @"scheme.base:%ht-hash"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7281 = call ptr @rt_alloc_words(i64 1)
  %t7282 = ptrtoint ptr %t7281 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-key=?" to i64), ptr %t7281
  %t7283 = or i64 %t7282, 4
  %t7284 = call i64 @rt_root(i64 %t7283)
  store i64 %t7284, ptr @"scheme.base:%ht-key=?"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7293 = call ptr @rt_alloc_words(i64 1)
  %t7294 = ptrtoint ptr %t7293 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-index" to i64), ptr %t7293
  %t7295 = or i64 %t7294, 4
  %t7296 = call i64 @rt_root(i64 %t7295)
  store i64 %t7296, ptr @"scheme.base:%ht-index"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7317 = call ptr @rt_alloc_words(i64 1)
  %t7318 = ptrtoint ptr %t7317 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-assoc" to i64), ptr %t7317
  %t7319 = or i64 %t7318, 4
  %t7320 = call i64 @rt_root(i64 %t7319)
  store i64 %t7320, ptr @"scheme.base:%ht-assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7343 = call ptr @rt_alloc_words(i64 1)
  %t7344 = ptrtoint ptr %t7343 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-remove" to i64), ptr %t7343
  %t7345 = or i64 %t7344, 4
  %t7346 = call i64 @rt_root(i64 %t7345)
  store i64 %t7346, ptr @"scheme.base:%ht-remove"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7370 = call ptr @rt_alloc_words(i64 1)
  %t7371 = ptrtoint ptr %t7370 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref/default" to i64), ptr %t7370
  %t7372 = or i64 %t7371, 4
  %t7373 = call i64 @rt_root(i64 %t7372)
  store i64 %t7373, ptr @"scheme.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7396 = call ptr @rt_alloc_words(i64 1)
  %t7397 = ptrtoint ptr %t7396 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-contains?" to i64), ptr %t7396
  %t7398 = or i64 %t7397, 4
  %t7399 = call i64 @rt_root(i64 %t7398)
  store i64 %t7399, ptr @"scheme.base:hash-table-contains?"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t7430 = call ptr @rt_alloc_words(i64 1)
  %t7431 = ptrtoint ptr %t7430 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref" to i64), ptr %t7430
  %t7432 = or i64 %t7431, 4
  %t7433 = call i64 @rt_root(i64 %t7432)
  store i64 %t7433, ptr @"scheme.base:hash-table-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t7517 = call ptr @rt_alloc_words(i64 1)
  %t7518 = ptrtoint ptr %t7517 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-set!" to i64), ptr %t7517
  %t7519 = or i64 %t7518, 4
  %t7520 = call i64 @rt_root(i64 %t7519)
  store i64 %t7520, ptr @"scheme.base:hash-table-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t7570 = call ptr @rt_alloc_words(i64 1)
  %t7571 = ptrtoint ptr %t7570 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-delete!" to i64), ptr %t7570
  %t7572 = or i64 %t7571, 4
  %t7573 = call i64 @rt_root(i64 %t7572)
  store i64 %t7573, ptr @"scheme.base:hash-table-delete!"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t7687 = call ptr @rt_alloc_words(i64 1)
  %t7688 = ptrtoint ptr %t7687 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-grow!" to i64), ptr %t7687
  %t7689 = or i64 %t7688, 4
  %t7690 = call i64 @rt_root(i64 %t7689)
  store i64 %t7690, ptr @"scheme.base:%ht-grow!"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t7698 = call ptr @rt_alloc_words(i64 1)
  %t7699 = ptrtoint ptr %t7698 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-size" to i64), ptr %t7698
  %t7700 = or i64 %t7699, 4
  %t7701 = call i64 @rt_root(i64 %t7700)
  store i64 %t7701, ptr @"scheme.base:hash-table-size"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t7718 = call ptr @rt_alloc_words(i64 1)
  %t7719 = ptrtoint ptr %t7718 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-fold-buckets" to i64), ptr %t7718
  %t7720 = or i64 %t7719, 4
  %t7721 = call i64 @rt_root(i64 %t7720)
  store i64 %t7721, ptr @"scheme.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t7769 = call ptr @rt_alloc_words(i64 1)
  %t7770 = ptrtoint ptr %t7769 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table->alist" to i64), ptr %t7769
  %t7771 = or i64 %t7770, 4
  %t7772 = call i64 @rt_root(i64 %t7771)
  store i64 %t7772, ptr @"scheme.base:hash-table->alist"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t7791 = call ptr @rt_alloc_words(i64 1)
  %t7792 = ptrtoint ptr %t7791 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-keys" to i64), ptr %t7791
  %t7793 = or i64 %t7792, 4
  %t7794 = call i64 @rt_root(i64 %t7793)
  store i64 %t7794, ptr @"scheme.base:hash-table-keys"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t7813 = call ptr @rt_alloc_words(i64 1)
  %t7814 = ptrtoint ptr %t7813 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-values" to i64), ptr %t7813
  %t7815 = or i64 %t7814, 4
  %t7816 = call i64 @rt_root(i64 %t7815)
  store i64 %t7816, ptr @"scheme.base:hash-table-values"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8063 = call ptr @rt_alloc_words(i64 1)
  %t8064 = ptrtoint ptr %t8063 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t8063
  %t8065 = or i64 %t8064, 4
  %t8066 = call i64 @rt_root(i64 %t8065)
  store i64 %t8066, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8088 = call ptr @rt_alloc_words(i64 1)
  %t8089 = ptrtoint ptr %t8088 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-from-string" to i64), ptr %t8088
  %t8090 = or i64 %t8089, 4
  %t8091 = call i64 @rt_root(i64 %t8090)
  store i64 %t8091, ptr @"scheme.base:read-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8099 = call ptr @rt_alloc_words(i64 1)
  %t8100 = ptrtoint ptr %t8099 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string" to i64), ptr %t8099
  %t8101 = or i64 %t8100, 4
  %t8102 = call i64 @rt_root(i64 %t8101)
  store i64 %t8102, ptr @"scheme.base:read-all-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8110 = call ptr @rt_alloc_words(i64 1)
  %t8111 = ptrtoint ptr %t8110 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string-ci" to i64), ptr %t8110
  %t8112 = or i64 %t8111, 4
  %t8113 = call i64 @rt_root(i64 %t8112)
  store i64 %t8113, ptr @"scheme.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8220 = call ptr @rt_alloc_words(i64 1)
  %t8221 = ptrtoint ptr %t8220 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-all" to i64), ptr %t8220
  %t8222 = or i64 %t8221, 4
  %t8223 = call i64 @rt_root(i64 %t8222)
  store i64 %t8223, ptr @"scheme.base:rd-all"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8228 = call ptr @rt_alloc_words(i64 1)
  %t8229 = ptrtoint ptr %t8228 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t8228
  %t8230 = or i64 %t8229, 4
  %t8231 = call i64 @rt_root(i64 %t8230)
  store i64 %t8231, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8241 = call ptr @rt_alloc_words(i64 1)
  %t8242 = ptrtoint ptr %t8241 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t8241
  %t8243 = or i64 %t8242, 4
  %t8244 = call i64 @rt_root(i64 %t8243)
  store i64 %t8244, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8255 = call ptr @rt_alloc_words(i64 1)
  %t8256 = ptrtoint ptr %t8255 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t8255
  %t8257 = or i64 %t8256, 4
  %t8258 = call i64 @rt_root(i64 %t8257)
  store i64 %t8258, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8266 = call ptr @rt_alloc_words(i64 1)
  %t8267 = ptrtoint ptr %t8266 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t8266
  %t8268 = or i64 %t8267, 4
  %t8269 = call i64 @rt_root(i64 %t8268)
  store i64 %t8269, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t8272 = call ptr @rt_alloc_words(i64 1)
  %t8273 = ptrtoint ptr %t8272 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port-closed?" to i64), ptr %t8272
  %t8274 = or i64 %t8273, 4
  %t8275 = call i64 @rt_root(i64 %t8274)
  store i64 %t8275, ptr @"scheme.base:port-closed?"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t8286 = call ptr @rt_alloc_words(i64 1)
  %t8287 = ptrtoint ptr %t8286 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t8286
  %t8288 = or i64 %t8287, 4
  %t8289 = call i64 @rt_root(i64 %t8288)
  store i64 %t8289, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t8300 = call ptr @rt_alloc_words(i64 1)
  %t8301 = ptrtoint ptr %t8300 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t8300
  %t8302 = or i64 %t8301, 4
  %t8303 = call i64 @rt_root(i64 %t8302)
  store i64 %t8303, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t8329 = call ptr @rt_alloc_words(i64 1)
  %t8330 = ptrtoint ptr %t8329 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t8329
  %t8331 = or i64 %t8330, 4
  %t8332 = call i64 @rt_root(i64 %t8331)
  store i64 %t8332, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t8365 = call ptr @rt_alloc_words(i64 1)
  %t8366 = ptrtoint ptr %t8365 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t8365
  %t8367 = or i64 %t8366, 4
  %t8368 = call i64 @rt_root(i64 %t8367)
  store i64 %t8368, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t8394 = call ptr @rt_alloc_words(i64 1)
  %t8395 = ptrtoint ptr %t8394 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t8394
  %t8396 = or i64 %t8395, 4
  %t8397 = call i64 @rt_root(i64 %t8396)
  store i64 %t8397, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t8401 = call ptr @rt_alloc_words(i64 1)
  %t8402 = ptrtoint ptr %t8401 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t8401
  %t8403 = or i64 %t8402, 4
  %t8404 = call i64 @rt_root(i64 %t8403)
  store i64 %t8404, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t8425 = call ptr @rt_alloc_words(i64 1)
  %t8426 = ptrtoint ptr %t8425 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t8425
  %t8427 = or i64 %t8426, 4
  %t8428 = call i64 @rt_root(i64 %t8427)
  store i64 %t8428, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t8496 = call ptr @rt_alloc_words(i64 1)
  %t8497 = ptrtoint ptr %t8496 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t8496
  %t8498 = or i64 %t8497, 4
  %t8499 = call i64 @rt_root(i64 %t8498)
  store i64 %t8499, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t8549 = call ptr @rt_alloc_words(i64 1)
  %t8550 = ptrtoint ptr %t8549 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t8549
  %t8551 = or i64 %t8550, 4
  %t8552 = call i64 @rt_root(i64 %t8551)
  store i64 %t8552, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t8707 = call ptr @rt_alloc_words(i64 1)
  %t8708 = ptrtoint ptr %t8707 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t8707
  %t8709 = or i64 %t8708, 4
  %t8710 = call i64 @rt_root(i64 %t8709)
  store i64 %t8710, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t8814 = call ptr @rt_alloc_words(i64 1)
  %t8815 = ptrtoint ptr %t8814 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t8814
  %t8816 = or i64 %t8815, 4
  %t8817 = call i64 @rt_root(i64 %t8816)
  store i64 %t8817, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t8831 = call ptr @rt_alloc_words(i64 1)
  %t8832 = ptrtoint ptr %t8831 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t8831
  %t8833 = or i64 %t8832, 4
  %t8834 = call i64 @rt_root(i64 %t8833)
  store i64 %t8834, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t8865 = call ptr @rt_alloc_words(i64 1)
  %t8866 = ptrtoint ptr %t8865 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t8865
  %t8867 = or i64 %t8866, 4
  %t8868 = call i64 @rt_root(i64 %t8867)
  store i64 %t8868, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_209"() {
entry:
  %t8879 = call ptr @rt_alloc_words(i64 1)
  %t8880 = ptrtoint ptr %t8879 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t8879
  %t8881 = or i64 %t8880, 4
  %t8882 = call i64 @rt_root(i64 %t8881)
  store i64 %t8882, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_210"() {
entry:
  %t8911 = call ptr @rt_alloc_words(i64 1)
  %t8912 = ptrtoint ptr %t8911 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t8911
  %t8913 = or i64 %t8912, 4
  %t8914 = call i64 @rt_root(i64 %t8913)
  store i64 %t8914, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_211"() {
entry:
  %t8937 = call ptr @rt_alloc_words(i64 1)
  %t8938 = ptrtoint ptr %t8937 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t8937
  %t8939 = or i64 %t8938, 4
  %t8940 = call i64 @rt_root(i64 %t8939)
  store i64 %t8940, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_212"() {
entry:
  %t8963 = call ptr @rt_alloc_words(i64 1)
  %t8964 = ptrtoint ptr %t8963 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t8963
  %t8965 = or i64 %t8964, 4
  %t8966 = call i64 @rt_root(i64 %t8965)
  store i64 %t8966, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_213"() {
entry:
  %t8967 = call i64 @rt_root(i64 1)
  store i64 %t8967, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_214"() {
entry:
  %t8968 = call i64 @rt_root(i64 1)
  store i64 %t8968, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_215"() {
entry:
  %t8969 = call i64 @rt_root(i64 1)
  store i64 %t8969, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_216"() {
entry:
  %t9013 = call ptr @rt_alloc_words(i64 1)
  %t9014 = ptrtoint ptr %t9013 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9013
  %t9015 = or i64 %t9014, 4
  %t9016 = call i64 @rt_root(i64 %t9015)
  store i64 %t9016, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_217"() {
entry:
  %t9054 = call ptr @rt_alloc_words(i64 1)
  %t9055 = ptrtoint ptr %t9054 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9054
  %t9056 = or i64 %t9055, 4
  %t9057 = call i64 @rt_root(i64 %t9056)
  store i64 %t9057, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_218"() {
entry:
  %t9095 = call ptr @rt_alloc_words(i64 1)
  %t9096 = ptrtoint ptr %t9095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9095
  %t9097 = or i64 %t9096, 4
  %t9098 = call i64 @rt_root(i64 %t9097)
  store i64 %t9098, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_219"() {
entry:
  %t9145 = call ptr @rt_alloc_words(i64 1)
  %t9146 = ptrtoint ptr %t9145 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9145
  %t9147 = or i64 %t9146, 4
  %t9148 = call i64 @rt_root(i64 %t9147)
  store i64 %t9148, ptr @"scheme.base:call-with-port"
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

