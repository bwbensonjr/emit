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

@.str.lit.0 = private unnamed_addr constant [12 x i8] c"#!fold-case\00"
@.str.lit.1 = private unnamed_addr constant [15 x i8] c"#!no-fold-case\00"
@.str.lit.2 = private unnamed_addr constant [7 x i8] c"+inf.0\00"
@.str.lit.3 = private unnamed_addr constant [4 x i8] c"inf\00"
@.str.lit.4 = private unnamed_addr constant [7 x i8] c"-inf.0\00"
@.str.lit.5 = private unnamed_addr constant [5 x i8] c"-inf\00"
@.str.lit.6 = private unnamed_addr constant [7 x i8] c"+nan.0\00"
@.str.lit.7 = private unnamed_addr constant [4 x i8] c"nan\00"
@.str.sym.8 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.sym.9 = private unnamed_addr constant [16 x i8] c"rd-not-a-number\00"
@.str.sym.10 = private unnamed_addr constant [14 x i8] c"rd-bad-number\00"
@.str.sym.11 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.12 = private unnamed_addr constant [1 x i8] c"\00"
@.str.sym.13 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.sym.14 = private unnamed_addr constant [8 x i8] c"pending\00"
@.str.sym.15 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.sym.16 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.sym.17 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.sym.18 = private unnamed_addr constant [5 x i8] c"done\00"
@.str.sym.19 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.sym.20 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.21 = private unnamed_addr constant [2 x i8] c"t\00"
@.str.lit.22 = private unnamed_addr constant [5 x i8] c"true\00"
@.str.lit.23 = private unnamed_addr constant [2 x i8] c"f\00"
@.str.lit.24 = private unnamed_addr constant [6 x i8] c"false\00"
@.str.sym.25 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.26 = private unnamed_addr constant [6 x i8] c"alarm\00"
@.str.lit.27 = private unnamed_addr constant [10 x i8] c"backspace\00"
@.str.lit.28 = private unnamed_addr constant [7 x i8] c"delete\00"
@.str.lit.29 = private unnamed_addr constant [7 x i8] c"escape\00"
@.str.lit.30 = private unnamed_addr constant [8 x i8] c"newline\00"
@.str.lit.31 = private unnamed_addr constant [5 x i8] c"null\00"
@.str.lit.32 = private unnamed_addr constant [7 x i8] c"return\00"
@.str.lit.33 = private unnamed_addr constant [6 x i8] c"space\00"
@.str.lit.34 = private unnamed_addr constant [4 x i8] c"tab\00"
@.str.lit.35 = private unnamed_addr constant [4 x i8] c"nul\00"
@.str.lit.36 = private unnamed_addr constant [8 x i8] c"altmode\00"
@.str.lit.37 = private unnamed_addr constant [4 x i8] c"esc\00"
@.str.lit.38 = private unnamed_addr constant [5 x i8] c"page\00"
@.str.sym.39 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.sym.40 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.sym.41 = private unnamed_addr constant [6 x i8] c"quote\00"
@.str.sym.42 = private unnamed_addr constant [11 x i8] c"quasiquote\00"
@.str.sym.43 = private unnamed_addr constant [17 x i8] c"unquote-splicing\00"
@.str.sym.44 = private unnamed_addr constant [8 x i8] c"unquote\00"
@.str.sym.45 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.sym.46 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.47 = private unnamed_addr constant [5 x i8] c"port\00"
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
@"emit.internal:%digit-in-radix" = global i64 0
@"emit.internal:%radix-digits" = global i64 0
@"emit.internal:%string->int" = global i64 0
@"emit.internal:list->vector" = global i64 0
@"emit.internal:list->bytevector" = global i64 0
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

define fastcc i64 @"min-entry:$emit.internal$ccode$clist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  ret i64 2
}

define fastcc i64 @"emit.internal:code:caar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cdar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:caaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t44 = icmp eq i64 %argc, 1
  br i1 %t44, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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

define fastcc i64 @"emit.internal:code_473"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t140 = icmp eq i64 %argc, 2
  br i1 %t140, label %argok28, label %arityerr27
arityerr27:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t152 = musttail call fastcc i64 @"emit.internal:code_473"(i64 %self, i64 2, i64 %t143, i64 %t151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t152
}

define fastcc i64 @"emit.internal:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t153 = icmp eq i64 %argc, 1
  br i1 %t153, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok35:
  %t154 = call ptr @rt_alloc_words(i64 2)
  %t155 = ptrtoint ptr %t154 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_473" to i64), ptr %t154
  %t156 = or i64 %t155, 4
  %t157 = getelementptr i64, ptr %t154, i64 1
  store i64 %t156, ptr %t157
  %t158 = musttail call fastcc i64 @"emit.internal:code_473"(i64 %t156, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t158
}

define fastcc i64 @"emit.internal:code_480"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t163 = icmp eq i64 %argc, 2
  br i1 %t163, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t169 = musttail call fastcc i64 @"emit.internal:code_480"(i64 %self, i64 2, i64 %t166, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t169
}

define fastcc i64 @"emit.internal:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t170 = icmp eq i64 %argc, 1
  br i1 %t170, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok41:
  %t171 = call ptr @rt_alloc_words(i64 2)
  %t172 = ptrtoint ptr %t171 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_480" to i64), ptr %t171
  %t173 = or i64 %t172, 4
  %t174 = getelementptr i64, ptr %t171, i64 1
  store i64 %t173, ptr %t174
  %t175 = musttail call fastcc i64 @"emit.internal:code_480"(i64 %t173, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t175
}

define fastcc i64 @"emit.internal:code:filter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t180 = icmp eq i64 %argc, 2
  br i1 %t180, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 3, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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

define fastcc i64 @"emit.internal:code_498"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t242 = icmp eq i64 %argc, 2
  br i1 %t242, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t270 = musttail call fastcc i64 @"emit.internal:code_498"(i64 %self, i64 2, i64 %t268, i64 %t269, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t270
}

define fastcc i64 @"emit.internal:code:iota"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t271 = icmp eq i64 %argc, 1
  br i1 %t271, label %argok65, label %arityerr64
arityerr64:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok65:
  %t272 = call ptr @rt_alloc_words(i64 3)
  %t273 = ptrtoint ptr %t272 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_498" to i64), ptr %t272
  %t274 = or i64 %t273, 4
  %t275 = getelementptr i64, ptr %t272, i64 1
  store i64 %a0, ptr %t275
  %t276 = getelementptr i64, ptr %t272, i64 2
  store i64 %t274, ptr %t276
  %t277 = musttail call fastcc i64 @"emit.internal:code_498"(i64 %t274, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t277
}

define fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t282 = icmp eq i64 %argc, 2
  br i1 %t282, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok67:
  %t283 = call i64 @rt_char_to_integer(i64 %a0)
  %t284 = or i64 376, %t283
  %t285 = and i64 %t284, 7
  %t286 = icmp eq i64 %t285, 0
  br i1 %t286, label %fixfast68, label %fixslow69
fixfast68:
  %t287 = icmp slt i64 376, %t283
  %t288 = select i1 %t287, i64 257, i64 1
  br label %fixmerge70
fixslow69:
  %t289 = call i64 @rt_lt(i64 376, i64 %t283)
  br label %fixmerge70
fixmerge70:
  %t290 = phi i64 [ %t288, %fixfast68 ], [ %t289, %fixslow69 ]
  %t291 = icmp ne i64 %t290, 1
  br i1 %t291, label %then71, label %else72
then71:
  %t292 = or i64 %t283, 464
  %t293 = and i64 %t292, 7
  %t294 = icmp eq i64 %t293, 0
  br i1 %t294, label %fixfast74, label %fixslow75
fixfast74:
  %t295 = icmp slt i64 %t283, 464
  %t296 = select i1 %t295, i64 257, i64 1
  br label %fixmerge76
fixslow75:
  %t297 = call i64 @rt_lt(i64 %t283, i64 464)
  br label %fixmerge76
fixmerge76:
  %t298 = phi i64 [ %t296, %fixfast74 ], [ %t297, %fixslow75 ]
  br label %merge73
else72:
  br label %merge73
merge73:
  %t299 = phi i64 [ %t298, %fixmerge76 ], [ 1, %else72 ]
  %t300 = icmp ne i64 %t299, 1
  br i1 %t300, label %then77, label %else78
then77:
  %t301 = or i64 %t283, 384
  %t302 = and i64 %t301, 7
  %t303 = icmp eq i64 %t302, 0
  br i1 %t303, label %fixfast80, label %fixslow81
fixfast80:
  %t304 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t283, i64 384)
  %t305 = extractvalue {i64, i1} %t304, 0
  %t306 = extractvalue {i64, i1} %t304, 1
  br i1 %t306, label %fixslow81, label %fixmerge82
fixslow81:
  %t307 = call i64 @rt_sub(i64 %t283, i64 384)
  br label %fixmerge82
fixmerge82:
  %t308 = phi i64 [ %t305, %fixfast80 ], [ %t307, %fixslow81 ]
  br label %merge79
else78:
  %t309 = or i64 768, %t283
  %t310 = and i64 %t309, 7
  %t311 = icmp eq i64 %t310, 0
  br i1 %t311, label %fixfast83, label %fixslow84
fixfast83:
  %t312 = icmp slt i64 768, %t283
  %t313 = select i1 %t312, i64 257, i64 1
  br label %fixmerge85
fixslow84:
  %t314 = call i64 @rt_lt(i64 768, i64 %t283)
  br label %fixmerge85
fixmerge85:
  %t315 = phi i64 [ %t313, %fixfast83 ], [ %t314, %fixslow84 ]
  %t316 = icmp ne i64 %t315, 1
  br i1 %t316, label %then86, label %else87
then86:
  %t317 = or i64 %t283, 984
  %t318 = and i64 %t317, 7
  %t319 = icmp eq i64 %t318, 0
  br i1 %t319, label %fixfast89, label %fixslow90
fixfast89:
  %t320 = icmp slt i64 %t283, 984
  %t321 = select i1 %t320, i64 257, i64 1
  br label %fixmerge91
fixslow90:
  %t322 = call i64 @rt_lt(i64 %t283, i64 984)
  br label %fixmerge91
fixmerge91:
  %t323 = phi i64 [ %t321, %fixfast89 ], [ %t322, %fixslow90 ]
  br label %merge88
else87:
  br label %merge88
merge88:
  %t324 = phi i64 [ %t323, %fixmerge91 ], [ 1, %else87 ]
  %t325 = icmp ne i64 %t324, 1
  br i1 %t325, label %then92, label %else93
then92:
  %t326 = or i64 %t283, 696
  %t327 = and i64 %t326, 7
  %t328 = icmp eq i64 %t327, 0
  br i1 %t328, label %fixfast95, label %fixslow96
fixfast95:
  %t329 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t283, i64 696)
  %t330 = extractvalue {i64, i1} %t329, 0
  %t331 = extractvalue {i64, i1} %t329, 1
  br i1 %t331, label %fixslow96, label %fixmerge97
fixslow96:
  %t332 = call i64 @rt_sub(i64 %t283, i64 696)
  br label %fixmerge97
fixmerge97:
  %t333 = phi i64 [ %t330, %fixfast95 ], [ %t332, %fixslow96 ]
  br label %merge94
else93:
  %t334 = or i64 512, %t283
  %t335 = and i64 %t334, 7
  %t336 = icmp eq i64 %t335, 0
  br i1 %t336, label %fixfast98, label %fixslow99
fixfast98:
  %t337 = icmp slt i64 512, %t283
  %t338 = select i1 %t337, i64 257, i64 1
  br label %fixmerge100
fixslow99:
  %t339 = call i64 @rt_lt(i64 512, i64 %t283)
  br label %fixmerge100
fixmerge100:
  %t340 = phi i64 [ %t338, %fixfast98 ], [ %t339, %fixslow99 ]
  %t341 = icmp ne i64 %t340, 1
  br i1 %t341, label %then101, label %else102
then101:
  %t342 = or i64 %t283, 728
  %t343 = and i64 %t342, 7
  %t344 = icmp eq i64 %t343, 0
  br i1 %t344, label %fixfast104, label %fixslow105
fixfast104:
  %t345 = icmp slt i64 %t283, 728
  %t346 = select i1 %t345, i64 257, i64 1
  br label %fixmerge106
fixslow105:
  %t347 = call i64 @rt_lt(i64 %t283, i64 728)
  br label %fixmerge106
fixmerge106:
  %t348 = phi i64 [ %t346, %fixfast104 ], [ %t347, %fixslow105 ]
  br label %merge103
else102:
  br label %merge103
merge103:
  %t349 = phi i64 [ %t348, %fixmerge106 ], [ 1, %else102 ]
  %t350 = icmp ne i64 %t349, 1
  br i1 %t350, label %then107, label %else108
then107:
  %t351 = or i64 %t283, 440
  %t352 = and i64 %t351, 7
  %t353 = icmp eq i64 %t352, 0
  br i1 %t353, label %fixfast110, label %fixslow111
fixfast110:
  %t354 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t283, i64 440)
  %t355 = extractvalue {i64, i1} %t354, 0
  %t356 = extractvalue {i64, i1} %t354, 1
  br i1 %t356, label %fixslow111, label %fixmerge112
fixslow111:
  %t357 = call i64 @rt_sub(i64 %t283, i64 440)
  br label %fixmerge112
fixmerge112:
  %t358 = phi i64 [ %t355, %fixfast110 ], [ %t357, %fixslow111 ]
  br label %merge109
else108:
  br label %merge109
merge109:
  %t359 = phi i64 [ %t358, %fixmerge112 ], [ 792, %else108 ]
  br label %merge94
merge94:
  %t360 = phi i64 [ %t333, %fixmerge97 ], [ %t359, %merge109 ]
  br label %merge79
merge79:
  %t361 = phi i64 [ %t308, %fixmerge82 ], [ %t360, %merge94 ]
  %t362 = or i64 %t361, %a1
  %t363 = and i64 %t362, 7
  %t364 = icmp eq i64 %t363, 0
  br i1 %t364, label %fixfast113, label %fixslow114
fixfast113:
  %t365 = icmp slt i64 %t361, %a1
  %t366 = select i1 %t365, i64 257, i64 1
  br label %fixmerge115
fixslow114:
  %t367 = call i64 @rt_lt(i64 %t361, i64 %a1)
  br label %fixmerge115
fixmerge115:
  %t368 = phi i64 [ %t366, %fixfast113 ], [ %t367, %fixslow114 ]
  %t369 = icmp ne i64 %t368, 1
  br i1 %t369, label %then116, label %else117
then116:
  ret i64 %t361
else117:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%radix-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t374 = icmp eq i64 %argc, 5
  br i1 %t374, label %argok119, label %arityerr118
arityerr118:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok119:
  %t375 = or i64 %a1, %a2
  %t376 = and i64 %t375, 7
  %t377 = icmp eq i64 %t376, 0
  br i1 %t377, label %fixfast120, label %fixslow121
fixfast120:
  %t378 = icmp slt i64 %a1, %a2
  %t379 = select i1 %t378, i64 257, i64 1
  br label %fixmerge122
fixslow121:
  %t380 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge122
fixmerge122:
  %t381 = phi i64 [ %t379, %fixfast120 ], [ %t380, %fixslow121 ]
  %t382 = icmp ne i64 %t381, 1
  br i1 %t382, label %then123, label %else124
then123:
  %t383 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t384 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t384)
  %t385 = and i64 %t384, -8
  %t386 = inttoptr i64 %t385 to ptr
  %t387 = load i64, ptr %t386
  %t388 = inttoptr i64 %t387 to ptr
  %t389 = call fastcc i64%t388(i64 %t384, i64 2, i64 %t383, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t390 = icmp ne i64 %t389, 1
  br i1 %t390, label %then125, label %else126
then125:
  %t391 = or i64 %a1, 8
  %t392 = and i64 %t391, 7
  %t393 = icmp eq i64 %t392, 0
  br i1 %t393, label %fixfast127, label %fixslow128
fixfast127:
  %t394 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t395 = extractvalue {i64, i1} %t394, 0
  %t396 = extractvalue {i64, i1} %t394, 1
  br i1 %t396, label %fixslow128, label %fixmerge129
fixslow128:
  %t397 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge129
fixmerge129:
  %t398 = phi i64 [ %t395, %fixfast127 ], [ %t397, %fixslow128 ]
  %t399 = or i64 %a4, %a3
  %t400 = and i64 %t399, 7
  %t401 = icmp eq i64 %t400, 0
  br i1 %t401, label %fixfast130, label %fixslow131
fixfast130:
  %t402 = ashr i64 %a4, 3
  %t403 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t402, i64 %a3)
  %t404 = extractvalue {i64, i1} %t403, 0
  %t405 = extractvalue {i64, i1} %t403, 1
  br i1 %t405, label %fixslow131, label %fixmerge132
fixslow131:
  %t406 = call i64 @rt_mul(i64 %a4, i64 %a3)
  br label %fixmerge132
fixmerge132:
  %t407 = phi i64 [ %t404, %fixfast130 ], [ %t406, %fixslow131 ]
  %t408 = or i64 %t407, %t389
  %t409 = and i64 %t408, 7
  %t410 = icmp eq i64 %t409, 0
  br i1 %t410, label %fixfast133, label %fixslow134
fixfast133:
  %t411 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t407, i64 %t389)
  %t412 = extractvalue {i64, i1} %t411, 0
  %t413 = extractvalue {i64, i1} %t411, 1
  br i1 %t413, label %fixslow134, label %fixmerge135
fixslow134:
  %t414 = call i64 @rt_sub(i64 %t407, i64 %t389)
  br label %fixmerge135
fixmerge135:
  %t415 = phi i64 [ %t412, %fixfast133 ], [ %t414, %fixslow134 ]
  %t416 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t416)
  %t417 = and i64 %t416, -8
  %t418 = inttoptr i64 %t417 to ptr
  %t419 = load i64, ptr %t418
  %t420 = inttoptr i64 %t419 to ptr
  %t421 = musttail call fastcc i64 %t420(i64 %t416, i64 5, i64 %a0, i64 %t398, i64 %a2, i64 %a3, i64 %t415, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t421
else126:
  ret i64 1
else124:
  ret i64 %a4
}

define fastcc i64 @"emit.internal:code:%string->int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t426 = icmp eq i64 %argc, 2
  br i1 %t426, label %argok137, label %arityerr136
arityerr136:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok137:
  %t427 = call i64 @rt_string_length(i64 %a0)
  %t428 = or i64 %t427, 0
  %t429 = and i64 %t428, 7
  %t430 = icmp eq i64 %t429, 0
  br i1 %t430, label %fixfast138, label %fixslow139
fixfast138:
  %t431 = icmp eq i64 %t427, 0
  %t432 = select i1 %t431, i64 257, i64 1
  br label %fixmerge140
fixslow139:
  %t433 = call i64 @rt_num_eq(i64 %t427, i64 0)
  br label %fixmerge140
fixmerge140:
  %t434 = phi i64 [ %t432, %fixfast138 ], [ %t433, %fixslow139 ]
  %t435 = icmp ne i64 %t434, 1
  br i1 %t435, label %then141, label %else142
then141:
  ret i64 1
else142:
  %t436 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t437 = call i64 @rt_char_to_integer(i64 %t436)
  %t438 = or i64 %t437, 360
  %t439 = and i64 %t438, 7
  %t440 = icmp eq i64 %t439, 0
  br i1 %t440, label %fixfast143, label %fixslow144
fixfast143:
  %t441 = icmp eq i64 %t437, 360
  %t442 = select i1 %t441, i64 257, i64 1
  br label %fixmerge145
fixslow144:
  %t443 = call i64 @rt_num_eq(i64 %t437, i64 360)
  br label %fixmerge145
fixmerge145:
  %t444 = phi i64 [ %t442, %fixfast143 ], [ %t443, %fixslow144 ]
  %t445 = icmp ne i64 %t444, 1
  br i1 %t445, label %then146, label %else147
then146:
  %t446 = or i64 8, %t427
  %t447 = and i64 %t446, 7
  %t448 = icmp eq i64 %t447, 0
  br i1 %t448, label %fixfast148, label %fixslow149
fixfast148:
  %t449 = icmp slt i64 8, %t427
  %t450 = select i1 %t449, i64 257, i64 1
  br label %fixmerge150
fixslow149:
  %t451 = call i64 @rt_lt(i64 8, i64 %t427)
  br label %fixmerge150
fixmerge150:
  %t452 = phi i64 [ %t450, %fixfast148 ], [ %t451, %fixslow149 ]
  %t453 = icmp ne i64 %t452, 1
  br i1 %t453, label %then151, label %else152
then151:
  %t454 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t454)
  %t455 = and i64 %t454, -8
  %t456 = inttoptr i64 %t455 to ptr
  %t457 = load i64, ptr %t456
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = musttail call fastcc i64 %t458(i64 %t454, i64 5, i64 %a0, i64 8, i64 %t427, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t459
else152:
  ret i64 1
else147:
  %t460 = or i64 %t437, 344
  %t461 = and i64 %t460, 7
  %t462 = icmp eq i64 %t461, 0
  br i1 %t462, label %fixfast153, label %fixslow154
fixfast153:
  %t463 = icmp eq i64 %t437, 344
  %t464 = select i1 %t463, i64 257, i64 1
  br label %fixmerge155
fixslow154:
  %t465 = call i64 @rt_num_eq(i64 %t437, i64 344)
  br label %fixmerge155
fixmerge155:
  %t466 = phi i64 [ %t464, %fixfast153 ], [ %t465, %fixslow154 ]
  %t467 = icmp ne i64 %t466, 1
  br i1 %t467, label %then156, label %else157
then156:
  br label %merge158
else157:
  br label %merge158
merge158:
  %t468 = phi i64 [ 8, %then156 ], [ 0, %else157 ]
  %t469 = or i64 %t468, %t427
  %t470 = and i64 %t469, 7
  %t471 = icmp eq i64 %t470, 0
  br i1 %t471, label %fixfast159, label %fixslow160
fixfast159:
  %t472 = icmp slt i64 %t468, %t427
  %t473 = select i1 %t472, i64 257, i64 1
  br label %fixmerge161
fixslow160:
  %t474 = call i64 @rt_lt(i64 %t468, i64 %t427)
  br label %fixmerge161
fixmerge161:
  %t475 = phi i64 [ %t473, %fixfast159 ], [ %t474, %fixslow160 ]
  %t476 = icmp ne i64 %t475, 1
  br i1 %t476, label %then162, label %else163
then162:
  %t477 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t477)
  %t478 = and i64 %t477, -8
  %t479 = inttoptr i64 %t478 to ptr
  %t480 = load i64, ptr %t479
  %t481 = inttoptr i64 %t480 to ptr
  %t482 = call fastcc i64%t481(i64 %t477, i64 5, i64 %a0, i64 %t468, i64 %t427, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t483 = icmp ne i64 %t482, 1
  br i1 %t483, label %then164, label %else165
then164:
  %t484 = or i64 0, %t482
  %t485 = and i64 %t484, 7
  %t486 = icmp eq i64 %t485, 0
  br i1 %t486, label %fixfast166, label %fixslow167
fixfast166:
  %t487 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t482)
  %t488 = extractvalue {i64, i1} %t487, 0
  %t489 = extractvalue {i64, i1} %t487, 1
  br i1 %t489, label %fixslow167, label %fixmerge168
fixslow167:
  %t490 = call i64 @rt_sub(i64 0, i64 %t482)
  br label %fixmerge168
fixmerge168:
  %t491 = phi i64 [ %t488, %fixfast166 ], [ %t490, %fixslow167 ]
  ret i64 %t491
else165:
  ret i64 1
else163:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_551"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t496 = icmp eq i64 %argc, 2
  br i1 %t496, label %argok170, label %arityerr169
arityerr169:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok170:
  %t497 = call i64 @rt_null_p(i64 %a0)
  %t498 = icmp ne i64 %t497, 1
  br i1 %t498, label %then171, label %else172
then171:
  %t499 = and i64 %self, -8
  %t500 = inttoptr i64 %t499 to ptr
  %t501 = getelementptr i64, ptr %t500, i64 1
  %t502 = load i64, ptr %t501
  ret i64 %t502
else172:
  %t503 = and i64 %self, -8
  %t504 = inttoptr i64 %t503 to ptr
  %t505 = getelementptr i64, ptr %t504, i64 1
  %t506 = load i64, ptr %t505
  %t507 = call i64 @rt_car(i64 %a0)
  %t508 = call i64 @rt_vector_set(i64 %t506, i64 %a1, i64 %t507)
  %t509 = call i64 @rt_cdr(i64 %a0)
  %t510 = or i64 %a1, 8
  %t511 = and i64 %t510, 7
  %t512 = icmp eq i64 %t511, 0
  br i1 %t512, label %fixfast173, label %fixslow174
fixfast173:
  %t513 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t514 = extractvalue {i64, i1} %t513, 0
  %t515 = extractvalue {i64, i1} %t513, 1
  br i1 %t515, label %fixslow174, label %fixmerge175
fixslow174:
  %t516 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge175
fixmerge175:
  %t517 = phi i64 [ %t514, %fixfast173 ], [ %t516, %fixslow174 ]
  %t518 = musttail call fastcc i64 @"emit.internal:code_551"(i64 %self, i64 2, i64 %t509, i64 %t517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t518
}

define fastcc i64 @"emit.internal:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t519 = icmp eq i64 %argc, 1
  br i1 %t519, label %argok177, label %arityerr176
arityerr176:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok177:
  %t520 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t520)
  %t521 = and i64 %t520, -8
  %t522 = inttoptr i64 %t521 to ptr
  %t523 = load i64, ptr %t522
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = call fastcc i64%t524(i64 %t520, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t526 = call i64 @rt_make_vector(i64 %t525, i64 0)
  %t527 = call ptr @rt_alloc_words(i64 3)
  %t528 = ptrtoint ptr %t527 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_551" to i64), ptr %t527
  %t529 = or i64 %t528, 4
  %t530 = getelementptr i64, ptr %t527, i64 1
  store i64 %t526, ptr %t530
  %t531 = getelementptr i64, ptr %t527, i64 2
  store i64 %t529, ptr %t531
  %t532 = musttail call fastcc i64 @"emit.internal:code_551"(i64 %t529, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t532
}

define fastcc i64 @"emit.internal:code_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t537 = icmp eq i64 %argc, 2
  br i1 %t537, label %argok179, label %arityerr178
arityerr178:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok179:
  %t538 = call i64 @rt_null_p(i64 %a0)
  %t539 = icmp ne i64 %t538, 1
  br i1 %t539, label %then180, label %else181
then180:
  %t540 = and i64 %self, -8
  %t541 = inttoptr i64 %t540 to ptr
  %t542 = getelementptr i64, ptr %t541, i64 1
  %t543 = load i64, ptr %t542
  ret i64 %t543
else181:
  %t544 = and i64 %self, -8
  %t545 = inttoptr i64 %t544 to ptr
  %t546 = getelementptr i64, ptr %t545, i64 1
  %t547 = load i64, ptr %t546
  %t548 = call i64 @rt_car(i64 %a0)
  %t549 = call i64 @rt_bytevector_u8_set(i64 %t547, i64 %a1, i64 %t548)
  %t550 = call i64 @rt_cdr(i64 %a0)
  %t551 = or i64 %a1, 8
  %t552 = and i64 %t551, 7
  %t553 = icmp eq i64 %t552, 0
  br i1 %t553, label %fixfast182, label %fixslow183
fixfast182:
  %t554 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t555 = extractvalue {i64, i1} %t554, 0
  %t556 = extractvalue {i64, i1} %t554, 1
  br i1 %t556, label %fixslow183, label %fixmerge184
fixslow183:
  %t557 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge184
fixmerge184:
  %t558 = phi i64 [ %t555, %fixfast182 ], [ %t557, %fixslow183 ]
  %t559 = musttail call fastcc i64 @"emit.internal:code_559"(i64 %self, i64 2, i64 %t550, i64 %t558, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t559
}

define fastcc i64 @"emit.internal:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t560 = icmp eq i64 %argc, 1
  br i1 %t560, label %argok186, label %arityerr185
arityerr185:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok186:
  %t561 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t561)
  %t562 = and i64 %t561, -8
  %t563 = inttoptr i64 %t562 to ptr
  %t564 = load i64, ptr %t563
  %t565 = inttoptr i64 %t564 to ptr
  %t566 = call fastcc i64%t565(i64 %t561, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t567 = call i64 @rt_make_bytevector(i64 %t566, i64 0)
  %t568 = call ptr @rt_alloc_words(i64 3)
  %t569 = ptrtoint ptr %t568 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_559" to i64), ptr %t568
  %t570 = or i64 %t569, 4
  %t571 = getelementptr i64, ptr %t568, i64 1
  store i64 %t567, ptr %t571
  %t572 = getelementptr i64, ptr %t568, i64 2
  store i64 %t570, ptr %t572
  %t573 = musttail call fastcc i64 @"emit.internal:code_559"(i64 %t570, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t573
}

define fastcc i64 @"emit.internal:code:rd-ws?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t578 = icmp eq i64 %argc, 1
  br i1 %t578, label %argok188, label %arityerr187
arityerr187:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok188:
  %t579 = call i64 @rt_char_to_integer(i64 %a0)
  %t580 = or i64 %t579, 256
  %t581 = and i64 %t580, 7
  %t582 = icmp eq i64 %t581, 0
  br i1 %t582, label %fixfast189, label %fixslow190
fixfast189:
  %t583 = icmp eq i64 %t579, 256
  %t584 = select i1 %t583, i64 257, i64 1
  br label %fixmerge191
fixslow190:
  %t585 = call i64 @rt_num_eq(i64 %t579, i64 256)
  br label %fixmerge191
fixmerge191:
  %t586 = phi i64 [ %t584, %fixfast189 ], [ %t585, %fixslow190 ]
  %t587 = icmp ne i64 %t586, 1
  br i1 %t587, label %then192, label %else193
then192:
  ret i64 %t586
else193:
  %t588 = or i64 %t579, 72
  %t589 = and i64 %t588, 7
  %t590 = icmp eq i64 %t589, 0
  br i1 %t590, label %fixfast194, label %fixslow195
fixfast194:
  %t591 = icmp eq i64 %t579, 72
  %t592 = select i1 %t591, i64 257, i64 1
  br label %fixmerge196
fixslow195:
  %t593 = call i64 @rt_num_eq(i64 %t579, i64 72)
  br label %fixmerge196
fixmerge196:
  %t594 = phi i64 [ %t592, %fixfast194 ], [ %t593, %fixslow195 ]
  %t595 = icmp ne i64 %t594, 1
  br i1 %t595, label %then197, label %else198
then197:
  ret i64 %t594
else198:
  %t596 = or i64 %t579, 80
  %t597 = and i64 %t596, 7
  %t598 = icmp eq i64 %t597, 0
  br i1 %t598, label %fixfast199, label %fixslow200
fixfast199:
  %t599 = icmp eq i64 %t579, 80
  %t600 = select i1 %t599, i64 257, i64 1
  br label %fixmerge201
fixslow200:
  %t601 = call i64 @rt_num_eq(i64 %t579, i64 80)
  br label %fixmerge201
fixmerge201:
  %t602 = phi i64 [ %t600, %fixfast199 ], [ %t601, %fixslow200 ]
  %t603 = icmp ne i64 %t602, 1
  br i1 %t603, label %then202, label %else203
then202:
  ret i64 %t602
else203:
  %t604 = or i64 %t579, 104
  %t605 = and i64 %t604, 7
  %t606 = icmp eq i64 %t605, 0
  br i1 %t606, label %fixfast204, label %fixslow205
fixfast204:
  %t607 = icmp eq i64 %t579, 104
  %t608 = select i1 %t607, i64 257, i64 1
  br label %fixmerge206
fixslow205:
  %t609 = call i64 @rt_num_eq(i64 %t579, i64 104)
  br label %fixmerge206
fixmerge206:
  %t610 = phi i64 [ %t608, %fixfast204 ], [ %t609, %fixslow205 ]
  %t611 = icmp ne i64 %t610, 1
  br i1 %t611, label %then207, label %else208
then207:
  ret i64 %t610
else208:
  %t612 = or i64 %t579, 96
  %t613 = and i64 %t612, 7
  %t614 = icmp eq i64 %t613, 0
  br i1 %t614, label %fixfast209, label %fixslow210
fixfast209:
  %t615 = icmp eq i64 %t579, 96
  %t616 = select i1 %t615, i64 257, i64 1
  br label %fixmerge211
fixslow210:
  %t617 = call i64 @rt_num_eq(i64 %t579, i64 96)
  br label %fixmerge211
fixmerge211:
  %t618 = phi i64 [ %t616, %fixfast209 ], [ %t617, %fixslow210 ]
  %t619 = icmp ne i64 %t618, 1
  br i1 %t619, label %then212, label %else213
then212:
  ret i64 %t618
else213:
  %t620 = or i64 %t579, 88
  %t621 = and i64 %t620, 7
  %t622 = icmp eq i64 %t621, 0
  br i1 %t622, label %fixfast214, label %fixslow215
fixfast214:
  %t623 = icmp eq i64 %t579, 88
  %t624 = select i1 %t623, i64 257, i64 1
  br label %fixmerge216
fixslow215:
  %t625 = call i64 @rt_num_eq(i64 %t579, i64 88)
  br label %fixmerge216
fixmerge216:
  %t626 = phi i64 [ %t624, %fixfast214 ], [ %t625, %fixslow215 ]
  ret i64 %t626
}

define fastcc i64 @"emit.internal:code:rd-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t631 = icmp eq i64 %argc, 1
  br i1 %t631, label %argok218, label %arityerr217
arityerr217:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok218:
  %t632 = call i64 @rt_char_to_integer(i64 %a0)
  %t633 = or i64 376, %t632
  %t634 = and i64 %t633, 7
  %t635 = icmp eq i64 %t634, 0
  br i1 %t635, label %fixfast219, label %fixslow220
fixfast219:
  %t636 = icmp slt i64 376, %t632
  %t637 = select i1 %t636, i64 257, i64 1
  br label %fixmerge221
fixslow220:
  %t638 = call i64 @rt_lt(i64 376, i64 %t632)
  br label %fixmerge221
fixmerge221:
  %t639 = phi i64 [ %t637, %fixfast219 ], [ %t638, %fixslow220 ]
  %t640 = icmp ne i64 %t639, 1
  br i1 %t640, label %then222, label %else223
then222:
  %t641 = or i64 %t632, 464
  %t642 = and i64 %t641, 7
  %t643 = icmp eq i64 %t642, 0
  br i1 %t643, label %fixfast224, label %fixslow225
fixfast224:
  %t644 = icmp slt i64 %t632, 464
  %t645 = select i1 %t644, i64 257, i64 1
  br label %fixmerge226
fixslow225:
  %t646 = call i64 @rt_lt(i64 %t632, i64 464)
  br label %fixmerge226
fixmerge226:
  %t647 = phi i64 [ %t645, %fixfast224 ], [ %t646, %fixslow225 ]
  ret i64 %t647
else223:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-delim?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t652 = icmp eq i64 %argc, 1
  br i1 %t652, label %argok228, label %arityerr227
arityerr227:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok228:
  %t653 = call i64 @rt_char_to_integer(i64 %a0)
  %t654 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t654)
  %t655 = and i64 %t654, -8
  %t656 = inttoptr i64 %t655 to ptr
  %t657 = load i64, ptr %t656
  %t658 = inttoptr i64 %t657 to ptr
  %t659 = call fastcc i64%t658(i64 %t654, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t660 = icmp ne i64 %t659, 1
  br i1 %t660, label %then229, label %else230
then229:
  ret i64 %t659
else230:
  %t661 = or i64 %t653, 320
  %t662 = and i64 %t661, 7
  %t663 = icmp eq i64 %t662, 0
  br i1 %t663, label %fixfast231, label %fixslow232
fixfast231:
  %t664 = icmp eq i64 %t653, 320
  %t665 = select i1 %t664, i64 257, i64 1
  br label %fixmerge233
fixslow232:
  %t666 = call i64 @rt_num_eq(i64 %t653, i64 320)
  br label %fixmerge233
fixmerge233:
  %t667 = phi i64 [ %t665, %fixfast231 ], [ %t666, %fixslow232 ]
  %t668 = icmp ne i64 %t667, 1
  br i1 %t668, label %then234, label %else235
then234:
  ret i64 %t667
else235:
  %t669 = or i64 %t653, 328
  %t670 = and i64 %t669, 7
  %t671 = icmp eq i64 %t670, 0
  br i1 %t671, label %fixfast236, label %fixslow237
fixfast236:
  %t672 = icmp eq i64 %t653, 328
  %t673 = select i1 %t672, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t674 = call i64 @rt_num_eq(i64 %t653, i64 328)
  br label %fixmerge238
fixmerge238:
  %t675 = phi i64 [ %t673, %fixfast236 ], [ %t674, %fixslow237 ]
  %t676 = icmp ne i64 %t675, 1
  br i1 %t676, label %then239, label %else240
then239:
  ret i64 %t675
else240:
  %t677 = or i64 %t653, 728
  %t678 = and i64 %t677, 7
  %t679 = icmp eq i64 %t678, 0
  br i1 %t679, label %fixfast241, label %fixslow242
fixfast241:
  %t680 = icmp eq i64 %t653, 728
  %t681 = select i1 %t680, i64 257, i64 1
  br label %fixmerge243
fixslow242:
  %t682 = call i64 @rt_num_eq(i64 %t653, i64 728)
  br label %fixmerge243
fixmerge243:
  %t683 = phi i64 [ %t681, %fixfast241 ], [ %t682, %fixslow242 ]
  %t684 = icmp ne i64 %t683, 1
  br i1 %t684, label %then244, label %else245
then244:
  ret i64 %t683
else245:
  %t685 = or i64 %t653, 744
  %t686 = and i64 %t685, 7
  %t687 = icmp eq i64 %t686, 0
  br i1 %t687, label %fixfast246, label %fixslow247
fixfast246:
  %t688 = icmp eq i64 %t653, 744
  %t689 = select i1 %t688, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t690 = call i64 @rt_num_eq(i64 %t653, i64 744)
  br label %fixmerge248
fixmerge248:
  %t691 = phi i64 [ %t689, %fixfast246 ], [ %t690, %fixslow247 ]
  %t692 = icmp ne i64 %t691, 1
  br i1 %t692, label %then249, label %else250
then249:
  ret i64 %t691
else250:
  %t693 = or i64 %t653, 272
  %t694 = and i64 %t693, 7
  %t695 = icmp eq i64 %t694, 0
  br i1 %t695, label %fixfast251, label %fixslow252
fixfast251:
  %t696 = icmp eq i64 %t653, 272
  %t697 = select i1 %t696, i64 257, i64 1
  br label %fixmerge253
fixslow252:
  %t698 = call i64 @rt_num_eq(i64 %t653, i64 272)
  br label %fixmerge253
fixmerge253:
  %t699 = phi i64 [ %t697, %fixfast251 ], [ %t698, %fixslow252 ]
  %t700 = icmp ne i64 %t699, 1
  br i1 %t700, label %then254, label %else255
then254:
  ret i64 %t699
else255:
  %t701 = or i64 %t653, 472
  %t702 = and i64 %t701, 7
  %t703 = icmp eq i64 %t702, 0
  br i1 %t703, label %fixfast256, label %fixslow257
fixfast256:
  %t704 = icmp eq i64 %t653, 472
  %t705 = select i1 %t704, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t706 = call i64 @rt_num_eq(i64 %t653, i64 472)
  br label %fixmerge258
fixmerge258:
  %t707 = phi i64 [ %t705, %fixfast256 ], [ %t706, %fixslow257 ]
  ret i64 %t707
}

define fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t712 = icmp eq i64 %argc, 1
  br i1 %t712, label %argok260, label %arityerr259
arityerr259:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok260:
  %t713 = or i64 -24, %a0
  %t714 = and i64 %t713, 7
  %t715 = icmp eq i64 %t714, 0
  br i1 %t715, label %fixfast261, label %fixslow262
fixfast261:
  %t716 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 -24, i64 %a0)
  %t717 = extractvalue {i64, i1} %t716, 0
  %t718 = extractvalue {i64, i1} %t716, 1
  br i1 %t718, label %fixslow262, label %fixmerge263
fixslow262:
  %t719 = call i64 @rt_sub(i64 -24, i64 %a0)
  br label %fixmerge263
fixmerge263:
  %t720 = phi i64 [ %t717, %fixfast261 ], [ %t719, %fixslow262 ]
  ret i64 %t720
}

define fastcc i64 @"emit.internal:code:rd-fail?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t725 = icmp eq i64 %argc, 1
  br i1 %t725, label %argok265, label %arityerr264
arityerr264:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok265:
  %t726 = or i64 %a0, 0
  %t727 = and i64 %t726, 7
  %t728 = icmp eq i64 %t727, 0
  br i1 %t728, label %fixfast266, label %fixslow267
fixfast266:
  %t729 = icmp slt i64 %a0, 0
  %t730 = select i1 %t729, i64 257, i64 1
  br label %fixmerge268
fixslow267:
  %t731 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge268
fixmerge268:
  %t732 = phi i64 [ %t730, %fixfast266 ], [ %t731, %fixslow267 ]
  ret i64 %t732
}

define fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t737 = icmp eq i64 %argc, 1
  br i1 %t737, label %argok270, label %arityerr269
arityerr269:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok270:
  %t738 = or i64 0, %a0
  %t739 = and i64 %t738, 7
  %t740 = icmp eq i64 %t739, 0
  br i1 %t740, label %fixfast271, label %fixslow272
fixfast271:
  %t741 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t742 = extractvalue {i64, i1} %t741, 0
  %t743 = extractvalue {i64, i1} %t741, 1
  br i1 %t743, label %fixslow272, label %fixmerge273
fixslow272:
  %t744 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge273
fixmerge273:
  %t745 = phi i64 [ %t742, %fixfast271 ], [ %t744, %fixslow272 ]
  %t746 = or i64 %t745, 24
  %t747 = and i64 %t746, 7
  %t748 = icmp eq i64 %t747, 0
  br i1 %t748, label %fixfast274, label %fixslow275
fixfast274:
  %t749 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t745, i64 24)
  %t750 = extractvalue {i64, i1} %t749, 0
  %t751 = extractvalue {i64, i1} %t749, 1
  br i1 %t751, label %fixslow275, label %fixmerge276
fixslow275:
  %t752 = call i64 @rt_sub(i64 %t745, i64 24)
  br label %fixmerge276
fixmerge276:
  %t753 = phi i64 [ %t750, %fixfast274 ], [ %t752, %fixslow275 ]
  ret i64 %t753
}

define fastcc i64 @"emit.internal:code:rd-fail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t758 = icmp eq i64 %argc, 2
  br i1 %t758, label %argok278, label %arityerr277
arityerr277:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok278:
  %t759 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t759)
  %t760 = and i64 %t759, -8
  %t761 = inttoptr i64 %t760 to ptr
  %t762 = load i64, ptr %t761
  %t763 = inttoptr i64 %t762 to ptr
  %t764 = call fastcc i64%t763(i64 %t759, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t765 = call i64 @rt_cons(i64 %a0, i64 %t764)
  ret i64 %t765
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 1
  br i1 %t770, label %argok280, label %arityerr279
arityerr279:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok280:
  %t771 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t771)
  %t772 = and i64 %t771, -8
  %t773 = inttoptr i64 %t772 to ptr
  %t774 = load i64, ptr %t773
  %t775 = inttoptr i64 %t774 to ptr
  %t776 = call fastcc i64%t775(i64 %t771, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t777 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t777)
  %t778 = and i64 %t777, -8
  %t779 = inttoptr i64 %t778 to ptr
  %t780 = load i64, ptr %t779
  %t781 = inttoptr i64 %t780 to ptr
  %t782 = call fastcc i64%t781(i64 %t777, i64 1, i64 %t776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t783 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t783)
  %t784 = and i64 %t783, -8
  %t785 = inttoptr i64 %t784 to ptr
  %t786 = load i64, ptr %t785
  %t787 = inttoptr i64 %t786 to ptr
  %t788 = call fastcc i64%t787(i64 %t783, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t789 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t789)
  %t790 = and i64 %t789, -8
  %t791 = inttoptr i64 %t790 to ptr
  %t792 = load i64, ptr %t791
  %t793 = inttoptr i64 %t792 to ptr
  %t794 = call fastcc i64%t793(i64 %t789, i64 1, i64 %t788, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t795 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t795)
  %t796 = and i64 %t795, -8
  %t797 = inttoptr i64 %t796 to ptr
  %t798 = load i64, ptr %t797
  %t799 = inttoptr i64 %t798 to ptr
  %t800 = call fastcc i64%t799(i64 %t795, i64 3, i64 %t782, i64 2, i64 %t794, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t801 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t801)
  %t802 = and i64 %t801, -8
  %t803 = inttoptr i64 %t802 to ptr
  %t804 = load i64, ptr %t803
  %t805 = inttoptr i64 %t804 to ptr
  %t806 = musttail call fastcc i64 %t805(i64 %t801, i64 1, i64 %t800, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t806
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t811 = icmp eq i64 %argc, 1
  br i1 %t811, label %argok282, label %arityerr281
arityerr281:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok282:
  %t812 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t812)
  %t813 = and i64 %t812, -8
  %t814 = inttoptr i64 %t813 to ptr
  %t815 = load i64, ptr %t814
  %t816 = inttoptr i64 %t815 to ptr
  %t817 = call fastcc i64%t816(i64 %t812, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t818 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t818)
  %t819 = and i64 %t818, -8
  %t820 = inttoptr i64 %t819 to ptr
  %t821 = load i64, ptr %t820
  %t822 = inttoptr i64 %t821 to ptr
  %t823 = call fastcc i64%t822(i64 %t818, i64 1, i64 %t817, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t824 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t824)
  %t825 = and i64 %t824, -8
  %t826 = inttoptr i64 %t825 to ptr
  %t827 = load i64, ptr %t826
  %t828 = inttoptr i64 %t827 to ptr
  %t829 = call fastcc i64%t828(i64 %t824, i64 3, i64 %a0, i64 2, i64 %t823, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t830 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t830)
  %t831 = and i64 %t830, -8
  %t832 = inttoptr i64 %t831 to ptr
  %t833 = load i64, ptr %t832
  %t834 = inttoptr i64 %t833 to ptr
  %t835 = musttail call fastcc i64 %t834(i64 %t830, i64 1, i64 %t829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t835
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t840 = icmp eq i64 %argc, 1
  br i1 %t840, label %argok284, label %arityerr283
arityerr283:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok284:
  %t841 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t842 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t842)
  %t843 = and i64 %t842, -8
  %t844 = inttoptr i64 %t843 to ptr
  %t845 = load i64, ptr %t844
  %t846 = inttoptr i64 %t845 to ptr
  %t847 = musttail call fastcc i64 %t846(i64 %t842, i64 1, i64 %t841, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t847
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t852 = icmp eq i64 %argc, 1
  br i1 %t852, label %argok286, label %arityerr285
arityerr285:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok286:
  %t853 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t854 = call i64 @rt_vector_ref(i64 %t853, i64 0)
  ret i64 %t854
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t859 = icmp eq i64 %argc, 2
  br i1 %t859, label %argok288, label %arityerr287
arityerr287:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok288:
  %t860 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t861 = call i64 @rt_vector_set(i64 %t860, i64 0, i64 %a1)
  ret i64 %t861
}

define fastcc i64 @"emit.internal:code_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t866 = icmp eq i64 %argc, 1
  br i1 %t866, label %argok290, label %arityerr289
arityerr289:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok290:
  %t867 = and i64 %self, -8
  %t868 = inttoptr i64 %t867 to ptr
  %t869 = getelementptr i64, ptr %t868, i64 1
  %t870 = load i64, ptr %t869
  %t871 = or i64 %a0, %t870
  %t872 = and i64 %t871, 7
  %t873 = icmp eq i64 %t872, 0
  br i1 %t873, label %fixfast291, label %fixslow292
fixfast291:
  %t874 = icmp eq i64 %a0, %t870
  %t875 = select i1 %t874, i64 257, i64 1
  br label %fixmerge293
fixslow292:
  %t876 = call i64 @rt_num_eq(i64 %a0, i64 %t870)
  br label %fixmerge293
fixmerge293:
  %t877 = phi i64 [ %t875, %fixfast291 ], [ %t876, %fixslow292 ]
  %t878 = icmp ne i64 %t877, 1
  br i1 %t878, label %then294, label %else295
then294:
  ret i64 257
else295:
  %t879 = and i64 %self, -8
  %t880 = inttoptr i64 %t879 to ptr
  %t881 = getelementptr i64, ptr %t880, i64 2
  %t882 = load i64, ptr %t881
  %t883 = and i64 %self, -8
  %t884 = inttoptr i64 %t883 to ptr
  %t885 = getelementptr i64, ptr %t884, i64 3
  %t886 = load i64, ptr %t885
  %t887 = or i64 %t886, %a0
  %t888 = and i64 %t887, 7
  %t889 = icmp eq i64 %t888, 0
  br i1 %t889, label %fixfast296, label %fixslow297
fixfast296:
  %t890 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t886, i64 %a0)
  %t891 = extractvalue {i64, i1} %t890, 0
  %t892 = extractvalue {i64, i1} %t890, 1
  br i1 %t892, label %fixslow297, label %fixmerge298
fixslow297:
  %t893 = call i64 @rt_add(i64 %t886, i64 %a0)
  br label %fixmerge298
fixmerge298:
  %t894 = phi i64 [ %t891, %fixfast296 ], [ %t893, %fixslow297 ]
  %t895 = call i64 @rt_string_ref(i64 %t882, i64 %t894)
  %t896 = call i64 @rt_char_to_integer(i64 %t895)
  %t897 = and i64 %self, -8
  %t898 = inttoptr i64 %t897 to ptr
  %t899 = getelementptr i64, ptr %t898, i64 4
  %t900 = load i64, ptr %t899
  %t901 = call i64 @rt_string_ref(i64 %t900, i64 %a0)
  %t902 = call i64 @rt_char_to_integer(i64 %t901)
  %t903 = or i64 %t896, %t902
  %t904 = and i64 %t903, 7
  %t905 = icmp eq i64 %t904, 0
  br i1 %t905, label %fixfast299, label %fixslow300
fixfast299:
  %t906 = icmp eq i64 %t896, %t902
  %t907 = select i1 %t906, i64 257, i64 1
  br label %fixmerge301
fixslow300:
  %t908 = call i64 @rt_num_eq(i64 %t896, i64 %t902)
  br label %fixmerge301
fixmerge301:
  %t909 = phi i64 [ %t907, %fixfast299 ], [ %t908, %fixslow300 ]
  %t910 = icmp ne i64 %t909, 1
  br i1 %t910, label %then302, label %else303
then302:
  %t911 = or i64 %a0, 8
  %t912 = and i64 %t911, 7
  %t913 = icmp eq i64 %t912, 0
  br i1 %t913, label %fixfast304, label %fixslow305
fixfast304:
  %t914 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t915 = extractvalue {i64, i1} %t914, 0
  %t916 = extractvalue {i64, i1} %t914, 1
  br i1 %t916, label %fixslow305, label %fixmerge306
fixslow305:
  %t917 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge306
fixmerge306:
  %t918 = phi i64 [ %t915, %fixfast304 ], [ %t917, %fixslow305 ]
  %t919 = musttail call fastcc i64 @"emit.internal:code_645"(i64 %self, i64 1, i64 %t918, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t919
else303:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t920 = icmp eq i64 %argc, 4
  br i1 %t920, label %argok308, label %arityerr307
arityerr307:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok308:
  %t921 = call i64 @rt_string_length(i64 %a3)
  %t922 = or i64 %a2, %t921
  %t923 = and i64 %t922, 7
  %t924 = icmp eq i64 %t923, 0
  br i1 %t924, label %fixfast309, label %fixslow310
fixfast309:
  %t925 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t921)
  %t926 = extractvalue {i64, i1} %t925, 0
  %t927 = extractvalue {i64, i1} %t925, 1
  br i1 %t927, label %fixslow310, label %fixmerge311
fixslow310:
  %t928 = call i64 @rt_add(i64 %a2, i64 %t921)
  br label %fixmerge311
fixmerge311:
  %t929 = phi i64 [ %t926, %fixfast309 ], [ %t928, %fixslow310 ]
  %t930 = or i64 %t929, %a1
  %t931 = and i64 %t930, 7
  %t932 = icmp eq i64 %t931, 0
  br i1 %t932, label %fixfast312, label %fixslow313
fixfast312:
  %t933 = icmp slt i64 %t929, %a1
  %t934 = select i1 %t933, i64 257, i64 1
  br label %fixmerge314
fixslow313:
  %t935 = call i64 @rt_lt(i64 %t929, i64 %a1)
  br label %fixmerge314
fixmerge314:
  %t936 = phi i64 [ %t934, %fixfast312 ], [ %t935, %fixslow313 ]
  %t937 = icmp ne i64 %t936, 1
  br i1 %t937, label %then315, label %else316
then315:
  br label %merge317
else316:
  %t938 = or i64 %t929, %a1
  %t939 = and i64 %t938, 7
  %t940 = icmp eq i64 %t939, 0
  br i1 %t940, label %fixfast318, label %fixslow319
fixfast318:
  %t941 = icmp eq i64 %t929, %a1
  %t942 = select i1 %t941, i64 257, i64 1
  br label %fixmerge320
fixslow319:
  %t943 = call i64 @rt_num_eq(i64 %t929, i64 %a1)
  br label %fixmerge320
fixmerge320:
  %t944 = phi i64 [ %t942, %fixfast318 ], [ %t943, %fixslow319 ]
  br label %merge317
merge317:
  %t945 = phi i64 [ 257, %then315 ], [ %t944, %fixmerge320 ]
  %t946 = icmp ne i64 %t945, 1
  br i1 %t946, label %then321, label %else322
then321:
  %t947 = call ptr @rt_alloc_words(i64 6)
  %t948 = ptrtoint ptr %t947 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_645" to i64), ptr %t947
  %t949 = or i64 %t948, 4
  %t950 = getelementptr i64, ptr %t947, i64 1
  store i64 %t921, ptr %t950
  %t951 = getelementptr i64, ptr %t947, i64 2
  store i64 %a0, ptr %t951
  %t952 = getelementptr i64, ptr %t947, i64 3
  store i64 %a2, ptr %t952
  %t953 = getelementptr i64, ptr %t947, i64 4
  store i64 %a3, ptr %t953
  %t954 = getelementptr i64, ptr %t947, i64 5
  store i64 %t949, ptr %t954
  %t955 = musttail call fastcc i64 @"emit.internal:code_645"(i64 %t949, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t955
else322:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t960 = icmp eq i64 %argc, 4
  br i1 %t960, label %argok324, label %arityerr323
arityerr323:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok324:
  %t961 = call i64 @rt_string_length(i64 %a3)
  %t962 = or i64 %a2, %t961
  %t963 = and i64 %t962, 7
  %t964 = icmp eq i64 %t963, 0
  br i1 %t964, label %fixfast325, label %fixslow326
fixfast325:
  %t965 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t961)
  %t966 = extractvalue {i64, i1} %t965, 0
  %t967 = extractvalue {i64, i1} %t965, 1
  br i1 %t967, label %fixslow326, label %fixmerge327
fixslow326:
  %t968 = call i64 @rt_add(i64 %a2, i64 %t961)
  br label %fixmerge327
fixmerge327:
  %t969 = phi i64 [ %t966, %fixfast325 ], [ %t968, %fixslow326 ]
  %t970 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t970)
  %t971 = and i64 %t970, -8
  %t972 = inttoptr i64 %t971 to ptr
  %t973 = load i64, ptr %t972
  %t974 = inttoptr i64 %t973 to ptr
  %t975 = call fastcc i64%t974(i64 %t970, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t976 = icmp ne i64 %t975, 1
  br i1 %t976, label %then328, label %else329
then328:
  %t977 = or i64 %t969, %a1
  %t978 = and i64 %t977, 7
  %t979 = icmp eq i64 %t978, 0
  br i1 %t979, label %fixfast330, label %fixslow331
fixfast330:
  %t980 = icmp eq i64 %t969, %a1
  %t981 = select i1 %t980, i64 257, i64 1
  br label %fixmerge332
fixslow331:
  %t982 = call i64 @rt_num_eq(i64 %t969, i64 %a1)
  br label %fixmerge332
fixmerge332:
  %t983 = phi i64 [ %t981, %fixfast330 ], [ %t982, %fixslow331 ]
  %t984 = icmp ne i64 %t983, 1
  br i1 %t984, label %then333, label %else334
then333:
  br label %merge335
else334:
  %t985 = call i64 @rt_string_ref(i64 %a0, i64 %t969)
  %t986 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t986)
  %t987 = and i64 %t986, -8
  %t988 = inttoptr i64 %t987 to ptr
  %t989 = load i64, ptr %t988
  %t990 = inttoptr i64 %t989 to ptr
  %t991 = call fastcc i64%t990(i64 %t986, i64 1, i64 %t985, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge335
merge335:
  %t992 = phi i64 [ %t983, %then333 ], [ %t991, %else334 ]
  %t993 = icmp ne i64 %t992, 1
  br i1 %t993, label %then336, label %else337
then336:
  ret i64 %t969
else337:
  ret i64 1
else329:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t998 = icmp eq i64 %argc, 3
  br i1 %t998, label %argok339, label %arityerr338
arityerr338:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok339:
  %t999 = or i64 %a2, %a1
  %t1000 = and i64 %t999, 7
  %t1001 = icmp eq i64 %t1000, 0
  br i1 %t1001, label %fixfast340, label %fixslow341
fixfast340:
  %t1002 = icmp slt i64 %a2, %a1
  %t1003 = select i1 %t1002, i64 257, i64 1
  br label %fixmerge342
fixslow341:
  %t1004 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge342
fixmerge342:
  %t1005 = phi i64 [ %t1003, %fixfast340 ], [ %t1004, %fixslow341 ]
  %t1006 = icmp ne i64 %t1005, 1
  br i1 %t1006, label %then343, label %else344
then343:
  %t1007 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1008 = call i64 @rt_char_to_integer(i64 %t1007)
  %t1009 = or i64 %t1008, 80
  %t1010 = and i64 %t1009, 7
  %t1011 = icmp eq i64 %t1010, 0
  br i1 %t1011, label %fixfast345, label %fixslow346
fixfast345:
  %t1012 = icmp eq i64 %t1008, 80
  %t1013 = select i1 %t1012, i64 257, i64 1
  br label %fixmerge347
fixslow346:
  %t1014 = call i64 @rt_num_eq(i64 %t1008, i64 80)
  br label %fixmerge347
fixmerge347:
  %t1015 = phi i64 [ %t1013, %fixfast345 ], [ %t1014, %fixslow346 ]
  %t1016 = icmp ne i64 %t1015, 1
  br i1 %t1016, label %then348, label %else349
then348:
  %t1017 = or i64 %a2, 8
  %t1018 = and i64 %t1017, 7
  %t1019 = icmp eq i64 %t1018, 0
  br i1 %t1019, label %fixfast350, label %fixslow351
fixfast350:
  %t1020 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1021 = extractvalue {i64, i1} %t1020, 0
  %t1022 = extractvalue {i64, i1} %t1020, 1
  br i1 %t1022, label %fixslow351, label %fixmerge352
fixslow351:
  %t1023 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge352
fixmerge352:
  %t1024 = phi i64 [ %t1021, %fixfast350 ], [ %t1023, %fixslow351 ]
  ret i64 %t1024
else349:
  %t1025 = or i64 %a2, 8
  %t1026 = and i64 %t1025, 7
  %t1027 = icmp eq i64 %t1026, 0
  br i1 %t1027, label %fixfast353, label %fixslow354
fixfast353:
  %t1028 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1029 = extractvalue {i64, i1} %t1028, 0
  %t1030 = extractvalue {i64, i1} %t1028, 1
  br i1 %t1030, label %fixslow354, label %fixmerge355
fixslow354:
  %t1031 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge355
fixmerge355:
  %t1032 = phi i64 [ %t1029, %fixfast353 ], [ %t1031, %fixslow354 ]
  %t1033 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1033)
  %t1034 = and i64 %t1033, -8
  %t1035 = inttoptr i64 %t1034 to ptr
  %t1036 = load i64, ptr %t1035
  %t1037 = inttoptr i64 %t1036 to ptr
  %t1038 = musttail call fastcc i64 %t1037(i64 %t1033, i64 3, i64 %a0, i64 %a1, i64 %t1032, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1038
else344:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1043 = icmp eq i64 %argc, 3
  br i1 %t1043, label %argok357, label %arityerr356
arityerr356:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok357:
  %t1044 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1045 = call i64 @rt_char_to_integer(i64 %t1044)
  %t1046 = or i64 %t1045, 280
  %t1047 = and i64 %t1046, 7
  %t1048 = icmp eq i64 %t1047, 0
  br i1 %t1048, label %fixfast358, label %fixslow359
fixfast358:
  %t1049 = icmp eq i64 %t1045, 280
  %t1050 = select i1 %t1049, i64 257, i64 1
  br label %fixmerge360
fixslow359:
  %t1051 = call i64 @rt_num_eq(i64 %t1045, i64 280)
  br label %fixmerge360
fixmerge360:
  %t1052 = phi i64 [ %t1050, %fixfast358 ], [ %t1051, %fixslow359 ]
  %t1053 = icmp ne i64 %t1052, 1
  br i1 %t1053, label %then361, label %else362
then361:
  %t1054 = or i64 %a2, 8
  %t1055 = and i64 %t1054, 7
  %t1056 = icmp eq i64 %t1055, 0
  br i1 %t1056, label %fixfast363, label %fixslow364
fixfast363:
  %t1057 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1058 = extractvalue {i64, i1} %t1057, 0
  %t1059 = extractvalue {i64, i1} %t1057, 1
  br i1 %t1059, label %fixslow364, label %fixmerge365
fixslow364:
  %t1060 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge365
fixmerge365:
  %t1061 = phi i64 [ %t1058, %fixfast363 ], [ %t1060, %fixslow364 ]
  %t1062 = or i64 %t1061, %a1
  %t1063 = and i64 %t1062, 7
  %t1064 = icmp eq i64 %t1063, 0
  br i1 %t1064, label %fixfast366, label %fixslow367
fixfast366:
  %t1065 = icmp slt i64 %t1061, %a1
  %t1066 = select i1 %t1065, i64 257, i64 1
  br label %fixmerge368
fixslow367:
  %t1067 = call i64 @rt_lt(i64 %t1061, i64 %a1)
  br label %fixmerge368
fixmerge368:
  %t1068 = phi i64 [ %t1066, %fixfast366 ], [ %t1067, %fixslow367 ]
  %t1069 = icmp ne i64 %t1068, 1
  br i1 %t1069, label %then369, label %else370
then369:
  %t1070 = or i64 %a2, 8
  %t1071 = and i64 %t1070, 7
  %t1072 = icmp eq i64 %t1071, 0
  br i1 %t1072, label %fixfast371, label %fixslow372
fixfast371:
  %t1073 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1074 = extractvalue {i64, i1} %t1073, 0
  %t1075 = extractvalue {i64, i1} %t1073, 1
  br i1 %t1075, label %fixslow372, label %fixmerge373
fixslow372:
  %t1076 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge373
fixmerge373:
  %t1077 = phi i64 [ %t1074, %fixfast371 ], [ %t1076, %fixslow372 ]
  %t1078 = call i64 @rt_string_ref(i64 %a0, i64 %t1077)
  %t1079 = call i64 @rt_char_to_integer(i64 %t1078)
  %t1080 = or i64 %t1079, 992
  %t1081 = and i64 %t1080, 7
  %t1082 = icmp eq i64 %t1081, 0
  br i1 %t1082, label %fixfast374, label %fixslow375
fixfast374:
  %t1083 = icmp eq i64 %t1079, 992
  %t1084 = select i1 %t1083, i64 257, i64 1
  br label %fixmerge376
fixslow375:
  %t1085 = call i64 @rt_num_eq(i64 %t1079, i64 992)
  br label %fixmerge376
fixmerge376:
  %t1086 = phi i64 [ %t1084, %fixfast374 ], [ %t1085, %fixslow375 ]
  ret i64 %t1086
else370:
  ret i64 1
else362:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1091 = icmp eq i64 %argc, 5
  br i1 %t1091, label %argok378, label %arityerr377
arityerr377:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok378:
  %t1092 = or i64 %a2, 8
  %t1093 = and i64 %t1092, 7
  %t1094 = icmp eq i64 %t1093, 0
  br i1 %t1094, label %fixfast379, label %fixslow380
fixfast379:
  %t1095 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1096 = extractvalue {i64, i1} %t1095, 0
  %t1097 = extractvalue {i64, i1} %t1095, 1
  br i1 %t1097, label %fixslow380, label %fixmerge381
fixslow380:
  %t1098 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge381
fixmerge381:
  %t1099 = phi i64 [ %t1096, %fixfast379 ], [ %t1098, %fixslow380 ]
  %t1100 = or i64 %t1099, %a1
  %t1101 = and i64 %t1100, 7
  %t1102 = icmp eq i64 %t1101, 0
  br i1 %t1102, label %fixfast382, label %fixslow383
fixfast382:
  %t1103 = icmp slt i64 %t1099, %a1
  %t1104 = select i1 %t1103, i64 257, i64 1
  br label %fixmerge384
fixslow383:
  %t1105 = call i64 @rt_lt(i64 %t1099, i64 %a1)
  br label %fixmerge384
fixmerge384:
  %t1106 = phi i64 [ %t1104, %fixfast382 ], [ %t1105, %fixslow383 ]
  %t1107 = icmp ne i64 %t1106, 1
  br i1 %t1107, label %then385, label %else386
then385:
  %t1108 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1109 = call i64 @rt_char_to_integer(i64 %t1108)
  %t1110 = or i64 %a2, 8
  %t1111 = and i64 %t1110, 7
  %t1112 = icmp eq i64 %t1111, 0
  br i1 %t1112, label %fixfast387, label %fixslow388
fixfast387:
  %t1113 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1114 = extractvalue {i64, i1} %t1113, 0
  %t1115 = extractvalue {i64, i1} %t1113, 1
  br i1 %t1115, label %fixslow388, label %fixmerge389
fixslow388:
  %t1116 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge389
fixmerge389:
  %t1117 = phi i64 [ %t1114, %fixfast387 ], [ %t1116, %fixslow388 ]
  %t1118 = call i64 @rt_string_ref(i64 %a0, i64 %t1117)
  %t1119 = call i64 @rt_char_to_integer(i64 %t1118)
  %t1120 = or i64 %t1109, 992
  %t1121 = and i64 %t1120, 7
  %t1122 = icmp eq i64 %t1121, 0
  br i1 %t1122, label %fixfast390, label %fixslow391
fixfast390:
  %t1123 = icmp eq i64 %t1109, 992
  %t1124 = select i1 %t1123, i64 257, i64 1
  br label %fixmerge392
fixslow391:
  %t1125 = call i64 @rt_num_eq(i64 %t1109, i64 992)
  br label %fixmerge392
fixmerge392:
  %t1126 = phi i64 [ %t1124, %fixfast390 ], [ %t1125, %fixslow391 ]
  %t1127 = icmp ne i64 %t1126, 1
  br i1 %t1127, label %then393, label %else394
then393:
  %t1128 = or i64 %t1119, 280
  %t1129 = and i64 %t1128, 7
  %t1130 = icmp eq i64 %t1129, 0
  br i1 %t1130, label %fixfast396, label %fixslow397
fixfast396:
  %t1131 = icmp eq i64 %t1119, 280
  %t1132 = select i1 %t1131, i64 257, i64 1
  br label %fixmerge398
fixslow397:
  %t1133 = call i64 @rt_num_eq(i64 %t1119, i64 280)
  br label %fixmerge398
fixmerge398:
  %t1134 = phi i64 [ %t1132, %fixfast396 ], [ %t1133, %fixslow397 ]
  br label %merge395
else394:
  br label %merge395
merge395:
  %t1135 = phi i64 [ %t1134, %fixmerge398 ], [ 1, %else394 ]
  %t1136 = icmp ne i64 %t1135, 1
  br i1 %t1136, label %then399, label %else400
then399:
  %t1137 = or i64 %a3, 8
  %t1138 = and i64 %t1137, 7
  %t1139 = icmp eq i64 %t1138, 0
  br i1 %t1139, label %fixfast401, label %fixslow402
fixfast401:
  %t1140 = icmp eq i64 %a3, 8
  %t1141 = select i1 %t1140, i64 257, i64 1
  br label %fixmerge403
fixslow402:
  %t1142 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge403
fixmerge403:
  %t1143 = phi i64 [ %t1141, %fixfast401 ], [ %t1142, %fixslow402 ]
  %t1144 = icmp ne i64 %t1143, 1
  br i1 %t1144, label %then404, label %else405
then404:
  %t1145 = or i64 %a2, 16
  %t1146 = and i64 %t1145, 7
  %t1147 = icmp eq i64 %t1146, 0
  br i1 %t1147, label %fixfast406, label %fixslow407
fixfast406:
  %t1148 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1149 = extractvalue {i64, i1} %t1148, 0
  %t1150 = extractvalue {i64, i1} %t1148, 1
  br i1 %t1150, label %fixslow407, label %fixmerge408
fixslow407:
  %t1151 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge408
fixmerge408:
  %t1152 = phi i64 [ %t1149, %fixfast406 ], [ %t1151, %fixslow407 ]
  ret i64 %t1152
else405:
  %t1153 = or i64 %a2, 16
  %t1154 = and i64 %t1153, 7
  %t1155 = icmp eq i64 %t1154, 0
  br i1 %t1155, label %fixfast409, label %fixslow410
fixfast409:
  %t1156 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1157 = extractvalue {i64, i1} %t1156, 0
  %t1158 = extractvalue {i64, i1} %t1156, 1
  br i1 %t1158, label %fixslow410, label %fixmerge411
fixslow410:
  %t1159 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge411
fixmerge411:
  %t1160 = phi i64 [ %t1157, %fixfast409 ], [ %t1159, %fixslow410 ]
  %t1161 = or i64 %a3, 8
  %t1162 = and i64 %t1161, 7
  %t1163 = icmp eq i64 %t1162, 0
  br i1 %t1163, label %fixfast412, label %fixslow413
fixfast412:
  %t1164 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1165 = extractvalue {i64, i1} %t1164, 0
  %t1166 = extractvalue {i64, i1} %t1164, 1
  br i1 %t1166, label %fixslow413, label %fixmerge414
fixslow413:
  %t1167 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge414
fixmerge414:
  %t1168 = phi i64 [ %t1165, %fixfast412 ], [ %t1167, %fixslow413 ]
  %t1169 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1169)
  %t1170 = and i64 %t1169, -8
  %t1171 = inttoptr i64 %t1170 to ptr
  %t1172 = load i64, ptr %t1171
  %t1173 = inttoptr i64 %t1172 to ptr
  %t1174 = musttail call fastcc i64 %t1173(i64 %t1169, i64 5, i64 %a0, i64 %a1, i64 %t1160, i64 %t1168, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1174
else400:
  %t1175 = or i64 %t1109, 280
  %t1176 = and i64 %t1175, 7
  %t1177 = icmp eq i64 %t1176, 0
  br i1 %t1177, label %fixfast415, label %fixslow416
fixfast415:
  %t1178 = icmp eq i64 %t1109, 280
  %t1179 = select i1 %t1178, i64 257, i64 1
  br label %fixmerge417
fixslow416:
  %t1180 = call i64 @rt_num_eq(i64 %t1109, i64 280)
  br label %fixmerge417
fixmerge417:
  %t1181 = phi i64 [ %t1179, %fixfast415 ], [ %t1180, %fixslow416 ]
  %t1182 = icmp ne i64 %t1181, 1
  br i1 %t1182, label %then418, label %else419
then418:
  %t1183 = or i64 %t1119, 992
  %t1184 = and i64 %t1183, 7
  %t1185 = icmp eq i64 %t1184, 0
  br i1 %t1185, label %fixfast421, label %fixslow422
fixfast421:
  %t1186 = icmp eq i64 %t1119, 992
  %t1187 = select i1 %t1186, i64 257, i64 1
  br label %fixmerge423
fixslow422:
  %t1188 = call i64 @rt_num_eq(i64 %t1119, i64 992)
  br label %fixmerge423
fixmerge423:
  %t1189 = phi i64 [ %t1187, %fixfast421 ], [ %t1188, %fixslow422 ]
  br label %merge420
else419:
  br label %merge420
merge420:
  %t1190 = phi i64 [ %t1189, %fixmerge423 ], [ 1, %else419 ]
  %t1191 = icmp ne i64 %t1190, 1
  br i1 %t1191, label %then424, label %else425
then424:
  %t1192 = or i64 %a2, 16
  %t1193 = and i64 %t1192, 7
  %t1194 = icmp eq i64 %t1193, 0
  br i1 %t1194, label %fixfast426, label %fixslow427
fixfast426:
  %t1195 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1196 = extractvalue {i64, i1} %t1195, 0
  %t1197 = extractvalue {i64, i1} %t1195, 1
  br i1 %t1197, label %fixslow427, label %fixmerge428
fixslow427:
  %t1198 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge428
fixmerge428:
  %t1199 = phi i64 [ %t1196, %fixfast426 ], [ %t1198, %fixslow427 ]
  %t1200 = or i64 %a3, 8
  %t1201 = and i64 %t1200, 7
  %t1202 = icmp eq i64 %t1201, 0
  br i1 %t1202, label %fixfast429, label %fixslow430
fixfast429:
  %t1203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1204 = extractvalue {i64, i1} %t1203, 0
  %t1205 = extractvalue {i64, i1} %t1203, 1
  br i1 %t1205, label %fixslow430, label %fixmerge431
fixslow430:
  %t1206 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge431
fixmerge431:
  %t1207 = phi i64 [ %t1204, %fixfast429 ], [ %t1206, %fixslow430 ]
  %t1208 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1208)
  %t1209 = and i64 %t1208, -8
  %t1210 = inttoptr i64 %t1209 to ptr
  %t1211 = load i64, ptr %t1210
  %t1212 = inttoptr i64 %t1211 to ptr
  %t1213 = musttail call fastcc i64 %t1212(i64 %t1208, i64 5, i64 %a0, i64 %a1, i64 %t1199, i64 %t1207, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1213
else425:
  %t1214 = or i64 %a2, 8
  %t1215 = and i64 %t1214, 7
  %t1216 = icmp eq i64 %t1215, 0
  br i1 %t1216, label %fixfast432, label %fixslow433
fixfast432:
  %t1217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1218 = extractvalue {i64, i1} %t1217, 0
  %t1219 = extractvalue {i64, i1} %t1217, 1
  br i1 %t1219, label %fixslow433, label %fixmerge434
fixslow433:
  %t1220 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge434
fixmerge434:
  %t1221 = phi i64 [ %t1218, %fixfast432 ], [ %t1220, %fixslow433 ]
  %t1222 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1222)
  %t1223 = and i64 %t1222, -8
  %t1224 = inttoptr i64 %t1223 to ptr
  %t1225 = load i64, ptr %t1224
  %t1226 = inttoptr i64 %t1225 to ptr
  %t1227 = musttail call fastcc i64 %t1226(i64 %t1222, i64 5, i64 %a0, i64 %a1, i64 %t1221, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1227
else386:
  %t1228 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1228)
  %t1229 = and i64 %t1228, -8
  %t1230 = inttoptr i64 %t1229 to ptr
  %t1231 = load i64, ptr %t1230
  %t1232 = inttoptr i64 %t1231 to ptr
  %t1233 = musttail call fastcc i64 %t1232(i64 %t1228, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1233
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1238 = icmp eq i64 %argc, 4
  br i1 %t1238, label %argok436, label %arityerr435
arityerr435:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok436:
  %t1239 = or i64 0, %a2
  %t1240 = and i64 %t1239, 7
  %t1241 = icmp eq i64 %t1240, 0
  br i1 %t1241, label %fixfast437, label %fixslow438
fixfast437:
  %t1242 = icmp slt i64 0, %a2
  %t1243 = select i1 %t1242, i64 257, i64 1
  br label %fixmerge439
fixslow438:
  %t1244 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge439
fixmerge439:
  %t1245 = phi i64 [ %t1243, %fixfast437 ], [ %t1244, %fixslow438 ]
  %t1246 = icmp ne i64 %t1245, 1
  br i1 %t1246, label %then440, label %else441
then440:
  br label %merge442
else441:
  %t1247 = or i64 0, %a2
  %t1248 = and i64 %t1247, 7
  %t1249 = icmp eq i64 %t1248, 0
  br i1 %t1249, label %fixfast443, label %fixslow444
fixfast443:
  %t1250 = icmp eq i64 0, %a2
  %t1251 = select i1 %t1250, i64 257, i64 1
  br label %fixmerge445
fixslow444:
  %t1252 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge445
fixmerge445:
  %t1253 = phi i64 [ %t1251, %fixfast443 ], [ %t1252, %fixslow444 ]
  br label %merge442
merge442:
  %t1254 = phi i64 [ 257, %then440 ], [ %t1253, %fixmerge445 ]
  %t1255 = icmp ne i64 %t1254, 1
  br i1 %t1255, label %then446, label %else447
then446:
  %t1256 = or i64 %a2, %a1
  %t1257 = and i64 %t1256, 7
  %t1258 = icmp eq i64 %t1257, 0
  br i1 %t1258, label %fixfast449, label %fixslow450
fixfast449:
  %t1259 = icmp slt i64 %a2, %a1
  %t1260 = select i1 %t1259, i64 257, i64 1
  br label %fixmerge451
fixslow450:
  %t1261 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge451
fixmerge451:
  %t1262 = phi i64 [ %t1260, %fixfast449 ], [ %t1261, %fixslow450 ]
  br label %merge448
else447:
  br label %merge448
merge448:
  %t1263 = phi i64 [ %t1262, %fixmerge451 ], [ 1, %else447 ]
  %t1264 = icmp ne i64 %t1263, 1
  br i1 %t1264, label %then452, label %else453
then452:
  %t1265 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1266 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1266)
  %t1267 = and i64 %t1266, -8
  %t1268 = inttoptr i64 %t1267 to ptr
  %t1269 = load i64, ptr %t1268
  %t1270 = inttoptr i64 %t1269 to ptr
  %t1271 = call fastcc i64%t1270(i64 %t1266, i64 1, i64 %t1265, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1272 = icmp ne i64 %t1271, 1
  br i1 %t1272, label %then454, label %else455
then454:
  %t1273 = or i64 %a2, 8
  %t1274 = and i64 %t1273, 7
  %t1275 = icmp eq i64 %t1274, 0
  br i1 %t1275, label %fixfast456, label %fixslow457
fixfast456:
  %t1276 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1277 = extractvalue {i64, i1} %t1276, 0
  %t1278 = extractvalue {i64, i1} %t1276, 1
  br i1 %t1278, label %fixslow457, label %fixmerge458
fixslow457:
  %t1279 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge458
fixmerge458:
  %t1280 = phi i64 [ %t1277, %fixfast456 ], [ %t1279, %fixslow457 ]
  %t1281 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1281)
  %t1282 = and i64 %t1281, -8
  %t1283 = inttoptr i64 %t1282 to ptr
  %t1284 = load i64, ptr %t1283
  %t1285 = inttoptr i64 %t1284 to ptr
  %t1286 = musttail call fastcc i64 %t1285(i64 %t1281, i64 4, i64 %a0, i64 %a1, i64 %t1280, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1286
else455:
  %t1287 = call i64 @rt_char_to_integer(i64 %t1265)
  %t1288 = or i64 %t1287, 472
  %t1289 = and i64 %t1288, 7
  %t1290 = icmp eq i64 %t1289, 0
  br i1 %t1290, label %fixfast459, label %fixslow460
fixfast459:
  %t1291 = icmp eq i64 %t1287, 472
  %t1292 = select i1 %t1291, i64 257, i64 1
  br label %fixmerge461
fixslow460:
  %t1293 = call i64 @rt_num_eq(i64 %t1287, i64 472)
  br label %fixmerge461
fixmerge461:
  %t1294 = phi i64 [ %t1292, %fixfast459 ], [ %t1293, %fixslow460 ]
  %t1295 = icmp ne i64 %t1294, 1
  br i1 %t1295, label %then462, label %else463
then462:
  %t1296 = or i64 %a2, 8
  %t1297 = and i64 %t1296, 7
  %t1298 = icmp eq i64 %t1297, 0
  br i1 %t1298, label %fixfast464, label %fixslow465
fixfast464:
  %t1299 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1300 = extractvalue {i64, i1} %t1299, 0
  %t1301 = extractvalue {i64, i1} %t1299, 1
  br i1 %t1301, label %fixslow465, label %fixmerge466
fixslow465:
  %t1302 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge466
fixmerge466:
  %t1303 = phi i64 [ %t1300, %fixfast464 ], [ %t1302, %fixslow465 ]
  %t1304 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1304)
  %t1305 = and i64 %t1304, -8
  %t1306 = inttoptr i64 %t1305 to ptr
  %t1307 = load i64, ptr %t1306
  %t1308 = inttoptr i64 %t1307 to ptr
  %t1309 = call fastcc i64%t1308(i64 %t1304, i64 3, i64 %a0, i64 %a1, i64 %t1303, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1310 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1310)
  %t1311 = and i64 %t1310, -8
  %t1312 = inttoptr i64 %t1311 to ptr
  %t1313 = load i64, ptr %t1312
  %t1314 = inttoptr i64 %t1313 to ptr
  %t1315 = musttail call fastcc i64 %t1314(i64 %t1310, i64 4, i64 %a0, i64 %a1, i64 %t1309, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1315
else463:
  %t1316 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1316)
  %t1317 = and i64 %t1316, -8
  %t1318 = inttoptr i64 %t1317 to ptr
  %t1319 = load i64, ptr %t1318
  %t1320 = inttoptr i64 %t1319 to ptr
  %t1321 = call fastcc i64%t1320(i64 %t1316, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1322 = icmp ne i64 %t1321, 1
  br i1 %t1322, label %then467, label %else468
then467:
  %t1323 = or i64 %a2, 16
  %t1324 = and i64 %t1323, 7
  %t1325 = icmp eq i64 %t1324, 0
  br i1 %t1325, label %fixfast469, label %fixslow470
fixfast469:
  %t1326 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1327 = extractvalue {i64, i1} %t1326, 0
  %t1328 = extractvalue {i64, i1} %t1326, 1
  br i1 %t1328, label %fixslow470, label %fixmerge471
fixslow470:
  %t1329 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge471
fixmerge471:
  %t1330 = phi i64 [ %t1327, %fixfast469 ], [ %t1329, %fixslow470 ]
  %t1331 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1331)
  %t1332 = and i64 %t1331, -8
  %t1333 = inttoptr i64 %t1332 to ptr
  %t1334 = load i64, ptr %t1333
  %t1335 = inttoptr i64 %t1334 to ptr
  %t1336 = call fastcc i64%t1335(i64 %t1331, i64 5, i64 %a0, i64 %a1, i64 %t1330, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1337 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1337)
  %t1338 = and i64 %t1337, -8
  %t1339 = inttoptr i64 %t1338 to ptr
  %t1340 = load i64, ptr %t1339
  %t1341 = inttoptr i64 %t1340 to ptr
  %t1342 = call fastcc i64%t1341(i64 %t1337, i64 1, i64 %t1336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1343 = icmp ne i64 %t1342, 1
  br i1 %t1343, label %then472, label %else473
then472:
  ret i64 %t1336
else473:
  %t1344 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1344)
  %t1345 = and i64 %t1344, -8
  %t1346 = inttoptr i64 %t1345 to ptr
  %t1347 = load i64, ptr %t1346
  %t1348 = inttoptr i64 %t1347 to ptr
  %t1349 = musttail call fastcc i64 %t1348(i64 %t1344, i64 4, i64 %a0, i64 %a1, i64 %t1336, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1349
else468:
  %t1350 = call i64 @rt_make_string(ptr @.str.lit.0, i64 11)
  %t1351 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1351)
  %t1352 = and i64 %t1351, -8
  %t1353 = inttoptr i64 %t1352 to ptr
  %t1354 = load i64, ptr %t1353
  %t1355 = inttoptr i64 %t1354 to ptr
  %t1356 = call fastcc i64%t1355(i64 %t1351, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1350, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1357 = icmp ne i64 %t1356, 1
  br i1 %t1357, label %then474, label %else475
then474:
  %t1358 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1358)
  %t1359 = and i64 %t1358, -8
  %t1360 = inttoptr i64 %t1359 to ptr
  %t1361 = load i64, ptr %t1360
  %t1362 = inttoptr i64 %t1361 to ptr
  %t1363 = call fastcc i64%t1362(i64 %t1358, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1364 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1364)
  %t1365 = and i64 %t1364, -8
  %t1366 = inttoptr i64 %t1365 to ptr
  %t1367 = load i64, ptr %t1366
  %t1368 = inttoptr i64 %t1367 to ptr
  %t1369 = musttail call fastcc i64 %t1368(i64 %t1364, i64 4, i64 %a0, i64 %a1, i64 %t1356, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1369
else475:
  %t1370 = call i64 @rt_make_string(ptr @.str.lit.1, i64 14)
  %t1371 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1371)
  %t1372 = and i64 %t1371, -8
  %t1373 = inttoptr i64 %t1372 to ptr
  %t1374 = load i64, ptr %t1373
  %t1375 = inttoptr i64 %t1374 to ptr
  %t1376 = call fastcc i64%t1375(i64 %t1371, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1370, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1377 = icmp ne i64 %t1376, 1
  br i1 %t1377, label %then476, label %else477
then476:
  %t1378 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1378)
  %t1379 = and i64 %t1378, -8
  %t1380 = inttoptr i64 %t1379 to ptr
  %t1381 = load i64, ptr %t1380
  %t1382 = inttoptr i64 %t1381 to ptr
  %t1383 = call fastcc i64%t1382(i64 %t1378, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1384 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1384)
  %t1385 = and i64 %t1384, -8
  %t1386 = inttoptr i64 %t1385 to ptr
  %t1387 = load i64, ptr %t1386
  %t1388 = inttoptr i64 %t1387 to ptr
  %t1389 = musttail call fastcc i64 %t1388(i64 %t1384, i64 4, i64 %a0, i64 %a1, i64 %t1376, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1389
else477:
  ret i64 %a2
else453:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1394 = icmp eq i64 %argc, 3
  br i1 %t1394, label %argok479, label %arityerr478
arityerr478:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok479:
  %t1395 = or i64 %a2, %a1
  %t1396 = and i64 %t1395, 7
  %t1397 = icmp eq i64 %t1396, 0
  br i1 %t1397, label %fixfast480, label %fixslow481
fixfast480:
  %t1398 = icmp slt i64 %a2, %a1
  %t1399 = select i1 %t1398, i64 257, i64 1
  br label %fixmerge482
fixslow481:
  %t1400 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge482
fixmerge482:
  %t1401 = phi i64 [ %t1399, %fixfast480 ], [ %t1400, %fixslow481 ]
  %t1402 = icmp ne i64 %t1401, 1
  br i1 %t1402, label %then483, label %else484
then483:
  %t1403 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1404 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1404)
  %t1405 = and i64 %t1404, -8
  %t1406 = inttoptr i64 %t1405 to ptr
  %t1407 = load i64, ptr %t1406
  %t1408 = inttoptr i64 %t1407 to ptr
  %t1409 = call fastcc i64%t1408(i64 %t1404, i64 1, i64 %t1403, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1410 = icmp ne i64 %t1409, 1
  br i1 %t1410, label %then485, label %else486
then485:
  ret i64 %a2
else486:
  %t1411 = or i64 %a2, 8
  %t1412 = and i64 %t1411, 7
  %t1413 = icmp eq i64 %t1412, 0
  br i1 %t1413, label %fixfast487, label %fixslow488
fixfast487:
  %t1414 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1415 = extractvalue {i64, i1} %t1414, 0
  %t1416 = extractvalue {i64, i1} %t1414, 1
  br i1 %t1416, label %fixslow488, label %fixmerge489
fixslow488:
  %t1417 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge489
fixmerge489:
  %t1418 = phi i64 [ %t1415, %fixfast487 ], [ %t1417, %fixslow488 ]
  %t1419 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1419)
  %t1420 = and i64 %t1419, -8
  %t1421 = inttoptr i64 %t1420 to ptr
  %t1422 = load i64, ptr %t1421
  %t1423 = inttoptr i64 %t1422 to ptr
  %t1424 = musttail call fastcc i64 %t1423(i64 %t1419, i64 3, i64 %a0, i64 %a1, i64 %t1418, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1424
else484:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1429 = icmp eq i64 %argc, 3
  br i1 %t1429, label %argok491, label %arityerr490
arityerr490:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok491:
  %t1430 = or i64 %a1, %a2
  %t1431 = and i64 %t1430, 7
  %t1432 = icmp eq i64 %t1431, 0
  br i1 %t1432, label %fixfast492, label %fixslow493
fixfast492:
  %t1433 = icmp slt i64 %a1, %a2
  %t1434 = select i1 %t1433, i64 257, i64 1
  br label %fixmerge494
fixslow493:
  %t1435 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge494
fixmerge494:
  %t1436 = phi i64 [ %t1434, %fixfast492 ], [ %t1435, %fixslow493 ]
  %t1437 = icmp ne i64 %t1436, 1
  br i1 %t1437, label %then495, label %else496
then495:
  %t1438 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1439 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1439)
  %t1440 = and i64 %t1439, -8
  %t1441 = inttoptr i64 %t1440 to ptr
  %t1442 = load i64, ptr %t1441
  %t1443 = inttoptr i64 %t1442 to ptr
  %t1444 = call fastcc i64%t1443(i64 %t1439, i64 1, i64 %t1438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1445 = icmp ne i64 %t1444, 1
  br i1 %t1445, label %then497, label %else498
then497:
  %t1446 = or i64 %a1, 8
  %t1447 = and i64 %t1446, 7
  %t1448 = icmp eq i64 %t1447, 0
  br i1 %t1448, label %fixfast499, label %fixslow500
fixfast499:
  %t1449 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1450 = extractvalue {i64, i1} %t1449, 0
  %t1451 = extractvalue {i64, i1} %t1449, 1
  br i1 %t1451, label %fixslow500, label %fixmerge501
fixslow500:
  %t1452 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge501
fixmerge501:
  %t1453 = phi i64 [ %t1450, %fixfast499 ], [ %t1452, %fixslow500 ]
  %t1454 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1454)
  %t1455 = and i64 %t1454, -8
  %t1456 = inttoptr i64 %t1455 to ptr
  %t1457 = load i64, ptr %t1456
  %t1458 = inttoptr i64 %t1457 to ptr
  %t1459 = musttail call fastcc i64 %t1458(i64 %t1454, i64 3, i64 %a0, i64 %t1453, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1459
else498:
  ret i64 1
else496:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1464 = icmp eq i64 %argc, 1
  br i1 %t1464, label %argok503, label %arityerr502
arityerr502:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok503:
  %t1465 = call i64 @rt_string_length(i64 %a0)
  %t1466 = or i64 0, %t1465
  %t1467 = and i64 %t1466, 7
  %t1468 = icmp eq i64 %t1467, 0
  br i1 %t1468, label %fixfast504, label %fixslow505
fixfast504:
  %t1469 = icmp slt i64 0, %t1465
  %t1470 = select i1 %t1469, i64 257, i64 1
  br label %fixmerge506
fixslow505:
  %t1471 = call i64 @rt_lt(i64 0, i64 %t1465)
  br label %fixmerge506
fixmerge506:
  %t1472 = phi i64 [ %t1470, %fixfast504 ], [ %t1471, %fixslow505 ]
  %t1473 = icmp ne i64 %t1472, 1
  br i1 %t1473, label %then507, label %else508
then507:
  %t1474 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1475 = call i64 @rt_char_to_integer(i64 %t1474)
  %t1476 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1477 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1477)
  %t1478 = and i64 %t1477, -8
  %t1479 = inttoptr i64 %t1478 to ptr
  %t1480 = load i64, ptr %t1479
  %t1481 = inttoptr i64 %t1480 to ptr
  %t1482 = call fastcc i64%t1481(i64 %t1477, i64 1, i64 %t1476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1483 = icmp ne i64 %t1482, 1
  br i1 %t1483, label %then509, label %else510
then509:
  %t1484 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1484)
  %t1485 = and i64 %t1484, -8
  %t1486 = inttoptr i64 %t1485 to ptr
  %t1487 = load i64, ptr %t1486
  %t1488 = inttoptr i64 %t1487 to ptr
  %t1489 = musttail call fastcc i64 %t1488(i64 %t1484, i64 3, i64 %a0, i64 0, i64 %t1465, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1489
else510:
  %t1490 = or i64 %t1475, 360
  %t1491 = and i64 %t1490, 7
  %t1492 = icmp eq i64 %t1491, 0
  br i1 %t1492, label %fixfast511, label %fixslow512
fixfast511:
  %t1493 = icmp eq i64 %t1475, 360
  %t1494 = select i1 %t1493, i64 257, i64 1
  br label %fixmerge513
fixslow512:
  %t1495 = call i64 @rt_num_eq(i64 %t1475, i64 360)
  br label %fixmerge513
fixmerge513:
  %t1496 = phi i64 [ %t1494, %fixfast511 ], [ %t1495, %fixslow512 ]
  %t1497 = icmp ne i64 %t1496, 1
  br i1 %t1497, label %then514, label %else515
then514:
  br label %merge516
else515:
  %t1498 = or i64 %t1475, 344
  %t1499 = and i64 %t1498, 7
  %t1500 = icmp eq i64 %t1499, 0
  br i1 %t1500, label %fixfast517, label %fixslow518
fixfast517:
  %t1501 = icmp eq i64 %t1475, 344
  %t1502 = select i1 %t1501, i64 257, i64 1
  br label %fixmerge519
fixslow518:
  %t1503 = call i64 @rt_num_eq(i64 %t1475, i64 344)
  br label %fixmerge519
fixmerge519:
  %t1504 = phi i64 [ %t1502, %fixfast517 ], [ %t1503, %fixslow518 ]
  br label %merge516
merge516:
  %t1505 = phi i64 [ %t1496, %then514 ], [ %t1504, %fixmerge519 ]
  %t1506 = icmp ne i64 %t1505, 1
  br i1 %t1506, label %then520, label %else521
then520:
  %t1507 = or i64 8, %t1465
  %t1508 = and i64 %t1507, 7
  %t1509 = icmp eq i64 %t1508, 0
  br i1 %t1509, label %fixfast522, label %fixslow523
fixfast522:
  %t1510 = icmp slt i64 8, %t1465
  %t1511 = select i1 %t1510, i64 257, i64 1
  br label %fixmerge524
fixslow523:
  %t1512 = call i64 @rt_lt(i64 8, i64 %t1465)
  br label %fixmerge524
fixmerge524:
  %t1513 = phi i64 [ %t1511, %fixfast522 ], [ %t1512, %fixslow523 ]
  %t1514 = icmp ne i64 %t1513, 1
  br i1 %t1514, label %then525, label %else526
then525:
  %t1515 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1515)
  %t1516 = and i64 %t1515, -8
  %t1517 = inttoptr i64 %t1516 to ptr
  %t1518 = load i64, ptr %t1517
  %t1519 = inttoptr i64 %t1518 to ptr
  %t1520 = musttail call fastcc i64 %t1519(i64 %t1515, i64 3, i64 %a0, i64 8, i64 %t1465, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1520
else526:
  ret i64 1
else521:
  ret i64 1
else508:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1525 = icmp eq i64 %argc, 4
  br i1 %t1525, label %argok528, label %arityerr527
arityerr527:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok528:
  %t1526 = or i64 %a1, %a2
  %t1527 = and i64 %t1526, 7
  %t1528 = icmp eq i64 %t1527, 0
  br i1 %t1528, label %fixfast529, label %fixslow530
fixfast529:
  %t1529 = icmp slt i64 %a1, %a2
  %t1530 = select i1 %t1529, i64 257, i64 1
  br label %fixmerge531
fixslow530:
  %t1531 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge531
fixmerge531:
  %t1532 = phi i64 [ %t1530, %fixfast529 ], [ %t1531, %fixslow530 ]
  %t1533 = icmp ne i64 %t1532, 1
  br i1 %t1533, label %then532, label %else533
then532:
  %t1534 = or i64 %a1, 8
  %t1535 = and i64 %t1534, 7
  %t1536 = icmp eq i64 %t1535, 0
  br i1 %t1536, label %fixfast534, label %fixslow535
fixfast534:
  %t1537 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1538 = extractvalue {i64, i1} %t1537, 0
  %t1539 = extractvalue {i64, i1} %t1537, 1
  br i1 %t1539, label %fixslow535, label %fixmerge536
fixslow535:
  %t1540 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge536
fixmerge536:
  %t1541 = phi i64 [ %t1538, %fixfast534 ], [ %t1540, %fixslow535 ]
  %t1542 = or i64 %a3, 80
  %t1543 = and i64 %t1542, 7
  %t1544 = icmp eq i64 %t1543, 0
  br i1 %t1544, label %fixfast537, label %fixslow538
fixfast537:
  %t1545 = ashr i64 %a3, 3
  %t1546 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1545, i64 80)
  %t1547 = extractvalue {i64, i1} %t1546, 0
  %t1548 = extractvalue {i64, i1} %t1546, 1
  br i1 %t1548, label %fixslow538, label %fixmerge539
fixslow538:
  %t1549 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge539
fixmerge539:
  %t1550 = phi i64 [ %t1547, %fixfast537 ], [ %t1549, %fixslow538 ]
  %t1551 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1552 = call i64 @rt_char_to_integer(i64 %t1551)
  %t1553 = or i64 %t1552, 384
  %t1554 = and i64 %t1553, 7
  %t1555 = icmp eq i64 %t1554, 0
  br i1 %t1555, label %fixfast540, label %fixslow541
fixfast540:
  %t1556 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1552, i64 384)
  %t1557 = extractvalue {i64, i1} %t1556, 0
  %t1558 = extractvalue {i64, i1} %t1556, 1
  br i1 %t1558, label %fixslow541, label %fixmerge542
fixslow541:
  %t1559 = call i64 @rt_sub(i64 %t1552, i64 384)
  br label %fixmerge542
fixmerge542:
  %t1560 = phi i64 [ %t1557, %fixfast540 ], [ %t1559, %fixslow541 ]
  %t1561 = or i64 %t1550, %t1560
  %t1562 = and i64 %t1561, 7
  %t1563 = icmp eq i64 %t1562, 0
  br i1 %t1563, label %fixfast543, label %fixslow544
fixfast543:
  %t1564 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1550, i64 %t1560)
  %t1565 = extractvalue {i64, i1} %t1564, 0
  %t1566 = extractvalue {i64, i1} %t1564, 1
  br i1 %t1566, label %fixslow544, label %fixmerge545
fixslow544:
  %t1567 = call i64 @rt_add(i64 %t1550, i64 %t1560)
  br label %fixmerge545
fixmerge545:
  %t1568 = phi i64 [ %t1565, %fixfast543 ], [ %t1567, %fixslow544 ]
  %t1569 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1569)
  %t1570 = and i64 %t1569, -8
  %t1571 = inttoptr i64 %t1570 to ptr
  %t1572 = load i64, ptr %t1571
  %t1573 = inttoptr i64 %t1572 to ptr
  %t1574 = musttail call fastcc i64 %t1573(i64 %t1569, i64 4, i64 %a0, i64 %t1541, i64 %a2, i64 %t1568, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1574
else533:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1579 = icmp eq i64 %argc, 4
  br i1 %t1579, label %argok547, label %arityerr546
arityerr546:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok547:
  %t1580 = or i64 %a1, %a2
  %t1581 = and i64 %t1580, 7
  %t1582 = icmp eq i64 %t1581, 0
  br i1 %t1582, label %fixfast548, label %fixslow549
fixfast548:
  %t1583 = icmp slt i64 %a1, %a2
  %t1584 = select i1 %t1583, i64 257, i64 1
  br label %fixmerge550
fixslow549:
  %t1585 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge550
fixmerge550:
  %t1586 = phi i64 [ %t1584, %fixfast548 ], [ %t1585, %fixslow549 ]
  %t1587 = icmp ne i64 %t1586, 1
  br i1 %t1587, label %then551, label %else552
then551:
  %t1588 = or i64 %a1, 8
  %t1589 = and i64 %t1588, 7
  %t1590 = icmp eq i64 %t1589, 0
  br i1 %t1590, label %fixfast553, label %fixslow554
fixfast553:
  %t1591 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1592 = extractvalue {i64, i1} %t1591, 0
  %t1593 = extractvalue {i64, i1} %t1591, 1
  br i1 %t1593, label %fixslow554, label %fixmerge555
fixslow554:
  %t1594 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge555
fixmerge555:
  %t1595 = phi i64 [ %t1592, %fixfast553 ], [ %t1594, %fixslow554 ]
  %t1596 = or i64 %a3, 80
  %t1597 = and i64 %t1596, 7
  %t1598 = icmp eq i64 %t1597, 0
  br i1 %t1598, label %fixfast556, label %fixslow557
fixfast556:
  %t1599 = ashr i64 %a3, 3
  %t1600 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1599, i64 80)
  %t1601 = extractvalue {i64, i1} %t1600, 0
  %t1602 = extractvalue {i64, i1} %t1600, 1
  br i1 %t1602, label %fixslow557, label %fixmerge558
fixslow557:
  %t1603 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge558
fixmerge558:
  %t1604 = phi i64 [ %t1601, %fixfast556 ], [ %t1603, %fixslow557 ]
  %t1605 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1606 = call i64 @rt_char_to_integer(i64 %t1605)
  %t1607 = or i64 %t1606, 384
  %t1608 = and i64 %t1607, 7
  %t1609 = icmp eq i64 %t1608, 0
  br i1 %t1609, label %fixfast559, label %fixslow560
fixfast559:
  %t1610 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1606, i64 384)
  %t1611 = extractvalue {i64, i1} %t1610, 0
  %t1612 = extractvalue {i64, i1} %t1610, 1
  br i1 %t1612, label %fixslow560, label %fixmerge561
fixslow560:
  %t1613 = call i64 @rt_sub(i64 %t1606, i64 384)
  br label %fixmerge561
fixmerge561:
  %t1614 = phi i64 [ %t1611, %fixfast559 ], [ %t1613, %fixslow560 ]
  %t1615 = or i64 %t1604, %t1614
  %t1616 = and i64 %t1615, 7
  %t1617 = icmp eq i64 %t1616, 0
  br i1 %t1617, label %fixfast562, label %fixslow563
fixfast562:
  %t1618 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1604, i64 %t1614)
  %t1619 = extractvalue {i64, i1} %t1618, 0
  %t1620 = extractvalue {i64, i1} %t1618, 1
  br i1 %t1620, label %fixslow563, label %fixmerge564
fixslow563:
  %t1621 = call i64 @rt_sub(i64 %t1604, i64 %t1614)
  br label %fixmerge564
fixmerge564:
  %t1622 = phi i64 [ %t1619, %fixfast562 ], [ %t1621, %fixslow563 ]
  %t1623 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1623)
  %t1624 = and i64 %t1623, -8
  %t1625 = inttoptr i64 %t1624 to ptr
  %t1626 = load i64, ptr %t1625
  %t1627 = inttoptr i64 %t1626 to ptr
  %t1628 = musttail call fastcc i64 %t1627(i64 %t1623, i64 4, i64 %a0, i64 %t1595, i64 %a2, i64 %t1622, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1628
else552:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1633 = icmp eq i64 %argc, 1
  br i1 %t1633, label %argok566, label %arityerr565
arityerr565:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok566:
  %t1634 = call i64 @rt_string_length(i64 %a0)
  %t1635 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1636 = call i64 @rt_char_to_integer(i64 %t1635)
  %t1637 = or i64 %t1636, 360
  %t1638 = and i64 %t1637, 7
  %t1639 = icmp eq i64 %t1638, 0
  br i1 %t1639, label %fixfast567, label %fixslow568
fixfast567:
  %t1640 = icmp eq i64 %t1636, 360
  %t1641 = select i1 %t1640, i64 257, i64 1
  br label %fixmerge569
fixslow568:
  %t1642 = call i64 @rt_num_eq(i64 %t1636, i64 360)
  br label %fixmerge569
fixmerge569:
  %t1643 = phi i64 [ %t1641, %fixfast567 ], [ %t1642, %fixslow568 ]
  %t1644 = icmp ne i64 %t1643, 1
  br i1 %t1644, label %then570, label %else571
then570:
  %t1645 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1645)
  %t1646 = and i64 %t1645, -8
  %t1647 = inttoptr i64 %t1646 to ptr
  %t1648 = load i64, ptr %t1647
  %t1649 = inttoptr i64 %t1648 to ptr
  %t1650 = musttail call fastcc i64 %t1649(i64 %t1645, i64 4, i64 %a0, i64 8, i64 %t1634, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1650
else571:
  %t1651 = or i64 %t1636, 344
  %t1652 = and i64 %t1651, 7
  %t1653 = icmp eq i64 %t1652, 0
  br i1 %t1653, label %fixfast572, label %fixslow573
fixfast572:
  %t1654 = icmp eq i64 %t1636, 344
  %t1655 = select i1 %t1654, i64 257, i64 1
  br label %fixmerge574
fixslow573:
  %t1656 = call i64 @rt_num_eq(i64 %t1636, i64 344)
  br label %fixmerge574
fixmerge574:
  %t1657 = phi i64 [ %t1655, %fixfast572 ], [ %t1656, %fixslow573 ]
  %t1658 = icmp ne i64 %t1657, 1
  br i1 %t1658, label %then575, label %else576
then575:
  %t1659 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1659)
  %t1660 = and i64 %t1659, -8
  %t1661 = inttoptr i64 %t1660 to ptr
  %t1662 = load i64, ptr %t1661
  %t1663 = inttoptr i64 %t1662 to ptr
  %t1664 = musttail call fastcc i64 %t1663(i64 %t1659, i64 4, i64 %a0, i64 8, i64 %t1634, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1664
else576:
  %t1665 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1665)
  %t1666 = and i64 %t1665, -8
  %t1667 = inttoptr i64 %t1666 to ptr
  %t1668 = load i64, ptr %t1667
  %t1669 = inttoptr i64 %t1668 to ptr
  %t1670 = musttail call fastcc i64 %t1669(i64 %t1665, i64 4, i64 %a0, i64 0, i64 %t1634, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1670
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1675 = icmp eq i64 %argc, 1
  br i1 %t1675, label %argok578, label %arityerr577
arityerr577:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok578:
  %t1676 = call i64 @rt_char_to_integer(i64 %a0)
  %t1677 = or i64 %t1676, 368
  %t1678 = and i64 %t1677, 7
  %t1679 = icmp eq i64 %t1678, 0
  br i1 %t1679, label %fixfast579, label %fixslow580
fixfast579:
  %t1680 = icmp eq i64 %t1676, 368
  %t1681 = select i1 %t1680, i64 257, i64 1
  br label %fixmerge581
fixslow580:
  %t1682 = call i64 @rt_num_eq(i64 %t1676, i64 368)
  br label %fixmerge581
fixmerge581:
  %t1683 = phi i64 [ %t1681, %fixfast579 ], [ %t1682, %fixslow580 ]
  ret i64 %t1683
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1688 = icmp eq i64 %argc, 1
  br i1 %t1688, label %argok583, label %arityerr582
arityerr582:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok583:
  %t1689 = call i64 @rt_char_to_integer(i64 %a0)
  %t1690 = or i64 %t1689, 808
  %t1691 = and i64 %t1690, 7
  %t1692 = icmp eq i64 %t1691, 0
  br i1 %t1692, label %fixfast584, label %fixslow585
fixfast584:
  %t1693 = icmp eq i64 %t1689, 808
  %t1694 = select i1 %t1693, i64 257, i64 1
  br label %fixmerge586
fixslow585:
  %t1695 = call i64 @rt_num_eq(i64 %t1689, i64 808)
  br label %fixmerge586
fixmerge586:
  %t1696 = phi i64 [ %t1694, %fixfast584 ], [ %t1695, %fixslow585 ]
  %t1697 = icmp ne i64 %t1696, 1
  br i1 %t1697, label %then587, label %else588
then587:
  ret i64 %t1696
else588:
  %t1698 = or i64 %t1689, 552
  %t1699 = and i64 %t1698, 7
  %t1700 = icmp eq i64 %t1699, 0
  br i1 %t1700, label %fixfast589, label %fixslow590
fixfast589:
  %t1701 = icmp eq i64 %t1689, 552
  %t1702 = select i1 %t1701, i64 257, i64 1
  br label %fixmerge591
fixslow590:
  %t1703 = call i64 @rt_num_eq(i64 %t1689, i64 552)
  br label %fixmerge591
fixmerge591:
  %t1704 = phi i64 [ %t1702, %fixfast589 ], [ %t1703, %fixslow590 ]
  ret i64 %t1704
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1709 = icmp eq i64 %argc, 1
  br i1 %t1709, label %argok593, label %arityerr592
arityerr592:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok593:
  %t1710 = call i64 @rt_char_to_integer(i64 %a0)
  %t1711 = or i64 %t1710, 344
  %t1712 = and i64 %t1711, 7
  %t1713 = icmp eq i64 %t1712, 0
  br i1 %t1713, label %fixfast594, label %fixslow595
fixfast594:
  %t1714 = icmp eq i64 %t1710, 344
  %t1715 = select i1 %t1714, i64 257, i64 1
  br label %fixmerge596
fixslow595:
  %t1716 = call i64 @rt_num_eq(i64 %t1710, i64 344)
  br label %fixmerge596
fixmerge596:
  %t1717 = phi i64 [ %t1715, %fixfast594 ], [ %t1716, %fixslow595 ]
  %t1718 = icmp ne i64 %t1717, 1
  br i1 %t1718, label %then597, label %else598
then597:
  ret i64 %t1717
else598:
  %t1719 = or i64 %t1710, 360
  %t1720 = and i64 %t1719, 7
  %t1721 = icmp eq i64 %t1720, 0
  br i1 %t1721, label %fixfast599, label %fixslow600
fixfast599:
  %t1722 = icmp eq i64 %t1710, 360
  %t1723 = select i1 %t1722, i64 257, i64 1
  br label %fixmerge601
fixslow600:
  %t1724 = call i64 @rt_num_eq(i64 %t1710, i64 360)
  br label %fixmerge601
fixmerge601:
  %t1725 = phi i64 [ %t1723, %fixfast599 ], [ %t1724, %fixslow600 ]
  ret i64 %t1725
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1730 = icmp eq i64 %argc, 3
  br i1 %t1730, label %argok603, label %arityerr602
arityerr602:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok603:
  %t1731 = or i64 %a1, %a2
  %t1732 = and i64 %t1731, 7
  %t1733 = icmp eq i64 %t1732, 0
  br i1 %t1733, label %fixfast604, label %fixslow605
fixfast604:
  %t1734 = icmp slt i64 %a1, %a2
  %t1735 = select i1 %t1734, i64 257, i64 1
  br label %fixmerge606
fixslow605:
  %t1736 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge606
fixmerge606:
  %t1737 = phi i64 [ %t1735, %fixfast604 ], [ %t1736, %fixslow605 ]
  %t1738 = icmp ne i64 %t1737, 1
  br i1 %t1738, label %then607, label %else608
then607:
  %t1739 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1740 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1740)
  %t1741 = and i64 %t1740, -8
  %t1742 = inttoptr i64 %t1741 to ptr
  %t1743 = load i64, ptr %t1742
  %t1744 = inttoptr i64 %t1743 to ptr
  %t1745 = call fastcc i64%t1744(i64 %t1740, i64 1, i64 %t1739, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge609
else608:
  br label %merge609
merge609:
  %t1746 = phi i64 [ %t1745, %then607 ], [ 1, %else608 ]
  %t1747 = icmp ne i64 %t1746, 1
  br i1 %t1747, label %then610, label %else611
then610:
  %t1748 = or i64 %a1, 8
  %t1749 = and i64 %t1748, 7
  %t1750 = icmp eq i64 %t1749, 0
  br i1 %t1750, label %fixfast612, label %fixslow613
fixfast612:
  %t1751 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1752 = extractvalue {i64, i1} %t1751, 0
  %t1753 = extractvalue {i64, i1} %t1751, 1
  br i1 %t1753, label %fixslow613, label %fixmerge614
fixslow613:
  %t1754 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge614
fixmerge614:
  %t1755 = phi i64 [ %t1752, %fixfast612 ], [ %t1754, %fixslow613 ]
  %t1756 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1756)
  %t1757 = and i64 %t1756, -8
  %t1758 = inttoptr i64 %t1757 to ptr
  %t1759 = load i64, ptr %t1758
  %t1760 = inttoptr i64 %t1759 to ptr
  %t1761 = musttail call fastcc i64 %t1760(i64 %t1756, i64 3, i64 %a0, i64 %t1755, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1761
else611:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1766 = icmp eq i64 %argc, 1
  br i1 %t1766, label %argok616, label %arityerr615
arityerr615:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok616:
  %t1767 = call i64 @rt_string_length(i64 %a0)
  %t1768 = or i64 0, %t1767
  %t1769 = and i64 %t1768, 7
  %t1770 = icmp eq i64 %t1769, 0
  br i1 %t1770, label %fixfast617, label %fixslow618
fixfast617:
  %t1771 = icmp slt i64 0, %t1767
  %t1772 = select i1 %t1771, i64 257, i64 1
  br label %fixmerge619
fixslow618:
  %t1773 = call i64 @rt_lt(i64 0, i64 %t1767)
  br label %fixmerge619
fixmerge619:
  %t1774 = phi i64 [ %t1772, %fixfast617 ], [ %t1773, %fixslow618 ]
  %t1775 = icmp ne i64 %t1774, 1
  br i1 %t1775, label %then620, label %else621
then620:
  %t1776 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1777 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1777)
  %t1778 = and i64 %t1777, -8
  %t1779 = inttoptr i64 %t1778 to ptr
  %t1780 = load i64, ptr %t1779
  %t1781 = inttoptr i64 %t1780 to ptr
  %t1782 = call fastcc i64%t1781(i64 %t1777, i64 1, i64 %t1776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1783 = icmp ne i64 %t1782, 1
  br i1 %t1783, label %then622, label %else623
then622:
  br label %merge624
else623:
  br label %merge624
merge624:
  %t1784 = phi i64 [ 8, %then622 ], [ 0, %else623 ]
  %t1785 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1785)
  %t1786 = and i64 %t1785, -8
  %t1787 = inttoptr i64 %t1786 to ptr
  %t1788 = load i64, ptr %t1787
  %t1789 = inttoptr i64 %t1788 to ptr
  %t1790 = call fastcc i64%t1789(i64 %t1785, i64 3, i64 %a0, i64 %t1784, i64 %t1767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1791 = or i64 %t1790, %t1767
  %t1792 = and i64 %t1791, 7
  %t1793 = icmp eq i64 %t1792, 0
  br i1 %t1793, label %fixfast625, label %fixslow626
fixfast625:
  %t1794 = icmp slt i64 %t1790, %t1767
  %t1795 = select i1 %t1794, i64 257, i64 1
  br label %fixmerge627
fixslow626:
  %t1796 = call i64 @rt_lt(i64 %t1790, i64 %t1767)
  br label %fixmerge627
fixmerge627:
  %t1797 = phi i64 [ %t1795, %fixfast625 ], [ %t1796, %fixslow626 ]
  %t1798 = icmp ne i64 %t1797, 1
  br i1 %t1798, label %then628, label %else629
then628:
  %t1799 = call i64 @rt_string_ref(i64 %a0, i64 %t1790)
  %t1800 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t1800)
  %t1801 = and i64 %t1800, -8
  %t1802 = inttoptr i64 %t1801 to ptr
  %t1803 = load i64, ptr %t1802
  %t1804 = inttoptr i64 %t1803 to ptr
  %t1805 = call fastcc i64%t1804(i64 %t1800, i64 1, i64 %t1799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge630
else629:
  br label %merge630
merge630:
  %t1806 = phi i64 [ %t1805, %then628 ], [ 1, %else629 ]
  %t1807 = icmp ne i64 %t1806, 1
  br i1 %t1807, label %then631, label %else632
then631:
  %t1808 = or i64 %t1790, 8
  %t1809 = and i64 %t1808, 7
  %t1810 = icmp eq i64 %t1809, 0
  br i1 %t1810, label %fixfast634, label %fixslow635
fixfast634:
  %t1811 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1790, i64 8)
  %t1812 = extractvalue {i64, i1} %t1811, 0
  %t1813 = extractvalue {i64, i1} %t1811, 1
  br i1 %t1813, label %fixslow635, label %fixmerge636
fixslow635:
  %t1814 = call i64 @rt_add(i64 %t1790, i64 8)
  br label %fixmerge636
fixmerge636:
  %t1815 = phi i64 [ %t1812, %fixfast634 ], [ %t1814, %fixslow635 ]
  br label %merge633
else632:
  br label %merge633
merge633:
  %t1816 = phi i64 [ %t1815, %fixmerge636 ], [ %t1790, %else632 ]
  %t1817 = or i64 %t1790, %t1816
  %t1818 = and i64 %t1817, 7
  %t1819 = icmp eq i64 %t1818, 0
  br i1 %t1819, label %fixfast637, label %fixslow638
fixfast637:
  %t1820 = icmp slt i64 %t1790, %t1816
  %t1821 = select i1 %t1820, i64 257, i64 1
  br label %fixmerge639
fixslow638:
  %t1822 = call i64 @rt_lt(i64 %t1790, i64 %t1816)
  br label %fixmerge639
fixmerge639:
  %t1823 = phi i64 [ %t1821, %fixfast637 ], [ %t1822, %fixslow638 ]
  %t1824 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1824)
  %t1825 = and i64 %t1824, -8
  %t1826 = inttoptr i64 %t1825 to ptr
  %t1827 = load i64, ptr %t1826
  %t1828 = inttoptr i64 %t1827 to ptr
  %t1829 = call fastcc i64%t1828(i64 %t1824, i64 3, i64 %a0, i64 %t1816, i64 %t1767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1830 = or i64 %t1784, %t1790
  %t1831 = and i64 %t1830, 7
  %t1832 = icmp eq i64 %t1831, 0
  br i1 %t1832, label %fixfast640, label %fixslow641
fixfast640:
  %t1833 = icmp slt i64 %t1784, %t1790
  %t1834 = select i1 %t1833, i64 257, i64 1
  br label %fixmerge642
fixslow641:
  %t1835 = call i64 @rt_lt(i64 %t1784, i64 %t1790)
  br label %fixmerge642
fixmerge642:
  %t1836 = phi i64 [ %t1834, %fixfast640 ], [ %t1835, %fixslow641 ]
  %t1837 = icmp ne i64 %t1836, 1
  br i1 %t1837, label %then643, label %else644
then643:
  br label %merge645
else644:
  %t1838 = or i64 %t1816, %t1829
  %t1839 = and i64 %t1838, 7
  %t1840 = icmp eq i64 %t1839, 0
  br i1 %t1840, label %fixfast646, label %fixslow647
fixfast646:
  %t1841 = icmp slt i64 %t1816, %t1829
  %t1842 = select i1 %t1841, i64 257, i64 1
  br label %fixmerge648
fixslow647:
  %t1843 = call i64 @rt_lt(i64 %t1816, i64 %t1829)
  br label %fixmerge648
fixmerge648:
  %t1844 = phi i64 [ %t1842, %fixfast646 ], [ %t1843, %fixslow647 ]
  br label %merge645
merge645:
  %t1845 = phi i64 [ %t1836, %then643 ], [ %t1844, %fixmerge648 ]
  %t1846 = icmp ne i64 %t1845, 1
  br i1 %t1846, label %then649, label %else650
then649:
  %t1847 = or i64 %t1829, %t1767
  %t1848 = and i64 %t1847, 7
  %t1849 = icmp eq i64 %t1848, 0
  br i1 %t1849, label %fixfast651, label %fixslow652
fixfast651:
  %t1850 = icmp slt i64 %t1829, %t1767
  %t1851 = select i1 %t1850, i64 257, i64 1
  br label %fixmerge653
fixslow652:
  %t1852 = call i64 @rt_lt(i64 %t1829, i64 %t1767)
  br label %fixmerge653
fixmerge653:
  %t1853 = phi i64 [ %t1851, %fixfast651 ], [ %t1852, %fixslow652 ]
  %t1854 = icmp ne i64 %t1853, 1
  br i1 %t1854, label %then654, label %else655
then654:
  %t1855 = call i64 @rt_string_ref(i64 %a0, i64 %t1829)
  %t1856 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t1856)
  %t1857 = and i64 %t1856, -8
  %t1858 = inttoptr i64 %t1857 to ptr
  %t1859 = load i64, ptr %t1858
  %t1860 = inttoptr i64 %t1859 to ptr
  %t1861 = call fastcc i64%t1860(i64 %t1856, i64 1, i64 %t1855, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge656
else655:
  br label %merge656
merge656:
  %t1862 = phi i64 [ %t1861, %then654 ], [ 1, %else655 ]
  %t1863 = icmp ne i64 %t1862, 1
  br i1 %t1863, label %then657, label %else658
then657:
  %t1864 = or i64 %t1829, 8
  %t1865 = and i64 %t1864, 7
  %t1866 = icmp eq i64 %t1865, 0
  br i1 %t1866, label %fixfast660, label %fixslow661
fixfast660:
  %t1867 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1829, i64 8)
  %t1868 = extractvalue {i64, i1} %t1867, 0
  %t1869 = extractvalue {i64, i1} %t1867, 1
  br i1 %t1869, label %fixslow661, label %fixmerge662
fixslow661:
  %t1870 = call i64 @rt_add(i64 %t1829, i64 8)
  br label %fixmerge662
fixmerge662:
  %t1871 = phi i64 [ %t1868, %fixfast660 ], [ %t1870, %fixslow661 ]
  %t1872 = or i64 %t1871, %t1767
  %t1873 = and i64 %t1872, 7
  %t1874 = icmp eq i64 %t1873, 0
  br i1 %t1874, label %fixfast663, label %fixslow664
fixfast663:
  %t1875 = icmp slt i64 %t1871, %t1767
  %t1876 = select i1 %t1875, i64 257, i64 1
  br label %fixmerge665
fixslow664:
  %t1877 = call i64 @rt_lt(i64 %t1871, i64 %t1767)
  br label %fixmerge665
fixmerge665:
  %t1878 = phi i64 [ %t1876, %fixfast663 ], [ %t1877, %fixslow664 ]
  %t1879 = icmp ne i64 %t1878, 1
  br i1 %t1879, label %then666, label %else667
then666:
  %t1880 = or i64 %t1829, 8
  %t1881 = and i64 %t1880, 7
  %t1882 = icmp eq i64 %t1881, 0
  br i1 %t1882, label %fixfast669, label %fixslow670
fixfast669:
  %t1883 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1829, i64 8)
  %t1884 = extractvalue {i64, i1} %t1883, 0
  %t1885 = extractvalue {i64, i1} %t1883, 1
  br i1 %t1885, label %fixslow670, label %fixmerge671
fixslow670:
  %t1886 = call i64 @rt_add(i64 %t1829, i64 8)
  br label %fixmerge671
fixmerge671:
  %t1887 = phi i64 [ %t1884, %fixfast669 ], [ %t1886, %fixslow670 ]
  %t1888 = call i64 @rt_string_ref(i64 %a0, i64 %t1887)
  %t1889 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1889)
  %t1890 = and i64 %t1889, -8
  %t1891 = inttoptr i64 %t1890 to ptr
  %t1892 = load i64, ptr %t1891
  %t1893 = inttoptr i64 %t1892 to ptr
  %t1894 = call fastcc i64%t1893(i64 %t1889, i64 1, i64 %t1888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge668
else667:
  br label %merge668
merge668:
  %t1895 = phi i64 [ %t1894, %fixmerge671 ], [ 1, %else667 ]
  %t1896 = icmp ne i64 %t1895, 1
  br i1 %t1896, label %then672, label %else673
then672:
  %t1897 = or i64 %t1829, 16
  %t1898 = and i64 %t1897, 7
  %t1899 = icmp eq i64 %t1898, 0
  br i1 %t1899, label %fixfast675, label %fixslow676
fixfast675:
  %t1900 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1829, i64 16)
  %t1901 = extractvalue {i64, i1} %t1900, 0
  %t1902 = extractvalue {i64, i1} %t1900, 1
  br i1 %t1902, label %fixslow676, label %fixmerge677
fixslow676:
  %t1903 = call i64 @rt_add(i64 %t1829, i64 16)
  br label %fixmerge677
fixmerge677:
  %t1904 = phi i64 [ %t1901, %fixfast675 ], [ %t1903, %fixslow676 ]
  br label %merge674
else673:
  %t1905 = or i64 %t1829, 8
  %t1906 = and i64 %t1905, 7
  %t1907 = icmp eq i64 %t1906, 0
  br i1 %t1907, label %fixfast678, label %fixslow679
fixfast678:
  %t1908 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1829, i64 8)
  %t1909 = extractvalue {i64, i1} %t1908, 0
  %t1910 = extractvalue {i64, i1} %t1908, 1
  br i1 %t1910, label %fixslow679, label %fixmerge680
fixslow679:
  %t1911 = call i64 @rt_add(i64 %t1829, i64 8)
  br label %fixmerge680
fixmerge680:
  %t1912 = phi i64 [ %t1909, %fixfast678 ], [ %t1911, %fixslow679 ]
  br label %merge674
merge674:
  %t1913 = phi i64 [ %t1904, %fixmerge677 ], [ %t1912, %fixmerge680 ]
  %t1914 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1914)
  %t1915 = and i64 %t1914, -8
  %t1916 = inttoptr i64 %t1915 to ptr
  %t1917 = load i64, ptr %t1916
  %t1918 = inttoptr i64 %t1917 to ptr
  %t1919 = call fastcc i64%t1918(i64 %t1914, i64 3, i64 %a0, i64 %t1913, i64 %t1767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1920 = or i64 %t1913, %t1919
  %t1921 = and i64 %t1920, 7
  %t1922 = icmp eq i64 %t1921, 0
  br i1 %t1922, label %fixfast681, label %fixslow682
fixfast681:
  %t1923 = icmp slt i64 %t1913, %t1919
  %t1924 = select i1 %t1923, i64 257, i64 1
  br label %fixmerge683
fixslow682:
  %t1925 = call i64 @rt_lt(i64 %t1913, i64 %t1919)
  br label %fixmerge683
fixmerge683:
  %t1926 = phi i64 [ %t1924, %fixfast681 ], [ %t1925, %fixslow682 ]
  %t1927 = icmp ne i64 %t1926, 1
  br i1 %t1927, label %then684, label %else685
then684:
  br label %merge686
else685:
  br label %merge686
merge686:
  %t1928 = phi i64 [ %t1919, %then684 ], [ -8, %else685 ]
  br label %merge659
else658:
  br label %merge659
merge659:
  %t1929 = phi i64 [ %t1928, %merge686 ], [ %t1829, %else658 ]
  %t1930 = or i64 -8, %t1929
  %t1931 = and i64 %t1930, 7
  %t1932 = icmp eq i64 %t1931, 0
  br i1 %t1932, label %fixfast687, label %fixslow688
fixfast687:
  %t1933 = icmp slt i64 -8, %t1929
  %t1934 = select i1 %t1933, i64 257, i64 1
  br label %fixmerge689
fixslow688:
  %t1935 = call i64 @rt_lt(i64 -8, i64 %t1929)
  br label %fixmerge689
fixmerge689:
  %t1936 = phi i64 [ %t1934, %fixfast687 ], [ %t1935, %fixslow688 ]
  %t1937 = icmp ne i64 %t1936, 1
  br i1 %t1937, label %then690, label %else691
then690:
  %t1938 = or i64 %t1929, %t1767
  %t1939 = and i64 %t1938, 7
  %t1940 = icmp eq i64 %t1939, 0
  br i1 %t1940, label %fixfast692, label %fixslow693
fixfast692:
  %t1941 = icmp eq i64 %t1929, %t1767
  %t1942 = select i1 %t1941, i64 257, i64 1
  br label %fixmerge694
fixslow693:
  %t1943 = call i64 @rt_num_eq(i64 %t1929, i64 %t1767)
  br label %fixmerge694
fixmerge694:
  %t1944 = phi i64 [ %t1942, %fixfast692 ], [ %t1943, %fixslow693 ]
  %t1945 = icmp ne i64 %t1944, 1
  br i1 %t1945, label %then695, label %else696
then695:
  %t1946 = icmp ne i64 %t1823, 1
  br i1 %t1946, label %then697, label %else698
then697:
  ret i64 %t1823
else698:
  %t1947 = or i64 %t1829, %t1929
  %t1948 = and i64 %t1947, 7
  %t1949 = icmp eq i64 %t1948, 0
  br i1 %t1949, label %fixfast699, label %fixslow700
fixfast699:
  %t1950 = icmp slt i64 %t1829, %t1929
  %t1951 = select i1 %t1950, i64 257, i64 1
  br label %fixmerge701
fixslow700:
  %t1952 = call i64 @rt_lt(i64 %t1829, i64 %t1929)
  br label %fixmerge701
fixmerge701:
  %t1953 = phi i64 [ %t1951, %fixfast699 ], [ %t1952, %fixslow700 ]
  ret i64 %t1953
else696:
  ret i64 1
else691:
  ret i64 1
else650:
  ret i64 1
else621:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_831"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1958 = icmp eq i64 %argc, 1
  br i1 %t1958, label %argok703, label %arityerr702
arityerr702:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok703:
  %t1959 = and i64 %self, -8
  %t1960 = inttoptr i64 %t1959 to ptr
  %t1961 = getelementptr i64, ptr %t1960, i64 1
  %t1962 = load i64, ptr %t1961
  %t1963 = or i64 %a0, %t1962
  %t1964 = and i64 %t1963, 7
  %t1965 = icmp eq i64 %t1964, 0
  br i1 %t1965, label %fixfast704, label %fixslow705
fixfast704:
  %t1966 = icmp slt i64 %a0, %t1962
  %t1967 = select i1 %t1966, i64 257, i64 1
  br label %fixmerge706
fixslow705:
  %t1968 = call i64 @rt_lt(i64 %a0, i64 %t1962)
  br label %fixmerge706
fixmerge706:
  %t1969 = phi i64 [ %t1967, %fixfast704 ], [ %t1968, %fixslow705 ]
  %t1970 = icmp ne i64 %t1969, 1
  br i1 %t1970, label %then707, label %else708
then707:
  %t1971 = and i64 %self, -8
  %t1972 = inttoptr i64 %t1971 to ptr
  %t1973 = getelementptr i64, ptr %t1972, i64 2
  %t1974 = load i64, ptr %t1973
  %t1975 = call i64 @rt_string_ref(i64 %t1974, i64 %a0)
  %t1976 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t1976)
  %t1977 = and i64 %t1976, -8
  %t1978 = inttoptr i64 %t1977 to ptr
  %t1979 = load i64, ptr %t1978
  %t1980 = inttoptr i64 %t1979 to ptr
  %t1981 = call fastcc i64%t1980(i64 %t1976, i64 1, i64 %t1975, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1982 = call i64 @rt_char_to_integer(i64 %t1981)
  %t1983 = and i64 %self, -8
  %t1984 = inttoptr i64 %t1983 to ptr
  %t1985 = getelementptr i64, ptr %t1984, i64 3
  %t1986 = load i64, ptr %t1985
  %t1987 = call i64 @rt_string_ref(i64 %t1986, i64 %a0)
  %t1988 = call i64 @rt_char_to_integer(i64 %t1987)
  %t1989 = or i64 %t1982, %t1988
  %t1990 = and i64 %t1989, 7
  %t1991 = icmp eq i64 %t1990, 0
  br i1 %t1991, label %fixfast709, label %fixslow710
fixfast709:
  %t1992 = icmp eq i64 %t1982, %t1988
  %t1993 = select i1 %t1992, i64 257, i64 1
  br label %fixmerge711
fixslow710:
  %t1994 = call i64 @rt_num_eq(i64 %t1982, i64 %t1988)
  br label %fixmerge711
fixmerge711:
  %t1995 = phi i64 [ %t1993, %fixfast709 ], [ %t1994, %fixslow710 ]
  %t1996 = icmp ne i64 %t1995, 1
  br i1 %t1996, label %then712, label %else713
then712:
  %t1997 = or i64 %a0, 8
  %t1998 = and i64 %t1997, 7
  %t1999 = icmp eq i64 %t1998, 0
  br i1 %t1999, label %fixfast714, label %fixslow715
fixfast714:
  %t2000 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2001 = extractvalue {i64, i1} %t2000, 0
  %t2002 = extractvalue {i64, i1} %t2000, 1
  br i1 %t2002, label %fixslow715, label %fixmerge716
fixslow715:
  %t2003 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge716
fixmerge716:
  %t2004 = phi i64 [ %t2001, %fixfast714 ], [ %t2003, %fixslow715 ]
  %t2005 = musttail call fastcc i64 @"emit.internal:code_831"(i64 %self, i64 1, i64 %t2004, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2005
else713:
  ret i64 1
else708:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2006 = icmp eq i64 %argc, 2
  br i1 %t2006, label %argok718, label %arityerr717
arityerr717:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok718:
  %t2007 = call i64 @rt_string_length(i64 %a0)
  %t2008 = call i64 @rt_string_length(i64 %a1)
  %t2009 = or i64 %t2007, %t2008
  %t2010 = and i64 %t2009, 7
  %t2011 = icmp eq i64 %t2010, 0
  br i1 %t2011, label %fixfast719, label %fixslow720
fixfast719:
  %t2012 = icmp eq i64 %t2007, %t2008
  %t2013 = select i1 %t2012, i64 257, i64 1
  br label %fixmerge721
fixslow720:
  %t2014 = call i64 @rt_num_eq(i64 %t2007, i64 %t2008)
  br label %fixmerge721
fixmerge721:
  %t2015 = phi i64 [ %t2013, %fixfast719 ], [ %t2014, %fixslow720 ]
  %t2016 = icmp ne i64 %t2015, 1
  br i1 %t2016, label %then722, label %else723
then722:
  %t2017 = call ptr @rt_alloc_words(i64 5)
  %t2018 = ptrtoint ptr %t2017 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_831" to i64), ptr %t2017
  %t2019 = or i64 %t2018, 4
  %t2020 = getelementptr i64, ptr %t2017, i64 1
  store i64 %t2007, ptr %t2020
  %t2021 = getelementptr i64, ptr %t2017, i64 2
  store i64 %a0, ptr %t2021
  %t2022 = getelementptr i64, ptr %t2017, i64 3
  store i64 %a1, ptr %t2022
  %t2023 = getelementptr i64, ptr %t2017, i64 4
  store i64 %t2019, ptr %t2023
  %t2024 = musttail call fastcc i64 @"emit.internal:code_831"(i64 %t2019, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2024
else723:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2029 = icmp eq i64 %argc, 1
  br i1 %t2029, label %argok725, label %arityerr724
arityerr724:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok725:
  %t2030 = call i64 @rt_make_string(ptr @.str.lit.2, i64 6)
  %t2031 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2031)
  %t2032 = and i64 %t2031, -8
  %t2033 = inttoptr i64 %t2032 to ptr
  %t2034 = load i64, ptr %t2033
  %t2035 = inttoptr i64 %t2034 to ptr
  %t2036 = call fastcc i64%t2035(i64 %t2031, i64 2, i64 %a0, i64 %t2030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2037 = icmp ne i64 %t2036, 1
  br i1 %t2037, label %then726, label %else727
then726:
  %t2038 = call i64 @rt_make_string(ptr @.str.lit.3, i64 3)
  %t2039 = call i64 @rt_string_to_flonum(i64 %t2038)
  ret i64 %t2039
else727:
  %t2040 = call i64 @rt_make_string(ptr @.str.lit.4, i64 6)
  %t2041 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2041)
  %t2042 = and i64 %t2041, -8
  %t2043 = inttoptr i64 %t2042 to ptr
  %t2044 = load i64, ptr %t2043
  %t2045 = inttoptr i64 %t2044 to ptr
  %t2046 = call fastcc i64%t2045(i64 %t2041, i64 2, i64 %a0, i64 %t2040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2047 = icmp ne i64 %t2046, 1
  br i1 %t2047, label %then728, label %else729
then728:
  %t2048 = call i64 @rt_make_string(ptr @.str.lit.5, i64 4)
  %t2049 = call i64 @rt_string_to_flonum(i64 %t2048)
  ret i64 %t2049
else729:
  %t2050 = call i64 @rt_make_string(ptr @.str.lit.6, i64 6)
  %t2051 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2051)
  %t2052 = and i64 %t2051, -8
  %t2053 = inttoptr i64 %t2052 to ptr
  %t2054 = load i64, ptr %t2053
  %t2055 = inttoptr i64 %t2054 to ptr
  %t2056 = call fastcc i64%t2055(i64 %t2051, i64 2, i64 %a0, i64 %t2050, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2057 = icmp ne i64 %t2056, 1
  br i1 %t2057, label %then730, label %else731
then730:
  %t2058 = call i64 @rt_make_string(ptr @.str.lit.7, i64 3)
  %t2059 = call i64 @rt_string_to_flonum(i64 %t2058)
  ret i64 %t2059
else731:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2064 = icmp eq i64 %argc, 1
  br i1 %t2064, label %argok733, label %arityerr732
arityerr732:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok733:
  %t2065 = call i64 @rt_char_to_integer(i64 %a0)
  %t2066 = or i64 %t2065, 784
  %t2067 = and i64 %t2066, 7
  %t2068 = icmp eq i64 %t2067, 0
  br i1 %t2068, label %fixfast734, label %fixslow735
fixfast734:
  %t2069 = icmp eq i64 %t2065, 784
  %t2070 = select i1 %t2069, i64 257, i64 1
  br label %fixmerge736
fixslow735:
  %t2071 = call i64 @rt_num_eq(i64 %t2065, i64 784)
  br label %fixmerge736
fixmerge736:
  %t2072 = phi i64 [ %t2070, %fixfast734 ], [ %t2071, %fixslow735 ]
  %t2073 = icmp ne i64 %t2072, 1
  br i1 %t2073, label %then737, label %else738
then737:
  br label %merge739
else738:
  %t2074 = or i64 %t2065, 528
  %t2075 = and i64 %t2074, 7
  %t2076 = icmp eq i64 %t2075, 0
  br i1 %t2076, label %fixfast740, label %fixslow741
fixfast740:
  %t2077 = icmp eq i64 %t2065, 528
  %t2078 = select i1 %t2077, i64 257, i64 1
  br label %fixmerge742
fixslow741:
  %t2079 = call i64 @rt_num_eq(i64 %t2065, i64 528)
  br label %fixmerge742
fixmerge742:
  %t2080 = phi i64 [ %t2078, %fixfast740 ], [ %t2079, %fixslow741 ]
  br label %merge739
merge739:
  %t2081 = phi i64 [ %t2072, %then737 ], [ %t2080, %fixmerge742 ]
  %t2082 = icmp ne i64 %t2081, 1
  br i1 %t2082, label %then743, label %else744
then743:
  ret i64 16
else744:
  %t2083 = or i64 %t2065, 888
  %t2084 = and i64 %t2083, 7
  %t2085 = icmp eq i64 %t2084, 0
  br i1 %t2085, label %fixfast745, label %fixslow746
fixfast745:
  %t2086 = icmp eq i64 %t2065, 888
  %t2087 = select i1 %t2086, i64 257, i64 1
  br label %fixmerge747
fixslow746:
  %t2088 = call i64 @rt_num_eq(i64 %t2065, i64 888)
  br label %fixmerge747
fixmerge747:
  %t2089 = phi i64 [ %t2087, %fixfast745 ], [ %t2088, %fixslow746 ]
  %t2090 = icmp ne i64 %t2089, 1
  br i1 %t2090, label %then748, label %else749
then748:
  br label %merge750
else749:
  %t2091 = or i64 %t2065, 632
  %t2092 = and i64 %t2091, 7
  %t2093 = icmp eq i64 %t2092, 0
  br i1 %t2093, label %fixfast751, label %fixslow752
fixfast751:
  %t2094 = icmp eq i64 %t2065, 632
  %t2095 = select i1 %t2094, i64 257, i64 1
  br label %fixmerge753
fixslow752:
  %t2096 = call i64 @rt_num_eq(i64 %t2065, i64 632)
  br label %fixmerge753
fixmerge753:
  %t2097 = phi i64 [ %t2095, %fixfast751 ], [ %t2096, %fixslow752 ]
  br label %merge750
merge750:
  %t2098 = phi i64 [ %t2089, %then748 ], [ %t2097, %fixmerge753 ]
  %t2099 = icmp ne i64 %t2098, 1
  br i1 %t2099, label %then754, label %else755
then754:
  ret i64 64
else755:
  %t2100 = or i64 %t2065, 800
  %t2101 = and i64 %t2100, 7
  %t2102 = icmp eq i64 %t2101, 0
  br i1 %t2102, label %fixfast756, label %fixslow757
fixfast756:
  %t2103 = icmp eq i64 %t2065, 800
  %t2104 = select i1 %t2103, i64 257, i64 1
  br label %fixmerge758
fixslow757:
  %t2105 = call i64 @rt_num_eq(i64 %t2065, i64 800)
  br label %fixmerge758
fixmerge758:
  %t2106 = phi i64 [ %t2104, %fixfast756 ], [ %t2105, %fixslow757 ]
  %t2107 = icmp ne i64 %t2106, 1
  br i1 %t2107, label %then759, label %else760
then759:
  br label %merge761
else760:
  %t2108 = or i64 %t2065, 544
  %t2109 = and i64 %t2108, 7
  %t2110 = icmp eq i64 %t2109, 0
  br i1 %t2110, label %fixfast762, label %fixslow763
fixfast762:
  %t2111 = icmp eq i64 %t2065, 544
  %t2112 = select i1 %t2111, i64 257, i64 1
  br label %fixmerge764
fixslow763:
  %t2113 = call i64 @rt_num_eq(i64 %t2065, i64 544)
  br label %fixmerge764
fixmerge764:
  %t2114 = phi i64 [ %t2112, %fixfast762 ], [ %t2113, %fixslow763 ]
  br label %merge761
merge761:
  %t2115 = phi i64 [ %t2106, %then759 ], [ %t2114, %fixmerge764 ]
  %t2116 = icmp ne i64 %t2115, 1
  br i1 %t2116, label %then765, label %else766
then765:
  ret i64 80
else766:
  %t2117 = or i64 %t2065, 960
  %t2118 = and i64 %t2117, 7
  %t2119 = icmp eq i64 %t2118, 0
  br i1 %t2119, label %fixfast767, label %fixslow768
fixfast767:
  %t2120 = icmp eq i64 %t2065, 960
  %t2121 = select i1 %t2120, i64 257, i64 1
  br label %fixmerge769
fixslow768:
  %t2122 = call i64 @rt_num_eq(i64 %t2065, i64 960)
  br label %fixmerge769
fixmerge769:
  %t2123 = phi i64 [ %t2121, %fixfast767 ], [ %t2122, %fixslow768 ]
  %t2124 = icmp ne i64 %t2123, 1
  br i1 %t2124, label %then770, label %else771
then770:
  br label %merge772
else771:
  %t2125 = or i64 %t2065, 704
  %t2126 = and i64 %t2125, 7
  %t2127 = icmp eq i64 %t2126, 0
  br i1 %t2127, label %fixfast773, label %fixslow774
fixfast773:
  %t2128 = icmp eq i64 %t2065, 704
  %t2129 = select i1 %t2128, i64 257, i64 1
  br label %fixmerge775
fixslow774:
  %t2130 = call i64 @rt_num_eq(i64 %t2065, i64 704)
  br label %fixmerge775
fixmerge775:
  %t2131 = phi i64 [ %t2129, %fixfast773 ], [ %t2130, %fixslow774 ]
  br label %merge772
merge772:
  %t2132 = phi i64 [ %t2123, %then770 ], [ %t2131, %fixmerge775 ]
  %t2133 = icmp ne i64 %t2132, 1
  br i1 %t2133, label %then776, label %else777
then776:
  ret i64 128
else777:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2138 = icmp eq i64 %argc, 1
  br i1 %t2138, label %argok779, label %arityerr778
arityerr778:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok779:
  %t2139 = call i64 @rt_char_to_integer(i64 %a0)
  %t2140 = or i64 %t2139, 808
  %t2141 = and i64 %t2140, 7
  %t2142 = icmp eq i64 %t2141, 0
  br i1 %t2142, label %fixfast780, label %fixslow781
fixfast780:
  %t2143 = icmp eq i64 %t2139, 808
  %t2144 = select i1 %t2143, i64 257, i64 1
  br label %fixmerge782
fixslow781:
  %t2145 = call i64 @rt_num_eq(i64 %t2139, i64 808)
  br label %fixmerge782
fixmerge782:
  %t2146 = phi i64 [ %t2144, %fixfast780 ], [ %t2145, %fixslow781 ]
  %t2147 = icmp ne i64 %t2146, 1
  br i1 %t2147, label %then783, label %else784
then783:
  br label %merge785
else784:
  %t2148 = or i64 %t2139, 552
  %t2149 = and i64 %t2148, 7
  %t2150 = icmp eq i64 %t2149, 0
  br i1 %t2150, label %fixfast786, label %fixslow787
fixfast786:
  %t2151 = icmp eq i64 %t2139, 552
  %t2152 = select i1 %t2151, i64 257, i64 1
  br label %fixmerge788
fixslow787:
  %t2153 = call i64 @rt_num_eq(i64 %t2139, i64 552)
  br label %fixmerge788
fixmerge788:
  %t2154 = phi i64 [ %t2152, %fixfast786 ], [ %t2153, %fixslow787 ]
  br label %merge785
merge785:
  %t2155 = phi i64 [ %t2146, %then783 ], [ %t2154, %fixmerge788 ]
  %t2156 = icmp ne i64 %t2155, 1
  br i1 %t2156, label %then789, label %else790
then789:
  ret i64 8
else790:
  %t2157 = or i64 %t2139, 840
  %t2158 = and i64 %t2157, 7
  %t2159 = icmp eq i64 %t2158, 0
  br i1 %t2159, label %fixfast791, label %fixslow792
fixfast791:
  %t2160 = icmp eq i64 %t2139, 840
  %t2161 = select i1 %t2160, i64 257, i64 1
  br label %fixmerge793
fixslow792:
  %t2162 = call i64 @rt_num_eq(i64 %t2139, i64 840)
  br label %fixmerge793
fixmerge793:
  %t2163 = phi i64 [ %t2161, %fixfast791 ], [ %t2162, %fixslow792 ]
  %t2164 = icmp ne i64 %t2163, 1
  br i1 %t2164, label %then794, label %else795
then794:
  br label %merge796
else795:
  %t2165 = or i64 %t2139, 584
  %t2166 = and i64 %t2165, 7
  %t2167 = icmp eq i64 %t2166, 0
  br i1 %t2167, label %fixfast797, label %fixslow798
fixfast797:
  %t2168 = icmp eq i64 %t2139, 584
  %t2169 = select i1 %t2168, i64 257, i64 1
  br label %fixmerge799
fixslow798:
  %t2170 = call i64 @rt_num_eq(i64 %t2139, i64 584)
  br label %fixmerge799
fixmerge799:
  %t2171 = phi i64 [ %t2169, %fixfast797 ], [ %t2170, %fixslow798 ]
  br label %merge796
merge796:
  %t2172 = phi i64 [ %t2163, %then794 ], [ %t2171, %fixmerge799 ]
  %t2173 = icmp ne i64 %t2172, 1
  br i1 %t2173, label %then800, label %else801
then800:
  ret i64 16
else801:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2178 = icmp eq i64 %argc, 5
  br i1 %t2178, label %argok803, label %arityerr802
arityerr802:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok803:
  %t2179 = or i64 %a2, %a1
  %t2180 = and i64 %t2179, 7
  %t2181 = icmp eq i64 %t2180, 0
  br i1 %t2181, label %fixfast804, label %fixslow805
fixfast804:
  %t2182 = icmp slt i64 %a2, %a1
  %t2183 = select i1 %t2182, i64 257, i64 1
  br label %fixmerge806
fixslow805:
  %t2184 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge806
fixmerge806:
  %t2185 = phi i64 [ %t2183, %fixfast804 ], [ %t2184, %fixslow805 ]
  %t2186 = icmp ne i64 %t2185, 1
  br i1 %t2186, label %then807, label %else808
then807:
  %t2187 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2188 = call i64 @rt_char_to_integer(i64 %t2187)
  %t2189 = or i64 %t2188, 280
  %t2190 = and i64 %t2189, 7
  %t2191 = icmp eq i64 %t2190, 0
  br i1 %t2191, label %fixfast810, label %fixslow811
fixfast810:
  %t2192 = icmp eq i64 %t2188, 280
  %t2193 = select i1 %t2192, i64 257, i64 1
  br label %fixmerge812
fixslow811:
  %t2194 = call i64 @rt_num_eq(i64 %t2188, i64 280)
  br label %fixmerge812
fixmerge812:
  %t2195 = phi i64 [ %t2193, %fixfast810 ], [ %t2194, %fixslow811 ]
  br label %merge809
else808:
  br label %merge809
merge809:
  %t2196 = phi i64 [ %t2195, %fixmerge812 ], [ 1, %else808 ]
  %t2197 = icmp ne i64 %t2196, 1
  br i1 %t2197, label %then813, label %else814
then813:
  %t2198 = or i64 %a2, 8
  %t2199 = and i64 %t2198, 7
  %t2200 = icmp eq i64 %t2199, 0
  br i1 %t2200, label %fixfast815, label %fixslow816
fixfast815:
  %t2201 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2202 = extractvalue {i64, i1} %t2201, 0
  %t2203 = extractvalue {i64, i1} %t2201, 1
  br i1 %t2203, label %fixslow816, label %fixmerge817
fixslow816:
  %t2204 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge817
fixmerge817:
  %t2205 = phi i64 [ %t2202, %fixfast815 ], [ %t2204, %fixslow816 ]
  %t2206 = or i64 %t2205, %a1
  %t2207 = and i64 %t2206, 7
  %t2208 = icmp eq i64 %t2207, 0
  br i1 %t2208, label %fixfast818, label %fixslow819
fixfast818:
  %t2209 = icmp slt i64 %t2205, %a1
  %t2210 = select i1 %t2209, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2211 = call i64 @rt_lt(i64 %t2205, i64 %a1)
  br label %fixmerge820
fixmerge820:
  %t2212 = phi i64 [ %t2210, %fixfast818 ], [ %t2211, %fixslow819 ]
  %t2213 = icmp ne i64 %t2212, 1
  br i1 %t2213, label %then821, label %else822
then821:
  %t2214 = or i64 %a2, 8
  %t2215 = and i64 %t2214, 7
  %t2216 = icmp eq i64 %t2215, 0
  br i1 %t2216, label %fixfast823, label %fixslow824
fixfast823:
  %t2217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2218 = extractvalue {i64, i1} %t2217, 0
  %t2219 = extractvalue {i64, i1} %t2217, 1
  br i1 %t2219, label %fixslow824, label %fixmerge825
fixslow824:
  %t2220 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge825
fixmerge825:
  %t2221 = phi i64 [ %t2218, %fixfast823 ], [ %t2220, %fixslow824 ]
  %t2222 = call i64 @rt_string_ref(i64 %a0, i64 %t2221)
  %t2223 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2223)
  %t2224 = and i64 %t2223, -8
  %t2225 = inttoptr i64 %t2224 to ptr
  %t2226 = load i64, ptr %t2225
  %t2227 = inttoptr i64 %t2226 to ptr
  %t2228 = call fastcc i64%t2227(i64 %t2223, i64 1, i64 %t2222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2229 = icmp ne i64 %t2228, 1
  br i1 %t2229, label %then826, label %else827
then826:
  %t2230 = icmp ne i64 %a3, 1
  br i1 %t2230, label %then828, label %else829
then828:
  ret i64 1
else829:
  %t2231 = or i64 %a2, 16
  %t2232 = and i64 %t2231, 7
  %t2233 = icmp eq i64 %t2232, 0
  br i1 %t2233, label %fixfast830, label %fixslow831
fixfast830:
  %t2234 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2235 = extractvalue {i64, i1} %t2234, 0
  %t2236 = extractvalue {i64, i1} %t2234, 1
  br i1 %t2236, label %fixslow831, label %fixmerge832
fixslow831:
  %t2237 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge832
fixmerge832:
  %t2238 = phi i64 [ %t2235, %fixfast830 ], [ %t2237, %fixslow831 ]
  %t2239 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2239)
  %t2240 = and i64 %t2239, -8
  %t2241 = inttoptr i64 %t2240 to ptr
  %t2242 = load i64, ptr %t2241
  %t2243 = inttoptr i64 %t2242 to ptr
  %t2244 = musttail call fastcc i64 %t2243(i64 %t2239, i64 5, i64 %a0, i64 %a1, i64 %t2238, i64 %t2228, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2244
else827:
  %t2245 = or i64 %a2, 8
  %t2246 = and i64 %t2245, 7
  %t2247 = icmp eq i64 %t2246, 0
  br i1 %t2247, label %fixfast833, label %fixslow834
fixfast833:
  %t2248 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2249 = extractvalue {i64, i1} %t2248, 0
  %t2250 = extractvalue {i64, i1} %t2248, 1
  br i1 %t2250, label %fixslow834, label %fixmerge835
fixslow834:
  %t2251 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge835
fixmerge835:
  %t2252 = phi i64 [ %t2249, %fixfast833 ], [ %t2251, %fixslow834 ]
  %t2253 = call i64 @rt_string_ref(i64 %a0, i64 %t2252)
  %t2254 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2254)
  %t2255 = and i64 %t2254, -8
  %t2256 = inttoptr i64 %t2255 to ptr
  %t2257 = load i64, ptr %t2256
  %t2258 = inttoptr i64 %t2257 to ptr
  %t2259 = call fastcc i64%t2258(i64 %t2254, i64 1, i64 %t2253, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2260 = icmp ne i64 %t2259, 1
  br i1 %t2260, label %then836, label %else837
then836:
  %t2261 = icmp ne i64 %a4, 1
  br i1 %t2261, label %then838, label %else839
then838:
  ret i64 1
else839:
  %t2262 = or i64 %a2, 16
  %t2263 = and i64 %t2262, 7
  %t2264 = icmp eq i64 %t2263, 0
  br i1 %t2264, label %fixfast840, label %fixslow841
fixfast840:
  %t2265 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2266 = extractvalue {i64, i1} %t2265, 0
  %t2267 = extractvalue {i64, i1} %t2265, 1
  br i1 %t2267, label %fixslow841, label %fixmerge842
fixslow841:
  %t2268 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge842
fixmerge842:
  %t2269 = phi i64 [ %t2266, %fixfast840 ], [ %t2268, %fixslow841 ]
  %t2270 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2270)
  %t2271 = and i64 %t2270, -8
  %t2272 = inttoptr i64 %t2271 to ptr
  %t2273 = load i64, ptr %t2272
  %t2274 = inttoptr i64 %t2273 to ptr
  %t2275 = musttail call fastcc i64 %t2274(i64 %t2270, i64 5, i64 %a0, i64 %a1, i64 %t2269, i64 %a3, i64 %t2259, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2275
else837:
  ret i64 1
else822:
  ret i64 1
else814:
  %t2276 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2277 = call i64 @rt_cons(i64 %a3, i64 %t2276)
  ret i64 %t2277
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2282 = icmp eq i64 %argc, 4
  br i1 %t2282, label %argok844, label %arityerr843
arityerr843:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok844:
  %t2283 = or i64 %a2, %a1
  %t2284 = and i64 %t2283, 7
  %t2285 = icmp eq i64 %t2284, 0
  br i1 %t2285, label %fixfast845, label %fixslow846
fixfast845:
  %t2286 = icmp slt i64 %a2, %a1
  %t2287 = select i1 %t2286, i64 257, i64 1
  br label %fixmerge847
fixslow846:
  %t2288 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge847
fixmerge847:
  %t2289 = phi i64 [ %t2287, %fixfast845 ], [ %t2288, %fixslow846 ]
  %t2290 = icmp ne i64 %t2289, 1
  br i1 %t2290, label %then848, label %else849
then848:
  %t2291 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2292 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2292)
  %t2293 = and i64 %t2292, -8
  %t2294 = inttoptr i64 %t2293 to ptr
  %t2295 = load i64, ptr %t2294
  %t2296 = inttoptr i64 %t2295 to ptr
  %t2297 = call fastcc i64%t2296(i64 %t2292, i64 2, i64 %t2291, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge850
else849:
  br label %merge850
merge850:
  %t2298 = phi i64 [ %t2297, %then848 ], [ 1, %else849 ]
  %t2299 = icmp ne i64 %t2298, 1
  br i1 %t2299, label %then851, label %else852
then851:
  %t2300 = or i64 %a2, 8
  %t2301 = and i64 %t2300, 7
  %t2302 = icmp eq i64 %t2301, 0
  br i1 %t2302, label %fixfast853, label %fixslow854
fixfast853:
  %t2303 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2304 = extractvalue {i64, i1} %t2303, 0
  %t2305 = extractvalue {i64, i1} %t2303, 1
  br i1 %t2305, label %fixslow854, label %fixmerge855
fixslow854:
  %t2306 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge855
fixmerge855:
  %t2307 = phi i64 [ %t2304, %fixfast853 ], [ %t2306, %fixslow854 ]
  %t2308 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2308)
  %t2309 = and i64 %t2308, -8
  %t2310 = inttoptr i64 %t2309 to ptr
  %t2311 = load i64, ptr %t2310
  %t2312 = inttoptr i64 %t2311 to ptr
  %t2313 = musttail call fastcc i64 %t2312(i64 %t2308, i64 4, i64 %a0, i64 %a1, i64 %t2307, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2313
else852:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2318 = icmp eq i64 %argc, 4
  br i1 %t2318, label %argok857, label %arityerr856
arityerr856:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok857:
  %t2319 = or i64 %a2, %a1
  %t2320 = and i64 %t2319, 7
  %t2321 = icmp eq i64 %t2320, 0
  br i1 %t2321, label %fixfast858, label %fixslow859
fixfast858:
  %t2322 = icmp slt i64 %a2, %a1
  %t2323 = select i1 %t2322, i64 257, i64 1
  br label %fixmerge860
fixslow859:
  %t2324 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge860
fixmerge860:
  %t2325 = phi i64 [ %t2323, %fixfast858 ], [ %t2324, %fixslow859 ]
  %t2326 = icmp ne i64 %t2325, 1
  br i1 %t2326, label %then861, label %else862
then861:
  %t2327 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2328 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2328)
  %t2329 = and i64 %t2328, -8
  %t2330 = inttoptr i64 %t2329 to ptr
  %t2331 = load i64, ptr %t2330
  %t2332 = inttoptr i64 %t2331 to ptr
  %t2333 = call fastcc i64%t2332(i64 %t2328, i64 1, i64 %t2327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge863
else862:
  br label %merge863
merge863:
  %t2334 = phi i64 [ %t2333, %then861 ], [ 1, %else862 ]
  %t2335 = icmp ne i64 %t2334, 1
  br i1 %t2335, label %then864, label %else865
then864:
  %t2336 = or i64 %a2, 8
  %t2337 = and i64 %t2336, 7
  %t2338 = icmp eq i64 %t2337, 0
  br i1 %t2338, label %fixfast867, label %fixslow868
fixfast867:
  %t2339 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2340 = extractvalue {i64, i1} %t2339, 0
  %t2341 = extractvalue {i64, i1} %t2339, 1
  br i1 %t2341, label %fixslow868, label %fixmerge869
fixslow868:
  %t2342 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge869
fixmerge869:
  %t2343 = phi i64 [ %t2340, %fixfast867 ], [ %t2342, %fixslow868 ]
  br label %merge866
else865:
  br label %merge866
merge866:
  %t2344 = phi i64 [ %t2343, %fixmerge869 ], [ %a2, %else865 ]
  %t2345 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2345)
  %t2346 = and i64 %t2345, -8
  %t2347 = inttoptr i64 %t2346 to ptr
  %t2348 = load i64, ptr %t2347
  %t2349 = inttoptr i64 %t2348 to ptr
  %t2350 = call fastcc i64%t2349(i64 %t2345, i64 4, i64 %a0, i64 %a1, i64 %t2344, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2351 = or i64 %t2344, %t2350
  %t2352 = and i64 %t2351, 7
  %t2353 = icmp eq i64 %t2352, 0
  br i1 %t2353, label %fixfast870, label %fixslow871
fixfast870:
  %t2354 = icmp slt i64 %t2344, %t2350
  %t2355 = select i1 %t2354, i64 257, i64 1
  br label %fixmerge872
fixslow871:
  %t2356 = call i64 @rt_lt(i64 %t2344, i64 %t2350)
  br label %fixmerge872
fixmerge872:
  %t2357 = phi i64 [ %t2355, %fixfast870 ], [ %t2356, %fixslow871 ]
  %t2358 = icmp ne i64 %t2357, 1
  br i1 %t2358, label %then873, label %else874
then873:
  %t2359 = or i64 %t2350, %a1
  %t2360 = and i64 %t2359, 7
  %t2361 = icmp eq i64 %t2360, 0
  br i1 %t2361, label %fixfast875, label %fixslow876
fixfast875:
  %t2362 = icmp slt i64 %t2350, %a1
  %t2363 = select i1 %t2362, i64 257, i64 1
  br label %fixmerge877
fixslow876:
  %t2364 = call i64 @rt_lt(i64 %t2350, i64 %a1)
  br label %fixmerge877
fixmerge877:
  %t2365 = phi i64 [ %t2363, %fixfast875 ], [ %t2364, %fixslow876 ]
  %t2366 = icmp ne i64 %t2365, 1
  br i1 %t2366, label %then878, label %else879
then878:
  %t2367 = call i64 @rt_string_ref(i64 %a0, i64 %t2350)
  %t2368 = call i64 @rt_char_to_integer(i64 %t2367)
  %t2369 = or i64 %t2368, 376
  %t2370 = and i64 %t2369, 7
  %t2371 = icmp eq i64 %t2370, 0
  br i1 %t2371, label %fixfast880, label %fixslow881
fixfast880:
  %t2372 = icmp eq i64 %t2368, 376
  %t2373 = select i1 %t2372, i64 257, i64 1
  br label %fixmerge882
fixslow881:
  %t2374 = call i64 @rt_num_eq(i64 %t2368, i64 376)
  br label %fixmerge882
fixmerge882:
  %t2375 = phi i64 [ %t2373, %fixfast880 ], [ %t2374, %fixslow881 ]
  %t2376 = icmp ne i64 %t2375, 1
  br i1 %t2376, label %then883, label %else884
then883:
  %t2377 = or i64 %t2350, 8
  %t2378 = and i64 %t2377, 7
  %t2379 = icmp eq i64 %t2378, 0
  br i1 %t2379, label %fixfast885, label %fixslow886
fixfast885:
  %t2380 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2350, i64 8)
  %t2381 = extractvalue {i64, i1} %t2380, 0
  %t2382 = extractvalue {i64, i1} %t2380, 1
  br i1 %t2382, label %fixslow886, label %fixmerge887
fixslow886:
  %t2383 = call i64 @rt_add(i64 %t2350, i64 8)
  br label %fixmerge887
fixmerge887:
  %t2384 = phi i64 [ %t2381, %fixfast885 ], [ %t2383, %fixslow886 ]
  %t2385 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2385)
  %t2386 = and i64 %t2385, -8
  %t2387 = inttoptr i64 %t2386 to ptr
  %t2388 = load i64, ptr %t2387
  %t2389 = inttoptr i64 %t2388 to ptr
  %t2390 = call fastcc i64%t2389(i64 %t2385, i64 4, i64 %a0, i64 %a1, i64 %t2384, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2391 = or i64 %t2350, 8
  %t2392 = and i64 %t2391, 7
  %t2393 = icmp eq i64 %t2392, 0
  br i1 %t2393, label %fixfast888, label %fixslow889
fixfast888:
  %t2394 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2350, i64 8)
  %t2395 = extractvalue {i64, i1} %t2394, 0
  %t2396 = extractvalue {i64, i1} %t2394, 1
  br i1 %t2396, label %fixslow889, label %fixmerge890
fixslow889:
  %t2397 = call i64 @rt_add(i64 %t2350, i64 8)
  br label %fixmerge890
fixmerge890:
  %t2398 = phi i64 [ %t2395, %fixfast888 ], [ %t2397, %fixslow889 ]
  %t2399 = or i64 %t2398, %t2390
  %t2400 = and i64 %t2399, 7
  %t2401 = icmp eq i64 %t2400, 0
  br i1 %t2401, label %fixfast891, label %fixslow892
fixfast891:
  %t2402 = icmp slt i64 %t2398, %t2390
  %t2403 = select i1 %t2402, i64 257, i64 1
  br label %fixmerge893
fixslow892:
  %t2404 = call i64 @rt_lt(i64 %t2398, i64 %t2390)
  br label %fixmerge893
fixmerge893:
  %t2405 = phi i64 [ %t2403, %fixfast891 ], [ %t2404, %fixslow892 ]
  %t2406 = icmp ne i64 %t2405, 1
  br i1 %t2406, label %then894, label %else895
then894:
  %t2407 = or i64 %t2390, %a1
  %t2408 = and i64 %t2407, 7
  %t2409 = icmp eq i64 %t2408, 0
  br i1 %t2409, label %fixfast896, label %fixslow897
fixfast896:
  %t2410 = icmp eq i64 %t2390, %a1
  %t2411 = select i1 %t2410, i64 257, i64 1
  br label %fixmerge898
fixslow897:
  %t2412 = call i64 @rt_num_eq(i64 %t2390, i64 %a1)
  br label %fixmerge898
fixmerge898:
  %t2413 = phi i64 [ %t2411, %fixfast896 ], [ %t2412, %fixslow897 ]
  ret i64 %t2413
else895:
  ret i64 1
else884:
  ret i64 1
else879:
  ret i64 1
else874:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2418 = icmp eq i64 %argc, 2
  br i1 %t2418, label %argok900, label %arityerr899
arityerr899:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok900:
  %t2419 = call i64 @rt_not(i64 %a1)
  %t2420 = icmp ne i64 %t2419, 1
  br i1 %t2420, label %then901, label %else902
then901:
  ret i64 %a0
else902:
  %t2421 = or i64 %a1, 16
  %t2422 = and i64 %t2421, 7
  %t2423 = icmp eq i64 %t2422, 0
  br i1 %t2423, label %fixfast903, label %fixslow904
fixfast903:
  %t2424 = icmp eq i64 %a1, 16
  %t2425 = select i1 %t2424, i64 257, i64 1
  br label %fixmerge905
fixslow904:
  %t2426 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge905
fixmerge905:
  %t2427 = phi i64 [ %t2425, %fixfast903 ], [ %t2426, %fixslow904 ]
  %t2428 = icmp ne i64 %t2427, 1
  br i1 %t2428, label %then906, label %else907
then906:
  %t2429 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2429
else907:
  %t2430 = call i64 @rt_exact_p(i64 %a0)
  %t2431 = icmp ne i64 %t2430, 1
  br i1 %t2431, label %then908, label %else909
then908:
  ret i64 %a0
else909:
  %t2432 = call i64 @rt_flo_truncate(i64 %a0)
  %t2433 = or i64 %a0, %t2432
  %t2434 = and i64 %t2433, 7
  %t2435 = icmp eq i64 %t2434, 0
  br i1 %t2435, label %fixfast910, label %fixslow911
fixfast910:
  %t2436 = icmp eq i64 %a0, %t2432
  %t2437 = select i1 %t2436, i64 257, i64 1
  br label %fixmerge912
fixslow911:
  %t2438 = call i64 @rt_num_eq(i64 %a0, i64 %t2432)
  br label %fixmerge912
fixmerge912:
  %t2439 = phi i64 [ %t2437, %fixfast910 ], [ %t2438, %fixslow911 ]
  %t2440 = icmp ne i64 %t2439, 1
  br i1 %t2440, label %then913, label %else914
then913:
  %t2441 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2441
else914:
  %t2442 = call i64 @rt_intern(ptr @.str.sym.8)
  ret i64 %t2442
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2447 = icmp eq i64 %argc, 3
  br i1 %t2447, label %argok916, label %arityerr915
arityerr915:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok916:
  %t2448 = or i64 %a1, 80
  %t2449 = and i64 %t2448, 7
  %t2450 = icmp eq i64 %t2449, 0
  br i1 %t2450, label %fixfast917, label %fixslow918
fixfast917:
  %t2451 = icmp eq i64 %a1, 80
  %t2452 = select i1 %t2451, i64 257, i64 1
  br label %fixmerge919
fixslow918:
  %t2453 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge919
fixmerge919:
  %t2454 = phi i64 [ %t2452, %fixfast917 ], [ %t2453, %fixslow918 ]
  %t2455 = icmp ne i64 %t2454, 1
  br i1 %t2455, label %then920, label %else921
then920:
  %t2456 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2456)
  %t2457 = and i64 %t2456, -8
  %t2458 = inttoptr i64 %t2457 to ptr
  %t2459 = load i64, ptr %t2458
  %t2460 = inttoptr i64 %t2459 to ptr
  %t2461 = call fastcc i64%t2460(i64 %t2456, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2462 = icmp ne i64 %t2461, 1
  br i1 %t2462, label %then922, label %else923
then922:
  %t2463 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2463)
  %t2464 = and i64 %t2463, -8
  %t2465 = inttoptr i64 %t2464 to ptr
  %t2466 = load i64, ptr %t2465
  %t2467 = inttoptr i64 %t2466 to ptr
  %t2468 = call fastcc i64%t2467(i64 %t2463, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2469 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2469)
  %t2470 = and i64 %t2469, -8
  %t2471 = inttoptr i64 %t2470 to ptr
  %t2472 = load i64, ptr %t2471
  %t2473 = inttoptr i64 %t2472 to ptr
  %t2474 = musttail call fastcc i64 %t2473(i64 %t2469, i64 2, i64 %t2468, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2474
else923:
  %t2475 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2475)
  %t2476 = and i64 %t2475, -8
  %t2477 = inttoptr i64 %t2476 to ptr
  %t2478 = load i64, ptr %t2477
  %t2479 = inttoptr i64 %t2478 to ptr
  %t2480 = call fastcc i64%t2479(i64 %t2475, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2481 = icmp ne i64 %t2480, 1
  br i1 %t2481, label %then924, label %else925
then924:
  %t2482 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2483 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2483)
  %t2484 = and i64 %t2483, -8
  %t2485 = inttoptr i64 %t2484 to ptr
  %t2486 = load i64, ptr %t2485
  %t2487 = inttoptr i64 %t2486 to ptr
  %t2488 = musttail call fastcc i64 %t2487(i64 %t2483, i64 2, i64 %t2482, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2488
else925:
  %t2489 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2489)
  %t2490 = and i64 %t2489, -8
  %t2491 = inttoptr i64 %t2490 to ptr
  %t2492 = load i64, ptr %t2491
  %t2493 = inttoptr i64 %t2492 to ptr
  %t2494 = call fastcc i64%t2493(i64 %t2489, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2495 = call i64 @rt_not(i64 %t2494)
  %t2496 = icmp ne i64 %t2495, 1
  br i1 %t2496, label %then926, label %else927
then926:
  %t2497 = call i64 @rt_intern(ptr @.str.sym.9)
  ret i64 %t2497
else927:
  %t2498 = icmp ne i64 %a2, 1
  br i1 %t2498, label %then928, label %else929
then928:
  %t2499 = or i64 %a2, 8
  %t2500 = and i64 %t2499, 7
  %t2501 = icmp eq i64 %t2500, 0
  br i1 %t2501, label %fixfast931, label %fixslow932
fixfast931:
  %t2502 = icmp eq i64 %a2, 8
  %t2503 = select i1 %t2502, i64 257, i64 1
  br label %fixmerge933
fixslow932:
  %t2504 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge933
fixmerge933:
  %t2505 = phi i64 [ %t2503, %fixfast931 ], [ %t2504, %fixslow932 ]
  br label %merge930
else929:
  br label %merge930
merge930:
  %t2506 = phi i64 [ %t2505, %fixmerge933 ], [ 1, %else929 ]
  %t2507 = icmp ne i64 %t2506, 1
  br i1 %t2507, label %then934, label %else935
then934:
  %t2508 = call i64 @rt_intern(ptr @.str.sym.10)
  ret i64 %t2508
else935:
  %t2509 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2509)
  %t2510 = and i64 %t2509, -8
  %t2511 = inttoptr i64 %t2510 to ptr
  %t2512 = load i64, ptr %t2511
  %t2513 = inttoptr i64 %t2512 to ptr
  %t2514 = musttail call fastcc i64 %t2513(i64 %t2509, i64 2, i64 %t2494, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2514
else921:
  %t2515 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2515)
  %t2516 = and i64 %t2515, -8
  %t2517 = inttoptr i64 %t2516 to ptr
  %t2518 = load i64, ptr %t2517
  %t2519 = inttoptr i64 %t2518 to ptr
  %t2520 = call fastcc i64%t2519(i64 %t2515, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2521 = icmp ne i64 %t2520, 1
  br i1 %t2521, label %then936, label %else937
then936:
  %t2522 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2522)
  %t2523 = and i64 %t2522, -8
  %t2524 = inttoptr i64 %t2523 to ptr
  %t2525 = load i64, ptr %t2524
  %t2526 = inttoptr i64 %t2525 to ptr
  %t2527 = musttail call fastcc i64 %t2526(i64 %t2522, i64 2, i64 %t2520, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2527
else937:
  %t2528 = call i64 @rt_intern(ptr @.str.sym.9)
  ret i64 %t2528
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2533 = icmp eq i64 %argc, 2
  br i1 %t2533, label %argok939, label %arityerr938
arityerr938:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok939:
  %t2534 = call i64 @rt_string_length(i64 %a0)
  %t2535 = or i64 0, %t2534
  %t2536 = and i64 %t2535, 7
  %t2537 = icmp eq i64 %t2536, 0
  br i1 %t2537, label %fixfast940, label %fixslow941
fixfast940:
  %t2538 = icmp slt i64 0, %t2534
  %t2539 = select i1 %t2538, i64 257, i64 1
  br label %fixmerge942
fixslow941:
  %t2540 = call i64 @rt_lt(i64 0, i64 %t2534)
  br label %fixmerge942
fixmerge942:
  %t2541 = phi i64 [ %t2539, %fixfast940 ], [ %t2540, %fixslow941 ]
  %t2542 = icmp ne i64 %t2541, 1
  br i1 %t2542, label %then943, label %else944
then943:
  %t2543 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2544 = call i64 @rt_char_to_integer(i64 %t2543)
  %t2545 = or i64 %t2544, 280
  %t2546 = and i64 %t2545, 7
  %t2547 = icmp eq i64 %t2546, 0
  br i1 %t2547, label %fixfast946, label %fixslow947
fixfast946:
  %t2548 = icmp eq i64 %t2544, 280
  %t2549 = select i1 %t2548, i64 257, i64 1
  br label %fixmerge948
fixslow947:
  %t2550 = call i64 @rt_num_eq(i64 %t2544, i64 280)
  br label %fixmerge948
fixmerge948:
  %t2551 = phi i64 [ %t2549, %fixfast946 ], [ %t2550, %fixslow947 ]
  br label %merge945
else944:
  br label %merge945
merge945:
  %t2552 = phi i64 [ %t2551, %fixmerge948 ], [ 1, %else944 ]
  %t2553 = icmp ne i64 %t2552, 1
  br i1 %t2553, label %then949, label %else950
then949:
  %t2554 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2554)
  %t2555 = and i64 %t2554, -8
  %t2556 = inttoptr i64 %t2555 to ptr
  %t2557 = load i64, ptr %t2556
  %t2558 = inttoptr i64 %t2557 to ptr
  %t2559 = call fastcc i64%t2558(i64 %t2554, i64 5, i64 %a0, i64 %t2534, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2560 = call i64 @rt_not(i64 %t2559)
  %t2561 = icmp ne i64 %t2560, 1
  br i1 %t2561, label %then951, label %else952
then951:
  %t2562 = call i64 @rt_intern(ptr @.str.sym.10)
  ret i64 %t2562
else952:
  %t2563 = call i64 @rt_car(i64 %t2559)
  %t2564 = icmp ne i64 %t2563, 1
  br i1 %t2564, label %then953, label %else954
then953:
  %t2565 = call i64 @rt_car(i64 %t2559)
  br label %merge955
else954:
  br label %merge955
merge955:
  %t2566 = phi i64 [ %t2565, %then953 ], [ %a1, %else954 ]
  %t2567 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2567)
  %t2568 = and i64 %t2567, -8
  %t2569 = inttoptr i64 %t2568 to ptr
  %t2570 = load i64, ptr %t2569
  %t2571 = inttoptr i64 %t2570 to ptr
  %t2572 = call fastcc i64%t2571(i64 %t2567, i64 1, i64 %t2559, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2573 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2573)
  %t2574 = and i64 %t2573, -8
  %t2575 = inttoptr i64 %t2574 to ptr
  %t2576 = load i64, ptr %t2575
  %t2577 = inttoptr i64 %t2576 to ptr
  %t2578 = call fastcc i64%t2577(i64 %t2573, i64 1, i64 %t2559, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2579 = call i64 @rt_substring(i64 %a0, i64 %t2578, i64 %t2534)
  %t2580 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2580)
  %t2581 = and i64 %t2580, -8
  %t2582 = inttoptr i64 %t2581 to ptr
  %t2583 = load i64, ptr %t2582
  %t2584 = inttoptr i64 %t2583 to ptr
  %t2585 = call fastcc i64%t2584(i64 %t2580, i64 3, i64 %t2579, i64 %t2566, i64 %t2572, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2586 = call i64 @rt_intern(ptr @.str.sym.9)
  %t2587 = call i64 @rt_eq_p(i64 %t2585, i64 %t2586)
  %t2588 = icmp ne i64 %t2587, 1
  br i1 %t2588, label %then956, label %else957
then956:
  %t2589 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2589)
  %t2590 = and i64 %t2589, -8
  %t2591 = inttoptr i64 %t2590 to ptr
  %t2592 = load i64, ptr %t2591
  %t2593 = inttoptr i64 %t2592 to ptr
  %t2594 = call fastcc i64%t2593(i64 %t2589, i64 4, i64 %a0, i64 %t2534, i64 %t2578, i64 %t2566, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2595 = icmp ne i64 %t2594, 1
  br i1 %t2595, label %then958, label %else959
then958:
  %t2596 = call i64 @rt_intern(ptr @.str.sym.8)
  ret i64 %t2596
else959:
  %t2597 = call i64 @rt_intern(ptr @.str.sym.10)
  ret i64 %t2597
else957:
  ret i64 %t2585
else950:
  %t2598 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2598)
  %t2599 = and i64 %t2598, -8
  %t2600 = inttoptr i64 %t2599 to ptr
  %t2601 = load i64, ptr %t2600
  %t2602 = inttoptr i64 %t2601 to ptr
  %t2603 = call fastcc i64%t2602(i64 %t2598, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2604 = call i64 @rt_intern(ptr @.str.sym.9)
  %t2605 = call i64 @rt_eq_p(i64 %t2603, i64 %t2604)
  %t2606 = icmp ne i64 %t2605, 1
  br i1 %t2606, label %then960, label %else961
then960:
  %t2607 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2607)
  %t2608 = and i64 %t2607, -8
  %t2609 = inttoptr i64 %t2608 to ptr
  %t2610 = load i64, ptr %t2609
  %t2611 = inttoptr i64 %t2610 to ptr
  %t2612 = call fastcc i64%t2611(i64 %t2607, i64 4, i64 %a0, i64 %t2534, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2613 = icmp ne i64 %t2612, 1
  br i1 %t2613, label %then962, label %else963
then962:
  %t2614 = call i64 @rt_intern(ptr @.str.sym.8)
  ret i64 %t2614
else963:
  ret i64 %t2603
else961:
  ret i64 %t2603
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2619 = icmp eq i64 %argc, 1
  br i1 %t2619, label %argok965, label %arityerr964
arityerr964:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok965:
  %t2620 = call i64 @rt_intern(ptr @.str.sym.8)
  %t2621 = call i64 @rt_eq_p(i64 %a0, i64 %t2620)
  %t2622 = icmp ne i64 %t2621, 1
  br i1 %t2622, label %then966, label %else967
then966:
  ret i64 %t2621
else967:
  %t2623 = call i64 @rt_intern(ptr @.str.sym.10)
  %t2624 = call i64 @rt_eq_p(i64 %a0, i64 %t2623)
  ret i64 %t2624
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2629 = icmp eq i64 %argc, 1
  br i1 %t2629, label %argok969, label %arityerr968
arityerr968:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok969:
  %t2630 = call i64 @rt_char_to_integer(i64 %a0)
  %t2631 = or i64 512, %t2630
  %t2632 = and i64 %t2631, 7
  %t2633 = icmp eq i64 %t2632, 0
  br i1 %t2633, label %fixfast970, label %fixslow971
fixfast970:
  %t2634 = icmp slt i64 512, %t2630
  %t2635 = select i1 %t2634, i64 257, i64 1
  br label %fixmerge972
fixslow971:
  %t2636 = call i64 @rt_lt(i64 512, i64 %t2630)
  br label %fixmerge972
fixmerge972:
  %t2637 = phi i64 [ %t2635, %fixfast970 ], [ %t2636, %fixslow971 ]
  %t2638 = icmp ne i64 %t2637, 1
  br i1 %t2638, label %then973, label %else974
then973:
  %t2639 = or i64 %t2630, 728
  %t2640 = and i64 %t2639, 7
  %t2641 = icmp eq i64 %t2640, 0
  br i1 %t2641, label %fixfast976, label %fixslow977
fixfast976:
  %t2642 = icmp slt i64 %t2630, 728
  %t2643 = select i1 %t2642, i64 257, i64 1
  br label %fixmerge978
fixslow977:
  %t2644 = call i64 @rt_lt(i64 %t2630, i64 728)
  br label %fixmerge978
fixmerge978:
  %t2645 = phi i64 [ %t2643, %fixfast976 ], [ %t2644, %fixslow977 ]
  br label %merge975
else974:
  br label %merge975
merge975:
  %t2646 = phi i64 [ %t2645, %fixmerge978 ], [ 1, %else974 ]
  %t2647 = icmp ne i64 %t2646, 1
  br i1 %t2647, label %then979, label %else980
then979:
  %t2648 = or i64 %t2630, 256
  %t2649 = and i64 %t2648, 7
  %t2650 = icmp eq i64 %t2649, 0
  br i1 %t2650, label %fixfast981, label %fixslow982
fixfast981:
  %t2651 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2630, i64 256)
  %t2652 = extractvalue {i64, i1} %t2651, 0
  %t2653 = extractvalue {i64, i1} %t2651, 1
  br i1 %t2653, label %fixslow982, label %fixmerge983
fixslow982:
  %t2654 = call i64 @rt_add(i64 %t2630, i64 256)
  br label %fixmerge983
fixmerge983:
  %t2655 = phi i64 [ %t2652, %fixfast981 ], [ %t2654, %fixslow982 ]
  %t2656 = call i64 @rt_integer_to_char(i64 %t2655)
  ret i64 %t2656
else980:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_969"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2661 = icmp eq i64 %argc, 2
  br i1 %t2661, label %argok985, label %arityerr984
arityerr984:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok985:
  %t2662 = and i64 %self, -8
  %t2663 = inttoptr i64 %t2662 to ptr
  %t2664 = getelementptr i64, ptr %t2663, i64 1
  %t2665 = load i64, ptr %t2664
  %t2666 = or i64 %a0, %t2665
  %t2667 = and i64 %t2666, 7
  %t2668 = icmp eq i64 %t2667, 0
  br i1 %t2668, label %fixfast986, label %fixslow987
fixfast986:
  %t2669 = icmp eq i64 %a0, %t2665
  %t2670 = select i1 %t2669, i64 257, i64 1
  br label %fixmerge988
fixslow987:
  %t2671 = call i64 @rt_num_eq(i64 %a0, i64 %t2665)
  br label %fixmerge988
fixmerge988:
  %t2672 = phi i64 [ %t2670, %fixfast986 ], [ %t2671, %fixslow987 ]
  %t2673 = icmp ne i64 %t2672, 1
  br i1 %t2673, label %then989, label %else990
then989:
  %t2674 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t2674)
  %t2675 = and i64 %t2674, -8
  %t2676 = inttoptr i64 %t2675 to ptr
  %t2677 = load i64, ptr %t2676
  %t2678 = inttoptr i64 %t2677 to ptr
  %t2679 = call fastcc i64%t2678(i64 %t2674, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2680 = call i64 @rt_list_to_string(i64 %t2679)
  ret i64 %t2680
else990:
  %t2681 = or i64 %a0, 8
  %t2682 = and i64 %t2681, 7
  %t2683 = icmp eq i64 %t2682, 0
  br i1 %t2683, label %fixfast991, label %fixslow992
fixfast991:
  %t2684 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2685 = extractvalue {i64, i1} %t2684, 0
  %t2686 = extractvalue {i64, i1} %t2684, 1
  br i1 %t2686, label %fixslow992, label %fixmerge993
fixslow992:
  %t2687 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge993
fixmerge993:
  %t2688 = phi i64 [ %t2685, %fixfast991 ], [ %t2687, %fixslow992 ]
  %t2689 = and i64 %self, -8
  %t2690 = inttoptr i64 %t2689 to ptr
  %t2691 = getelementptr i64, ptr %t2690, i64 3
  %t2692 = load i64, ptr %t2691
  %t2693 = call i64 @rt_string_ref(i64 %t2692, i64 %a0)
  %t2694 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2694)
  %t2695 = and i64 %t2694, -8
  %t2696 = inttoptr i64 %t2695 to ptr
  %t2697 = load i64, ptr %t2696
  %t2698 = inttoptr i64 %t2697 to ptr
  %t2699 = call fastcc i64%t2698(i64 %t2694, i64 1, i64 %t2693, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2700 = call i64 @rt_cons(i64 %t2699, i64 %a1)
  %t2701 = musttail call fastcc i64 @"emit.internal:code_969"(i64 %self, i64 2, i64 %t2688, i64 %t2700, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2701
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2702 = icmp eq i64 %argc, 1
  br i1 %t2702, label %argok995, label %arityerr994
arityerr994:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok995:
  %t2703 = call i64 @rt_string_length(i64 %a0)
  %t2704 = call ptr @rt_alloc_words(i64 4)
  %t2705 = ptrtoint ptr %t2704 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_969" to i64), ptr %t2704
  %t2706 = or i64 %t2705, 4
  %t2707 = getelementptr i64, ptr %t2704, i64 1
  store i64 %t2703, ptr %t2707
  %t2708 = getelementptr i64, ptr %t2704, i64 2
  store i64 %t2706, ptr %t2708
  %t2709 = getelementptr i64, ptr %t2704, i64 3
  store i64 %a0, ptr %t2709
  %t2710 = musttail call fastcc i64 @"emit.internal:code_969"(i64 %t2706, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2710
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2715 = icmp eq i64 %argc, 4
  br i1 %t2715, label %argok997, label %arityerr996
arityerr996:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok997:
  %t2716 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2716)
  %t2717 = and i64 %t2716, -8
  %t2718 = inttoptr i64 %t2717 to ptr
  %t2719 = load i64, ptr %t2718
  %t2720 = inttoptr i64 %t2719 to ptr
  %t2721 = call fastcc i64%t2720(i64 %t2716, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2722 = or i64 %a2, %t2721
  %t2723 = and i64 %t2722, 7
  %t2724 = icmp eq i64 %t2723, 0
  br i1 %t2724, label %fixfast998, label %fixslow999
fixfast998:
  %t2725 = icmp eq i64 %a2, %t2721
  %t2726 = select i1 %t2725, i64 257, i64 1
  br label %fixmerge1000
fixslow999:
  %t2727 = call i64 @rt_num_eq(i64 %a2, i64 %t2721)
  br label %fixmerge1000
fixmerge1000:
  %t2728 = phi i64 [ %t2726, %fixfast998 ], [ %t2727, %fixslow999 ]
  %t2729 = icmp ne i64 %t2728, 1
  br i1 %t2729, label %then1001, label %else1002
then1001:
  %t2730 = call i64 @rt_intern(ptr @.str.sym.11)
  %t2731 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2731)
  %t2732 = and i64 %t2731, -8
  %t2733 = inttoptr i64 %t2732 to ptr
  %t2734 = load i64, ptr %t2733
  %t2735 = inttoptr i64 %t2734 to ptr
  %t2736 = musttail call fastcc i64 %t2735(i64 %t2731, i64 2, i64 %t2730, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2736
else1002:
  %t2737 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t2721)
  %t2738 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t2738)
  %t2739 = and i64 %t2738, -8
  %t2740 = inttoptr i64 %t2739 to ptr
  %t2741 = load i64, ptr %t2740
  %t2742 = inttoptr i64 %t2741 to ptr
  %t2743 = call fastcc i64%t2742(i64 %t2738, i64 2, i64 %t2737, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2744 = call i64 @rt_intern(ptr @.str.sym.9)
  %t2745 = call i64 @rt_eq_p(i64 %t2743, i64 %t2744)
  %t2746 = icmp ne i64 %t2745, 1
  br i1 %t2746, label %then1003, label %else1004
then1003:
  %t2747 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t2747)
  %t2748 = and i64 %t2747, -8
  %t2749 = inttoptr i64 %t2748 to ptr
  %t2750 = load i64, ptr %t2749
  %t2751 = inttoptr i64 %t2750 to ptr
  %t2752 = call fastcc i64%t2751(i64 %t2747, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2753 = icmp ne i64 %t2752, 1
  br i1 %t2753, label %then1005, label %else1006
then1005:
  %t2754 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t2754)
  %t2755 = and i64 %t2754, -8
  %t2756 = inttoptr i64 %t2755 to ptr
  %t2757 = load i64, ptr %t2756
  %t2758 = inttoptr i64 %t2757 to ptr
  %t2759 = call fastcc i64%t2758(i64 %t2754, i64 1, i64 %t2737, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1007
else1006:
  br label %merge1007
merge1007:
  %t2760 = phi i64 [ %t2759, %then1005 ], [ %t2737, %else1006 ]
  %t2761 = call i64 @rt_string_to_symbol(i64 %t2760)
  %t2762 = call i64 @rt_cons(i64 %t2761, i64 %t2721)
  ret i64 %t2762
else1004:
  %t2763 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t2763)
  %t2764 = and i64 %t2763, -8
  %t2765 = inttoptr i64 %t2764 to ptr
  %t2766 = load i64, ptr %t2765
  %t2767 = inttoptr i64 %t2766 to ptr
  %t2768 = call fastcc i64%t2767(i64 %t2763, i64 1, i64 %t2743, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2769 = icmp ne i64 %t2768, 1
  br i1 %t2769, label %then1008, label %else1009
then1008:
  %t2770 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2770)
  %t2771 = and i64 %t2770, -8
  %t2772 = inttoptr i64 %t2771 to ptr
  %t2773 = load i64, ptr %t2772
  %t2774 = inttoptr i64 %t2773 to ptr
  %t2775 = musttail call fastcc i64 %t2774(i64 %t2770, i64 2, i64 %t2743, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2775
else1009:
  %t2776 = call i64 @rt_cons(i64 %t2743, i64 %t2721)
  ret i64 %t2776
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2781 = icmp eq i64 %argc, 3
  br i1 %t2781, label %argok1011, label %arityerr1010
arityerr1010:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1011:
  %t2782 = or i64 0, %a2
  %t2783 = and i64 %t2782, 7
  %t2784 = icmp eq i64 %t2783, 0
  br i1 %t2784, label %fixfast1012, label %fixslow1013
fixfast1012:
  %t2785 = icmp slt i64 0, %a2
  %t2786 = select i1 %t2785, i64 257, i64 1
  br label %fixmerge1014
fixslow1013:
  %t2787 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1014
fixmerge1014:
  %t2788 = phi i64 [ %t2786, %fixfast1012 ], [ %t2787, %fixslow1013 ]
  %t2789 = icmp ne i64 %t2788, 1
  br i1 %t2789, label %then1015, label %else1016
then1015:
  br label %merge1017
else1016:
  %t2790 = or i64 0, %a2
  %t2791 = and i64 %t2790, 7
  %t2792 = icmp eq i64 %t2791, 0
  br i1 %t2792, label %fixfast1018, label %fixslow1019
fixfast1018:
  %t2793 = icmp eq i64 0, %a2
  %t2794 = select i1 %t2793, i64 257, i64 1
  br label %fixmerge1020
fixslow1019:
  %t2795 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1020
fixmerge1020:
  %t2796 = phi i64 [ %t2794, %fixfast1018 ], [ %t2795, %fixslow1019 ]
  br label %merge1017
merge1017:
  %t2797 = phi i64 [ 257, %then1015 ], [ %t2796, %fixmerge1020 ]
  %t2798 = icmp ne i64 %t2797, 1
  br i1 %t2798, label %then1021, label %else1022
then1021:
  %t2799 = or i64 %a2, %a1
  %t2800 = and i64 %t2799, 7
  %t2801 = icmp eq i64 %t2800, 0
  br i1 %t2801, label %fixfast1024, label %fixslow1025
fixfast1024:
  %t2802 = icmp slt i64 %a2, %a1
  %t2803 = select i1 %t2802, i64 257, i64 1
  br label %fixmerge1026
fixslow1025:
  %t2804 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1026
fixmerge1026:
  %t2805 = phi i64 [ %t2803, %fixfast1024 ], [ %t2804, %fixslow1025 ]
  br label %merge1023
else1022:
  br label %merge1023
merge1023:
  %t2806 = phi i64 [ %t2805, %fixmerge1026 ], [ 1, %else1022 ]
  %t2807 = icmp ne i64 %t2806, 1
  br i1 %t2807, label %then1027, label %else1028
then1027:
  %t2808 = or i64 %a2, 8
  %t2809 = and i64 %t2808, 7
  %t2810 = icmp eq i64 %t2809, 0
  br i1 %t2810, label %fixfast1029, label %fixslow1030
fixfast1029:
  %t2811 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2812 = extractvalue {i64, i1} %t2811, 0
  %t2813 = extractvalue {i64, i1} %t2811, 1
  br i1 %t2813, label %fixslow1030, label %fixmerge1031
fixslow1030:
  %t2814 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1031
fixmerge1031:
  %t2815 = phi i64 [ %t2812, %fixfast1029 ], [ %t2814, %fixslow1030 ]
  %t2816 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2816)
  %t2817 = and i64 %t2816, -8
  %t2818 = inttoptr i64 %t2817 to ptr
  %t2819 = load i64, ptr %t2818
  %t2820 = inttoptr i64 %t2819 to ptr
  %t2821 = call fastcc i64%t2820(i64 %t2816, i64 3, i64 %a0, i64 %a1, i64 %t2815, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2822 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t2821)
  ret i64 %t2822
else1028:
  %t2823 = call i64 @rt_make_string(ptr @.str.lit.12, i64 0)
  ret i64 %t2823
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2828 = icmp eq i64 %argc, 1
  br i1 %t2828, label %argok1033, label %arityerr1032
arityerr1032:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1033:
  %t2829 = call i64 @rt_char_to_integer(i64 %a0)
  %t2830 = or i64 376, %t2829
  %t2831 = and i64 %t2830, 7
  %t2832 = icmp eq i64 %t2831, 0
  br i1 %t2832, label %fixfast1034, label %fixslow1035
fixfast1034:
  %t2833 = icmp slt i64 376, %t2829
  %t2834 = select i1 %t2833, i64 257, i64 1
  br label %fixmerge1036
fixslow1035:
  %t2835 = call i64 @rt_lt(i64 376, i64 %t2829)
  br label %fixmerge1036
fixmerge1036:
  %t2836 = phi i64 [ %t2834, %fixfast1034 ], [ %t2835, %fixslow1035 ]
  %t2837 = icmp ne i64 %t2836, 1
  br i1 %t2837, label %then1037, label %else1038
then1037:
  %t2838 = or i64 %t2829, 464
  %t2839 = and i64 %t2838, 7
  %t2840 = icmp eq i64 %t2839, 0
  br i1 %t2840, label %fixfast1040, label %fixslow1041
fixfast1040:
  %t2841 = icmp slt i64 %t2829, 464
  %t2842 = select i1 %t2841, i64 257, i64 1
  br label %fixmerge1042
fixslow1041:
  %t2843 = call i64 @rt_lt(i64 %t2829, i64 464)
  br label %fixmerge1042
fixmerge1042:
  %t2844 = phi i64 [ %t2842, %fixfast1040 ], [ %t2843, %fixslow1041 ]
  br label %merge1039
else1038:
  br label %merge1039
merge1039:
  %t2845 = phi i64 [ %t2844, %fixmerge1042 ], [ 1, %else1038 ]
  %t2846 = icmp ne i64 %t2845, 1
  br i1 %t2846, label %then1043, label %else1044
then1043:
  %t2847 = or i64 %t2829, 384
  %t2848 = and i64 %t2847, 7
  %t2849 = icmp eq i64 %t2848, 0
  br i1 %t2849, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t2850 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2829, i64 384)
  %t2851 = extractvalue {i64, i1} %t2850, 0
  %t2852 = extractvalue {i64, i1} %t2850, 1
  br i1 %t2852, label %fixslow1046, label %fixmerge1047
fixslow1046:
  %t2853 = call i64 @rt_sub(i64 %t2829, i64 384)
  br label %fixmerge1047
fixmerge1047:
  %t2854 = phi i64 [ %t2851, %fixfast1045 ], [ %t2853, %fixslow1046 ]
  ret i64 %t2854
else1044:
  %t2855 = or i64 768, %t2829
  %t2856 = and i64 %t2855, 7
  %t2857 = icmp eq i64 %t2856, 0
  br i1 %t2857, label %fixfast1048, label %fixslow1049
fixfast1048:
  %t2858 = icmp slt i64 768, %t2829
  %t2859 = select i1 %t2858, i64 257, i64 1
  br label %fixmerge1050
fixslow1049:
  %t2860 = call i64 @rt_lt(i64 768, i64 %t2829)
  br label %fixmerge1050
fixmerge1050:
  %t2861 = phi i64 [ %t2859, %fixfast1048 ], [ %t2860, %fixslow1049 ]
  %t2862 = icmp ne i64 %t2861, 1
  br i1 %t2862, label %then1051, label %else1052
then1051:
  %t2863 = or i64 %t2829, 824
  %t2864 = and i64 %t2863, 7
  %t2865 = icmp eq i64 %t2864, 0
  br i1 %t2865, label %fixfast1054, label %fixslow1055
fixfast1054:
  %t2866 = icmp slt i64 %t2829, 824
  %t2867 = select i1 %t2866, i64 257, i64 1
  br label %fixmerge1056
fixslow1055:
  %t2868 = call i64 @rt_lt(i64 %t2829, i64 824)
  br label %fixmerge1056
fixmerge1056:
  %t2869 = phi i64 [ %t2867, %fixfast1054 ], [ %t2868, %fixslow1055 ]
  br label %merge1053
else1052:
  br label %merge1053
merge1053:
  %t2870 = phi i64 [ %t2869, %fixmerge1056 ], [ 1, %else1052 ]
  %t2871 = icmp ne i64 %t2870, 1
  br i1 %t2871, label %then1057, label %else1058
then1057:
  %t2872 = or i64 %t2829, 696
  %t2873 = and i64 %t2872, 7
  %t2874 = icmp eq i64 %t2873, 0
  br i1 %t2874, label %fixfast1059, label %fixslow1060
fixfast1059:
  %t2875 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2829, i64 696)
  %t2876 = extractvalue {i64, i1} %t2875, 0
  %t2877 = extractvalue {i64, i1} %t2875, 1
  br i1 %t2877, label %fixslow1060, label %fixmerge1061
fixslow1060:
  %t2878 = call i64 @rt_sub(i64 %t2829, i64 696)
  br label %fixmerge1061
fixmerge1061:
  %t2879 = phi i64 [ %t2876, %fixfast1059 ], [ %t2878, %fixslow1060 ]
  ret i64 %t2879
else1058:
  %t2880 = or i64 512, %t2829
  %t2881 = and i64 %t2880, 7
  %t2882 = icmp eq i64 %t2881, 0
  br i1 %t2882, label %fixfast1062, label %fixslow1063
fixfast1062:
  %t2883 = icmp slt i64 512, %t2829
  %t2884 = select i1 %t2883, i64 257, i64 1
  br label %fixmerge1064
fixslow1063:
  %t2885 = call i64 @rt_lt(i64 512, i64 %t2829)
  br label %fixmerge1064
fixmerge1064:
  %t2886 = phi i64 [ %t2884, %fixfast1062 ], [ %t2885, %fixslow1063 ]
  %t2887 = icmp ne i64 %t2886, 1
  br i1 %t2887, label %then1065, label %else1066
then1065:
  %t2888 = or i64 %t2829, 568
  %t2889 = and i64 %t2888, 7
  %t2890 = icmp eq i64 %t2889, 0
  br i1 %t2890, label %fixfast1068, label %fixslow1069
fixfast1068:
  %t2891 = icmp slt i64 %t2829, 568
  %t2892 = select i1 %t2891, i64 257, i64 1
  br label %fixmerge1070
fixslow1069:
  %t2893 = call i64 @rt_lt(i64 %t2829, i64 568)
  br label %fixmerge1070
fixmerge1070:
  %t2894 = phi i64 [ %t2892, %fixfast1068 ], [ %t2893, %fixslow1069 ]
  br label %merge1067
else1066:
  br label %merge1067
merge1067:
  %t2895 = phi i64 [ %t2894, %fixmerge1070 ], [ 1, %else1066 ]
  %t2896 = icmp ne i64 %t2895, 1
  br i1 %t2896, label %then1071, label %else1072
then1071:
  %t2897 = or i64 %t2829, 440
  %t2898 = and i64 %t2897, 7
  %t2899 = icmp eq i64 %t2898, 0
  br i1 %t2899, label %fixfast1073, label %fixslow1074
fixfast1073:
  %t2900 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2829, i64 440)
  %t2901 = extractvalue {i64, i1} %t2900, 0
  %t2902 = extractvalue {i64, i1} %t2900, 1
  br i1 %t2902, label %fixslow1074, label %fixmerge1075
fixslow1074:
  %t2903 = call i64 @rt_sub(i64 %t2829, i64 440)
  br label %fixmerge1075
fixmerge1075:
  %t2904 = phi i64 [ %t2901, %fixfast1073 ], [ %t2903, %fixslow1074 ]
  ret i64 %t2904
else1072:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2909 = icmp eq i64 %argc, 1
  br i1 %t2909, label %argok1077, label %arityerr1076
arityerr1076:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1077:
  %t2910 = call i64 @rt_char_to_integer(i64 %a0)
  %t2911 = or i64 376, %t2910
  %t2912 = and i64 %t2911, 7
  %t2913 = icmp eq i64 %t2912, 0
  br i1 %t2913, label %fixfast1078, label %fixslow1079
fixfast1078:
  %t2914 = icmp slt i64 376, %t2910
  %t2915 = select i1 %t2914, i64 257, i64 1
  br label %fixmerge1080
fixslow1079:
  %t2916 = call i64 @rt_lt(i64 376, i64 %t2910)
  br label %fixmerge1080
fixmerge1080:
  %t2917 = phi i64 [ %t2915, %fixfast1078 ], [ %t2916, %fixslow1079 ]
  %t2918 = icmp ne i64 %t2917, 1
  br i1 %t2918, label %then1081, label %else1082
then1081:
  %t2919 = or i64 %t2910, 464
  %t2920 = and i64 %t2919, 7
  %t2921 = icmp eq i64 %t2920, 0
  br i1 %t2921, label %fixfast1084, label %fixslow1085
fixfast1084:
  %t2922 = icmp slt i64 %t2910, 464
  %t2923 = select i1 %t2922, i64 257, i64 1
  br label %fixmerge1086
fixslow1085:
  %t2924 = call i64 @rt_lt(i64 %t2910, i64 464)
  br label %fixmerge1086
fixmerge1086:
  %t2925 = phi i64 [ %t2923, %fixfast1084 ], [ %t2924, %fixslow1085 ]
  br label %merge1083
else1082:
  br label %merge1083
merge1083:
  %t2926 = phi i64 [ %t2925, %fixmerge1086 ], [ 1, %else1082 ]
  %t2927 = icmp ne i64 %t2926, 1
  br i1 %t2927, label %then1087, label %else1088
then1087:
  ret i64 257
else1088:
  %t2928 = or i64 768, %t2910
  %t2929 = and i64 %t2928, 7
  %t2930 = icmp eq i64 %t2929, 0
  br i1 %t2930, label %fixfast1089, label %fixslow1090
fixfast1089:
  %t2931 = icmp slt i64 768, %t2910
  %t2932 = select i1 %t2931, i64 257, i64 1
  br label %fixmerge1091
fixslow1090:
  %t2933 = call i64 @rt_lt(i64 768, i64 %t2910)
  br label %fixmerge1091
fixmerge1091:
  %t2934 = phi i64 [ %t2932, %fixfast1089 ], [ %t2933, %fixslow1090 ]
  %t2935 = icmp ne i64 %t2934, 1
  br i1 %t2935, label %then1092, label %else1093
then1092:
  %t2936 = or i64 %t2910, 824
  %t2937 = and i64 %t2936, 7
  %t2938 = icmp eq i64 %t2937, 0
  br i1 %t2938, label %fixfast1095, label %fixslow1096
fixfast1095:
  %t2939 = icmp slt i64 %t2910, 824
  %t2940 = select i1 %t2939, i64 257, i64 1
  br label %fixmerge1097
fixslow1096:
  %t2941 = call i64 @rt_lt(i64 %t2910, i64 824)
  br label %fixmerge1097
fixmerge1097:
  %t2942 = phi i64 [ %t2940, %fixfast1095 ], [ %t2941, %fixslow1096 ]
  br label %merge1094
else1093:
  br label %merge1094
merge1094:
  %t2943 = phi i64 [ %t2942, %fixmerge1097 ], [ 1, %else1093 ]
  %t2944 = icmp ne i64 %t2943, 1
  br i1 %t2944, label %then1098, label %else1099
then1098:
  ret i64 257
else1099:
  %t2945 = or i64 512, %t2910
  %t2946 = and i64 %t2945, 7
  %t2947 = icmp eq i64 %t2946, 0
  br i1 %t2947, label %fixfast1100, label %fixslow1101
fixfast1100:
  %t2948 = icmp slt i64 512, %t2910
  %t2949 = select i1 %t2948, i64 257, i64 1
  br label %fixmerge1102
fixslow1101:
  %t2950 = call i64 @rt_lt(i64 512, i64 %t2910)
  br label %fixmerge1102
fixmerge1102:
  %t2951 = phi i64 [ %t2949, %fixfast1100 ], [ %t2950, %fixslow1101 ]
  %t2952 = icmp ne i64 %t2951, 1
  br i1 %t2952, label %then1103, label %else1104
then1103:
  %t2953 = or i64 %t2910, 568
  %t2954 = and i64 %t2953, 7
  %t2955 = icmp eq i64 %t2954, 0
  br i1 %t2955, label %fixfast1106, label %fixslow1107
fixfast1106:
  %t2956 = icmp slt i64 %t2910, 568
  %t2957 = select i1 %t2956, i64 257, i64 1
  br label %fixmerge1108
fixslow1107:
  %t2958 = call i64 @rt_lt(i64 %t2910, i64 568)
  br label %fixmerge1108
fixmerge1108:
  %t2959 = phi i64 [ %t2957, %fixfast1106 ], [ %t2958, %fixslow1107 ]
  br label %merge1105
else1104:
  br label %merge1105
merge1105:
  %t2960 = phi i64 [ %t2959, %fixmerge1108 ], [ 1, %else1104 ]
  %t2961 = icmp ne i64 %t2960, 1
  br i1 %t2961, label %then1109, label %else1110
then1109:
  ret i64 257
else1110:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2966 = icmp eq i64 %argc, 4
  br i1 %t2966, label %argok1112, label %arityerr1111
arityerr1111:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1112:
  %t2967 = or i64 %a2, %a1
  %t2968 = and i64 %t2967, 7
  %t2969 = icmp eq i64 %t2968, 0
  br i1 %t2969, label %fixfast1113, label %fixslow1114
fixfast1113:
  %t2970 = icmp slt i64 %a2, %a1
  %t2971 = select i1 %t2970, i64 257, i64 1
  br label %fixmerge1115
fixslow1114:
  %t2972 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1115
fixmerge1115:
  %t2973 = phi i64 [ %t2971, %fixfast1113 ], [ %t2972, %fixslow1114 ]
  %t2974 = icmp ne i64 %t2973, 1
  br i1 %t2974, label %then1116, label %else1117
then1116:
  %t2975 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2976 = call i64 @rt_char_to_integer(i64 %t2975)
  %t2977 = or i64 %t2976, 472
  %t2978 = and i64 %t2977, 7
  %t2979 = icmp eq i64 %t2978, 0
  br i1 %t2979, label %fixfast1118, label %fixslow1119
fixfast1118:
  %t2980 = icmp eq i64 %t2976, 472
  %t2981 = select i1 %t2980, i64 257, i64 1
  br label %fixmerge1120
fixslow1119:
  %t2982 = call i64 @rt_num_eq(i64 %t2976, i64 472)
  br label %fixmerge1120
fixmerge1120:
  %t2983 = phi i64 [ %t2981, %fixfast1118 ], [ %t2982, %fixslow1119 ]
  %t2984 = icmp ne i64 %t2983, 1
  br i1 %t2984, label %then1121, label %else1122
then1121:
  %t2985 = or i64 %a2, 8
  %t2986 = and i64 %t2985, 7
  %t2987 = icmp eq i64 %t2986, 0
  br i1 %t2987, label %fixfast1123, label %fixslow1124
fixfast1123:
  %t2988 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2989 = extractvalue {i64, i1} %t2988, 0
  %t2990 = extractvalue {i64, i1} %t2988, 1
  br i1 %t2990, label %fixslow1124, label %fixmerge1125
fixslow1124:
  %t2991 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1125
fixmerge1125:
  %t2992 = phi i64 [ %t2989, %fixfast1123 ], [ %t2991, %fixslow1124 ]
  %t2993 = call i64 @rt_cons(i64 %a3, i64 %t2992)
  ret i64 %t2993
else1122:
  %t2994 = or i64 %a2, 8
  %t2995 = and i64 %t2994, 7
  %t2996 = icmp eq i64 %t2995, 0
  br i1 %t2996, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t2997 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2998 = extractvalue {i64, i1} %t2997, 0
  %t2999 = extractvalue {i64, i1} %t2997, 1
  br i1 %t2999, label %fixslow1127, label %fixmerge1128
fixslow1127:
  %t3000 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1128
fixmerge1128:
  %t3001 = phi i64 [ %t2998, %fixfast1126 ], [ %t3000, %fixslow1127 ]
  %t3002 = or i64 %a3, 128
  %t3003 = and i64 %t3002, 7
  %t3004 = icmp eq i64 %t3003, 0
  br i1 %t3004, label %fixfast1129, label %fixslow1130
fixfast1129:
  %t3005 = ashr i64 %a3, 3
  %t3006 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3005, i64 128)
  %t3007 = extractvalue {i64, i1} %t3006, 0
  %t3008 = extractvalue {i64, i1} %t3006, 1
  br i1 %t3008, label %fixslow1130, label %fixmerge1131
fixslow1130:
  %t3009 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1131
fixmerge1131:
  %t3010 = phi i64 [ %t3007, %fixfast1129 ], [ %t3009, %fixslow1130 ]
  %t3011 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3012 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3012)
  %t3013 = and i64 %t3012, -8
  %t3014 = inttoptr i64 %t3013 to ptr
  %t3015 = load i64, ptr %t3014
  %t3016 = inttoptr i64 %t3015 to ptr
  %t3017 = call fastcc i64%t3016(i64 %t3012, i64 1, i64 %t3011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3018 = or i64 %t3010, %t3017
  %t3019 = and i64 %t3018, 7
  %t3020 = icmp eq i64 %t3019, 0
  br i1 %t3020, label %fixfast1132, label %fixslow1133
fixfast1132:
  %t3021 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3010, i64 %t3017)
  %t3022 = extractvalue {i64, i1} %t3021, 0
  %t3023 = extractvalue {i64, i1} %t3021, 1
  br i1 %t3023, label %fixslow1133, label %fixmerge1134
fixslow1133:
  %t3024 = call i64 @rt_add(i64 %t3010, i64 %t3017)
  br label %fixmerge1134
fixmerge1134:
  %t3025 = phi i64 [ %t3022, %fixfast1132 ], [ %t3024, %fixslow1133 ]
  %t3026 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3026)
  %t3027 = and i64 %t3026, -8
  %t3028 = inttoptr i64 %t3027 to ptr
  %t3029 = load i64, ptr %t3028
  %t3030 = inttoptr i64 %t3029 to ptr
  %t3031 = musttail call fastcc i64 %t3030(i64 %t3026, i64 4, i64 %a0, i64 %a1, i64 %t3001, i64 %t3025, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3031
else1117:
  %t3032 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3032
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3037 = icmp eq i64 %argc, 1
  br i1 %t3037, label %argok1136, label %arityerr1135
arityerr1135:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1136:
  %t3038 = call i64 @rt_char_to_integer(i64 %a0)
  %t3039 = or i64 %t3038, 776
  %t3040 = and i64 %t3039, 7
  %t3041 = icmp eq i64 %t3040, 0
  br i1 %t3041, label %fixfast1137, label %fixslow1138
fixfast1137:
  %t3042 = icmp eq i64 %t3038, 776
  %t3043 = select i1 %t3042, i64 257, i64 1
  br label %fixmerge1139
fixslow1138:
  %t3044 = call i64 @rt_num_eq(i64 %t3038, i64 776)
  br label %fixmerge1139
fixmerge1139:
  %t3045 = phi i64 [ %t3043, %fixfast1137 ], [ %t3044, %fixslow1138 ]
  %t3046 = icmp ne i64 %t3045, 1
  br i1 %t3046, label %then1140, label %else1141
then1140:
  %t3047 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3047
else1141:
  %t3048 = or i64 %t3038, 784
  %t3049 = and i64 %t3048, 7
  %t3050 = icmp eq i64 %t3049, 0
  br i1 %t3050, label %fixfast1142, label %fixslow1143
fixfast1142:
  %t3051 = icmp eq i64 %t3038, 784
  %t3052 = select i1 %t3051, i64 257, i64 1
  br label %fixmerge1144
fixslow1143:
  %t3053 = call i64 @rt_num_eq(i64 %t3038, i64 784)
  br label %fixmerge1144
fixmerge1144:
  %t3054 = phi i64 [ %t3052, %fixfast1142 ], [ %t3053, %fixslow1143 ]
  %t3055 = icmp ne i64 %t3054, 1
  br i1 %t3055, label %then1145, label %else1146
then1145:
  %t3056 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3056
else1146:
  %t3057 = or i64 %t3038, 880
  %t3058 = and i64 %t3057, 7
  %t3059 = icmp eq i64 %t3058, 0
  br i1 %t3059, label %fixfast1147, label %fixslow1148
fixfast1147:
  %t3060 = icmp eq i64 %t3038, 880
  %t3061 = select i1 %t3060, i64 257, i64 1
  br label %fixmerge1149
fixslow1148:
  %t3062 = call i64 @rt_num_eq(i64 %t3038, i64 880)
  br label %fixmerge1149
fixmerge1149:
  %t3063 = phi i64 [ %t3061, %fixfast1147 ], [ %t3062, %fixslow1148 ]
  %t3064 = icmp ne i64 %t3063, 1
  br i1 %t3064, label %then1150, label %else1151
then1150:
  %t3065 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3065
else1151:
  %t3066 = or i64 %t3038, 928
  %t3067 = and i64 %t3066, 7
  %t3068 = icmp eq i64 %t3067, 0
  br i1 %t3068, label %fixfast1152, label %fixslow1153
fixfast1152:
  %t3069 = icmp eq i64 %t3038, 928
  %t3070 = select i1 %t3069, i64 257, i64 1
  br label %fixmerge1154
fixslow1153:
  %t3071 = call i64 @rt_num_eq(i64 %t3038, i64 928)
  br label %fixmerge1154
fixmerge1154:
  %t3072 = phi i64 [ %t3070, %fixfast1152 ], [ %t3071, %fixslow1153 ]
  %t3073 = icmp ne i64 %t3072, 1
  br i1 %t3073, label %then1155, label %else1156
then1155:
  %t3074 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3074
else1156:
  %t3075 = or i64 %t3038, 912
  %t3076 = and i64 %t3075, 7
  %t3077 = icmp eq i64 %t3076, 0
  br i1 %t3077, label %fixfast1157, label %fixslow1158
fixfast1157:
  %t3078 = icmp eq i64 %t3038, 912
  %t3079 = select i1 %t3078, i64 257, i64 1
  br label %fixmerge1159
fixslow1158:
  %t3080 = call i64 @rt_num_eq(i64 %t3038, i64 912)
  br label %fixmerge1159
fixmerge1159:
  %t3081 = phi i64 [ %t3079, %fixfast1157 ], [ %t3080, %fixslow1158 ]
  %t3082 = icmp ne i64 %t3081, 1
  br i1 %t3082, label %then1160, label %else1161
then1160:
  %t3083 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3083
else1161:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3088 = icmp eq i64 %argc, 3
  br i1 %t3088, label %argok1163, label %arityerr1162
arityerr1162:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1163:
  %t3089 = or i64 %a2, %a1
  %t3090 = and i64 %t3089, 7
  %t3091 = icmp eq i64 %t3090, 0
  br i1 %t3091, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t3092 = icmp slt i64 %a2, %a1
  %t3093 = select i1 %t3092, i64 257, i64 1
  br label %fixmerge1166
fixslow1165:
  %t3094 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1166
fixmerge1166:
  %t3095 = phi i64 [ %t3093, %fixfast1164 ], [ %t3094, %fixslow1165 ]
  %t3096 = icmp ne i64 %t3095, 1
  br i1 %t3096, label %then1167, label %else1168
then1167:
  %t3097 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3098 = call i64 @rt_char_to_integer(i64 %t3097)
  %t3099 = or i64 %t3098, 256
  %t3100 = and i64 %t3099, 7
  %t3101 = icmp eq i64 %t3100, 0
  br i1 %t3101, label %fixfast1169, label %fixslow1170
fixfast1169:
  %t3102 = icmp eq i64 %t3098, 256
  %t3103 = select i1 %t3102, i64 257, i64 1
  br label %fixmerge1171
fixslow1170:
  %t3104 = call i64 @rt_num_eq(i64 %t3098, i64 256)
  br label %fixmerge1171
fixmerge1171:
  %t3105 = phi i64 [ %t3103, %fixfast1169 ], [ %t3104, %fixslow1170 ]
  %t3106 = icmp ne i64 %t3105, 1
  br i1 %t3106, label %then1172, label %else1173
then1172:
  br label %merge1174
else1173:
  %t3107 = or i64 %t3098, 72
  %t3108 = and i64 %t3107, 7
  %t3109 = icmp eq i64 %t3108, 0
  br i1 %t3109, label %fixfast1175, label %fixslow1176
fixfast1175:
  %t3110 = icmp eq i64 %t3098, 72
  %t3111 = select i1 %t3110, i64 257, i64 1
  br label %fixmerge1177
fixslow1176:
  %t3112 = call i64 @rt_num_eq(i64 %t3098, i64 72)
  br label %fixmerge1177
fixmerge1177:
  %t3113 = phi i64 [ %t3111, %fixfast1175 ], [ %t3112, %fixslow1176 ]
  br label %merge1174
merge1174:
  %t3114 = phi i64 [ 257, %then1172 ], [ %t3113, %fixmerge1177 ]
  %t3115 = icmp ne i64 %t3114, 1
  br i1 %t3115, label %then1178, label %else1179
then1178:
  %t3116 = or i64 %a2, 8
  %t3117 = and i64 %t3116, 7
  %t3118 = icmp eq i64 %t3117, 0
  br i1 %t3118, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t3119 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3120 = extractvalue {i64, i1} %t3119, 0
  %t3121 = extractvalue {i64, i1} %t3119, 1
  br i1 %t3121, label %fixslow1181, label %fixmerge1182
fixslow1181:
  %t3122 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1182
fixmerge1182:
  %t3123 = phi i64 [ %t3120, %fixfast1180 ], [ %t3122, %fixslow1181 ]
  %t3124 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3124)
  %t3125 = and i64 %t3124, -8
  %t3126 = inttoptr i64 %t3125 to ptr
  %t3127 = load i64, ptr %t3126
  %t3128 = inttoptr i64 %t3127 to ptr
  %t3129 = musttail call fastcc i64 %t3128(i64 %t3124, i64 3, i64 %a0, i64 %a1, i64 %t3123, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3129
else1179:
  ret i64 %a2
else1168:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3134 = icmp eq i64 %argc, 3
  br i1 %t3134, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1184:
  %t3135 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3135)
  %t3136 = and i64 %t3135, -8
  %t3137 = inttoptr i64 %t3136 to ptr
  %t3138 = load i64, ptr %t3137
  %t3139 = inttoptr i64 %t3138 to ptr
  %t3140 = call fastcc i64%t3139(i64 %t3135, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3141 = or i64 %t3140, %a1
  %t3142 = and i64 %t3141, 7
  %t3143 = icmp eq i64 %t3142, 0
  br i1 %t3143, label %fixfast1185, label %fixslow1186
fixfast1185:
  %t3144 = icmp slt i64 %t3140, %a1
  %t3145 = select i1 %t3144, i64 257, i64 1
  br label %fixmerge1187
fixslow1186:
  %t3146 = call i64 @rt_lt(i64 %t3140, i64 %a1)
  br label %fixmerge1187
fixmerge1187:
  %t3147 = phi i64 [ %t3145, %fixfast1185 ], [ %t3146, %fixslow1186 ]
  %t3148 = icmp ne i64 %t3147, 1
  br i1 %t3148, label %then1188, label %else1189
then1188:
  %t3149 = call i64 @rt_string_ref(i64 %a0, i64 %t3140)
  %t3150 = call i64 @rt_char_to_integer(i64 %t3149)
  %t3151 = or i64 %t3150, 80
  %t3152 = and i64 %t3151, 7
  %t3153 = icmp eq i64 %t3152, 0
  br i1 %t3153, label %fixfast1190, label %fixslow1191
fixfast1190:
  %t3154 = icmp eq i64 %t3150, 80
  %t3155 = select i1 %t3154, i64 257, i64 1
  br label %fixmerge1192
fixslow1191:
  %t3156 = call i64 @rt_num_eq(i64 %t3150, i64 80)
  br label %fixmerge1192
fixmerge1192:
  %t3157 = phi i64 [ %t3155, %fixfast1190 ], [ %t3156, %fixslow1191 ]
  %t3158 = icmp ne i64 %t3157, 1
  br i1 %t3158, label %then1193, label %else1194
then1193:
  %t3159 = or i64 %t3140, 8
  %t3160 = and i64 %t3159, 7
  %t3161 = icmp eq i64 %t3160, 0
  br i1 %t3161, label %fixfast1195, label %fixslow1196
fixfast1195:
  %t3162 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 8)
  %t3163 = extractvalue {i64, i1} %t3162, 0
  %t3164 = extractvalue {i64, i1} %t3162, 1
  br i1 %t3164, label %fixslow1196, label %fixmerge1197
fixslow1196:
  %t3165 = call i64 @rt_add(i64 %t3140, i64 8)
  br label %fixmerge1197
fixmerge1197:
  %t3166 = phi i64 [ %t3163, %fixfast1195 ], [ %t3165, %fixslow1196 ]
  %t3167 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3167)
  %t3168 = and i64 %t3167, -8
  %t3169 = inttoptr i64 %t3168 to ptr
  %t3170 = load i64, ptr %t3169
  %t3171 = inttoptr i64 %t3170 to ptr
  %t3172 = musttail call fastcc i64 %t3171(i64 %t3167, i64 3, i64 %a0, i64 %a1, i64 %t3166, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3172
else1194:
  %t3173 = or i64 %t3150, 104
  %t3174 = and i64 %t3173, 7
  %t3175 = icmp eq i64 %t3174, 0
  br i1 %t3175, label %fixfast1198, label %fixslow1199
fixfast1198:
  %t3176 = icmp eq i64 %t3150, 104
  %t3177 = select i1 %t3176, i64 257, i64 1
  br label %fixmerge1200
fixslow1199:
  %t3178 = call i64 @rt_num_eq(i64 %t3150, i64 104)
  br label %fixmerge1200
fixmerge1200:
  %t3179 = phi i64 [ %t3177, %fixfast1198 ], [ %t3178, %fixslow1199 ]
  %t3180 = icmp ne i64 %t3179, 1
  br i1 %t3180, label %then1201, label %else1202
then1201:
  %t3181 = or i64 %t3140, 8
  %t3182 = and i64 %t3181, 7
  %t3183 = icmp eq i64 %t3182, 0
  br i1 %t3183, label %fixfast1203, label %fixslow1204
fixfast1203:
  %t3184 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 8)
  %t3185 = extractvalue {i64, i1} %t3184, 0
  %t3186 = extractvalue {i64, i1} %t3184, 1
  br i1 %t3186, label %fixslow1204, label %fixmerge1205
fixslow1204:
  %t3187 = call i64 @rt_add(i64 %t3140, i64 8)
  br label %fixmerge1205
fixmerge1205:
  %t3188 = phi i64 [ %t3185, %fixfast1203 ], [ %t3187, %fixslow1204 ]
  %t3189 = or i64 %t3188, %a1
  %t3190 = and i64 %t3189, 7
  %t3191 = icmp eq i64 %t3190, 0
  br i1 %t3191, label %fixfast1206, label %fixslow1207
fixfast1206:
  %t3192 = icmp slt i64 %t3188, %a1
  %t3193 = select i1 %t3192, i64 257, i64 1
  br label %fixmerge1208
fixslow1207:
  %t3194 = call i64 @rt_lt(i64 %t3188, i64 %a1)
  br label %fixmerge1208
fixmerge1208:
  %t3195 = phi i64 [ %t3193, %fixfast1206 ], [ %t3194, %fixslow1207 ]
  %t3196 = icmp ne i64 %t3195, 1
  br i1 %t3196, label %then1209, label %else1210
then1209:
  %t3197 = or i64 %t3140, 8
  %t3198 = and i64 %t3197, 7
  %t3199 = icmp eq i64 %t3198, 0
  br i1 %t3199, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t3200 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 8)
  %t3201 = extractvalue {i64, i1} %t3200, 0
  %t3202 = extractvalue {i64, i1} %t3200, 1
  br i1 %t3202, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t3203 = call i64 @rt_add(i64 %t3140, i64 8)
  br label %fixmerge1214
fixmerge1214:
  %t3204 = phi i64 [ %t3201, %fixfast1212 ], [ %t3203, %fixslow1213 ]
  %t3205 = call i64 @rt_string_ref(i64 %a0, i64 %t3204)
  %t3206 = call i64 @rt_char_to_integer(i64 %t3205)
  %t3207 = or i64 %t3206, 80
  %t3208 = and i64 %t3207, 7
  %t3209 = icmp eq i64 %t3208, 0
  br i1 %t3209, label %fixfast1215, label %fixslow1216
fixfast1215:
  %t3210 = icmp eq i64 %t3206, 80
  %t3211 = select i1 %t3210, i64 257, i64 1
  br label %fixmerge1217
fixslow1216:
  %t3212 = call i64 @rt_num_eq(i64 %t3206, i64 80)
  br label %fixmerge1217
fixmerge1217:
  %t3213 = phi i64 [ %t3211, %fixfast1215 ], [ %t3212, %fixslow1216 ]
  %t3214 = icmp ne i64 %t3213, 1
  br i1 %t3214, label %then1218, label %else1219
then1218:
  %t3215 = or i64 %t3140, 16
  %t3216 = and i64 %t3215, 7
  %t3217 = icmp eq i64 %t3216, 0
  br i1 %t3217, label %fixfast1221, label %fixslow1222
fixfast1221:
  %t3218 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 16)
  %t3219 = extractvalue {i64, i1} %t3218, 0
  %t3220 = extractvalue {i64, i1} %t3218, 1
  br i1 %t3220, label %fixslow1222, label %fixmerge1223
fixslow1222:
  %t3221 = call i64 @rt_add(i64 %t3140, i64 16)
  br label %fixmerge1223
fixmerge1223:
  %t3222 = phi i64 [ %t3219, %fixfast1221 ], [ %t3221, %fixslow1222 ]
  br label %merge1220
else1219:
  %t3223 = or i64 %t3140, 8
  %t3224 = and i64 %t3223, 7
  %t3225 = icmp eq i64 %t3224, 0
  br i1 %t3225, label %fixfast1224, label %fixslow1225
fixfast1224:
  %t3226 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 8)
  %t3227 = extractvalue {i64, i1} %t3226, 0
  %t3228 = extractvalue {i64, i1} %t3226, 1
  br i1 %t3228, label %fixslow1225, label %fixmerge1226
fixslow1225:
  %t3229 = call i64 @rt_add(i64 %t3140, i64 8)
  br label %fixmerge1226
fixmerge1226:
  %t3230 = phi i64 [ %t3227, %fixfast1224 ], [ %t3229, %fixslow1225 ]
  br label %merge1220
merge1220:
  %t3231 = phi i64 [ %t3222, %fixmerge1223 ], [ %t3230, %fixmerge1226 ]
  br label %merge1211
else1210:
  %t3232 = or i64 %t3140, 8
  %t3233 = and i64 %t3232, 7
  %t3234 = icmp eq i64 %t3233, 0
  br i1 %t3234, label %fixfast1227, label %fixslow1228
fixfast1227:
  %t3235 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3140, i64 8)
  %t3236 = extractvalue {i64, i1} %t3235, 0
  %t3237 = extractvalue {i64, i1} %t3235, 1
  br i1 %t3237, label %fixslow1228, label %fixmerge1229
fixslow1228:
  %t3238 = call i64 @rt_add(i64 %t3140, i64 8)
  br label %fixmerge1229
fixmerge1229:
  %t3239 = phi i64 [ %t3236, %fixfast1227 ], [ %t3238, %fixslow1228 ]
  br label %merge1211
merge1211:
  %t3240 = phi i64 [ %t3231, %merge1220 ], [ %t3239, %fixmerge1229 ]
  %t3241 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3241)
  %t3242 = and i64 %t3241, -8
  %t3243 = inttoptr i64 %t3242 to ptr
  %t3244 = load i64, ptr %t3243
  %t3245 = inttoptr i64 %t3244 to ptr
  %t3246 = musttail call fastcc i64 %t3245(i64 %t3241, i64 3, i64 %a0, i64 %a1, i64 %t3240, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3246
else1202:
  ret i64 1
else1189:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1093"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3251 = icmp eq i64 %argc, 2
  br i1 %t3251, label %argok1231, label %arityerr1230
arityerr1230:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1231:
  %t3252 = and i64 %self, -8
  %t3253 = inttoptr i64 %t3252 to ptr
  %t3254 = getelementptr i64, ptr %t3253, i64 1
  %t3255 = load i64, ptr %t3254
  %t3256 = or i64 %a0, %t3255
  %t3257 = and i64 %t3256, 7
  %t3258 = icmp eq i64 %t3257, 0
  br i1 %t3258, label %fixfast1232, label %fixslow1233
fixfast1232:
  %t3259 = icmp slt i64 %a0, %t3255
  %t3260 = select i1 %t3259, i64 257, i64 1
  br label %fixmerge1234
fixslow1233:
  %t3261 = call i64 @rt_lt(i64 %a0, i64 %t3255)
  br label %fixmerge1234
fixmerge1234:
  %t3262 = phi i64 [ %t3260, %fixfast1232 ], [ %t3261, %fixslow1233 ]
  %t3263 = icmp ne i64 %t3262, 1
  br i1 %t3263, label %then1235, label %else1236
then1235:
  %t3264 = and i64 %self, -8
  %t3265 = inttoptr i64 %t3264 to ptr
  %t3266 = getelementptr i64, ptr %t3265, i64 2
  %t3267 = load i64, ptr %t3266
  %t3268 = call i64 @rt_string_ref(i64 %t3267, i64 %a0)
  %t3269 = call i64 @rt_char_to_integer(i64 %t3268)
  %t3270 = or i64 %t3269, 272
  %t3271 = and i64 %t3270, 7
  %t3272 = icmp eq i64 %t3271, 0
  br i1 %t3272, label %fixfast1237, label %fixslow1238
fixfast1237:
  %t3273 = icmp eq i64 %t3269, 272
  %t3274 = select i1 %t3273, i64 257, i64 1
  br label %fixmerge1239
fixslow1238:
  %t3275 = call i64 @rt_num_eq(i64 %t3269, i64 272)
  br label %fixmerge1239
fixmerge1239:
  %t3276 = phi i64 [ %t3274, %fixfast1237 ], [ %t3275, %fixslow1238 ]
  %t3277 = icmp ne i64 %t3276, 1
  br i1 %t3277, label %then1240, label %else1241
then1240:
  %t3278 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3278)
  %t3279 = and i64 %t3278, -8
  %t3280 = inttoptr i64 %t3279 to ptr
  %t3281 = load i64, ptr %t3280
  %t3282 = inttoptr i64 %t3281 to ptr
  %t3283 = call fastcc i64%t3282(i64 %t3278, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3284 = call i64 @rt_list_to_string(i64 %t3283)
  %t3285 = or i64 %a0, 8
  %t3286 = and i64 %t3285, 7
  %t3287 = icmp eq i64 %t3286, 0
  br i1 %t3287, label %fixfast1242, label %fixslow1243
fixfast1242:
  %t3288 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3289 = extractvalue {i64, i1} %t3288, 0
  %t3290 = extractvalue {i64, i1} %t3288, 1
  br i1 %t3290, label %fixslow1243, label %fixmerge1244
fixslow1243:
  %t3291 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1244
fixmerge1244:
  %t3292 = phi i64 [ %t3289, %fixfast1242 ], [ %t3291, %fixslow1243 ]
  %t3293 = call i64 @rt_cons(i64 %t3284, i64 %t3292)
  ret i64 %t3293
else1241:
  %t3294 = or i64 %t3269, 736
  %t3295 = and i64 %t3294, 7
  %t3296 = icmp eq i64 %t3295, 0
  br i1 %t3296, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t3297 = icmp eq i64 %t3269, 736
  %t3298 = select i1 %t3297, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t3299 = call i64 @rt_num_eq(i64 %t3269, i64 736)
  br label %fixmerge1247
fixmerge1247:
  %t3300 = phi i64 [ %t3298, %fixfast1245 ], [ %t3299, %fixslow1246 ]
  %t3301 = icmp ne i64 %t3300, 1
  br i1 %t3301, label %then1248, label %else1249
then1248:
  %t3302 = and i64 %self, -8
  %t3303 = inttoptr i64 %t3302 to ptr
  %t3304 = getelementptr i64, ptr %t3303, i64 1
  %t3305 = load i64, ptr %t3304
  %t3306 = or i64 %a0, 8
  %t3307 = and i64 %t3306, 7
  %t3308 = icmp eq i64 %t3307, 0
  br i1 %t3308, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t3309 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3310 = extractvalue {i64, i1} %t3309, 0
  %t3311 = extractvalue {i64, i1} %t3309, 1
  br i1 %t3311, label %fixslow1251, label %fixmerge1252
fixslow1251:
  %t3312 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1252
fixmerge1252:
  %t3313 = phi i64 [ %t3310, %fixfast1250 ], [ %t3312, %fixslow1251 ]
  %t3314 = or i64 %t3305, %t3313
  %t3315 = and i64 %t3314, 7
  %t3316 = icmp eq i64 %t3315, 0
  br i1 %t3316, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t3317 = icmp slt i64 %t3305, %t3313
  %t3318 = select i1 %t3317, i64 257, i64 1
  br label %fixmerge1255
fixslow1254:
  %t3319 = call i64 @rt_lt(i64 %t3305, i64 %t3313)
  br label %fixmerge1255
fixmerge1255:
  %t3320 = phi i64 [ %t3318, %fixfast1253 ], [ %t3319, %fixslow1254 ]
  %t3321 = icmp ne i64 %t3320, 1
  br i1 %t3321, label %then1256, label %else1257
then1256:
  br label %merge1258
else1257:
  %t3322 = or i64 %t3305, %t3313
  %t3323 = and i64 %t3322, 7
  %t3324 = icmp eq i64 %t3323, 0
  br i1 %t3324, label %fixfast1259, label %fixslow1260
fixfast1259:
  %t3325 = icmp eq i64 %t3305, %t3313
  %t3326 = select i1 %t3325, i64 257, i64 1
  br label %fixmerge1261
fixslow1260:
  %t3327 = call i64 @rt_num_eq(i64 %t3305, i64 %t3313)
  br label %fixmerge1261
fixmerge1261:
  %t3328 = phi i64 [ %t3326, %fixfast1259 ], [ %t3327, %fixslow1260 ]
  br label %merge1258
merge1258:
  %t3329 = phi i64 [ 257, %then1256 ], [ %t3328, %fixmerge1261 ]
  %t3330 = icmp ne i64 %t3329, 1
  br i1 %t3330, label %then1262, label %else1263
then1262:
  %t3331 = call i64 @rt_intern(ptr @.str.sym.13)
  %t3332 = and i64 %self, -8
  %t3333 = inttoptr i64 %t3332 to ptr
  %t3334 = getelementptr i64, ptr %t3333, i64 3
  %t3335 = load i64, ptr %t3334
  %t3336 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3336)
  %t3337 = and i64 %t3336, -8
  %t3338 = inttoptr i64 %t3337 to ptr
  %t3339 = load i64, ptr %t3338
  %t3340 = inttoptr i64 %t3339 to ptr
  %t3341 = musttail call fastcc i64 %t3340(i64 %t3336, i64 2, i64 %t3331, i64 %t3335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3341
else1263:
  %t3342 = and i64 %self, -8
  %t3343 = inttoptr i64 %t3342 to ptr
  %t3344 = getelementptr i64, ptr %t3343, i64 2
  %t3345 = load i64, ptr %t3344
  %t3346 = or i64 %a0, 8
  %t3347 = and i64 %t3346, 7
  %t3348 = icmp eq i64 %t3347, 0
  br i1 %t3348, label %fixfast1264, label %fixslow1265
fixfast1264:
  %t3349 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3350 = extractvalue {i64, i1} %t3349, 0
  %t3351 = extractvalue {i64, i1} %t3349, 1
  br i1 %t3351, label %fixslow1265, label %fixmerge1266
fixslow1265:
  %t3352 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1266
fixmerge1266:
  %t3353 = phi i64 [ %t3350, %fixfast1264 ], [ %t3352, %fixslow1265 ]
  %t3354 = call i64 @rt_string_ref(i64 %t3345, i64 %t3353)
  %t3355 = and i64 %self, -8
  %t3356 = inttoptr i64 %t3355 to ptr
  %t3357 = getelementptr i64, ptr %t3356, i64 2
  %t3358 = load i64, ptr %t3357
  %t3359 = and i64 %self, -8
  %t3360 = inttoptr i64 %t3359 to ptr
  %t3361 = getelementptr i64, ptr %t3360, i64 1
  %t3362 = load i64, ptr %t3361
  %t3363 = or i64 %a0, 8
  %t3364 = and i64 %t3363, 7
  %t3365 = icmp eq i64 %t3364, 0
  br i1 %t3365, label %fixfast1267, label %fixslow1268
fixfast1267:
  %t3366 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3367 = extractvalue {i64, i1} %t3366, 0
  %t3368 = extractvalue {i64, i1} %t3366, 1
  br i1 %t3368, label %fixslow1268, label %fixmerge1269
fixslow1268:
  %t3369 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1269
fixmerge1269:
  %t3370 = phi i64 [ %t3367, %fixfast1267 ], [ %t3369, %fixslow1268 ]
  %t3371 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3371)
  %t3372 = and i64 %t3371, -8
  %t3373 = inttoptr i64 %t3372 to ptr
  %t3374 = load i64, ptr %t3373
  %t3375 = inttoptr i64 %t3374 to ptr
  %t3376 = call fastcc i64%t3375(i64 %t3371, i64 3, i64 %t3358, i64 %t3362, i64 %t3370, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3377 = icmp ne i64 %t3376, 1
  br i1 %t3377, label %then1270, label %else1271
then1270:
  %t3378 = musttail call fastcc i64 @"emit.internal:code_1093"(i64 %self, i64 2, i64 %t3376, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3378
else1271:
  %t3379 = call i64 @rt_char_to_integer(i64 %t3354)
  %t3380 = or i64 %t3379, 960
  %t3381 = and i64 %t3380, 7
  %t3382 = icmp eq i64 %t3381, 0
  br i1 %t3382, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t3383 = icmp eq i64 %t3379, 960
  %t3384 = select i1 %t3383, i64 257, i64 1
  br label %fixmerge1274
fixslow1273:
  %t3385 = call i64 @rt_num_eq(i64 %t3379, i64 960)
  br label %fixmerge1274
fixmerge1274:
  %t3386 = phi i64 [ %t3384, %fixfast1272 ], [ %t3385, %fixslow1273 ]
  %t3387 = icmp ne i64 %t3386, 1
  br i1 %t3387, label %then1275, label %else1276
then1275:
  %t3388 = and i64 %self, -8
  %t3389 = inttoptr i64 %t3388 to ptr
  %t3390 = getelementptr i64, ptr %t3389, i64 2
  %t3391 = load i64, ptr %t3390
  %t3392 = and i64 %self, -8
  %t3393 = inttoptr i64 %t3392 to ptr
  %t3394 = getelementptr i64, ptr %t3393, i64 1
  %t3395 = load i64, ptr %t3394
  %t3396 = or i64 %a0, 16
  %t3397 = and i64 %t3396, 7
  %t3398 = icmp eq i64 %t3397, 0
  br i1 %t3398, label %fixfast1277, label %fixslow1278
fixfast1277:
  %t3399 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3400 = extractvalue {i64, i1} %t3399, 0
  %t3401 = extractvalue {i64, i1} %t3399, 1
  br i1 %t3401, label %fixslow1278, label %fixmerge1279
fixslow1278:
  %t3402 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1279
fixmerge1279:
  %t3403 = phi i64 [ %t3400, %fixfast1277 ], [ %t3402, %fixslow1278 ]
  %t3404 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3404)
  %t3405 = and i64 %t3404, -8
  %t3406 = inttoptr i64 %t3405 to ptr
  %t3407 = load i64, ptr %t3406
  %t3408 = inttoptr i64 %t3407 to ptr
  %t3409 = call fastcc i64%t3408(i64 %t3404, i64 4, i64 %t3391, i64 %t3395, i64 %t3403, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3410 = call i64 @rt_cdr(i64 %t3409)
  %t3411 = call i64 @rt_car(i64 %t3409)
  %t3412 = call i64 @rt_integer_to_char(i64 %t3411)
  %t3413 = call i64 @rt_cons(i64 %t3412, i64 %a1)
  %t3414 = musttail call fastcc i64 @"emit.internal:code_1093"(i64 %self, i64 2, i64 %t3410, i64 %t3413, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3414
else1276:
  %t3415 = or i64 %a0, 16
  %t3416 = and i64 %t3415, 7
  %t3417 = icmp eq i64 %t3416, 0
  br i1 %t3417, label %fixfast1280, label %fixslow1281
fixfast1280:
  %t3418 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3419 = extractvalue {i64, i1} %t3418, 0
  %t3420 = extractvalue {i64, i1} %t3418, 1
  br i1 %t3420, label %fixslow1281, label %fixmerge1282
fixslow1281:
  %t3421 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1282
fixmerge1282:
  %t3422 = phi i64 [ %t3419, %fixfast1280 ], [ %t3421, %fixslow1281 ]
  %t3423 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3423)
  %t3424 = and i64 %t3423, -8
  %t3425 = inttoptr i64 %t3424 to ptr
  %t3426 = load i64, ptr %t3425
  %t3427 = inttoptr i64 %t3426 to ptr
  %t3428 = call fastcc i64%t3427(i64 %t3423, i64 1, i64 %t3354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3429 = call i64 @rt_cons(i64 %t3428, i64 %a1)
  %t3430 = musttail call fastcc i64 @"emit.internal:code_1093"(i64 %self, i64 2, i64 %t3422, i64 %t3429, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3430
else1249:
  %t3431 = or i64 %a0, 8
  %t3432 = and i64 %t3431, 7
  %t3433 = icmp eq i64 %t3432, 0
  br i1 %t3433, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t3434 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3435 = extractvalue {i64, i1} %t3434, 0
  %t3436 = extractvalue {i64, i1} %t3434, 1
  br i1 %t3436, label %fixslow1284, label %fixmerge1285
fixslow1284:
  %t3437 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1285
fixmerge1285:
  %t3438 = phi i64 [ %t3435, %fixfast1283 ], [ %t3437, %fixslow1284 ]
  %t3439 = call i64 @rt_cons(i64 %t3268, i64 %a1)
  %t3440 = musttail call fastcc i64 @"emit.internal:code_1093"(i64 %self, i64 2, i64 %t3438, i64 %t3439, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3440
else1236:
  %t3441 = call i64 @rt_intern(ptr @.str.sym.13)
  %t3442 = and i64 %self, -8
  %t3443 = inttoptr i64 %t3442 to ptr
  %t3444 = getelementptr i64, ptr %t3443, i64 3
  %t3445 = load i64, ptr %t3444
  %t3446 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3446)
  %t3447 = and i64 %t3446, -8
  %t3448 = inttoptr i64 %t3447 to ptr
  %t3449 = load i64, ptr %t3448
  %t3450 = inttoptr i64 %t3449 to ptr
  %t3451 = musttail call fastcc i64 %t3450(i64 %t3446, i64 2, i64 %t3441, i64 %t3445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3451
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3452 = icmp eq i64 %argc, 4
  br i1 %t3452, label %argok1287, label %arityerr1286
arityerr1286:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1287:
  %t3453 = call ptr @rt_alloc_words(i64 5)
  %t3454 = ptrtoint ptr %t3453 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1093" to i64), ptr %t3453
  %t3455 = or i64 %t3454, 4
  %t3456 = getelementptr i64, ptr %t3453, i64 1
  store i64 %a1, ptr %t3456
  %t3457 = getelementptr i64, ptr %t3453, i64 2
  store i64 %a0, ptr %t3457
  %t3458 = getelementptr i64, ptr %t3453, i64 3
  store i64 %a3, ptr %t3458
  %t3459 = getelementptr i64, ptr %t3453, i64 4
  store i64 %t3455, ptr %t3459
  %t3460 = musttail call fastcc i64 @"emit.internal:code_1093"(i64 %t3455, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3460
}

define fastcc i64 @"emit.internal:code_1102"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3465 = icmp eq i64 %argc, 1
  br i1 %t3465, label %argok1289, label %arityerr1288
arityerr1288:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1289:
  %t3466 = call i64 @rt_null_p(i64 %a0)
  %t3467 = icmp ne i64 %t3466, 1
  br i1 %t3467, label %then1290, label %else1291
then1290:
  ret i64 1
else1291:
  %t3468 = and i64 %self, -8
  %t3469 = inttoptr i64 %t3468 to ptr
  %t3470 = getelementptr i64, ptr %t3469, i64 1
  %t3471 = load i64, ptr %t3470
  %t3472 = call i64 @rt_car(i64 %a0)
  %t3473 = call i64 @rt_car(i64 %t3472)
  %t3474 = or i64 %t3471, %t3473
  %t3475 = and i64 %t3474, 7
  %t3476 = icmp eq i64 %t3475, 0
  br i1 %t3476, label %fixfast1292, label %fixslow1293
fixfast1292:
  %t3477 = icmp eq i64 %t3471, %t3473
  %t3478 = select i1 %t3477, i64 257, i64 1
  br label %fixmerge1294
fixslow1293:
  %t3479 = call i64 @rt_num_eq(i64 %t3471, i64 %t3473)
  br label %fixmerge1294
fixmerge1294:
  %t3480 = phi i64 [ %t3478, %fixfast1292 ], [ %t3479, %fixslow1293 ]
  %t3481 = icmp ne i64 %t3480, 1
  br i1 %t3481, label %then1295, label %else1296
then1295:
  %t3482 = call i64 @rt_car(i64 %a0)
  ret i64 %t3482
else1296:
  %t3483 = call i64 @rt_cdr(i64 %a0)
  %t3484 = musttail call fastcc i64 @"emit.internal:code_1102"(i64 %self, i64 1, i64 %t3483, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3484
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3485 = icmp eq i64 %argc, 2
  br i1 %t3485, label %argok1298, label %arityerr1297
arityerr1297:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1298:
  %t3486 = call ptr @rt_alloc_words(i64 3)
  %t3487 = ptrtoint ptr %t3486 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1102" to i64), ptr %t3486
  %t3488 = or i64 %t3487, 4
  %t3489 = getelementptr i64, ptr %t3486, i64 1
  store i64 %a1, ptr %t3489
  %t3490 = getelementptr i64, ptr %t3486, i64 2
  store i64 %t3488, ptr %t3490
  %t3491 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3492 = musttail call fastcc i64 @"emit.internal:code_1102"(i64 %t3488, i64 1, i64 %t3491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3492
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3497 = icmp eq i64 %argc, 2
  br i1 %t3497, label %argok1300, label %arityerr1299
arityerr1299:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1300:
  %t3498 = call i64 @rt_intern(ptr @.str.sym.14)
  %t3499 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3499)
  %t3500 = and i64 %t3499, -8
  %t3501 = inttoptr i64 %t3500 to ptr
  %t3502 = load i64, ptr %t3501
  %t3503 = inttoptr i64 %t3502 to ptr
  %t3504 = call fastcc i64%t3503(i64 %t3499, i64 2, i64 %t3498, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3505 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3505)
  %t3506 = and i64 %t3505, -8
  %t3507 = inttoptr i64 %t3506 to ptr
  %t3508 = load i64, ptr %t3507
  %t3509 = inttoptr i64 %t3508 to ptr
  %t3510 = call fastcc i64%t3509(i64 %t3505, i64 1, i64 %t3504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3511 = call i64 @rt_cons(i64 %a1, i64 %t3510)
  %t3512 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3513 = call i64 @rt_cons(i64 %t3511, i64 %t3512)
  %t3514 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3513)
  ret i64 %t3511
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3519 = icmp eq i64 %argc, 2
  br i1 %t3519, label %argok1302, label %arityerr1301
arityerr1301:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1302:
  %t3520 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3521 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3521)
  %t3522 = and i64 %t3521, -8
  %t3523 = inttoptr i64 %t3522 to ptr
  %t3524 = load i64, ptr %t3523
  %t3525 = inttoptr i64 %t3524 to ptr
  %t3526 = call fastcc i64%t3525(i64 %t3521, i64 2, i64 %t3520, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3527 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3527)
  %t3528 = and i64 %t3527, -8
  %t3529 = inttoptr i64 %t3528 to ptr
  %t3530 = load i64, ptr %t3529
  %t3531 = inttoptr i64 %t3530 to ptr
  %t3532 = musttail call fastcc i64 %t3531(i64 %t3527, i64 1, i64 %t3526, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3532
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3537 = icmp eq i64 %argc, 2
  br i1 %t3537, label %argok1304, label %arityerr1303
arityerr1303:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1304:
  %t3538 = call i64 @rt_vector_p(i64 %a1)
  %t3539 = icmp ne i64 %t3538, 1
  br i1 %t3539, label %then1305, label %else1306
then1305:
  %t3540 = call i64 @rt_vector_length(i64 %a1)
  %t3541 = or i64 %t3540, 16
  %t3542 = and i64 %t3541, 7
  %t3543 = icmp eq i64 %t3542, 0
  br i1 %t3543, label %fixfast1307, label %fixslow1308
fixfast1307:
  %t3544 = icmp eq i64 %t3540, 16
  %t3545 = select i1 %t3544, i64 257, i64 1
  br label %fixmerge1309
fixslow1308:
  %t3546 = call i64 @rt_num_eq(i64 %t3540, i64 16)
  br label %fixmerge1309
fixmerge1309:
  %t3547 = phi i64 [ %t3545, %fixfast1307 ], [ %t3546, %fixslow1308 ]
  %t3548 = icmp ne i64 %t3547, 1
  br i1 %t3548, label %then1310, label %else1311
then1310:
  %t3549 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3550 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3551 = call i64 @rt_eq_p(i64 %t3549, i64 %t3550)
  ret i64 %t3551
else1311:
  ret i64 1
else1306:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3556 = icmp eq i64 %argc, 1
  br i1 %t3556, label %argok1313, label %arityerr1312
arityerr1312:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1313:
  %t3557 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3557
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3562 = icmp eq i64 %argc, 2
  br i1 %t3562, label %argok1315, label %arityerr1314
arityerr1314:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1315:
  %t3563 = call i64 @rt_null_p(i64 %a1)
  %t3564 = icmp ne i64 %t3563, 1
  br i1 %t3564, label %then1316, label %else1317
then1316:
  ret i64 1
else1317:
  %t3565 = call i64 @rt_car(i64 %a1)
  %t3566 = call i64 @rt_eq_p(i64 %a0, i64 %t3565)
  %t3567 = icmp ne i64 %t3566, 1
  br i1 %t3567, label %then1318, label %else1319
then1318:
  ret i64 257
else1319:
  %t3568 = call i64 @rt_cdr(i64 %a1)
  %t3569 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3569)
  %t3570 = and i64 %t3569, -8
  %t3571 = inttoptr i64 %t3570 to ptr
  %t3572 = load i64, ptr %t3571
  %t3573 = inttoptr i64 %t3572 to ptr
  %t3574 = musttail call fastcc i64 %t3573(i64 %t3569, i64 2, i64 %a0, i64 %t3568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3574
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3579 = icmp eq i64 %argc, 3
  br i1 %t3579, label %argok1321, label %arityerr1320
arityerr1320:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1321:
  %t3580 = or i64 %a2, %a1
  %t3581 = and i64 %t3580, 7
  %t3582 = icmp eq i64 %t3581, 0
  br i1 %t3582, label %fixfast1322, label %fixslow1323
fixfast1322:
  %t3583 = icmp slt i64 %a2, %a1
  %t3584 = select i1 %t3583, i64 257, i64 1
  br label %fixmerge1324
fixslow1323:
  %t3585 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1324
fixmerge1324:
  %t3586 = phi i64 [ %t3584, %fixfast1322 ], [ %t3585, %fixslow1323 ]
  %t3587 = icmp ne i64 %t3586, 1
  br i1 %t3587, label %then1325, label %else1326
then1325:
  %t3588 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3589 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3589)
  %t3590 = and i64 %t3589, -8
  %t3591 = inttoptr i64 %t3590 to ptr
  %t3592 = load i64, ptr %t3591
  %t3593 = inttoptr i64 %t3592 to ptr
  %t3594 = call fastcc i64%t3593(i64 %t3589, i64 1, i64 %t3588, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1327
else1326:
  br label %merge1327
merge1327:
  %t3595 = phi i64 [ %t3594, %then1325 ], [ 1, %else1326 ]
  %t3596 = icmp ne i64 %t3595, 1
  br i1 %t3596, label %then1328, label %else1329
then1328:
  %t3597 = or i64 %a2, 8
  %t3598 = and i64 %t3597, 7
  %t3599 = icmp eq i64 %t3598, 0
  br i1 %t3599, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t3600 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3601 = extractvalue {i64, i1} %t3600, 0
  %t3602 = extractvalue {i64, i1} %t3600, 1
  br i1 %t3602, label %fixslow1331, label %fixmerge1332
fixslow1331:
  %t3603 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1332
fixmerge1332:
  %t3604 = phi i64 [ %t3601, %fixfast1330 ], [ %t3603, %fixslow1331 ]
  %t3605 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3605)
  %t3606 = and i64 %t3605, -8
  %t3607 = inttoptr i64 %t3606 to ptr
  %t3608 = load i64, ptr %t3607
  %t3609 = inttoptr i64 %t3608 to ptr
  %t3610 = musttail call fastcc i64 %t3609(i64 %t3605, i64 3, i64 %a0, i64 %a1, i64 %t3604, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3610
else1329:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1143"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3615 = icmp eq i64 %argc, 1
  br i1 %t3615, label %argok1334, label %arityerr1333
arityerr1333:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1334:
  %t3616 = and i64 %self, -8
  %t3617 = inttoptr i64 %t3616 to ptr
  %t3618 = getelementptr i64, ptr %t3617, i64 1
  %t3619 = load i64, ptr %t3618
  %t3620 = or i64 %a0, %t3619
  %t3621 = and i64 %t3620, 7
  %t3622 = icmp eq i64 %t3621, 0
  br i1 %t3622, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t3623 = icmp slt i64 %a0, %t3619
  %t3624 = select i1 %t3623, i64 257, i64 1
  br label %fixmerge1337
fixslow1336:
  %t3625 = call i64 @rt_lt(i64 %a0, i64 %t3619)
  br label %fixmerge1337
fixmerge1337:
  %t3626 = phi i64 [ %t3624, %fixfast1335 ], [ %t3625, %fixslow1336 ]
  %t3627 = icmp ne i64 %t3626, 1
  br i1 %t3627, label %then1338, label %else1339
then1338:
  %t3628 = and i64 %self, -8
  %t3629 = inttoptr i64 %t3628 to ptr
  %t3630 = getelementptr i64, ptr %t3629, i64 2
  %t3631 = load i64, ptr %t3630
  %t3632 = and i64 %self, -8
  %t3633 = inttoptr i64 %t3632 to ptr
  %t3634 = getelementptr i64, ptr %t3633, i64 3
  %t3635 = load i64, ptr %t3634
  %t3636 = and i64 %self, -8
  %t3637 = inttoptr i64 %t3636 to ptr
  %t3638 = getelementptr i64, ptr %t3637, i64 2
  %t3639 = load i64, ptr %t3638
  %t3640 = call i64 @rt_vector_ref(i64 %t3639, i64 %a0)
  %t3641 = and i64 %self, -8
  %t3642 = inttoptr i64 %t3641 to ptr
  %t3643 = getelementptr i64, ptr %t3642, i64 4
  %t3644 = load i64, ptr %t3643
  %t3645 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3645)
  %t3646 = and i64 %t3645, -8
  %t3647 = inttoptr i64 %t3646 to ptr
  %t3648 = load i64, ptr %t3647
  %t3649 = inttoptr i64 %t3648 to ptr
  %t3650 = call fastcc i64%t3649(i64 %t3645, i64 3, i64 %t3635, i64 %t3640, i64 %t3644, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3651 = call i64 @rt_vector_set(i64 %t3631, i64 %a0, i64 %t3650)
  %t3652 = or i64 %a0, 8
  %t3653 = and i64 %t3652, 7
  %t3654 = icmp eq i64 %t3653, 0
  br i1 %t3654, label %fixfast1340, label %fixslow1341
fixfast1340:
  %t3655 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3656 = extractvalue {i64, i1} %t3655, 0
  %t3657 = extractvalue {i64, i1} %t3655, 1
  br i1 %t3657, label %fixslow1341, label %fixmerge1342
fixslow1341:
  %t3658 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1342
fixmerge1342:
  %t3659 = phi i64 [ %t3656, %fixfast1340 ], [ %t3658, %fixslow1341 ]
  %t3660 = musttail call fastcc i64 @"emit.internal:code_1143"(i64 %self, i64 1, i64 %t3659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3660
else1339:
  %t3661 = and i64 %self, -8
  %t3662 = inttoptr i64 %t3661 to ptr
  %t3663 = getelementptr i64, ptr %t3662, i64 2
  %t3664 = load i64, ptr %t3663
  ret i64 %t3664
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3665 = icmp eq i64 %argc, 3
  br i1 %t3665, label %argok1344, label %arityerr1343
arityerr1343:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1344:
  %t3666 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3666)
  %t3667 = and i64 %t3666, -8
  %t3668 = inttoptr i64 %t3667 to ptr
  %t3669 = load i64, ptr %t3668
  %t3670 = inttoptr i64 %t3669 to ptr
  %t3671 = call fastcc i64%t3670(i64 %t3666, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3672 = icmp ne i64 %t3671, 1
  br i1 %t3672, label %then1345, label %else1346
then1345:
  %t3673 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3673)
  %t3674 = and i64 %t3673, -8
  %t3675 = inttoptr i64 %t3674 to ptr
  %t3676 = load i64, ptr %t3675
  %t3677 = inttoptr i64 %t3676 to ptr
  %t3678 = call fastcc i64%t3677(i64 %t3673, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3679 = call i64 @rt_cdr(i64 %t3678)
  %t3680 = call i64 @rt_vector_ref(i64 %t3679, i64 8)
  %t3681 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3681)
  %t3682 = and i64 %t3681, -8
  %t3683 = inttoptr i64 %t3682 to ptr
  %t3684 = load i64, ptr %t3683
  %t3685 = inttoptr i64 %t3684 to ptr
  %t3686 = musttail call fastcc i64 %t3685(i64 %t3681, i64 3, i64 %a0, i64 %t3680, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3686
else1346:
  %t3687 = call i64 @rt_pair_p(i64 %a1)
  %t3688 = icmp ne i64 %t3687, 1
  br i1 %t3688, label %then1347, label %else1348
then1347:
  %t3689 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3689)
  %t3690 = and i64 %t3689, -8
  %t3691 = inttoptr i64 %t3690 to ptr
  %t3692 = load i64, ptr %t3691
  %t3693 = inttoptr i64 %t3692 to ptr
  %t3694 = call fastcc i64%t3693(i64 %t3689, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3695 = icmp ne i64 %t3694, 1
  br i1 %t3695, label %then1349, label %else1350
then1349:
  ret i64 %a1
else1350:
  %t3696 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3697 = call i64 @rt_car(i64 %a1)
  %t3698 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3698)
  %t3699 = and i64 %t3698, -8
  %t3700 = inttoptr i64 %t3699 to ptr
  %t3701 = load i64, ptr %t3700
  %t3702 = inttoptr i64 %t3701 to ptr
  %t3703 = call fastcc i64%t3702(i64 %t3698, i64 3, i64 %a0, i64 %t3697, i64 %t3696, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3704 = call i64 @rt_set_car(i64 %a1, i64 %t3703)
  %t3705 = call i64 @rt_cdr(i64 %a1)
  %t3706 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3706)
  %t3707 = and i64 %t3706, -8
  %t3708 = inttoptr i64 %t3707 to ptr
  %t3709 = load i64, ptr %t3708
  %t3710 = inttoptr i64 %t3709 to ptr
  %t3711 = call fastcc i64%t3710(i64 %t3706, i64 3, i64 %a0, i64 %t3705, i64 %t3696, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3712 = call i64 @rt_set_cdr(i64 %a1, i64 %t3711)
  ret i64 %a1
else1348:
  %t3713 = call i64 @rt_vector_p(i64 %a1)
  %t3714 = icmp ne i64 %t3713, 1
  br i1 %t3714, label %then1351, label %else1352
then1351:
  %t3715 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3715)
  %t3716 = and i64 %t3715, -8
  %t3717 = inttoptr i64 %t3716 to ptr
  %t3718 = load i64, ptr %t3717
  %t3719 = inttoptr i64 %t3718 to ptr
  %t3720 = call fastcc i64%t3719(i64 %t3715, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3721 = icmp ne i64 %t3720, 1
  br i1 %t3721, label %then1353, label %else1354
then1353:
  ret i64 %a1
else1354:
  %t3722 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3723 = call i64 @rt_vector_length(i64 %a1)
  %t3724 = call ptr @rt_alloc_words(i64 6)
  %t3725 = ptrtoint ptr %t3724 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1143" to i64), ptr %t3724
  %t3726 = or i64 %t3725, 4
  %t3727 = getelementptr i64, ptr %t3724, i64 1
  store i64 %t3723, ptr %t3727
  %t3728 = getelementptr i64, ptr %t3724, i64 2
  store i64 %a1, ptr %t3728
  %t3729 = getelementptr i64, ptr %t3724, i64 3
  store i64 %a0, ptr %t3729
  %t3730 = getelementptr i64, ptr %t3724, i64 4
  store i64 %t3722, ptr %t3730
  %t3731 = getelementptr i64, ptr %t3724, i64 5
  store i64 %t3726, ptr %t3731
  %t3732 = musttail call fastcc i64 @"emit.internal:code_1143"(i64 %t3726, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3732
else1352:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3737 = icmp eq i64 %argc, 2
  br i1 %t3737, label %argok1356, label %arityerr1355
arityerr1355:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1356:
  %t3738 = call i64 @rt_cdr(i64 %a1)
  %t3739 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3739)
  %t3740 = and i64 %t3739, -8
  %t3741 = inttoptr i64 %t3740 to ptr
  %t3742 = load i64, ptr %t3741
  %t3743 = inttoptr i64 %t3742 to ptr
  %t3744 = call fastcc i64%t3743(i64 %t3739, i64 1, i64 %t3738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3745 = icmp ne i64 %t3744, 1
  br i1 %t3745, label %then1357, label %else1358
then1357:
  ret i64 %a1
else1358:
  %t3746 = call i64 @rt_car(i64 %a1)
  %t3747 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3747)
  %t3748 = and i64 %t3747, -8
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = load i64, ptr %t3749
  %t3751 = inttoptr i64 %t3750 to ptr
  %t3752 = call fastcc i64%t3751(i64 %t3747, i64 3, i64 %a0, i64 %t3746, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3753 = call i64 @rt_cdr(i64 %a1)
  %t3754 = call i64 @rt_cons(i64 %t3752, i64 %t3753)
  ret i64 %t3754
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3759 = icmp eq i64 %argc, 4
  br i1 %t3759, label %argok1360, label %arityerr1359
arityerr1359:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1360:
  %t3760 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3760)
  %t3761 = and i64 %t3760, -8
  %t3762 = inttoptr i64 %t3761 to ptr
  %t3763 = load i64, ptr %t3762
  %t3764 = inttoptr i64 %t3763 to ptr
  %t3765 = call fastcc i64%t3764(i64 %t3760, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3766 = or i64 %a1, %t3765
  %t3767 = and i64 %t3766, 7
  %t3768 = icmp eq i64 %t3767, 0
  br i1 %t3768, label %fixfast1361, label %fixslow1362
fixfast1361:
  %t3769 = icmp slt i64 %a1, %t3765
  %t3770 = select i1 %t3769, i64 257, i64 1
  br label %fixmerge1363
fixslow1362:
  %t3771 = call i64 @rt_lt(i64 %a1, i64 %t3765)
  br label %fixmerge1363
fixmerge1363:
  %t3772 = phi i64 [ %t3770, %fixfast1361 ], [ %t3771, %fixslow1362 ]
  %t3773 = icmp ne i64 %t3772, 1
  br i1 %t3773, label %then1364, label %else1365
then1364:
  br label %merge1366
else1365:
  %t3774 = or i64 %t3765, %a1
  %t3775 = and i64 %t3774, 7
  %t3776 = icmp eq i64 %t3775, 0
  br i1 %t3776, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t3777 = icmp eq i64 %t3765, %a1
  %t3778 = select i1 %t3777, i64 257, i64 1
  br label %fixmerge1369
fixslow1368:
  %t3779 = call i64 @rt_num_eq(i64 %t3765, i64 %a1)
  br label %fixmerge1369
fixmerge1369:
  %t3780 = phi i64 [ %t3778, %fixfast1367 ], [ %t3779, %fixslow1368 ]
  br label %merge1366
merge1366:
  %t3781 = phi i64 [ 257, %then1364 ], [ %t3780, %fixmerge1369 ]
  %t3782 = icmp ne i64 %t3781, 1
  br i1 %t3782, label %then1370, label %else1371
then1370:
  %t3783 = call i64 @rt_intern(ptr @.str.sym.15)
  %t3784 = or i64 %a2, 8
  %t3785 = and i64 %t3784, 7
  %t3786 = icmp eq i64 %t3785, 0
  br i1 %t3786, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t3787 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3788 = extractvalue {i64, i1} %t3787, 0
  %t3789 = extractvalue {i64, i1} %t3787, 1
  br i1 %t3789, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t3790 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1374
fixmerge1374:
  %t3791 = phi i64 [ %t3788, %fixfast1372 ], [ %t3790, %fixslow1373 ]
  %t3792 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3792)
  %t3793 = and i64 %t3792, -8
  %t3794 = inttoptr i64 %t3793 to ptr
  %t3795 = load i64, ptr %t3794
  %t3796 = inttoptr i64 %t3795 to ptr
  %t3797 = musttail call fastcc i64 %t3796(i64 %t3792, i64 2, i64 %t3783, i64 %t3791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3797
else1371:
  %t3798 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t3798)
  %t3799 = and i64 %t3798, -8
  %t3800 = inttoptr i64 %t3799 to ptr
  %t3801 = load i64, ptr %t3800
  %t3802 = inttoptr i64 %t3801 to ptr
  %t3803 = call fastcc i64%t3802(i64 %t3798, i64 4, i64 %a0, i64 %a2, i64 %t3765, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3804 = call i64 @rt_string_ref(i64 %a0, i64 %t3765)
  %t3805 = call i64 @rt_char_to_integer(i64 %t3804)
  %t3806 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t3806)
  %t3807 = and i64 %t3806, -8
  %t3808 = inttoptr i64 %t3807 to ptr
  %t3809 = load i64, ptr %t3808
  %t3810 = inttoptr i64 %t3809 to ptr
  %t3811 = call fastcc i64%t3810(i64 %t3806, i64 2, i64 %a3, i64 %t3803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3812 = or i64 %t3805, 488
  %t3813 = and i64 %t3812, 7
  %t3814 = icmp eq i64 %t3813, 0
  br i1 %t3814, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t3815 = icmp eq i64 %t3805, 488
  %t3816 = select i1 %t3815, i64 257, i64 1
  br label %fixmerge1377
fixslow1376:
  %t3817 = call i64 @rt_num_eq(i64 %t3805, i64 488)
  br label %fixmerge1377
fixmerge1377:
  %t3818 = phi i64 [ %t3816, %fixfast1375 ], [ %t3817, %fixslow1376 ]
  %t3819 = icmp ne i64 %t3818, 1
  br i1 %t3819, label %then1378, label %else1379
then1378:
  %t3820 = icmp ne i64 %t3811, 1
  br i1 %t3820, label %then1380, label %else1381
then1380:
  %t3821 = call i64 @rt_intern(ptr @.str.sym.16)
  %t3822 = or i64 %a2, 8
  %t3823 = and i64 %t3822, 7
  %t3824 = icmp eq i64 %t3823, 0
  br i1 %t3824, label %fixfast1382, label %fixslow1383
fixfast1382:
  %t3825 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3826 = extractvalue {i64, i1} %t3825, 0
  %t3827 = extractvalue {i64, i1} %t3825, 1
  br i1 %t3827, label %fixslow1383, label %fixmerge1384
fixslow1383:
  %t3828 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1384
fixmerge1384:
  %t3829 = phi i64 [ %t3826, %fixfast1382 ], [ %t3828, %fixslow1383 ]
  %t3830 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3830)
  %t3831 = and i64 %t3830, -8
  %t3832 = inttoptr i64 %t3831 to ptr
  %t3833 = load i64, ptr %t3832
  %t3834 = inttoptr i64 %t3833 to ptr
  %t3835 = musttail call fastcc i64 %t3834(i64 %t3830, i64 2, i64 %t3821, i64 %t3829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3835
else1381:
  %t3836 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t3836)
  %t3837 = and i64 %t3836, -8
  %t3838 = inttoptr i64 %t3837 to ptr
  %t3839 = load i64, ptr %t3838
  %t3840 = inttoptr i64 %t3839 to ptr
  %t3841 = call fastcc i64%t3840(i64 %t3836, i64 2, i64 %a3, i64 %t3803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3842 = or i64 %t3765, 8
  %t3843 = and i64 %t3842, 7
  %t3844 = icmp eq i64 %t3843, 0
  br i1 %t3844, label %fixfast1385, label %fixslow1386
fixfast1385:
  %t3845 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3765, i64 8)
  %t3846 = extractvalue {i64, i1} %t3845, 0
  %t3847 = extractvalue {i64, i1} %t3845, 1
  br i1 %t3847, label %fixslow1386, label %fixmerge1387
fixslow1386:
  %t3848 = call i64 @rt_add(i64 %t3765, i64 8)
  br label %fixmerge1387
fixmerge1387:
  %t3849 = phi i64 [ %t3846, %fixfast1385 ], [ %t3848, %fixslow1386 ]
  %t3850 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t3850)
  %t3851 = and i64 %t3850, -8
  %t3852 = inttoptr i64 %t3851 to ptr
  %t3853 = load i64, ptr %t3852
  %t3854 = inttoptr i64 %t3853 to ptr
  %t3855 = call fastcc i64%t3854(i64 %t3850, i64 4, i64 %a0, i64 %a1, i64 %t3849, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3856 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t3856)
  %t3857 = and i64 %t3856, -8
  %t3858 = inttoptr i64 %t3857 to ptr
  %t3859 = load i64, ptr %t3858
  %t3860 = inttoptr i64 %t3859 to ptr
  %t3861 = call fastcc i64%t3860(i64 %t3856, i64 4, i64 %a0, i64 %a1, i64 %t3855, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3862 = call i64 @rt_cdr(i64 %t3861)
  %t3863 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3863)
  %t3864 = and i64 %t3863, -8
  %t3865 = inttoptr i64 %t3864 to ptr
  %t3866 = load i64, ptr %t3865
  %t3867 = inttoptr i64 %t3866 to ptr
  %t3868 = call fastcc i64%t3867(i64 %t3863, i64 1, i64 %t3862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3869 = icmp ne i64 %t3868, 1
  br i1 %t3869, label %then1388, label %else1389
then1388:
  ret i64 %t3861
else1389:
  %t3870 = call i64 @rt_car(i64 %t3861)
  %t3871 = call i64 @rt_cdr(i64 %t3841)
  %t3872 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3872)
  %t3873 = and i64 %t3872, -8
  %t3874 = inttoptr i64 %t3873 to ptr
  %t3875 = load i64, ptr %t3874
  %t3876 = inttoptr i64 %t3875 to ptr
  %t3877 = call fastcc i64%t3876(i64 %t3872, i64 2, i64 %a3, i64 %t3870, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3878 = icmp ne i64 %t3877, 1
  br i1 %t3878, label %then1390, label %else1391
then1390:
  %t3879 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3879)
  %t3880 = and i64 %t3879, -8
  %t3881 = inttoptr i64 %t3880 to ptr
  %t3882 = load i64, ptr %t3881
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = call fastcc i64%t3883(i64 %t3879, i64 1, i64 %t3870, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3885 = call i64 @rt_eq_p(i64 %t3884, i64 %t3841)
  br label %merge1392
else1391:
  br label %merge1392
merge1392:
  %t3886 = phi i64 [ %t3885, %then1390 ], [ 1, %else1391 ]
  %t3887 = icmp ne i64 %t3886, 1
  br i1 %t3887, label %then1393, label %else1394
then1393:
  %t3888 = call i64 @rt_intern(ptr @.str.sym.17)
  %t3889 = or i64 %a2, 8
  %t3890 = and i64 %t3889, 7
  %t3891 = icmp eq i64 %t3890, 0
  br i1 %t3891, label %fixfast1395, label %fixslow1396
fixfast1395:
  %t3892 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3893 = extractvalue {i64, i1} %t3892, 0
  %t3894 = extractvalue {i64, i1} %t3892, 1
  br i1 %t3894, label %fixslow1396, label %fixmerge1397
fixslow1396:
  %t3895 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1397
fixmerge1397:
  %t3896 = phi i64 [ %t3893, %fixfast1395 ], [ %t3895, %fixslow1396 ]
  %t3897 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3897)
  %t3898 = and i64 %t3897, -8
  %t3899 = inttoptr i64 %t3898 to ptr
  %t3900 = load i64, ptr %t3899
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = musttail call fastcc i64 %t3901(i64 %t3897, i64 2, i64 %t3888, i64 %t3896, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3902
else1394:
  %t3903 = call i64 @rt_intern(ptr @.str.sym.18)
  %t3904 = call i64 @rt_vector_set(i64 %t3871, i64 0, i64 %t3903)
  %t3905 = call i64 @rt_vector_set(i64 %t3871, i64 8, i64 %t3870)
  ret i64 %t3861
else1379:
  %t3906 = or i64 %t3805, 280
  %t3907 = and i64 %t3906, 7
  %t3908 = icmp eq i64 %t3907, 0
  br i1 %t3908, label %fixfast1398, label %fixslow1399
fixfast1398:
  %t3909 = icmp eq i64 %t3805, 280
  %t3910 = select i1 %t3909, i64 257, i64 1
  br label %fixmerge1400
fixslow1399:
  %t3911 = call i64 @rt_num_eq(i64 %t3805, i64 280)
  br label %fixmerge1400
fixmerge1400:
  %t3912 = phi i64 [ %t3910, %fixfast1398 ], [ %t3911, %fixslow1399 ]
  %t3913 = icmp ne i64 %t3912, 1
  br i1 %t3913, label %then1401, label %else1402
then1401:
  %t3914 = or i64 %t3765, 8
  %t3915 = and i64 %t3914, 7
  %t3916 = icmp eq i64 %t3915, 0
  br i1 %t3916, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t3917 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3765, i64 8)
  %t3918 = extractvalue {i64, i1} %t3917, 0
  %t3919 = extractvalue {i64, i1} %t3917, 1
  br i1 %t3919, label %fixslow1404, label %fixmerge1405
fixslow1404:
  %t3920 = call i64 @rt_add(i64 %t3765, i64 8)
  br label %fixmerge1405
fixmerge1405:
  %t3921 = phi i64 [ %t3918, %fixfast1403 ], [ %t3920, %fixslow1404 ]
  %t3922 = or i64 %t3921, %a1
  %t3923 = and i64 %t3922, 7
  %t3924 = icmp eq i64 %t3923, 0
  br i1 %t3924, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t3925 = icmp slt i64 %t3921, %a1
  %t3926 = select i1 %t3925, i64 257, i64 1
  br label %fixmerge1408
fixslow1407:
  %t3927 = call i64 @rt_lt(i64 %t3921, i64 %a1)
  br label %fixmerge1408
fixmerge1408:
  %t3928 = phi i64 [ %t3926, %fixfast1406 ], [ %t3927, %fixslow1407 ]
  %t3929 = icmp ne i64 %t3928, 1
  br i1 %t3929, label %then1409, label %else1410
then1409:
  %t3930 = or i64 %t3765, 8
  %t3931 = and i64 %t3930, 7
  %t3932 = icmp eq i64 %t3931, 0
  br i1 %t3932, label %fixfast1412, label %fixslow1413
fixfast1412:
  %t3933 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3765, i64 8)
  %t3934 = extractvalue {i64, i1} %t3933, 0
  %t3935 = extractvalue {i64, i1} %t3933, 1
  br i1 %t3935, label %fixslow1413, label %fixmerge1414
fixslow1413:
  %t3936 = call i64 @rt_add(i64 %t3765, i64 8)
  br label %fixmerge1414
fixmerge1414:
  %t3937 = phi i64 [ %t3934, %fixfast1412 ], [ %t3936, %fixslow1413 ]
  %t3938 = call i64 @rt_string_ref(i64 %a0, i64 %t3937)
  %t3939 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t3939)
  %t3940 = and i64 %t3939, -8
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = load i64, ptr %t3941
  %t3943 = inttoptr i64 %t3942 to ptr
  %t3944 = call fastcc i64%t3943(i64 %t3939, i64 1, i64 %t3938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3945 = call i64 @rt_not(i64 %t3944)
  br label %merge1411
else1410:
  br label %merge1411
merge1411:
  %t3946 = phi i64 [ %t3945, %fixmerge1414 ], [ 1, %else1410 ]
  %t3947 = icmp ne i64 %t3946, 1
  br i1 %t3947, label %then1415, label %else1416
then1415:
  %t3948 = call i64 @rt_intern(ptr @.str.sym.15)
  %t3949 = or i64 %a2, 8
  %t3950 = and i64 %t3949, 7
  %t3951 = icmp eq i64 %t3950, 0
  br i1 %t3951, label %fixfast1417, label %fixslow1418
fixfast1417:
  %t3952 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3953 = extractvalue {i64, i1} %t3952, 0
  %t3954 = extractvalue {i64, i1} %t3952, 1
  br i1 %t3954, label %fixslow1418, label %fixmerge1419
fixslow1418:
  %t3955 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1419
fixmerge1419:
  %t3956 = phi i64 [ %t3953, %fixfast1417 ], [ %t3955, %fixslow1418 ]
  %t3957 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3957)
  %t3958 = and i64 %t3957, -8
  %t3959 = inttoptr i64 %t3958 to ptr
  %t3960 = load i64, ptr %t3959
  %t3961 = inttoptr i64 %t3960 to ptr
  %t3962 = musttail call fastcc i64 %t3961(i64 %t3957, i64 2, i64 %t3948, i64 %t3956, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3962
else1416:
  %t3963 = icmp ne i64 %t3811, 1
  br i1 %t3963, label %then1420, label %else1421
then1420:
  %t3964 = call i64 @rt_cdr(i64 %t3811)
  %t3965 = call i64 @rt_vector_ref(i64 %t3964, i64 0)
  %t3966 = call i64 @rt_intern(ptr @.str.sym.14)
  %t3967 = call i64 @rt_eq_p(i64 %t3965, i64 %t3966)
  %t3968 = icmp ne i64 %t3967, 1
  br i1 %t3968, label %then1422, label %else1423
then1422:
  %t3969 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t3969)
  %t3970 = and i64 %t3969, -8
  %t3971 = inttoptr i64 %t3970 to ptr
  %t3972 = load i64, ptr %t3971
  %t3973 = inttoptr i64 %t3972 to ptr
  %t3974 = call fastcc i64%t3973(i64 %t3969, i64 2, i64 %a3, i64 %t3811, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3975 = or i64 %t3765, 8
  %t3976 = and i64 %t3975, 7
  %t3977 = icmp eq i64 %t3976, 0
  br i1 %t3977, label %fixfast1424, label %fixslow1425
fixfast1424:
  %t3978 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3765, i64 8)
  %t3979 = extractvalue {i64, i1} %t3978, 0
  %t3980 = extractvalue {i64, i1} %t3978, 1
  br i1 %t3980, label %fixslow1425, label %fixmerge1426
fixslow1425:
  %t3981 = call i64 @rt_add(i64 %t3765, i64 8)
  br label %fixmerge1426
fixmerge1426:
  %t3982 = phi i64 [ %t3979, %fixfast1424 ], [ %t3981, %fixslow1425 ]
  %t3983 = call i64 @rt_cons(i64 %t3974, i64 %t3982)
  ret i64 %t3983
else1423:
  %t3984 = call i64 @rt_vector_ref(i64 %t3964, i64 8)
  %t3985 = or i64 %t3765, 8
  %t3986 = and i64 %t3985, 7
  %t3987 = icmp eq i64 %t3986, 0
  br i1 %t3987, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t3988 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3765, i64 8)
  %t3989 = extractvalue {i64, i1} %t3988, 0
  %t3990 = extractvalue {i64, i1} %t3988, 1
  br i1 %t3990, label %fixslow1428, label %fixmerge1429
fixslow1428:
  %t3991 = call i64 @rt_add(i64 %t3765, i64 8)
  br label %fixmerge1429
fixmerge1429:
  %t3992 = phi i64 [ %t3989, %fixfast1427 ], [ %t3991, %fixslow1428 ]
  %t3993 = call i64 @rt_cons(i64 %t3984, i64 %t3992)
  ret i64 %t3993
else1421:
  %t3994 = call i64 @rt_intern(ptr @.str.sym.19)
  %t3995 = or i64 %a2, 8
  %t3996 = and i64 %t3995, 7
  %t3997 = icmp eq i64 %t3996, 0
  br i1 %t3997, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t3998 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3999 = extractvalue {i64, i1} %t3998, 0
  %t4000 = extractvalue {i64, i1} %t3998, 1
  br i1 %t4000, label %fixslow1431, label %fixmerge1432
fixslow1431:
  %t4001 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1432
fixmerge1432:
  %t4002 = phi i64 [ %t3999, %fixfast1430 ], [ %t4001, %fixslow1431 ]
  %t4003 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4003)
  %t4004 = and i64 %t4003, -8
  %t4005 = inttoptr i64 %t4004 to ptr
  %t4006 = load i64, ptr %t4005
  %t4007 = inttoptr i64 %t4006 to ptr
  %t4008 = musttail call fastcc i64 %t4007(i64 %t4003, i64 2, i64 %t3994, i64 %t4002, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4008
else1402:
  %t4009 = call i64 @rt_intern(ptr @.str.sym.15)
  %t4010 = or i64 %a2, 8
  %t4011 = and i64 %t4010, 7
  %t4012 = icmp eq i64 %t4011, 0
  br i1 %t4012, label %fixfast1433, label %fixslow1434
fixfast1433:
  %t4013 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4014 = extractvalue {i64, i1} %t4013, 0
  %t4015 = extractvalue {i64, i1} %t4013, 1
  br i1 %t4015, label %fixslow1434, label %fixmerge1435
fixslow1434:
  %t4016 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1435
fixmerge1435:
  %t4017 = phi i64 [ %t4014, %fixfast1433 ], [ %t4016, %fixslow1434 ]
  %t4018 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4018)
  %t4019 = and i64 %t4018, -8
  %t4020 = inttoptr i64 %t4019 to ptr
  %t4021 = load i64, ptr %t4020
  %t4022 = inttoptr i64 %t4021 to ptr
  %t4023 = musttail call fastcc i64 %t4022(i64 %t4018, i64 2, i64 %t4009, i64 %t4017, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4023
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4028 = icmp eq i64 %argc, 4
  br i1 %t4028, label %argok1437, label %arityerr1436
arityerr1436:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1437:
  %t4029 = or i64 %a1, %a2
  %t4030 = and i64 %t4029, 7
  %t4031 = icmp eq i64 %t4030, 0
  br i1 %t4031, label %fixfast1438, label %fixslow1439
fixfast1438:
  %t4032 = icmp slt i64 %a1, %a2
  %t4033 = select i1 %t4032, i64 257, i64 1
  br label %fixmerge1440
fixslow1439:
  %t4034 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1440
fixmerge1440:
  %t4035 = phi i64 [ %t4033, %fixfast1438 ], [ %t4034, %fixslow1439 ]
  %t4036 = icmp ne i64 %t4035, 1
  br i1 %t4036, label %then1441, label %else1442
then1441:
  br label %merge1443
else1442:
  %t4037 = or i64 %a1, %a2
  %t4038 = and i64 %t4037, 7
  %t4039 = icmp eq i64 %t4038, 0
  br i1 %t4039, label %fixfast1444, label %fixslow1445
fixfast1444:
  %t4040 = icmp eq i64 %a1, %a2
  %t4041 = select i1 %t4040, i64 257, i64 1
  br label %fixmerge1446
fixslow1445:
  %t4042 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1446
fixmerge1446:
  %t4043 = phi i64 [ %t4041, %fixfast1444 ], [ %t4042, %fixslow1445 ]
  br label %merge1443
merge1443:
  %t4044 = phi i64 [ 257, %then1441 ], [ %t4043, %fixmerge1446 ]
  %t4045 = icmp ne i64 %t4044, 1
  br i1 %t4045, label %then1447, label %else1448
then1447:
  %t4046 = call i64 @rt_intern(ptr @.str.sym.20)
  %t4047 = or i64 %a2, 8
  %t4048 = and i64 %t4047, 7
  %t4049 = icmp eq i64 %t4048, 0
  br i1 %t4049, label %fixfast1449, label %fixslow1450
fixfast1449:
  %t4050 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4051 = extractvalue {i64, i1} %t4050, 0
  %t4052 = extractvalue {i64, i1} %t4050, 1
  br i1 %t4052, label %fixslow1450, label %fixmerge1451
fixslow1450:
  %t4053 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1451
fixmerge1451:
  %t4054 = phi i64 [ %t4051, %fixfast1449 ], [ %t4053, %fixslow1450 ]
  %t4055 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4055)
  %t4056 = and i64 %t4055, -8
  %t4057 = inttoptr i64 %t4056 to ptr
  %t4058 = load i64, ptr %t4057
  %t4059 = inttoptr i64 %t4058 to ptr
  %t4060 = musttail call fastcc i64 %t4059(i64 %t4055, i64 2, i64 %t4046, i64 %t4054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4060
else1448:
  %t4061 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4062 = call i64 @rt_char_to_integer(i64 %t4061)
  %t4063 = or i64 %t4062, 928
  %t4064 = and i64 %t4063, 7
  %t4065 = icmp eq i64 %t4064, 0
  br i1 %t4065, label %fixfast1452, label %fixslow1453
fixfast1452:
  %t4066 = icmp eq i64 %t4062, 928
  %t4067 = select i1 %t4066, i64 257, i64 1
  br label %fixmerge1454
fixslow1453:
  %t4068 = call i64 @rt_num_eq(i64 %t4062, i64 928)
  br label %fixmerge1454
fixmerge1454:
  %t4069 = phi i64 [ %t4067, %fixfast1452 ], [ %t4068, %fixslow1453 ]
  %t4070 = icmp ne i64 %t4069, 1
  br i1 %t4070, label %then1455, label %else1456
then1455:
  br label %merge1457
else1456:
  %t4071 = or i64 %t4062, 816
  %t4072 = and i64 %t4071, 7
  %t4073 = icmp eq i64 %t4072, 0
  br i1 %t4073, label %fixfast1458, label %fixslow1459
fixfast1458:
  %t4074 = icmp eq i64 %t4062, 816
  %t4075 = select i1 %t4074, i64 257, i64 1
  br label %fixmerge1460
fixslow1459:
  %t4076 = call i64 @rt_num_eq(i64 %t4062, i64 816)
  br label %fixmerge1460
fixmerge1460:
  %t4077 = phi i64 [ %t4075, %fixfast1458 ], [ %t4076, %fixslow1459 ]
  br label %merge1457
merge1457:
  %t4078 = phi i64 [ 257, %then1455 ], [ %t4077, %fixmerge1460 ]
  %t4079 = icmp ne i64 %t4078, 1
  br i1 %t4079, label %then1461, label %else1462
then1461:
  %t4080 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4080)
  %t4081 = and i64 %t4080, -8
  %t4082 = inttoptr i64 %t4081 to ptr
  %t4083 = load i64, ptr %t4082
  %t4084 = inttoptr i64 %t4083 to ptr
  %t4085 = call fastcc i64%t4084(i64 %t4080, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4086 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t4085)
  %t4087 = call i64 @rt_make_string(ptr @.str.lit.21, i64 1)
  %t4088 = call i64 @rt_string_eq(i64 %t4086, i64 %t4087)
  %t4089 = icmp ne i64 %t4088, 1
  br i1 %t4089, label %then1463, label %else1464
then1463:
  %t4090 = or i64 %a2, 8
  %t4091 = and i64 %t4090, 7
  %t4092 = icmp eq i64 %t4091, 0
  br i1 %t4092, label %fixfast1465, label %fixslow1466
fixfast1465:
  %t4093 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4094 = extractvalue {i64, i1} %t4093, 0
  %t4095 = extractvalue {i64, i1} %t4093, 1
  br i1 %t4095, label %fixslow1466, label %fixmerge1467
fixslow1466:
  %t4096 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1467
fixmerge1467:
  %t4097 = phi i64 [ %t4094, %fixfast1465 ], [ %t4096, %fixslow1466 ]
  %t4098 = call i64 @rt_cons(i64 257, i64 %t4097)
  ret i64 %t4098
else1464:
  %t4099 = call i64 @rt_make_string(ptr @.str.lit.22, i64 4)
  %t4100 = call i64 @rt_string_eq(i64 %t4086, i64 %t4099)
  %t4101 = icmp ne i64 %t4100, 1
  br i1 %t4101, label %then1468, label %else1469
then1468:
  %t4102 = or i64 %a2, 32
  %t4103 = and i64 %t4102, 7
  %t4104 = icmp eq i64 %t4103, 0
  br i1 %t4104, label %fixfast1470, label %fixslow1471
fixfast1470:
  %t4105 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4106 = extractvalue {i64, i1} %t4105, 0
  %t4107 = extractvalue {i64, i1} %t4105, 1
  br i1 %t4107, label %fixslow1471, label %fixmerge1472
fixslow1471:
  %t4108 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1472
fixmerge1472:
  %t4109 = phi i64 [ %t4106, %fixfast1470 ], [ %t4108, %fixslow1471 ]
  %t4110 = call i64 @rt_cons(i64 257, i64 %t4109)
  ret i64 %t4110
else1469:
  %t4111 = call i64 @rt_make_string(ptr @.str.lit.23, i64 1)
  %t4112 = call i64 @rt_string_eq(i64 %t4086, i64 %t4111)
  %t4113 = icmp ne i64 %t4112, 1
  br i1 %t4113, label %then1473, label %else1474
then1473:
  %t4114 = or i64 %a2, 8
  %t4115 = and i64 %t4114, 7
  %t4116 = icmp eq i64 %t4115, 0
  br i1 %t4116, label %fixfast1475, label %fixslow1476
fixfast1475:
  %t4117 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4118 = extractvalue {i64, i1} %t4117, 0
  %t4119 = extractvalue {i64, i1} %t4117, 1
  br i1 %t4119, label %fixslow1476, label %fixmerge1477
fixslow1476:
  %t4120 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1477
fixmerge1477:
  %t4121 = phi i64 [ %t4118, %fixfast1475 ], [ %t4120, %fixslow1476 ]
  %t4122 = call i64 @rt_cons(i64 1, i64 %t4121)
  ret i64 %t4122
else1474:
  %t4123 = call i64 @rt_make_string(ptr @.str.lit.24, i64 5)
  %t4124 = call i64 @rt_string_eq(i64 %t4086, i64 %t4123)
  %t4125 = icmp ne i64 %t4124, 1
  br i1 %t4125, label %then1478, label %else1479
then1478:
  %t4126 = or i64 %a2, 40
  %t4127 = and i64 %t4126, 7
  %t4128 = icmp eq i64 %t4127, 0
  br i1 %t4128, label %fixfast1480, label %fixslow1481
fixfast1480:
  %t4129 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4130 = extractvalue {i64, i1} %t4129, 0
  %t4131 = extractvalue {i64, i1} %t4129, 1
  br i1 %t4131, label %fixslow1481, label %fixmerge1482
fixslow1481:
  %t4132 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1482
fixmerge1482:
  %t4133 = phi i64 [ %t4130, %fixfast1480 ], [ %t4132, %fixslow1481 ]
  %t4134 = call i64 @rt_cons(i64 1, i64 %t4133)
  ret i64 %t4134
else1479:
  %t4135 = call i64 @rt_intern(ptr @.str.sym.25)
  %t4136 = or i64 %a2, 8
  %t4137 = and i64 %t4136, 7
  %t4138 = icmp eq i64 %t4137, 0
  br i1 %t4138, label %fixfast1483, label %fixslow1484
fixfast1483:
  %t4139 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4140 = extractvalue {i64, i1} %t4139, 0
  %t4141 = extractvalue {i64, i1} %t4139, 1
  br i1 %t4141, label %fixslow1484, label %fixmerge1485
fixslow1484:
  %t4142 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1485
fixmerge1485:
  %t4143 = phi i64 [ %t4140, %fixfast1483 ], [ %t4142, %fixslow1484 ]
  %t4144 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4144)
  %t4145 = and i64 %t4144, -8
  %t4146 = inttoptr i64 %t4145 to ptr
  %t4147 = load i64, ptr %t4146
  %t4148 = inttoptr i64 %t4147 to ptr
  %t4149 = musttail call fastcc i64 %t4148(i64 %t4144, i64 2, i64 %t4135, i64 %t4143, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4149
else1462:
  %t4150 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4151 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4151)
  %t4152 = and i64 %t4151, -8
  %t4153 = inttoptr i64 %t4152 to ptr
  %t4154 = load i64, ptr %t4153
  %t4155 = inttoptr i64 %t4154 to ptr
  %t4156 = call fastcc i64%t4155(i64 %t4151, i64 1, i64 %t4150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4157 = icmp ne i64 %t4156, 1
  br i1 %t4157, label %then1486, label %else1487
then1486:
  %t4158 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4158)
  %t4159 = and i64 %t4158, -8
  %t4160 = inttoptr i64 %t4159 to ptr
  %t4161 = load i64, ptr %t4160
  %t4162 = inttoptr i64 %t4161 to ptr
  %t4163 = musttail call fastcc i64 %t4162(i64 %t4158, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4163
else1487:
  %t4164 = or i64 %t4062, 736
  %t4165 = and i64 %t4164, 7
  %t4166 = icmp eq i64 %t4165, 0
  br i1 %t4166, label %fixfast1488, label %fixslow1489
fixfast1488:
  %t4167 = icmp eq i64 %t4062, 736
  %t4168 = select i1 %t4167, i64 257, i64 1
  br label %fixmerge1490
fixslow1489:
  %t4169 = call i64 @rt_num_eq(i64 %t4062, i64 736)
  br label %fixmerge1490
fixmerge1490:
  %t4170 = phi i64 [ %t4168, %fixfast1488 ], [ %t4169, %fixslow1489 ]
  %t4171 = icmp ne i64 %t4170, 1
  br i1 %t4171, label %then1491, label %else1492
then1491:
  %t4172 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4172)
  %t4173 = and i64 %t4172, -8
  %t4174 = inttoptr i64 %t4173 to ptr
  %t4175 = load i64, ptr %t4174
  %t4176 = inttoptr i64 %t4175 to ptr
  %t4177 = musttail call fastcc i64 %t4176(i64 %t4172, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4177
else1492:
  %t4178 = or i64 %t4062, 320
  %t4179 = and i64 %t4178, 7
  %t4180 = icmp eq i64 %t4179, 0
  br i1 %t4180, label %fixfast1493, label %fixslow1494
fixfast1493:
  %t4181 = icmp eq i64 %t4062, 320
  %t4182 = select i1 %t4181, i64 257, i64 1
  br label %fixmerge1495
fixslow1494:
  %t4183 = call i64 @rt_num_eq(i64 %t4062, i64 320)
  br label %fixmerge1495
fixmerge1495:
  %t4184 = phi i64 [ %t4182, %fixfast1493 ], [ %t4183, %fixslow1494 ]
  %t4185 = icmp ne i64 %t4184, 1
  br i1 %t4185, label %then1496, label %else1497
then1496:
  %t4186 = or i64 %a2, 8
  %t4187 = and i64 %t4186, 7
  %t4188 = icmp eq i64 %t4187, 0
  br i1 %t4188, label %fixfast1498, label %fixslow1499
fixfast1498:
  %t4189 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4190 = extractvalue {i64, i1} %t4189, 0
  %t4191 = extractvalue {i64, i1} %t4189, 1
  br i1 %t4191, label %fixslow1499, label %fixmerge1500
fixslow1499:
  %t4192 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1500
fixmerge1500:
  %t4193 = phi i64 [ %t4190, %fixfast1498 ], [ %t4192, %fixslow1499 ]
  %t4194 = or i64 %a2, 8
  %t4195 = and i64 %t4194, 7
  %t4196 = icmp eq i64 %t4195, 0
  br i1 %t4196, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t4197 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4198 = extractvalue {i64, i1} %t4197, 0
  %t4199 = extractvalue {i64, i1} %t4197, 1
  br i1 %t4199, label %fixslow1502, label %fixmerge1503
fixslow1502:
  %t4200 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1503
fixmerge1503:
  %t4201 = phi i64 [ %t4198, %fixfast1501 ], [ %t4200, %fixslow1502 ]
  %t4202 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4202)
  %t4203 = and i64 %t4202, -8
  %t4204 = inttoptr i64 %t4203 to ptr
  %t4205 = load i64, ptr %t4204
  %t4206 = inttoptr i64 %t4205 to ptr
  %t4207 = call fastcc i64%t4206(i64 %t4202, i64 6, i64 %a0, i64 %a1, i64 %t4193, i64 2, i64 %a3, i64 %t4201, i64 0, i64 0, ptr null)
  %t4208 = call i64 @rt_cdr(i64 %t4207)
  %t4209 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4209)
  %t4210 = and i64 %t4209, -8
  %t4211 = inttoptr i64 %t4210 to ptr
  %t4212 = load i64, ptr %t4211
  %t4213 = inttoptr i64 %t4212 to ptr
  %t4214 = call fastcc i64%t4213(i64 %t4209, i64 1, i64 %t4208, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4215 = icmp ne i64 %t4214, 1
  br i1 %t4215, label %then1504, label %else1505
then1504:
  ret i64 %t4207
else1505:
  %t4216 = call i64 @rt_car(i64 %t4207)
  %t4217 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4217)
  %t4218 = and i64 %t4217, -8
  %t4219 = inttoptr i64 %t4218 to ptr
  %t4220 = load i64, ptr %t4219
  %t4221 = inttoptr i64 %t4220 to ptr
  %t4222 = call fastcc i64%t4221(i64 %t4217, i64 1, i64 %t4216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4223 = call i64 @rt_cdr(i64 %t4207)
  %t4224 = call i64 @rt_cons(i64 %t4222, i64 %t4223)
  ret i64 %t4224
else1497:
  %t4225 = or i64 %t4062, 472
  %t4226 = and i64 %t4225, 7
  %t4227 = icmp eq i64 %t4226, 0
  br i1 %t4227, label %fixfast1506, label %fixslow1507
fixfast1506:
  %t4228 = icmp eq i64 %t4062, 472
  %t4229 = select i1 %t4228, i64 257, i64 1
  br label %fixmerge1508
fixslow1507:
  %t4230 = call i64 @rt_num_eq(i64 %t4062, i64 472)
  br label %fixmerge1508
fixmerge1508:
  %t4231 = phi i64 [ %t4229, %fixfast1506 ], [ %t4230, %fixslow1507 ]
  %t4232 = icmp ne i64 %t4231, 1
  br i1 %t4232, label %then1509, label %else1510
then1509:
  %t4233 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4233)
  %t4234 = and i64 %t4233, -8
  %t4235 = inttoptr i64 %t4234 to ptr
  %t4236 = load i64, ptr %t4235
  %t4237 = inttoptr i64 %t4236 to ptr
  %t4238 = call fastcc i64%t4237(i64 %t4233, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4239 = or i64 %a2, 8
  %t4240 = and i64 %t4239, 7
  %t4241 = icmp eq i64 %t4240, 0
  br i1 %t4241, label %fixfast1511, label %fixslow1512
fixfast1511:
  %t4242 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4243 = extractvalue {i64, i1} %t4242, 0
  %t4244 = extractvalue {i64, i1} %t4242, 1
  br i1 %t4244, label %fixslow1512, label %fixmerge1513
fixslow1512:
  %t4245 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1513
fixmerge1513:
  %t4246 = phi i64 [ %t4243, %fixfast1511 ], [ %t4245, %fixslow1512 ]
  %t4247 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4247)
  %t4248 = and i64 %t4247, -8
  %t4249 = inttoptr i64 %t4248 to ptr
  %t4250 = load i64, ptr %t4249
  %t4251 = inttoptr i64 %t4250 to ptr
  %t4252 = call fastcc i64%t4251(i64 %t4247, i64 4, i64 %a0, i64 %a1, i64 %t4246, i64 %t4238, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4253 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4253)
  %t4254 = and i64 %t4253, -8
  %t4255 = inttoptr i64 %t4254 to ptr
  %t4256 = load i64, ptr %t4255
  %t4257 = inttoptr i64 %t4256 to ptr
  %t4258 = call fastcc i64%t4257(i64 %t4253, i64 4, i64 %a0, i64 %a1, i64 %t4252, i64 %t4238, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4259 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4259)
  %t4260 = and i64 %t4259, -8
  %t4261 = inttoptr i64 %t4260 to ptr
  %t4262 = load i64, ptr %t4261
  %t4263 = inttoptr i64 %t4262 to ptr
  %t4264 = call fastcc i64%t4263(i64 %t4259, i64 2, i64 %t4238, i64 %t4258, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4265 = call i64 @rt_cdr(i64 %t4264)
  %t4266 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4266)
  %t4267 = and i64 %t4266, -8
  %t4268 = inttoptr i64 %t4267 to ptr
  %t4269 = load i64, ptr %t4268
  %t4270 = inttoptr i64 %t4269 to ptr
  %t4271 = call fastcc i64%t4270(i64 %t4266, i64 1, i64 %t4265, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4272 = icmp ne i64 %t4271, 1
  br i1 %t4272, label %then1514, label %else1515
then1514:
  ret i64 %t4264
else1515:
  %t4273 = call i64 @rt_cdr(i64 %t4264)
  %t4274 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4274)
  %t4275 = and i64 %t4274, -8
  %t4276 = inttoptr i64 %t4275 to ptr
  %t4277 = load i64, ptr %t4276
  %t4278 = inttoptr i64 %t4277 to ptr
  %t4279 = call fastcc i64%t4278(i64 %t4274, i64 4, i64 %a0, i64 %a1, i64 %t4273, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4280 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4280)
  %t4281 = and i64 %t4280, -8
  %t4282 = inttoptr i64 %t4281 to ptr
  %t4283 = load i64, ptr %t4282
  %t4284 = inttoptr i64 %t4283 to ptr
  %t4285 = musttail call fastcc i64 %t4284(i64 %t4280, i64 4, i64 %a0, i64 %a1, i64 %t4279, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4285
else1510:
  %t4286 = or i64 %t4062, 936
  %t4287 = and i64 %t4286, 7
  %t4288 = icmp eq i64 %t4287, 0
  br i1 %t4288, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t4289 = icmp eq i64 %t4062, 936
  %t4290 = select i1 %t4289, i64 257, i64 1
  br label %fixmerge1518
fixslow1517:
  %t4291 = call i64 @rt_num_eq(i64 %t4062, i64 936)
  br label %fixmerge1518
fixmerge1518:
  %t4292 = phi i64 [ %t4290, %fixfast1516 ], [ %t4291, %fixslow1517 ]
  %t4293 = icmp ne i64 %t4292, 1
  br i1 %t4293, label %then1519, label %else1520
then1519:
  %t4294 = or i64 %a2, 16
  %t4295 = and i64 %t4294, 7
  %t4296 = icmp eq i64 %t4295, 0
  br i1 %t4296, label %fixfast1522, label %fixslow1523
fixfast1522:
  %t4297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4298 = extractvalue {i64, i1} %t4297, 0
  %t4299 = extractvalue {i64, i1} %t4297, 1
  br i1 %t4299, label %fixslow1523, label %fixmerge1524
fixslow1523:
  %t4300 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1524
fixmerge1524:
  %t4301 = phi i64 [ %t4298, %fixfast1522 ], [ %t4300, %fixslow1523 ]
  %t4302 = or i64 %t4301, %a1
  %t4303 = and i64 %t4302, 7
  %t4304 = icmp eq i64 %t4303, 0
  br i1 %t4304, label %fixfast1525, label %fixslow1526
fixfast1525:
  %t4305 = icmp slt i64 %t4301, %a1
  %t4306 = select i1 %t4305, i64 257, i64 1
  br label %fixmerge1527
fixslow1526:
  %t4307 = call i64 @rt_lt(i64 %t4301, i64 %a1)
  br label %fixmerge1527
fixmerge1527:
  %t4308 = phi i64 [ %t4306, %fixfast1525 ], [ %t4307, %fixslow1526 ]
  %t4309 = icmp ne i64 %t4308, 1
  br i1 %t4309, label %then1528, label %else1529
then1528:
  %t4310 = or i64 %a2, 8
  %t4311 = and i64 %t4310, 7
  %t4312 = icmp eq i64 %t4311, 0
  br i1 %t4312, label %fixfast1531, label %fixslow1532
fixfast1531:
  %t4313 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4314 = extractvalue {i64, i1} %t4313, 0
  %t4315 = extractvalue {i64, i1} %t4313, 1
  br i1 %t4315, label %fixslow1532, label %fixmerge1533
fixslow1532:
  %t4316 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1533
fixmerge1533:
  %t4317 = phi i64 [ %t4314, %fixfast1531 ], [ %t4316, %fixslow1532 ]
  %t4318 = call i64 @rt_string_ref(i64 %a0, i64 %t4317)
  %t4319 = call i64 @rt_char_to_integer(i64 %t4318)
  %t4320 = or i64 %t4319, 448
  %t4321 = and i64 %t4320, 7
  %t4322 = icmp eq i64 %t4321, 0
  br i1 %t4322, label %fixfast1534, label %fixslow1535
fixfast1534:
  %t4323 = icmp eq i64 %t4319, 448
  %t4324 = select i1 %t4323, i64 257, i64 1
  br label %fixmerge1536
fixslow1535:
  %t4325 = call i64 @rt_num_eq(i64 %t4319, i64 448)
  br label %fixmerge1536
fixmerge1536:
  %t4326 = phi i64 [ %t4324, %fixfast1534 ], [ %t4325, %fixslow1535 ]
  %t4327 = icmp ne i64 %t4326, 1
  br i1 %t4327, label %then1537, label %else1538
then1537:
  %t4328 = or i64 %a2, 16
  %t4329 = and i64 %t4328, 7
  %t4330 = icmp eq i64 %t4329, 0
  br i1 %t4330, label %fixfast1540, label %fixslow1541
fixfast1540:
  %t4331 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4332 = extractvalue {i64, i1} %t4331, 0
  %t4333 = extractvalue {i64, i1} %t4331, 1
  br i1 %t4333, label %fixslow1541, label %fixmerge1542
fixslow1541:
  %t4334 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1542
fixmerge1542:
  %t4335 = phi i64 [ %t4332, %fixfast1540 ], [ %t4334, %fixslow1541 ]
  %t4336 = call i64 @rt_string_ref(i64 %a0, i64 %t4335)
  %t4337 = call i64 @rt_char_to_integer(i64 %t4336)
  %t4338 = or i64 %t4337, 320
  %t4339 = and i64 %t4338, 7
  %t4340 = icmp eq i64 %t4339, 0
  br i1 %t4340, label %fixfast1543, label %fixslow1544
fixfast1543:
  %t4341 = icmp eq i64 %t4337, 320
  %t4342 = select i1 %t4341, i64 257, i64 1
  br label %fixmerge1545
fixslow1544:
  %t4343 = call i64 @rt_num_eq(i64 %t4337, i64 320)
  br label %fixmerge1545
fixmerge1545:
  %t4344 = phi i64 [ %t4342, %fixfast1543 ], [ %t4343, %fixslow1544 ]
  br label %merge1539
else1538:
  br label %merge1539
merge1539:
  %t4345 = phi i64 [ %t4344, %fixmerge1545 ], [ 1, %else1538 ]
  br label %merge1530
else1529:
  br label %merge1530
merge1530:
  %t4346 = phi i64 [ %t4345, %merge1539 ], [ 1, %else1529 ]
  br label %merge1521
else1520:
  br label %merge1521
merge1521:
  %t4347 = phi i64 [ %t4346, %merge1530 ], [ 1, %else1520 ]
  %t4348 = icmp ne i64 %t4347, 1
  br i1 %t4348, label %then1546, label %else1547
then1546:
  %t4349 = or i64 %a2, 24
  %t4350 = and i64 %t4349, 7
  %t4351 = icmp eq i64 %t4350, 0
  br i1 %t4351, label %fixfast1548, label %fixslow1549
fixfast1548:
  %t4352 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4353 = extractvalue {i64, i1} %t4352, 0
  %t4354 = extractvalue {i64, i1} %t4352, 1
  br i1 %t4354, label %fixslow1549, label %fixmerge1550
fixslow1549:
  %t4355 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1550
fixmerge1550:
  %t4356 = phi i64 [ %t4353, %fixfast1548 ], [ %t4355, %fixslow1549 ]
  %t4357 = or i64 %a2, 8
  %t4358 = and i64 %t4357, 7
  %t4359 = icmp eq i64 %t4358, 0
  br i1 %t4359, label %fixfast1551, label %fixslow1552
fixfast1551:
  %t4360 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4361 = extractvalue {i64, i1} %t4360, 0
  %t4362 = extractvalue {i64, i1} %t4360, 1
  br i1 %t4362, label %fixslow1552, label %fixmerge1553
fixslow1552:
  %t4363 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1553
fixmerge1553:
  %t4364 = phi i64 [ %t4361, %fixfast1551 ], [ %t4363, %fixslow1552 ]
  %t4365 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4365)
  %t4366 = and i64 %t4365, -8
  %t4367 = inttoptr i64 %t4366 to ptr
  %t4368 = load i64, ptr %t4367
  %t4369 = inttoptr i64 %t4368 to ptr
  %t4370 = call fastcc i64%t4369(i64 %t4365, i64 6, i64 %a0, i64 %a1, i64 %t4356, i64 2, i64 %a3, i64 %t4364, i64 0, i64 0, ptr null)
  %t4371 = call i64 @rt_cdr(i64 %t4370)
  %t4372 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4372)
  %t4373 = and i64 %t4372, -8
  %t4374 = inttoptr i64 %t4373 to ptr
  %t4375 = load i64, ptr %t4374
  %t4376 = inttoptr i64 %t4375 to ptr
  %t4377 = call fastcc i64%t4376(i64 %t4372, i64 1, i64 %t4371, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4378 = icmp ne i64 %t4377, 1
  br i1 %t4378, label %then1554, label %else1555
then1554:
  ret i64 %t4370
else1555:
  %t4379 = call i64 @rt_car(i64 %t4370)
  %t4380 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4380)
  %t4381 = and i64 %t4380, -8
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = load i64, ptr %t4382
  %t4384 = inttoptr i64 %t4383 to ptr
  %t4385 = call fastcc i64%t4384(i64 %t4380, i64 1, i64 %t4379, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4386 = call i64 @rt_cdr(i64 %t4370)
  %t4387 = call i64 @rt_cons(i64 %t4385, i64 %t4386)
  ret i64 %t4387
else1547:
  %t4388 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4388)
  %t4389 = and i64 %t4388, -8
  %t4390 = inttoptr i64 %t4389 to ptr
  %t4391 = load i64, ptr %t4390
  %t4392 = inttoptr i64 %t4391 to ptr
  %t4393 = call fastcc i64%t4392(i64 %t4388, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4394 = or i64 %a2, 8
  %t4395 = and i64 %t4394, 7
  %t4396 = icmp eq i64 %t4395, 0
  br i1 %t4396, label %fixfast1556, label %fixslow1557
fixfast1556:
  %t4397 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4398 = extractvalue {i64, i1} %t4397, 0
  %t4399 = extractvalue {i64, i1} %t4397, 1
  br i1 %t4399, label %fixslow1557, label %fixmerge1558
fixslow1557:
  %t4400 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1558
fixmerge1558:
  %t4401 = phi i64 [ %t4398, %fixfast1556 ], [ %t4400, %fixslow1557 ]
  %t4402 = call i64 @rt_substring(i64 %a0, i64 %t4401, i64 %t4393)
  %t4403 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4403)
  %t4404 = and i64 %t4403, -8
  %t4405 = inttoptr i64 %t4404 to ptr
  %t4406 = load i64, ptr %t4405
  %t4407 = inttoptr i64 %t4406 to ptr
  %t4408 = call fastcc i64%t4407(i64 %t4403, i64 2, i64 %t4402, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4409 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4409)
  %t4410 = and i64 %t4409, -8
  %t4411 = inttoptr i64 %t4410 to ptr
  %t4412 = load i64, ptr %t4411
  %t4413 = inttoptr i64 %t4412 to ptr
  %t4414 = call fastcc i64%t4413(i64 %t4409, i64 1, i64 %t4408, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4415 = icmp ne i64 %t4414, 1
  br i1 %t4415, label %then1559, label %else1560
then1559:
  %t4416 = or i64 %a2, 8
  %t4417 = and i64 %t4416, 7
  %t4418 = icmp eq i64 %t4417, 0
  br i1 %t4418, label %fixfast1561, label %fixslow1562
fixfast1561:
  %t4419 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4420 = extractvalue {i64, i1} %t4419, 0
  %t4421 = extractvalue {i64, i1} %t4419, 1
  br i1 %t4421, label %fixslow1562, label %fixmerge1563
fixslow1562:
  %t4422 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1563
fixmerge1563:
  %t4423 = phi i64 [ %t4420, %fixfast1561 ], [ %t4422, %fixslow1562 ]
  %t4424 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4424)
  %t4425 = and i64 %t4424, -8
  %t4426 = inttoptr i64 %t4425 to ptr
  %t4427 = load i64, ptr %t4426
  %t4428 = inttoptr i64 %t4427 to ptr
  %t4429 = musttail call fastcc i64 %t4428(i64 %t4424, i64 2, i64 %t4408, i64 %t4423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4429
else1560:
  %t4430 = call i64 @rt_cons(i64 %t4408, i64 %t4393)
  ret i64 %t4430
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4435 = icmp eq i64 %argc, 1
  br i1 %t4435, label %argok1565, label %arityerr1564
arityerr1564:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1565:
  %t4436 = call i64 @rt_make_string(ptr @.str.lit.26, i64 5)
  %t4437 = call i64 @rt_string_eq(i64 %a0, i64 %t4436)
  %t4438 = icmp ne i64 %t4437, 1
  br i1 %t4438, label %then1566, label %else1567
then1566:
  %t4439 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4439
else1567:
  %t4440 = call i64 @rt_make_string(ptr @.str.lit.27, i64 9)
  %t4441 = call i64 @rt_string_eq(i64 %a0, i64 %t4440)
  %t4442 = icmp ne i64 %t4441, 1
  br i1 %t4442, label %then1568, label %else1569
then1568:
  %t4443 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4443
else1569:
  %t4444 = call i64 @rt_make_string(ptr @.str.lit.28, i64 6)
  %t4445 = call i64 @rt_string_eq(i64 %a0, i64 %t4444)
  %t4446 = icmp ne i64 %t4445, 1
  br i1 %t4446, label %then1570, label %else1571
then1570:
  %t4447 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4447
else1571:
  %t4448 = call i64 @rt_make_string(ptr @.str.lit.29, i64 6)
  %t4449 = call i64 @rt_string_eq(i64 %a0, i64 %t4448)
  %t4450 = icmp ne i64 %t4449, 1
  br i1 %t4450, label %then1572, label %else1573
then1572:
  %t4451 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4451
else1573:
  %t4452 = call i64 @rt_make_string(ptr @.str.lit.30, i64 7)
  %t4453 = call i64 @rt_string_eq(i64 %a0, i64 %t4452)
  %t4454 = icmp ne i64 %t4453, 1
  br i1 %t4454, label %then1574, label %else1575
then1574:
  %t4455 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4455
else1575:
  %t4456 = call i64 @rt_make_string(ptr @.str.lit.31, i64 4)
  %t4457 = call i64 @rt_string_eq(i64 %a0, i64 %t4456)
  %t4458 = icmp ne i64 %t4457, 1
  br i1 %t4458, label %then1576, label %else1577
then1576:
  %t4459 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4459
else1577:
  %t4460 = call i64 @rt_make_string(ptr @.str.lit.32, i64 6)
  %t4461 = call i64 @rt_string_eq(i64 %a0, i64 %t4460)
  %t4462 = icmp ne i64 %t4461, 1
  br i1 %t4462, label %then1578, label %else1579
then1578:
  %t4463 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4463
else1579:
  %t4464 = call i64 @rt_make_string(ptr @.str.lit.33, i64 5)
  %t4465 = call i64 @rt_string_eq(i64 %a0, i64 %t4464)
  %t4466 = icmp ne i64 %t4465, 1
  br i1 %t4466, label %then1580, label %else1581
then1580:
  %t4467 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4467
else1581:
  %t4468 = call i64 @rt_make_string(ptr @.str.lit.34, i64 3)
  %t4469 = call i64 @rt_string_eq(i64 %a0, i64 %t4468)
  %t4470 = icmp ne i64 %t4469, 1
  br i1 %t4470, label %then1582, label %else1583
then1582:
  %t4471 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4471
else1583:
  %t4472 = call i64 @rt_make_string(ptr @.str.lit.35, i64 3)
  %t4473 = call i64 @rt_string_eq(i64 %a0, i64 %t4472)
  %t4474 = icmp ne i64 %t4473, 1
  br i1 %t4474, label %then1584, label %else1585
then1584:
  %t4475 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4475
else1585:
  %t4476 = call i64 @rt_make_string(ptr @.str.lit.36, i64 7)
  %t4477 = call i64 @rt_string_eq(i64 %a0, i64 %t4476)
  %t4478 = icmp ne i64 %t4477, 1
  br i1 %t4478, label %then1586, label %else1587
then1586:
  %t4479 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4479
else1587:
  %t4480 = call i64 @rt_make_string(ptr @.str.lit.37, i64 3)
  %t4481 = call i64 @rt_string_eq(i64 %a0, i64 %t4480)
  %t4482 = icmp ne i64 %t4481, 1
  br i1 %t4482, label %then1588, label %else1589
then1588:
  %t4483 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4483
else1589:
  %t4484 = call i64 @rt_make_string(ptr @.str.lit.38, i64 4)
  %t4485 = call i64 @rt_string_eq(i64 %a0, i64 %t4484)
  %t4486 = icmp ne i64 %t4485, 1
  br i1 %t4486, label %then1590, label %else1591
then1590:
  %t4487 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4487
else1591:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1255"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4492 = icmp eq i64 %argc, 2
  br i1 %t4492, label %argok1593, label %arityerr1592
arityerr1592:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1593:
  %t4493 = and i64 %self, -8
  %t4494 = inttoptr i64 %t4493 to ptr
  %t4495 = getelementptr i64, ptr %t4494, i64 1
  %t4496 = load i64, ptr %t4495
  %t4497 = or i64 %a0, %t4496
  %t4498 = and i64 %t4497, 7
  %t4499 = icmp eq i64 %t4498, 0
  br i1 %t4499, label %fixfast1594, label %fixslow1595
fixfast1594:
  %t4500 = icmp slt i64 %a0, %t4496
  %t4501 = select i1 %t4500, i64 257, i64 1
  br label %fixmerge1596
fixslow1595:
  %t4502 = call i64 @rt_lt(i64 %a0, i64 %t4496)
  br label %fixmerge1596
fixmerge1596:
  %t4503 = phi i64 [ %t4501, %fixfast1594 ], [ %t4502, %fixslow1595 ]
  %t4504 = icmp ne i64 %t4503, 1
  br i1 %t4504, label %then1597, label %else1598
then1597:
  %t4505 = and i64 %self, -8
  %t4506 = inttoptr i64 %t4505 to ptr
  %t4507 = getelementptr i64, ptr %t4506, i64 2
  %t4508 = load i64, ptr %t4507
  %t4509 = call i64 @rt_string_ref(i64 %t4508, i64 %a0)
  %t4510 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4510)
  %t4511 = and i64 %t4510, -8
  %t4512 = inttoptr i64 %t4511 to ptr
  %t4513 = load i64, ptr %t4512
  %t4514 = inttoptr i64 %t4513 to ptr
  %t4515 = call fastcc i64%t4514(i64 %t4510, i64 1, i64 %t4509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4516 = icmp ne i64 %t4515, 1
  br i1 %t4516, label %then1599, label %else1600
then1599:
  %t4517 = or i64 %a0, 8
  %t4518 = and i64 %t4517, 7
  %t4519 = icmp eq i64 %t4518, 0
  br i1 %t4519, label %fixfast1601, label %fixslow1602
fixfast1601:
  %t4520 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4521 = extractvalue {i64, i1} %t4520, 0
  %t4522 = extractvalue {i64, i1} %t4520, 1
  br i1 %t4522, label %fixslow1602, label %fixmerge1603
fixslow1602:
  %t4523 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1603
fixmerge1603:
  %t4524 = phi i64 [ %t4521, %fixfast1601 ], [ %t4523, %fixslow1602 ]
  %t4525 = or i64 %a1, 128
  %t4526 = and i64 %t4525, 7
  %t4527 = icmp eq i64 %t4526, 0
  br i1 %t4527, label %fixfast1604, label %fixslow1605
fixfast1604:
  %t4528 = ashr i64 %a1, 3
  %t4529 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t4528, i64 128)
  %t4530 = extractvalue {i64, i1} %t4529, 0
  %t4531 = extractvalue {i64, i1} %t4529, 1
  br i1 %t4531, label %fixslow1605, label %fixmerge1606
fixslow1605:
  %t4532 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1606
fixmerge1606:
  %t4533 = phi i64 [ %t4530, %fixfast1604 ], [ %t4532, %fixslow1605 ]
  %t4534 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4534)
  %t4535 = and i64 %t4534, -8
  %t4536 = inttoptr i64 %t4535 to ptr
  %t4537 = load i64, ptr %t4536
  %t4538 = inttoptr i64 %t4537 to ptr
  %t4539 = call fastcc i64%t4538(i64 %t4534, i64 1, i64 %t4509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4540 = or i64 %t4533, %t4539
  %t4541 = and i64 %t4540, 7
  %t4542 = icmp eq i64 %t4541, 0
  br i1 %t4542, label %fixfast1607, label %fixslow1608
fixfast1607:
  %t4543 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4533, i64 %t4539)
  %t4544 = extractvalue {i64, i1} %t4543, 0
  %t4545 = extractvalue {i64, i1} %t4543, 1
  br i1 %t4545, label %fixslow1608, label %fixmerge1609
fixslow1608:
  %t4546 = call i64 @rt_add(i64 %t4533, i64 %t4539)
  br label %fixmerge1609
fixmerge1609:
  %t4547 = phi i64 [ %t4544, %fixfast1607 ], [ %t4546, %fixslow1608 ]
  %t4548 = musttail call fastcc i64 @"emit.internal:code_1255"(i64 %self, i64 2, i64 %t4524, i64 %t4547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4548
else1600:
  ret i64 1
else1598:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4549 = icmp eq i64 %argc, 1
  br i1 %t4549, label %argok1611, label %arityerr1610
arityerr1610:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1611:
  %t4550 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t4551 = call i64 @rt_char_to_integer(i64 %t4550)
  %t4552 = or i64 %t4551, 960
  %t4553 = and i64 %t4552, 7
  %t4554 = icmp eq i64 %t4553, 0
  br i1 %t4554, label %fixfast1612, label %fixslow1613
fixfast1612:
  %t4555 = icmp eq i64 %t4551, 960
  %t4556 = select i1 %t4555, i64 257, i64 1
  br label %fixmerge1614
fixslow1613:
  %t4557 = call i64 @rt_num_eq(i64 %t4551, i64 960)
  br label %fixmerge1614
fixmerge1614:
  %t4558 = phi i64 [ %t4556, %fixfast1612 ], [ %t4557, %fixslow1613 ]
  %t4559 = icmp ne i64 %t4558, 1
  br i1 %t4559, label %then1615, label %else1616
then1615:
  %t4560 = call i64 @rt_string_length(i64 %a0)
  %t4561 = call ptr @rt_alloc_words(i64 4)
  %t4562 = ptrtoint ptr %t4561 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1255" to i64), ptr %t4561
  %t4563 = or i64 %t4562, 4
  %t4564 = getelementptr i64, ptr %t4561, i64 1
  store i64 %t4560, ptr %t4564
  %t4565 = getelementptr i64, ptr %t4561, i64 2
  store i64 %a0, ptr %t4565
  %t4566 = getelementptr i64, ptr %t4561, i64 3
  store i64 %t4563, ptr %t4566
  %t4567 = musttail call fastcc i64 @"emit.internal:code_1255"(i64 %t4563, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4567
else1616:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4572 = icmp eq i64 %argc, 4
  br i1 %t4572, label %argok1618, label %arityerr1617
arityerr1617:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1618:
  %t4573 = or i64 %a2, 8
  %t4574 = and i64 %t4573, 7
  %t4575 = icmp eq i64 %t4574, 0
  br i1 %t4575, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t4576 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4577 = extractvalue {i64, i1} %t4576, 0
  %t4578 = extractvalue {i64, i1} %t4576, 1
  br i1 %t4578, label %fixslow1620, label %fixmerge1621
fixslow1620:
  %t4579 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1621
fixmerge1621:
  %t4580 = phi i64 [ %t4577, %fixfast1619 ], [ %t4579, %fixslow1620 ]
  %t4581 = or i64 %t4580, 8
  %t4582 = and i64 %t4581, 7
  %t4583 = icmp eq i64 %t4582, 0
  br i1 %t4583, label %fixfast1622, label %fixslow1623
fixfast1622:
  %t4584 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4580, i64 8)
  %t4585 = extractvalue {i64, i1} %t4584, 0
  %t4586 = extractvalue {i64, i1} %t4584, 1
  br i1 %t4586, label %fixslow1623, label %fixmerge1624
fixslow1623:
  %t4587 = call i64 @rt_add(i64 %t4580, i64 8)
  br label %fixmerge1624
fixmerge1624:
  %t4588 = phi i64 [ %t4585, %fixfast1622 ], [ %t4587, %fixslow1623 ]
  %t4589 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4589)
  %t4590 = and i64 %t4589, -8
  %t4591 = inttoptr i64 %t4590 to ptr
  %t4592 = load i64, ptr %t4591
  %t4593 = inttoptr i64 %t4592 to ptr
  %t4594 = call fastcc i64%t4593(i64 %t4589, i64 3, i64 %a0, i64 %a1, i64 %t4588, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4595 = call i64 @rt_substring(i64 %a0, i64 %t4580, i64 %t4594)
  %t4596 = call i64 @rt_string_length(i64 %t4595)
  %t4597 = or i64 %t4596, 8
  %t4598 = and i64 %t4597, 7
  %t4599 = icmp eq i64 %t4598, 0
  br i1 %t4599, label %fixfast1625, label %fixslow1626
fixfast1625:
  %t4600 = icmp eq i64 %t4596, 8
  %t4601 = select i1 %t4600, i64 257, i64 1
  br label %fixmerge1627
fixslow1626:
  %t4602 = call i64 @rt_num_eq(i64 %t4596, i64 8)
  br label %fixmerge1627
fixmerge1627:
  %t4603 = phi i64 [ %t4601, %fixfast1625 ], [ %t4602, %fixslow1626 ]
  %t4604 = icmp ne i64 %t4603, 1
  br i1 %t4604, label %then1628, label %else1629
then1628:
  %t4605 = call i64 @rt_string_ref(i64 %a0, i64 %t4580)
  %t4606 = call i64 @rt_cons(i64 %t4605, i64 %t4594)
  ret i64 %t4606
else1629:
  %t4607 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t4607)
  %t4608 = and i64 %t4607, -8
  %t4609 = inttoptr i64 %t4608 to ptr
  %t4610 = load i64, ptr %t4609
  %t4611 = inttoptr i64 %t4610 to ptr
  %t4612 = call fastcc i64%t4611(i64 %t4607, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4613 = icmp ne i64 %t4612, 1
  br i1 %t4613, label %then1630, label %else1631
then1630:
  %t4614 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t4614)
  %t4615 = and i64 %t4614, -8
  %t4616 = inttoptr i64 %t4615 to ptr
  %t4617 = load i64, ptr %t4616
  %t4618 = inttoptr i64 %t4617 to ptr
  %t4619 = call fastcc i64%t4618(i64 %t4614, i64 1, i64 %t4595, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1632
else1631:
  br label %merge1632
merge1632:
  %t4620 = phi i64 [ %t4619, %then1630 ], [ %t4595, %else1631 ]
  %t4621 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t4621)
  %t4622 = and i64 %t4621, -8
  %t4623 = inttoptr i64 %t4622 to ptr
  %t4624 = load i64, ptr %t4623
  %t4625 = inttoptr i64 %t4624 to ptr
  %t4626 = call fastcc i64%t4625(i64 %t4621, i64 1, i64 %t4620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4627 = icmp ne i64 %t4626, 1
  br i1 %t4627, label %then1633, label %else1634
then1633:
  %t4628 = call i64 @rt_integer_to_char(i64 %t4626)
  %t4629 = call i64 @rt_cons(i64 %t4628, i64 %t4594)
  ret i64 %t4629
else1634:
  %t4630 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t4630)
  %t4631 = and i64 %t4630, -8
  %t4632 = inttoptr i64 %t4631 to ptr
  %t4633 = load i64, ptr %t4632
  %t4634 = inttoptr i64 %t4633 to ptr
  %t4635 = call fastcc i64%t4634(i64 %t4630, i64 1, i64 %t4620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4636 = icmp ne i64 %t4635, 1
  br i1 %t4636, label %then1635, label %else1636
then1635:
  %t4637 = call i64 @rt_cons(i64 %t4635, i64 %t4594)
  ret i64 %t4637
else1636:
  %t4638 = call i64 @rt_intern(ptr @.str.sym.39)
  %t4639 = or i64 %a2, 8
  %t4640 = and i64 %t4639, 7
  %t4641 = icmp eq i64 %t4640, 0
  br i1 %t4641, label %fixfast1637, label %fixslow1638
fixfast1637:
  %t4642 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4643 = extractvalue {i64, i1} %t4642, 0
  %t4644 = extractvalue {i64, i1} %t4642, 1
  br i1 %t4644, label %fixslow1638, label %fixmerge1639
fixslow1638:
  %t4645 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1639
fixmerge1639:
  %t4646 = phi i64 [ %t4643, %fixfast1637 ], [ %t4645, %fixslow1638 ]
  %t4647 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4647)
  %t4648 = and i64 %t4647, -8
  %t4649 = inttoptr i64 %t4648 to ptr
  %t4650 = load i64, ptr %t4649
  %t4651 = inttoptr i64 %t4650 to ptr
  %t4652 = musttail call fastcc i64 %t4651(i64 %t4647, i64 2, i64 %t4638, i64 %t4646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4652
}

define fastcc i64 @"emit.internal:code_1292"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4657 = icmp eq i64 %argc, 2
  br i1 %t4657, label %argok1641, label %arityerr1640
arityerr1640:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1641:
  %t4658 = and i64 %self, -8
  %t4659 = inttoptr i64 %t4658 to ptr
  %t4660 = getelementptr i64, ptr %t4659, i64 1
  %t4661 = load i64, ptr %t4660
  %t4662 = or i64 %a0, %t4661
  %t4663 = and i64 %t4662, 7
  %t4664 = icmp eq i64 %t4663, 0
  br i1 %t4664, label %fixfast1642, label %fixslow1643
fixfast1642:
  %t4665 = icmp slt i64 %a0, %t4661
  %t4666 = select i1 %t4665, i64 257, i64 1
  br label %fixmerge1644
fixslow1643:
  %t4667 = call i64 @rt_lt(i64 %a0, i64 %t4661)
  br label %fixmerge1644
fixmerge1644:
  %t4668 = phi i64 [ %t4666, %fixfast1642 ], [ %t4667, %fixslow1643 ]
  %t4669 = icmp ne i64 %t4668, 1
  br i1 %t4669, label %then1645, label %else1646
then1645:
  %t4670 = and i64 %self, -8
  %t4671 = inttoptr i64 %t4670 to ptr
  %t4672 = getelementptr i64, ptr %t4671, i64 2
  %t4673 = load i64, ptr %t4672
  %t4674 = call i64 @rt_string_ref(i64 %t4673, i64 %a0)
  %t4675 = call i64 @rt_char_to_integer(i64 %t4674)
  %t4676 = or i64 %t4675, 992
  %t4677 = and i64 %t4676, 7
  %t4678 = icmp eq i64 %t4677, 0
  br i1 %t4678, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t4679 = icmp eq i64 %t4675, 992
  %t4680 = select i1 %t4679, i64 257, i64 1
  br label %fixmerge1649
fixslow1648:
  %t4681 = call i64 @rt_num_eq(i64 %t4675, i64 992)
  br label %fixmerge1649
fixmerge1649:
  %t4682 = phi i64 [ %t4680, %fixfast1647 ], [ %t4681, %fixslow1648 ]
  %t4683 = icmp ne i64 %t4682, 1
  br i1 %t4683, label %then1650, label %else1651
then1650:
  %t4684 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4684)
  %t4685 = and i64 %t4684, -8
  %t4686 = inttoptr i64 %t4685 to ptr
  %t4687 = load i64, ptr %t4686
  %t4688 = inttoptr i64 %t4687 to ptr
  %t4689 = call fastcc i64%t4688(i64 %t4684, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4690 = call i64 @rt_list_to_string(i64 %t4689)
  %t4691 = call i64 @rt_string_to_symbol(i64 %t4690)
  %t4692 = or i64 %a0, 8
  %t4693 = and i64 %t4692, 7
  %t4694 = icmp eq i64 %t4693, 0
  br i1 %t4694, label %fixfast1652, label %fixslow1653
fixfast1652:
  %t4695 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4696 = extractvalue {i64, i1} %t4695, 0
  %t4697 = extractvalue {i64, i1} %t4695, 1
  br i1 %t4697, label %fixslow1653, label %fixmerge1654
fixslow1653:
  %t4698 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1654
fixmerge1654:
  %t4699 = phi i64 [ %t4696, %fixfast1652 ], [ %t4698, %fixslow1653 ]
  %t4700 = call i64 @rt_cons(i64 %t4691, i64 %t4699)
  ret i64 %t4700
else1651:
  %t4701 = or i64 %t4675, 736
  %t4702 = and i64 %t4701, 7
  %t4703 = icmp eq i64 %t4702, 0
  br i1 %t4703, label %fixfast1655, label %fixslow1656
fixfast1655:
  %t4704 = icmp eq i64 %t4675, 736
  %t4705 = select i1 %t4704, i64 257, i64 1
  br label %fixmerge1657
fixslow1656:
  %t4706 = call i64 @rt_num_eq(i64 %t4675, i64 736)
  br label %fixmerge1657
fixmerge1657:
  %t4707 = phi i64 [ %t4705, %fixfast1655 ], [ %t4706, %fixslow1656 ]
  %t4708 = icmp ne i64 %t4707, 1
  br i1 %t4708, label %then1658, label %else1659
then1658:
  %t4709 = or i64 %a0, 8
  %t4710 = and i64 %t4709, 7
  %t4711 = icmp eq i64 %t4710, 0
  br i1 %t4711, label %fixfast1661, label %fixslow1662
fixfast1661:
  %t4712 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4713 = extractvalue {i64, i1} %t4712, 0
  %t4714 = extractvalue {i64, i1} %t4712, 1
  br i1 %t4714, label %fixslow1662, label %fixmerge1663
fixslow1662:
  %t4715 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1663
fixmerge1663:
  %t4716 = phi i64 [ %t4713, %fixfast1661 ], [ %t4715, %fixslow1662 ]
  %t4717 = and i64 %self, -8
  %t4718 = inttoptr i64 %t4717 to ptr
  %t4719 = getelementptr i64, ptr %t4718, i64 1
  %t4720 = load i64, ptr %t4719
  %t4721 = or i64 %t4716, %t4720
  %t4722 = and i64 %t4721, 7
  %t4723 = icmp eq i64 %t4722, 0
  br i1 %t4723, label %fixfast1664, label %fixslow1665
fixfast1664:
  %t4724 = icmp slt i64 %t4716, %t4720
  %t4725 = select i1 %t4724, i64 257, i64 1
  br label %fixmerge1666
fixslow1665:
  %t4726 = call i64 @rt_lt(i64 %t4716, i64 %t4720)
  br label %fixmerge1666
fixmerge1666:
  %t4727 = phi i64 [ %t4725, %fixfast1664 ], [ %t4726, %fixslow1665 ]
  br label %merge1660
else1659:
  br label %merge1660
merge1660:
  %t4728 = phi i64 [ %t4727, %fixmerge1666 ], [ 1, %else1659 ]
  %t4729 = icmp ne i64 %t4728, 1
  br i1 %t4729, label %then1667, label %else1668
then1667:
  %t4730 = and i64 %self, -8
  %t4731 = inttoptr i64 %t4730 to ptr
  %t4732 = getelementptr i64, ptr %t4731, i64 2
  %t4733 = load i64, ptr %t4732
  %t4734 = or i64 %a0, 8
  %t4735 = and i64 %t4734, 7
  %t4736 = icmp eq i64 %t4735, 0
  br i1 %t4736, label %fixfast1669, label %fixslow1670
fixfast1669:
  %t4737 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4738 = extractvalue {i64, i1} %t4737, 0
  %t4739 = extractvalue {i64, i1} %t4737, 1
  br i1 %t4739, label %fixslow1670, label %fixmerge1671
fixslow1670:
  %t4740 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1671
fixmerge1671:
  %t4741 = phi i64 [ %t4738, %fixfast1669 ], [ %t4740, %fixslow1670 ]
  %t4742 = call i64 @rt_string_ref(i64 %t4733, i64 %t4741)
  %t4743 = call i64 @rt_char_to_integer(i64 %t4742)
  %t4744 = or i64 %t4743, 960
  %t4745 = and i64 %t4744, 7
  %t4746 = icmp eq i64 %t4745, 0
  br i1 %t4746, label %fixfast1672, label %fixslow1673
fixfast1672:
  %t4747 = icmp eq i64 %t4743, 960
  %t4748 = select i1 %t4747, i64 257, i64 1
  br label %fixmerge1674
fixslow1673:
  %t4749 = call i64 @rt_num_eq(i64 %t4743, i64 960)
  br label %fixmerge1674
fixmerge1674:
  %t4750 = phi i64 [ %t4748, %fixfast1672 ], [ %t4749, %fixslow1673 ]
  %t4751 = icmp ne i64 %t4750, 1
  br i1 %t4751, label %then1675, label %else1676
then1675:
  %t4752 = and i64 %self, -8
  %t4753 = inttoptr i64 %t4752 to ptr
  %t4754 = getelementptr i64, ptr %t4753, i64 2
  %t4755 = load i64, ptr %t4754
  %t4756 = and i64 %self, -8
  %t4757 = inttoptr i64 %t4756 to ptr
  %t4758 = getelementptr i64, ptr %t4757, i64 1
  %t4759 = load i64, ptr %t4758
  %t4760 = or i64 %a0, 16
  %t4761 = and i64 %t4760, 7
  %t4762 = icmp eq i64 %t4761, 0
  br i1 %t4762, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t4763 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t4764 = extractvalue {i64, i1} %t4763, 0
  %t4765 = extractvalue {i64, i1} %t4763, 1
  br i1 %t4765, label %fixslow1678, label %fixmerge1679
fixslow1678:
  %t4766 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1679
fixmerge1679:
  %t4767 = phi i64 [ %t4764, %fixfast1677 ], [ %t4766, %fixslow1678 ]
  %t4768 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t4768)
  %t4769 = and i64 %t4768, -8
  %t4770 = inttoptr i64 %t4769 to ptr
  %t4771 = load i64, ptr %t4770
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = call fastcc i64%t4772(i64 %t4768, i64 4, i64 %t4755, i64 %t4759, i64 %t4767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4774 = call i64 @rt_cdr(i64 %t4773)
  %t4775 = call i64 @rt_car(i64 %t4773)
  %t4776 = call i64 @rt_integer_to_char(i64 %t4775)
  %t4777 = call i64 @rt_cons(i64 %t4776, i64 %a1)
  %t4778 = musttail call fastcc i64 @"emit.internal:code_1292"(i64 %self, i64 2, i64 %t4774, i64 %t4777, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4778
else1676:
  %t4779 = or i64 %a0, 16
  %t4780 = and i64 %t4779, 7
  %t4781 = icmp eq i64 %t4780, 0
  br i1 %t4781, label %fixfast1680, label %fixslow1681
fixfast1680:
  %t4782 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t4783 = extractvalue {i64, i1} %t4782, 0
  %t4784 = extractvalue {i64, i1} %t4782, 1
  br i1 %t4784, label %fixslow1681, label %fixmerge1682
fixslow1681:
  %t4785 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1682
fixmerge1682:
  %t4786 = phi i64 [ %t4783, %fixfast1680 ], [ %t4785, %fixslow1681 ]
  %t4787 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t4787)
  %t4788 = and i64 %t4787, -8
  %t4789 = inttoptr i64 %t4788 to ptr
  %t4790 = load i64, ptr %t4789
  %t4791 = inttoptr i64 %t4790 to ptr
  %t4792 = call fastcc i64%t4791(i64 %t4787, i64 1, i64 %t4742, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4793 = call i64 @rt_cons(i64 %t4792, i64 %a1)
  %t4794 = musttail call fastcc i64 @"emit.internal:code_1292"(i64 %self, i64 2, i64 %t4786, i64 %t4793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4794
else1668:
  %t4795 = or i64 %a0, 8
  %t4796 = and i64 %t4795, 7
  %t4797 = icmp eq i64 %t4796, 0
  br i1 %t4797, label %fixfast1683, label %fixslow1684
fixfast1683:
  %t4798 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4799 = extractvalue {i64, i1} %t4798, 0
  %t4800 = extractvalue {i64, i1} %t4798, 1
  br i1 %t4800, label %fixslow1684, label %fixmerge1685
fixslow1684:
  %t4801 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1685
fixmerge1685:
  %t4802 = phi i64 [ %t4799, %fixfast1683 ], [ %t4801, %fixslow1684 ]
  %t4803 = call i64 @rt_cons(i64 %t4674, i64 %a1)
  %t4804 = musttail call fastcc i64 @"emit.internal:code_1292"(i64 %self, i64 2, i64 %t4802, i64 %t4803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4804
else1646:
  %t4805 = call i64 @rt_intern(ptr @.str.sym.40)
  %t4806 = and i64 %self, -8
  %t4807 = inttoptr i64 %t4806 to ptr
  %t4808 = getelementptr i64, ptr %t4807, i64 4
  %t4809 = load i64, ptr %t4808
  %t4810 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4810)
  %t4811 = and i64 %t4810, -8
  %t4812 = inttoptr i64 %t4811 to ptr
  %t4813 = load i64, ptr %t4812
  %t4814 = inttoptr i64 %t4813 to ptr
  %t4815 = musttail call fastcc i64 %t4814(i64 %t4810, i64 2, i64 %t4805, i64 %t4809, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4815
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4816 = icmp eq i64 %argc, 4
  br i1 %t4816, label %argok1687, label %arityerr1686
arityerr1686:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1687:
  %t4817 = call ptr @rt_alloc_words(i64 5)
  %t4818 = ptrtoint ptr %t4817 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1292" to i64), ptr %t4817
  %t4819 = or i64 %t4818, 4
  %t4820 = getelementptr i64, ptr %t4817, i64 1
  store i64 %a1, ptr %t4820
  %t4821 = getelementptr i64, ptr %t4817, i64 2
  store i64 %a0, ptr %t4821
  %t4822 = getelementptr i64, ptr %t4817, i64 3
  store i64 %t4819, ptr %t4822
  %t4823 = getelementptr i64, ptr %t4817, i64 4
  store i64 %a3, ptr %t4823
  %t4824 = musttail call fastcc i64 @"emit.internal:code_1292"(i64 %t4819, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4824
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4829 = icmp eq i64 %argc, 4
  br i1 %t4829, label %argok1689, label %arityerr1688
arityerr1688:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1689:
  %t4830 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4830)
  %t4831 = and i64 %t4830, -8
  %t4832 = inttoptr i64 %t4831 to ptr
  %t4833 = load i64, ptr %t4832
  %t4834 = inttoptr i64 %t4833 to ptr
  %t4835 = call fastcc i64%t4834(i64 %t4830, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4836 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4836)
  %t4837 = and i64 %t4836, -8
  %t4838 = inttoptr i64 %t4837 to ptr
  %t4839 = load i64, ptr %t4838
  %t4840 = inttoptr i64 %t4839 to ptr
  %t4841 = call fastcc i64%t4840(i64 %t4836, i64 4, i64 %a0, i64 %a1, i64 %t4835, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4842 = call i64 @rt_cdr(i64 %t4841)
  %t4843 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4843)
  %t4844 = and i64 %t4843, -8
  %t4845 = inttoptr i64 %t4844 to ptr
  %t4846 = load i64, ptr %t4845
  %t4847 = inttoptr i64 %t4846 to ptr
  %t4848 = call fastcc i64%t4847(i64 %t4843, i64 1, i64 %t4842, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4849 = icmp ne i64 %t4848, 1
  br i1 %t4849, label %then1690, label %else1691
then1690:
  ret i64 %t4841
else1691:
  %t4850 = call i64 @rt_intern(ptr @.str.sym.41)
  %t4851 = call i64 @rt_car(i64 %t4841)
  %t4852 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4852)
  %t4853 = and i64 %t4852, -8
  %t4854 = inttoptr i64 %t4853 to ptr
  %t4855 = load i64, ptr %t4854
  %t4856 = inttoptr i64 %t4855 to ptr
  %t4857 = call fastcc i64%t4856(i64 %t4852, i64 2, i64 %t4850, i64 %t4851, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4858 = call i64 @rt_cdr(i64 %t4841)
  %t4859 = call i64 @rt_cons(i64 %t4857, i64 %t4858)
  ret i64 %t4859
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4864 = icmp eq i64 %argc, 4
  br i1 %t4864, label %argok1693, label %arityerr1692
arityerr1692:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1693:
  %t4865 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4865)
  %t4866 = and i64 %t4865, -8
  %t4867 = inttoptr i64 %t4866 to ptr
  %t4868 = load i64, ptr %t4867
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = call fastcc i64%t4869(i64 %t4865, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4871 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4871)
  %t4872 = and i64 %t4871, -8
  %t4873 = inttoptr i64 %t4872 to ptr
  %t4874 = load i64, ptr %t4873
  %t4875 = inttoptr i64 %t4874 to ptr
  %t4876 = call fastcc i64%t4875(i64 %t4871, i64 4, i64 %a0, i64 %a1, i64 %t4870, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4877 = call i64 @rt_cdr(i64 %t4876)
  %t4878 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4878)
  %t4879 = and i64 %t4878, -8
  %t4880 = inttoptr i64 %t4879 to ptr
  %t4881 = load i64, ptr %t4880
  %t4882 = inttoptr i64 %t4881 to ptr
  %t4883 = call fastcc i64%t4882(i64 %t4878, i64 1, i64 %t4877, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4884 = icmp ne i64 %t4883, 1
  br i1 %t4884, label %then1694, label %else1695
then1694:
  ret i64 %t4876
else1695:
  %t4885 = call i64 @rt_intern(ptr @.str.sym.42)
  %t4886 = call i64 @rt_car(i64 %t4876)
  %t4887 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4887)
  %t4888 = and i64 %t4887, -8
  %t4889 = inttoptr i64 %t4888 to ptr
  %t4890 = load i64, ptr %t4889
  %t4891 = inttoptr i64 %t4890 to ptr
  %t4892 = call fastcc i64%t4891(i64 %t4887, i64 2, i64 %t4885, i64 %t4886, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4893 = call i64 @rt_cdr(i64 %t4876)
  %t4894 = call i64 @rt_cons(i64 %t4892, i64 %t4893)
  ret i64 %t4894
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4899 = icmp eq i64 %argc, 4
  br i1 %t4899, label %argok1697, label %arityerr1696
arityerr1696:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1697:
  %t4900 = or i64 %a2, %a1
  %t4901 = and i64 %t4900, 7
  %t4902 = icmp eq i64 %t4901, 0
  br i1 %t4902, label %fixfast1698, label %fixslow1699
fixfast1698:
  %t4903 = icmp slt i64 %a2, %a1
  %t4904 = select i1 %t4903, i64 257, i64 1
  br label %fixmerge1700
fixslow1699:
  %t4905 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1700
fixmerge1700:
  %t4906 = phi i64 [ %t4904, %fixfast1698 ], [ %t4905, %fixslow1699 ]
  %t4907 = icmp ne i64 %t4906, 1
  br i1 %t4907, label %then1701, label %else1702
then1701:
  %t4908 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4909 = call i64 @rt_char_to_integer(i64 %t4908)
  %t4910 = or i64 %t4909, 512
  %t4911 = and i64 %t4910, 7
  %t4912 = icmp eq i64 %t4911, 0
  br i1 %t4912, label %fixfast1704, label %fixslow1705
fixfast1704:
  %t4913 = icmp eq i64 %t4909, 512
  %t4914 = select i1 %t4913, i64 257, i64 1
  br label %fixmerge1706
fixslow1705:
  %t4915 = call i64 @rt_num_eq(i64 %t4909, i64 512)
  br label %fixmerge1706
fixmerge1706:
  %t4916 = phi i64 [ %t4914, %fixfast1704 ], [ %t4915, %fixslow1705 ]
  br label %merge1703
else1702:
  br label %merge1703
merge1703:
  %t4917 = phi i64 [ %t4916, %fixmerge1706 ], [ 1, %else1702 ]
  %t4918 = icmp ne i64 %t4917, 1
  br i1 %t4918, label %then1707, label %else1708
then1707:
  %t4919 = or i64 %a2, 8
  %t4920 = and i64 %t4919, 7
  %t4921 = icmp eq i64 %t4920, 0
  br i1 %t4921, label %fixfast1709, label %fixslow1710
fixfast1709:
  %t4922 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4923 = extractvalue {i64, i1} %t4922, 0
  %t4924 = extractvalue {i64, i1} %t4922, 1
  br i1 %t4924, label %fixslow1710, label %fixmerge1711
fixslow1710:
  %t4925 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1711
fixmerge1711:
  %t4926 = phi i64 [ %t4923, %fixfast1709 ], [ %t4925, %fixslow1710 ]
  %t4927 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4927)
  %t4928 = and i64 %t4927, -8
  %t4929 = inttoptr i64 %t4928 to ptr
  %t4930 = load i64, ptr %t4929
  %t4931 = inttoptr i64 %t4930 to ptr
  %t4932 = call fastcc i64%t4931(i64 %t4927, i64 4, i64 %a0, i64 %a1, i64 %t4926, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4933 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4933)
  %t4934 = and i64 %t4933, -8
  %t4935 = inttoptr i64 %t4934 to ptr
  %t4936 = load i64, ptr %t4935
  %t4937 = inttoptr i64 %t4936 to ptr
  %t4938 = call fastcc i64%t4937(i64 %t4933, i64 4, i64 %a0, i64 %a1, i64 %t4932, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4939 = call i64 @rt_cdr(i64 %t4938)
  %t4940 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4940)
  %t4941 = and i64 %t4940, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = load i64, ptr %t4942
  %t4944 = inttoptr i64 %t4943 to ptr
  %t4945 = call fastcc i64%t4944(i64 %t4940, i64 1, i64 %t4939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4946 = icmp ne i64 %t4945, 1
  br i1 %t4946, label %then1712, label %else1713
then1712:
  ret i64 %t4938
else1713:
  %t4947 = call i64 @rt_intern(ptr @.str.sym.43)
  %t4948 = call i64 @rt_car(i64 %t4938)
  %t4949 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4949)
  %t4950 = and i64 %t4949, -8
  %t4951 = inttoptr i64 %t4950 to ptr
  %t4952 = load i64, ptr %t4951
  %t4953 = inttoptr i64 %t4952 to ptr
  %t4954 = call fastcc i64%t4953(i64 %t4949, i64 2, i64 %t4947, i64 %t4948, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4955 = call i64 @rt_cdr(i64 %t4938)
  %t4956 = call i64 @rt_cons(i64 %t4954, i64 %t4955)
  ret i64 %t4956
else1708:
  %t4957 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4957)
  %t4958 = and i64 %t4957, -8
  %t4959 = inttoptr i64 %t4958 to ptr
  %t4960 = load i64, ptr %t4959
  %t4961 = inttoptr i64 %t4960 to ptr
  %t4962 = call fastcc i64%t4961(i64 %t4957, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4963 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4963)
  %t4964 = and i64 %t4963, -8
  %t4965 = inttoptr i64 %t4964 to ptr
  %t4966 = load i64, ptr %t4965
  %t4967 = inttoptr i64 %t4966 to ptr
  %t4968 = call fastcc i64%t4967(i64 %t4963, i64 4, i64 %a0, i64 %a1, i64 %t4962, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4969 = call i64 @rt_cdr(i64 %t4968)
  %t4970 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4970)
  %t4971 = and i64 %t4970, -8
  %t4972 = inttoptr i64 %t4971 to ptr
  %t4973 = load i64, ptr %t4972
  %t4974 = inttoptr i64 %t4973 to ptr
  %t4975 = call fastcc i64%t4974(i64 %t4970, i64 1, i64 %t4969, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4976 = icmp ne i64 %t4975, 1
  br i1 %t4976, label %then1714, label %else1715
then1714:
  ret i64 %t4968
else1715:
  %t4977 = call i64 @rt_intern(ptr @.str.sym.44)
  %t4978 = call i64 @rt_car(i64 %t4968)
  %t4979 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4979)
  %t4980 = and i64 %t4979, -8
  %t4981 = inttoptr i64 %t4980 to ptr
  %t4982 = load i64, ptr %t4981
  %t4983 = inttoptr i64 %t4982 to ptr
  %t4984 = call fastcc i64%t4983(i64 %t4979, i64 2, i64 %t4977, i64 %t4978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4985 = call i64 @rt_cdr(i64 %t4968)
  %t4986 = call i64 @rt_cons(i64 %t4984, i64 %t4985)
  ret i64 %t4986
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4991 = icmp eq i64 %argc, 3
  br i1 %t4991, label %argok1717, label %arityerr1716
arityerr1716:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1717:
  %t4992 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4993 = call i64 @rt_char_to_integer(i64 %t4992)
  %t4994 = or i64 %t4993, 368
  %t4995 = and i64 %t4994, 7
  %t4996 = icmp eq i64 %t4995, 0
  br i1 %t4996, label %fixfast1718, label %fixslow1719
fixfast1718:
  %t4997 = icmp eq i64 %t4993, 368
  %t4998 = select i1 %t4997, i64 257, i64 1
  br label %fixmerge1720
fixslow1719:
  %t4999 = call i64 @rt_num_eq(i64 %t4993, i64 368)
  br label %fixmerge1720
fixmerge1720:
  %t5000 = phi i64 [ %t4998, %fixfast1718 ], [ %t4999, %fixslow1719 ]
  %t5001 = icmp ne i64 %t5000, 1
  br i1 %t5001, label %then1721, label %else1722
then1721:
  %t5002 = or i64 %a2, 8
  %t5003 = and i64 %t5002, 7
  %t5004 = icmp eq i64 %t5003, 0
  br i1 %t5004, label %fixfast1723, label %fixslow1724
fixfast1723:
  %t5005 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5006 = extractvalue {i64, i1} %t5005, 0
  %t5007 = extractvalue {i64, i1} %t5005, 1
  br i1 %t5007, label %fixslow1724, label %fixmerge1725
fixslow1724:
  %t5008 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1725
fixmerge1725:
  %t5009 = phi i64 [ %t5006, %fixfast1723 ], [ %t5008, %fixslow1724 ]
  %t5010 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5010)
  %t5011 = and i64 %t5010, -8
  %t5012 = inttoptr i64 %t5011 to ptr
  %t5013 = load i64, ptr %t5012
  %t5014 = inttoptr i64 %t5013 to ptr
  %t5015 = call fastcc i64%t5014(i64 %t5010, i64 3, i64 %a0, i64 %a1, i64 %t5009, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5016 = or i64 %a2, 8
  %t5017 = and i64 %t5016, 7
  %t5018 = icmp eq i64 %t5017, 0
  br i1 %t5018, label %fixfast1726, label %fixslow1727
fixfast1726:
  %t5019 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5020 = extractvalue {i64, i1} %t5019, 0
  %t5021 = extractvalue {i64, i1} %t5019, 1
  br i1 %t5021, label %fixslow1727, label %fixmerge1728
fixslow1727:
  %t5022 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1728
fixmerge1728:
  %t5023 = phi i64 [ %t5020, %fixfast1726 ], [ %t5022, %fixslow1727 ]
  %t5024 = or i64 %t5015, %t5023
  %t5025 = and i64 %t5024, 7
  %t5026 = icmp eq i64 %t5025, 0
  br i1 %t5026, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t5027 = icmp eq i64 %t5015, %t5023
  %t5028 = select i1 %t5027, i64 257, i64 1
  br label %fixmerge1731
fixslow1730:
  %t5029 = call i64 @rt_num_eq(i64 %t5015, i64 %t5023)
  br label %fixmerge1731
fixmerge1731:
  %t5030 = phi i64 [ %t5028, %fixfast1729 ], [ %t5029, %fixslow1730 ]
  ret i64 %t5030
else1722:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5035 = icmp eq i64 %argc, 2
  br i1 %t5035, label %argok1733, label %arityerr1732
arityerr1732:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1733:
  %t5036 = call i64 @rt_null_p(i64 %a0)
  %t5037 = icmp ne i64 %t5036, 1
  br i1 %t5037, label %then1734, label %else1735
then1734:
  ret i64 %a1
else1735:
  %t5038 = call i64 @rt_cdr(i64 %a0)
  %t5039 = call i64 @rt_car(i64 %a0)
  %t5040 = call i64 @rt_cons(i64 %t5039, i64 %a1)
  %t5041 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5041)
  %t5042 = and i64 %t5041, -8
  %t5043 = inttoptr i64 %t5042 to ptr
  %t5044 = load i64, ptr %t5043
  %t5045 = inttoptr i64 %t5044 to ptr
  %t5046 = musttail call fastcc i64 %t5045(i64 %t5041, i64 2, i64 %t5038, i64 %t5040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5046
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5051 = icmp eq i64 %argc, 3
  br i1 %t5051, label %argok1737, label %arityerr1736
arityerr1736:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1737:
  %t5052 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5053 = call i64 @rt_char_to_integer(i64 %t5052)
  %t5054 = or i64 %t5053, 280
  %t5055 = and i64 %t5054, 7
  %t5056 = icmp eq i64 %t5055, 0
  br i1 %t5056, label %fixfast1738, label %fixslow1739
fixfast1738:
  %t5057 = icmp eq i64 %t5053, 280
  %t5058 = select i1 %t5057, i64 257, i64 1
  br label %fixmerge1740
fixslow1739:
  %t5059 = call i64 @rt_num_eq(i64 %t5053, i64 280)
  br label %fixmerge1740
fixmerge1740:
  %t5060 = phi i64 [ %t5058, %fixfast1738 ], [ %t5059, %fixslow1739 ]
  %t5061 = icmp ne i64 %t5060, 1
  br i1 %t5061, label %then1741, label %else1742
then1741:
  %t5062 = or i64 %a2, 8
  %t5063 = and i64 %t5062, 7
  %t5064 = icmp eq i64 %t5063, 0
  br i1 %t5064, label %fixfast1743, label %fixslow1744
fixfast1743:
  %t5065 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5066 = extractvalue {i64, i1} %t5065, 0
  %t5067 = extractvalue {i64, i1} %t5065, 1
  br i1 %t5067, label %fixslow1744, label %fixmerge1745
fixslow1744:
  %t5068 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1745
fixmerge1745:
  %t5069 = phi i64 [ %t5066, %fixfast1743 ], [ %t5068, %fixslow1744 ]
  %t5070 = or i64 %t5069, %a1
  %t5071 = and i64 %t5070, 7
  %t5072 = icmp eq i64 %t5071, 0
  br i1 %t5072, label %fixfast1746, label %fixslow1747
fixfast1746:
  %t5073 = icmp slt i64 %t5069, %a1
  %t5074 = select i1 %t5073, i64 257, i64 1
  br label %fixmerge1748
fixslow1747:
  %t5075 = call i64 @rt_lt(i64 %t5069, i64 %a1)
  br label %fixmerge1748
fixmerge1748:
  %t5076 = phi i64 [ %t5074, %fixfast1746 ], [ %t5075, %fixslow1747 ]
  %t5077 = icmp ne i64 %t5076, 1
  br i1 %t5077, label %then1749, label %else1750
then1749:
  %t5078 = or i64 %a2, 8
  %t5079 = and i64 %t5078, 7
  %t5080 = icmp eq i64 %t5079, 0
  br i1 %t5080, label %fixfast1751, label %fixslow1752
fixfast1751:
  %t5081 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5082 = extractvalue {i64, i1} %t5081, 0
  %t5083 = extractvalue {i64, i1} %t5081, 1
  br i1 %t5083, label %fixslow1752, label %fixmerge1753
fixslow1752:
  %t5084 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1753
fixmerge1753:
  %t5085 = phi i64 [ %t5082, %fixfast1751 ], [ %t5084, %fixslow1752 ]
  %t5086 = call i64 @rt_string_ref(i64 %a0, i64 %t5085)
  %t5087 = call i64 @rt_char_to_integer(i64 %t5086)
  %t5088 = or i64 %t5087, 472
  %t5089 = and i64 %t5088, 7
  %t5090 = icmp eq i64 %t5089, 0
  br i1 %t5090, label %fixfast1754, label %fixslow1755
fixfast1754:
  %t5091 = icmp eq i64 %t5087, 472
  %t5092 = select i1 %t5091, i64 257, i64 1
  br label %fixmerge1756
fixslow1755:
  %t5093 = call i64 @rt_num_eq(i64 %t5087, i64 472)
  br label %fixmerge1756
fixmerge1756:
  %t5094 = phi i64 [ %t5092, %fixfast1754 ], [ %t5093, %fixslow1755 ]
  ret i64 %t5094
else1750:
  ret i64 1
else1742:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5099 = icmp eq i64 %argc, 6
  br i1 %t5099, label %argok1758, label %arityerr1757
arityerr1757:
  call void @rt_arity_error(i64 6, i64 %argc)
  unreachable
argok1758:
  %t5100 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5100)
  %t5101 = and i64 %t5100, -8
  %t5102 = inttoptr i64 %t5101 to ptr
  %t5103 = load i64, ptr %t5102
  %t5104 = inttoptr i64 %t5103 to ptr
  %t5105 = call fastcc i64%t5104(i64 %t5100, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5106 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5106)
  %t5107 = and i64 %t5106, -8
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = load i64, ptr %t5108
  %t5110 = inttoptr i64 %t5109 to ptr
  %t5111 = call fastcc i64%t5110(i64 %t5106, i64 1, i64 %t5105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5112 = icmp ne i64 %t5111, 1
  br i1 %t5112, label %then1759, label %else1760
then1759:
  %t5113 = call i64 @rt_intern(ptr @.str.sym.45)
  %t5114 = call i64 @rt_cons(i64 %t5113, i64 %t5105)
  ret i64 %t5114
else1760:
  %t5115 = or i64 %t5105, %a1
  %t5116 = and i64 %t5115, 7
  %t5117 = icmp eq i64 %t5116, 0
  br i1 %t5117, label %fixfast1761, label %fixslow1762
fixfast1761:
  %t5118 = icmp slt i64 %t5105, %a1
  %t5119 = select i1 %t5118, i64 257, i64 1
  br label %fixmerge1763
fixslow1762:
  %t5120 = call i64 @rt_lt(i64 %t5105, i64 %a1)
  br label %fixmerge1763
fixmerge1763:
  %t5121 = phi i64 [ %t5119, %fixfast1761 ], [ %t5120, %fixslow1762 ]
  %t5122 = icmp ne i64 %t5121, 1
  br i1 %t5122, label %then1764, label %else1765
then1764:
  %t5123 = call i64 @rt_string_ref(i64 %a0, i64 %t5105)
  %t5124 = call i64 @rt_char_to_integer(i64 %t5123)
  %t5125 = or i64 %t5124, 328
  %t5126 = and i64 %t5125, 7
  %t5127 = icmp eq i64 %t5126, 0
  br i1 %t5127, label %fixfast1766, label %fixslow1767
fixfast1766:
  %t5128 = icmp eq i64 %t5124, 328
  %t5129 = select i1 %t5128, i64 257, i64 1
  br label %fixmerge1768
fixslow1767:
  %t5130 = call i64 @rt_num_eq(i64 %t5124, i64 328)
  br label %fixmerge1768
fixmerge1768:
  %t5131 = phi i64 [ %t5129, %fixfast1766 ], [ %t5130, %fixslow1767 ]
  %t5132 = icmp ne i64 %t5131, 1
  br i1 %t5132, label %then1769, label %else1770
then1769:
  br label %merge1771
else1770:
  %t5133 = or i64 %t5124, 744
  %t5134 = and i64 %t5133, 7
  %t5135 = icmp eq i64 %t5134, 0
  br i1 %t5135, label %fixfast1772, label %fixslow1773
fixfast1772:
  %t5136 = icmp eq i64 %t5124, 744
  %t5137 = select i1 %t5136, i64 257, i64 1
  br label %fixmerge1774
fixslow1773:
  %t5138 = call i64 @rt_num_eq(i64 %t5124, i64 744)
  br label %fixmerge1774
fixmerge1774:
  %t5139 = phi i64 [ %t5137, %fixfast1772 ], [ %t5138, %fixslow1773 ]
  br label %merge1771
merge1771:
  %t5140 = phi i64 [ %t5131, %then1769 ], [ %t5139, %fixmerge1774 ]
  %t5141 = icmp ne i64 %t5140, 1
  br i1 %t5141, label %then1775, label %else1776
then1775:
  %t5142 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5142)
  %t5143 = and i64 %t5142, -8
  %t5144 = inttoptr i64 %t5143 to ptr
  %t5145 = load i64, ptr %t5144
  %t5146 = inttoptr i64 %t5145 to ptr
  %t5147 = call fastcc i64%t5146(i64 %t5142, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5148 = or i64 %t5105, 8
  %t5149 = and i64 %t5148, 7
  %t5150 = icmp eq i64 %t5149, 0
  br i1 %t5150, label %fixfast1777, label %fixslow1778
fixfast1777:
  %t5151 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5105, i64 8)
  %t5152 = extractvalue {i64, i1} %t5151, 0
  %t5153 = extractvalue {i64, i1} %t5151, 1
  br i1 %t5153, label %fixslow1778, label %fixmerge1779
fixslow1778:
  %t5154 = call i64 @rt_add(i64 %t5105, i64 8)
  br label %fixmerge1779
fixmerge1779:
  %t5155 = phi i64 [ %t5152, %fixfast1777 ], [ %t5154, %fixslow1778 ]
  %t5156 = call i64 @rt_cons(i64 %t5147, i64 %t5155)
  ret i64 %t5156
else1776:
  %t5157 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5157)
  %t5158 = and i64 %t5157, -8
  %t5159 = inttoptr i64 %t5158 to ptr
  %t5160 = load i64, ptr %t5159
  %t5161 = inttoptr i64 %t5160 to ptr
  %t5162 = call fastcc i64%t5161(i64 %t5157, i64 3, i64 %a0, i64 %a1, i64 %t5105, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5163 = icmp ne i64 %t5162, 1
  br i1 %t5163, label %then1780, label %else1781
then1780:
  %t5164 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5164)
  %t5165 = and i64 %t5164, -8
  %t5166 = inttoptr i64 %t5165 to ptr
  %t5167 = load i64, ptr %t5166
  %t5168 = inttoptr i64 %t5167 to ptr
  %t5169 = call fastcc i64%t5168(i64 %t5164, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5170 = or i64 %t5105, 16
  %t5171 = and i64 %t5170, 7
  %t5172 = icmp eq i64 %t5171, 0
  br i1 %t5172, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t5173 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5105, i64 16)
  %t5174 = extractvalue {i64, i1} %t5173, 0
  %t5175 = extractvalue {i64, i1} %t5173, 1
  br i1 %t5175, label %fixslow1783, label %fixmerge1784
fixslow1783:
  %t5176 = call i64 @rt_add(i64 %t5105, i64 16)
  br label %fixmerge1784
fixmerge1784:
  %t5177 = phi i64 [ %t5174, %fixfast1782 ], [ %t5176, %fixslow1783 ]
  %t5178 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5178)
  %t5179 = and i64 %t5178, -8
  %t5180 = inttoptr i64 %t5179 to ptr
  %t5181 = load i64, ptr %t5180
  %t5182 = inttoptr i64 %t5181 to ptr
  %t5183 = call fastcc i64%t5182(i64 %t5178, i64 4, i64 %a0, i64 %a1, i64 %t5177, i64 %t5169, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5184 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5184)
  %t5185 = and i64 %t5184, -8
  %t5186 = inttoptr i64 %t5185 to ptr
  %t5187 = load i64, ptr %t5186
  %t5188 = inttoptr i64 %t5187 to ptr
  %t5189 = call fastcc i64%t5188(i64 %t5184, i64 4, i64 %a0, i64 %a1, i64 %t5183, i64 %t5169, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5190 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5190)
  %t5191 = and i64 %t5190, -8
  %t5192 = inttoptr i64 %t5191 to ptr
  %t5193 = load i64, ptr %t5192
  %t5194 = inttoptr i64 %t5193 to ptr
  %t5195 = call fastcc i64%t5194(i64 %t5190, i64 2, i64 %t5169, i64 %t5189, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5196 = call i64 @rt_cdr(i64 %t5195)
  %t5197 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5197)
  %t5198 = and i64 %t5197, -8
  %t5199 = inttoptr i64 %t5198 to ptr
  %t5200 = load i64, ptr %t5199
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = call fastcc i64%t5201(i64 %t5197, i64 1, i64 %t5196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5203 = icmp ne i64 %t5202, 1
  br i1 %t5203, label %then1785, label %else1786
then1785:
  ret i64 %t5195
else1786:
  %t5204 = call i64 @rt_cdr(i64 %t5195)
  %t5205 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5205)
  %t5206 = and i64 %t5205, -8
  %t5207 = inttoptr i64 %t5206 to ptr
  %t5208 = load i64, ptr %t5207
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = musttail call fastcc i64 %t5209(i64 %t5205, i64 6, i64 %a0, i64 %a1, i64 %t5204, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5210
else1781:
  %t5211 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5211)
  %t5212 = and i64 %t5211, -8
  %t5213 = inttoptr i64 %t5212 to ptr
  %t5214 = load i64, ptr %t5213
  %t5215 = inttoptr i64 %t5214 to ptr
  %t5216 = call fastcc i64%t5215(i64 %t5211, i64 3, i64 %a0, i64 %a1, i64 %t5105, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5217 = icmp ne i64 %t5216, 1
  br i1 %t5217, label %then1787, label %else1788
then1787:
  %t5218 = call i64 @rt_null_p(i64 %a3)
  %t5219 = icmp ne i64 %t5218, 1
  br i1 %t5219, label %then1789, label %else1790
then1789:
  %t5220 = call i64 @rt_intern(ptr @.str.sym.11)
  %t5221 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5221)
  %t5222 = and i64 %t5221, -8
  %t5223 = inttoptr i64 %t5222 to ptr
  %t5224 = load i64, ptr %t5223
  %t5225 = inttoptr i64 %t5224 to ptr
  %t5226 = musttail call fastcc i64 %t5225(i64 %t5221, i64 2, i64 %t5220, i64 %t5105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5226
else1790:
  %t5227 = or i64 %t5105, 8
  %t5228 = and i64 %t5227, 7
  %t5229 = icmp eq i64 %t5228, 0
  br i1 %t5229, label %fixfast1791, label %fixslow1792
fixfast1791:
  %t5230 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5105, i64 8)
  %t5231 = extractvalue {i64, i1} %t5230, 0
  %t5232 = extractvalue {i64, i1} %t5230, 1
  br i1 %t5232, label %fixslow1792, label %fixmerge1793
fixslow1792:
  %t5233 = call i64 @rt_add(i64 %t5105, i64 8)
  br label %fixmerge1793
fixmerge1793:
  %t5234 = phi i64 [ %t5231, %fixfast1791 ], [ %t5233, %fixslow1792 ]
  %t5235 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5235)
  %t5236 = and i64 %t5235, -8
  %t5237 = inttoptr i64 %t5236 to ptr
  %t5238 = load i64, ptr %t5237
  %t5239 = inttoptr i64 %t5238 to ptr
  %t5240 = call fastcc i64%t5239(i64 %t5235, i64 4, i64 %a0, i64 %a1, i64 %t5234, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5241 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5241)
  %t5242 = and i64 %t5241, -8
  %t5243 = inttoptr i64 %t5242 to ptr
  %t5244 = load i64, ptr %t5243
  %t5245 = inttoptr i64 %t5244 to ptr
  %t5246 = call fastcc i64%t5245(i64 %t5241, i64 4, i64 %a0, i64 %a1, i64 %t5240, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5247 = call i64 @rt_cdr(i64 %t5246)
  %t5248 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5248)
  %t5249 = and i64 %t5248, -8
  %t5250 = inttoptr i64 %t5249 to ptr
  %t5251 = load i64, ptr %t5250
  %t5252 = inttoptr i64 %t5251 to ptr
  %t5253 = call fastcc i64%t5252(i64 %t5248, i64 1, i64 %t5247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5254 = icmp ne i64 %t5253, 1
  br i1 %t5254, label %then1794, label %else1795
then1794:
  ret i64 %t5246
else1795:
  %t5255 = call i64 @rt_cdr(i64 %t5246)
  %t5256 = call i64 @rt_car(i64 %t5246)
  %t5257 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5257)
  %t5258 = and i64 %t5257, -8
  %t5259 = inttoptr i64 %t5258 to ptr
  %t5260 = load i64, ptr %t5259
  %t5261 = inttoptr i64 %t5260 to ptr
  %t5262 = call fastcc i64%t5261(i64 %t5257, i64 2, i64 %a3, i64 %t5256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5263 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5263)
  %t5264 = and i64 %t5263, -8
  %t5265 = inttoptr i64 %t5264 to ptr
  %t5266 = load i64, ptr %t5265
  %t5267 = inttoptr i64 %t5266 to ptr
  %t5268 = musttail call fastcc i64 %t5267(i64 %t5263, i64 6, i64 %a0, i64 %a1, i64 %t5255, i64 %a4, i64 %a5, i64 %t5262, i64 0, i64 0, ptr null)
  ret i64 %t5268
else1788:
  %t5269 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5269)
  %t5270 = and i64 %t5269, -8
  %t5271 = inttoptr i64 %t5270 to ptr
  %t5272 = load i64, ptr %t5271
  %t5273 = inttoptr i64 %t5272 to ptr
  %t5274 = call fastcc i64%t5273(i64 %t5269, i64 4, i64 %a0, i64 %a1, i64 %t5105, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5275 = call i64 @rt_cdr(i64 %t5274)
  %t5276 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5276)
  %t5277 = and i64 %t5276, -8
  %t5278 = inttoptr i64 %t5277 to ptr
  %t5279 = load i64, ptr %t5278
  %t5280 = inttoptr i64 %t5279 to ptr
  %t5281 = call fastcc i64%t5280(i64 %t5276, i64 1, i64 %t5275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5282 = icmp ne i64 %t5281, 1
  br i1 %t5282, label %then1796, label %else1797
then1796:
  ret i64 %t5274
else1797:
  %t5283 = call i64 @rt_cdr(i64 %t5274)
  %t5284 = call i64 @rt_car(i64 %t5274)
  %t5285 = call i64 @rt_cons(i64 %t5284, i64 %a3)
  %t5286 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5286)
  %t5287 = and i64 %t5286, -8
  %t5288 = inttoptr i64 %t5287 to ptr
  %t5289 = load i64, ptr %t5288
  %t5290 = inttoptr i64 %t5289 to ptr
  %t5291 = musttail call fastcc i64 %t5290(i64 %t5286, i64 6, i64 %a0, i64 %a1, i64 %t5283, i64 %t5285, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5291
else1765:
  %t5292 = call i64 @rt_intern(ptr @.str.sym.46)
  %t5293 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5293)
  %t5294 = and i64 %t5293, -8
  %t5295 = inttoptr i64 %t5294 to ptr
  %t5296 = load i64, ptr %t5295
  %t5297 = inttoptr i64 %t5296 to ptr
  %t5298 = musttail call fastcc i64 %t5297(i64 %t5293, i64 2, i64 %t5292, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5298
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5303 = icmp eq i64 %argc, 6
  br i1 %t5303, label %argok1799, label %arityerr1798
arityerr1798:
  call void @rt_arity_error(i64 6, i64 %argc)
  unreachable
argok1799:
  %t5304 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5304)
  %t5305 = and i64 %t5304, -8
  %t5306 = inttoptr i64 %t5305 to ptr
  %t5307 = load i64, ptr %t5306
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = call fastcc i64%t5308(i64 %t5304, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5310 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5310)
  %t5311 = and i64 %t5310, -8
  %t5312 = inttoptr i64 %t5311 to ptr
  %t5313 = load i64, ptr %t5312
  %t5314 = inttoptr i64 %t5313 to ptr
  %t5315 = call fastcc i64%t5314(i64 %t5310, i64 1, i64 %t5309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5316 = icmp ne i64 %t5315, 1
  br i1 %t5316, label %then1800, label %else1801
then1800:
  %t5317 = call i64 @rt_intern(ptr @.str.sym.45)
  %t5318 = call i64 @rt_cons(i64 %t5317, i64 %t5309)
  ret i64 %t5318
else1801:
  %t5319 = or i64 %a1, %t5309
  %t5320 = and i64 %t5319, 7
  %t5321 = icmp eq i64 %t5320, 0
  br i1 %t5321, label %fixfast1802, label %fixslow1803
fixfast1802:
  %t5322 = icmp slt i64 %a1, %t5309
  %t5323 = select i1 %t5322, i64 257, i64 1
  br label %fixmerge1804
fixslow1803:
  %t5324 = call i64 @rt_lt(i64 %a1, i64 %t5309)
  br label %fixmerge1804
fixmerge1804:
  %t5325 = phi i64 [ %t5323, %fixfast1802 ], [ %t5324, %fixslow1803 ]
  %t5326 = icmp ne i64 %t5325, 1
  br i1 %t5326, label %then1805, label %else1806
then1805:
  br label %merge1807
else1806:
  %t5327 = or i64 %a1, %t5309
  %t5328 = and i64 %t5327, 7
  %t5329 = icmp eq i64 %t5328, 0
  br i1 %t5329, label %fixfast1808, label %fixslow1809
fixfast1808:
  %t5330 = icmp eq i64 %a1, %t5309
  %t5331 = select i1 %t5330, i64 257, i64 1
  br label %fixmerge1810
fixslow1809:
  %t5332 = call i64 @rt_num_eq(i64 %a1, i64 %t5309)
  br label %fixmerge1810
fixmerge1810:
  %t5333 = phi i64 [ %t5331, %fixfast1808 ], [ %t5332, %fixslow1809 ]
  br label %merge1807
merge1807:
  %t5334 = phi i64 [ 257, %then1805 ], [ %t5333, %fixmerge1810 ]
  %t5335 = icmp ne i64 %t5334, 1
  br i1 %t5335, label %then1811, label %else1812
then1811:
  %t5336 = call i64 @rt_intern(ptr @.str.sym.46)
  %t5337 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5337)
  %t5338 = and i64 %t5337, -8
  %t5339 = inttoptr i64 %t5338 to ptr
  %t5340 = load i64, ptr %t5339
  %t5341 = inttoptr i64 %t5340 to ptr
  %t5342 = musttail call fastcc i64 %t5341(i64 %t5337, i64 2, i64 %t5336, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5342
else1812:
  %t5343 = call i64 @rt_string_ref(i64 %a0, i64 %t5309)
  %t5344 = call i64 @rt_char_to_integer(i64 %t5343)
  %t5345 = or i64 %t5344, 328
  %t5346 = and i64 %t5345, 7
  %t5347 = icmp eq i64 %t5346, 0
  br i1 %t5347, label %fixfast1813, label %fixslow1814
fixfast1813:
  %t5348 = icmp eq i64 %t5344, 328
  %t5349 = select i1 %t5348, i64 257, i64 1
  br label %fixmerge1815
fixslow1814:
  %t5350 = call i64 @rt_num_eq(i64 %t5344, i64 328)
  br label %fixmerge1815
fixmerge1815:
  %t5351 = phi i64 [ %t5349, %fixfast1813 ], [ %t5350, %fixslow1814 ]
  %t5352 = icmp ne i64 %t5351, 1
  br i1 %t5352, label %then1816, label %else1817
then1816:
  br label %merge1818
else1817:
  %t5353 = or i64 %t5344, 744
  %t5354 = and i64 %t5353, 7
  %t5355 = icmp eq i64 %t5354, 0
  br i1 %t5355, label %fixfast1819, label %fixslow1820
fixfast1819:
  %t5356 = icmp eq i64 %t5344, 744
  %t5357 = select i1 %t5356, i64 257, i64 1
  br label %fixmerge1821
fixslow1820:
  %t5358 = call i64 @rt_num_eq(i64 %t5344, i64 744)
  br label %fixmerge1821
fixmerge1821:
  %t5359 = phi i64 [ %t5357, %fixfast1819 ], [ %t5358, %fixslow1820 ]
  br label %merge1818
merge1818:
  %t5360 = phi i64 [ %t5351, %then1816 ], [ %t5359, %fixmerge1821 ]
  %t5361 = icmp ne i64 %t5360, 1
  br i1 %t5361, label %then1822, label %else1823
then1822:
  %t5362 = or i64 %t5309, 8
  %t5363 = and i64 %t5362, 7
  %t5364 = icmp eq i64 %t5363, 0
  br i1 %t5364, label %fixfast1824, label %fixslow1825
fixfast1824:
  %t5365 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5309, i64 8)
  %t5366 = extractvalue {i64, i1} %t5365, 0
  %t5367 = extractvalue {i64, i1} %t5365, 1
  br i1 %t5367, label %fixslow1825, label %fixmerge1826
fixslow1825:
  %t5368 = call i64 @rt_add(i64 %t5309, i64 8)
  br label %fixmerge1826
fixmerge1826:
  %t5369 = phi i64 [ %t5366, %fixfast1824 ], [ %t5368, %fixslow1825 ]
  %t5370 = call i64 @rt_cons(i64 %a5, i64 %t5369)
  ret i64 %t5370
else1823:
  %t5371 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5371)
  %t5372 = and i64 %t5371, -8
  %t5373 = inttoptr i64 %t5372 to ptr
  %t5374 = load i64, ptr %t5373
  %t5375 = inttoptr i64 %t5374 to ptr
  %t5376 = call fastcc i64%t5375(i64 %t5371, i64 3, i64 %a0, i64 %a1, i64 %t5309, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5377 = icmp ne i64 %t5376, 1
  br i1 %t5377, label %then1827, label %else1828
then1827:
  %t5378 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5378)
  %t5379 = and i64 %t5378, -8
  %t5380 = inttoptr i64 %t5379 to ptr
  %t5381 = load i64, ptr %t5380
  %t5382 = inttoptr i64 %t5381 to ptr
  %t5383 = call fastcc i64%t5382(i64 %t5378, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5384 = or i64 %t5309, 16
  %t5385 = and i64 %t5384, 7
  %t5386 = icmp eq i64 %t5385, 0
  br i1 %t5386, label %fixfast1829, label %fixslow1830
fixfast1829:
  %t5387 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5309, i64 16)
  %t5388 = extractvalue {i64, i1} %t5387, 0
  %t5389 = extractvalue {i64, i1} %t5387, 1
  br i1 %t5389, label %fixslow1830, label %fixmerge1831
fixslow1830:
  %t5390 = call i64 @rt_add(i64 %t5309, i64 16)
  br label %fixmerge1831
fixmerge1831:
  %t5391 = phi i64 [ %t5388, %fixfast1829 ], [ %t5390, %fixslow1830 ]
  %t5392 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5392)
  %t5393 = and i64 %t5392, -8
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = load i64, ptr %t5394
  %t5396 = inttoptr i64 %t5395 to ptr
  %t5397 = call fastcc i64%t5396(i64 %t5392, i64 4, i64 %a0, i64 %a1, i64 %t5391, i64 %t5383, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5398 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5398)
  %t5399 = and i64 %t5398, -8
  %t5400 = inttoptr i64 %t5399 to ptr
  %t5401 = load i64, ptr %t5400
  %t5402 = inttoptr i64 %t5401 to ptr
  %t5403 = call fastcc i64%t5402(i64 %t5398, i64 4, i64 %a0, i64 %a1, i64 %t5397, i64 %t5383, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5404 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5404)
  %t5405 = and i64 %t5404, -8
  %t5406 = inttoptr i64 %t5405 to ptr
  %t5407 = load i64, ptr %t5406
  %t5408 = inttoptr i64 %t5407 to ptr
  %t5409 = call fastcc i64%t5408(i64 %t5404, i64 2, i64 %t5383, i64 %t5403, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5410 = call i64 @rt_cdr(i64 %t5409)
  %t5411 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5411)
  %t5412 = and i64 %t5411, -8
  %t5413 = inttoptr i64 %t5412 to ptr
  %t5414 = load i64, ptr %t5413
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = call fastcc i64%t5415(i64 %t5411, i64 1, i64 %t5410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5417 = icmp ne i64 %t5416, 1
  br i1 %t5417, label %then1832, label %else1833
then1832:
  ret i64 %t5409
else1833:
  %t5418 = call i64 @rt_cdr(i64 %t5409)
  %t5419 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5419)
  %t5420 = and i64 %t5419, -8
  %t5421 = inttoptr i64 %t5420 to ptr
  %t5422 = load i64, ptr %t5421
  %t5423 = inttoptr i64 %t5422 to ptr
  %t5424 = musttail call fastcc i64 %t5423(i64 %t5419, i64 6, i64 %a0, i64 %a1, i64 %t5418, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5424
else1828:
  %t5425 = call i64 @rt_intern(ptr @.str.sym.11)
  %t5426 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5426)
  %t5427 = and i64 %t5426, -8
  %t5428 = inttoptr i64 %t5427 to ptr
  %t5429 = load i64, ptr %t5428
  %t5430 = inttoptr i64 %t5429 to ptr
  %t5431 = musttail call fastcc i64 %t5430(i64 %t5426, i64 2, i64 %t5425, i64 %t5309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5431
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5436 = icmp eq i64 %argc, 4
  br i1 %t5436, label %argok1835, label %arityerr1834
arityerr1834:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1835:
  %t5437 = or i64 0, %a2
  %t5438 = and i64 %t5437, 7
  %t5439 = icmp eq i64 %t5438, 0
  br i1 %t5439, label %fixfast1836, label %fixslow1837
fixfast1836:
  %t5440 = icmp slt i64 0, %a2
  %t5441 = select i1 %t5440, i64 257, i64 1
  br label %fixmerge1838
fixslow1837:
  %t5442 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1838
fixmerge1838:
  %t5443 = phi i64 [ %t5441, %fixfast1836 ], [ %t5442, %fixslow1837 ]
  %t5444 = icmp ne i64 %t5443, 1
  br i1 %t5444, label %then1839, label %else1840
then1839:
  br label %merge1841
else1840:
  %t5445 = or i64 0, %a2
  %t5446 = and i64 %t5445, 7
  %t5447 = icmp eq i64 %t5446, 0
  br i1 %t5447, label %fixfast1842, label %fixslow1843
fixfast1842:
  %t5448 = icmp eq i64 0, %a2
  %t5449 = select i1 %t5448, i64 257, i64 1
  br label %fixmerge1844
fixslow1843:
  %t5450 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1844
fixmerge1844:
  %t5451 = phi i64 [ %t5449, %fixfast1842 ], [ %t5450, %fixslow1843 ]
  br label %merge1841
merge1841:
  %t5452 = phi i64 [ 257, %then1839 ], [ %t5451, %fixmerge1844 ]
  %t5453 = icmp ne i64 %t5452, 1
  br i1 %t5453, label %then1845, label %else1846
then1845:
  %t5454 = or i64 %a2, %a1
  %t5455 = and i64 %t5454, 7
  %t5456 = icmp eq i64 %t5455, 0
  br i1 %t5456, label %fixfast1848, label %fixslow1849
fixfast1848:
  %t5457 = icmp slt i64 %a2, %a1
  %t5458 = select i1 %t5457, i64 257, i64 1
  br label %fixmerge1850
fixslow1849:
  %t5459 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1850
fixmerge1850:
  %t5460 = phi i64 [ %t5458, %fixfast1848 ], [ %t5459, %fixslow1849 ]
  br label %merge1847
else1846:
  br label %merge1847
merge1847:
  %t5461 = phi i64 [ %t5460, %fixmerge1850 ], [ 1, %else1846 ]
  %t5462 = icmp ne i64 %t5461, 1
  br i1 %t5462, label %then1851, label %else1852
then1851:
  %t5463 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5464 = call i64 @rt_char_to_integer(i64 %t5463)
  %t5465 = or i64 %t5464, 320
  %t5466 = and i64 %t5465, 7
  %t5467 = icmp eq i64 %t5466, 0
  br i1 %t5467, label %fixfast1853, label %fixslow1854
fixfast1853:
  %t5468 = icmp eq i64 %t5464, 320
  %t5469 = select i1 %t5468, i64 257, i64 1
  br label %fixmerge1855
fixslow1854:
  %t5470 = call i64 @rt_num_eq(i64 %t5464, i64 320)
  br label %fixmerge1855
fixmerge1855:
  %t5471 = phi i64 [ %t5469, %fixfast1853 ], [ %t5470, %fixslow1854 ]
  %t5472 = icmp ne i64 %t5471, 1
  br i1 %t5472, label %then1856, label %else1857
then1856:
  %t5473 = or i64 %a2, 8
  %t5474 = and i64 %t5473, 7
  %t5475 = icmp eq i64 %t5474, 0
  br i1 %t5475, label %fixfast1858, label %fixslow1859
fixfast1858:
  %t5476 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5477 = extractvalue {i64, i1} %t5476, 0
  %t5478 = extractvalue {i64, i1} %t5476, 1
  br i1 %t5478, label %fixslow1859, label %fixmerge1860
fixslow1859:
  %t5479 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1860
fixmerge1860:
  %t5480 = phi i64 [ %t5477, %fixfast1858 ], [ %t5479, %fixslow1859 ]
  %t5481 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5481)
  %t5482 = and i64 %t5481, -8
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = load i64, ptr %t5483
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = musttail call fastcc i64 %t5485(i64 %t5481, i64 6, i64 %a0, i64 %a1, i64 %t5480, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5486
else1857:
  %t5487 = or i64 %t5464, 728
  %t5488 = and i64 %t5487, 7
  %t5489 = icmp eq i64 %t5488, 0
  br i1 %t5489, label %fixfast1861, label %fixslow1862
fixfast1861:
  %t5490 = icmp eq i64 %t5464, 728
  %t5491 = select i1 %t5490, i64 257, i64 1
  br label %fixmerge1863
fixslow1862:
  %t5492 = call i64 @rt_num_eq(i64 %t5464, i64 728)
  br label %fixmerge1863
fixmerge1863:
  %t5493 = phi i64 [ %t5491, %fixfast1861 ], [ %t5492, %fixslow1862 ]
  %t5494 = icmp ne i64 %t5493, 1
  br i1 %t5494, label %then1864, label %else1865
then1864:
  %t5495 = or i64 %a2, 8
  %t5496 = and i64 %t5495, 7
  %t5497 = icmp eq i64 %t5496, 0
  br i1 %t5497, label %fixfast1866, label %fixslow1867
fixfast1866:
  %t5498 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5499 = extractvalue {i64, i1} %t5498, 0
  %t5500 = extractvalue {i64, i1} %t5498, 1
  br i1 %t5500, label %fixslow1867, label %fixmerge1868
fixslow1867:
  %t5501 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1868
fixmerge1868:
  %t5502 = phi i64 [ %t5499, %fixfast1866 ], [ %t5501, %fixslow1867 ]
  %t5503 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5503)
  %t5504 = and i64 %t5503, -8
  %t5505 = inttoptr i64 %t5504 to ptr
  %t5506 = load i64, ptr %t5505
  %t5507 = inttoptr i64 %t5506 to ptr
  %t5508 = musttail call fastcc i64 %t5507(i64 %t5503, i64 6, i64 %a0, i64 %a1, i64 %t5502, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5508
else1865:
  %t5509 = or i64 %t5464, 312
  %t5510 = and i64 %t5509, 7
  %t5511 = icmp eq i64 %t5510, 0
  br i1 %t5511, label %fixfast1869, label %fixslow1870
fixfast1869:
  %t5512 = icmp eq i64 %t5464, 312
  %t5513 = select i1 %t5512, i64 257, i64 1
  br label %fixmerge1871
fixslow1870:
  %t5514 = call i64 @rt_num_eq(i64 %t5464, i64 312)
  br label %fixmerge1871
fixmerge1871:
  %t5515 = phi i64 [ %t5513, %fixfast1869 ], [ %t5514, %fixslow1870 ]
  %t5516 = icmp ne i64 %t5515, 1
  br i1 %t5516, label %then1872, label %else1873
then1872:
  %t5517 = or i64 %a2, 8
  %t5518 = and i64 %t5517, 7
  %t5519 = icmp eq i64 %t5518, 0
  br i1 %t5519, label %fixfast1874, label %fixslow1875
fixfast1874:
  %t5520 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5521 = extractvalue {i64, i1} %t5520, 0
  %t5522 = extractvalue {i64, i1} %t5520, 1
  br i1 %t5522, label %fixslow1875, label %fixmerge1876
fixslow1875:
  %t5523 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1876
fixmerge1876:
  %t5524 = phi i64 [ %t5521, %fixfast1874 ], [ %t5523, %fixslow1875 ]
  %t5525 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t5525)
  %t5526 = and i64 %t5525, -8
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = load i64, ptr %t5527
  %t5529 = inttoptr i64 %t5528 to ptr
  %t5530 = musttail call fastcc i64 %t5529(i64 %t5525, i64 4, i64 %a0, i64 %a1, i64 %t5524, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5530
else1873:
  %t5531 = or i64 %t5464, 768
  %t5532 = and i64 %t5531, 7
  %t5533 = icmp eq i64 %t5532, 0
  br i1 %t5533, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t5534 = icmp eq i64 %t5464, 768
  %t5535 = select i1 %t5534, i64 257, i64 1
  br label %fixmerge1879
fixslow1878:
  %t5536 = call i64 @rt_num_eq(i64 %t5464, i64 768)
  br label %fixmerge1879
fixmerge1879:
  %t5537 = phi i64 [ %t5535, %fixfast1877 ], [ %t5536, %fixslow1878 ]
  %t5538 = icmp ne i64 %t5537, 1
  br i1 %t5538, label %then1880, label %else1881
then1880:
  %t5539 = or i64 %a2, 8
  %t5540 = and i64 %t5539, 7
  %t5541 = icmp eq i64 %t5540, 0
  br i1 %t5541, label %fixfast1882, label %fixslow1883
fixfast1882:
  %t5542 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5543 = extractvalue {i64, i1} %t5542, 0
  %t5544 = extractvalue {i64, i1} %t5542, 1
  br i1 %t5544, label %fixslow1883, label %fixmerge1884
fixslow1883:
  %t5545 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1884
fixmerge1884:
  %t5546 = phi i64 [ %t5543, %fixfast1882 ], [ %t5545, %fixslow1883 ]
  %t5547 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t5547)
  %t5548 = and i64 %t5547, -8
  %t5549 = inttoptr i64 %t5548 to ptr
  %t5550 = load i64, ptr %t5549
  %t5551 = inttoptr i64 %t5550 to ptr
  %t5552 = musttail call fastcc i64 %t5551(i64 %t5547, i64 4, i64 %a0, i64 %a1, i64 %t5546, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5552
else1881:
  %t5553 = or i64 %t5464, 352
  %t5554 = and i64 %t5553, 7
  %t5555 = icmp eq i64 %t5554, 0
  br i1 %t5555, label %fixfast1885, label %fixslow1886
fixfast1885:
  %t5556 = icmp eq i64 %t5464, 352
  %t5557 = select i1 %t5556, i64 257, i64 1
  br label %fixmerge1887
fixslow1886:
  %t5558 = call i64 @rt_num_eq(i64 %t5464, i64 352)
  br label %fixmerge1887
fixmerge1887:
  %t5559 = phi i64 [ %t5557, %fixfast1885 ], [ %t5558, %fixslow1886 ]
  %t5560 = icmp ne i64 %t5559, 1
  br i1 %t5560, label %then1888, label %else1889
then1888:
  %t5561 = or i64 %a2, 8
  %t5562 = and i64 %t5561, 7
  %t5563 = icmp eq i64 %t5562, 0
  br i1 %t5563, label %fixfast1890, label %fixslow1891
fixfast1890:
  %t5564 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5565 = extractvalue {i64, i1} %t5564, 0
  %t5566 = extractvalue {i64, i1} %t5564, 1
  br i1 %t5566, label %fixslow1891, label %fixmerge1892
fixslow1891:
  %t5567 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1892
fixmerge1892:
  %t5568 = phi i64 [ %t5565, %fixfast1890 ], [ %t5567, %fixslow1891 ]
  %t5569 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t5569)
  %t5570 = and i64 %t5569, -8
  %t5571 = inttoptr i64 %t5570 to ptr
  %t5572 = load i64, ptr %t5571
  %t5573 = inttoptr i64 %t5572 to ptr
  %t5574 = musttail call fastcc i64 %t5573(i64 %t5569, i64 4, i64 %a0, i64 %a1, i64 %t5568, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5574
else1889:
  %t5575 = or i64 %t5464, 272
  %t5576 = and i64 %t5575, 7
  %t5577 = icmp eq i64 %t5576, 0
  br i1 %t5577, label %fixfast1893, label %fixslow1894
fixfast1893:
  %t5578 = icmp eq i64 %t5464, 272
  %t5579 = select i1 %t5578, i64 257, i64 1
  br label %fixmerge1895
fixslow1894:
  %t5580 = call i64 @rt_num_eq(i64 %t5464, i64 272)
  br label %fixmerge1895
fixmerge1895:
  %t5581 = phi i64 [ %t5579, %fixfast1893 ], [ %t5580, %fixslow1894 ]
  %t5582 = icmp ne i64 %t5581, 1
  br i1 %t5582, label %then1896, label %else1897
then1896:
  %t5583 = or i64 %a2, 8
  %t5584 = and i64 %t5583, 7
  %t5585 = icmp eq i64 %t5584, 0
  br i1 %t5585, label %fixfast1898, label %fixslow1899
fixfast1898:
  %t5586 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5587 = extractvalue {i64, i1} %t5586, 0
  %t5588 = extractvalue {i64, i1} %t5586, 1
  br i1 %t5588, label %fixslow1899, label %fixmerge1900
fixslow1899:
  %t5589 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1900
fixmerge1900:
  %t5590 = phi i64 [ %t5587, %fixfast1898 ], [ %t5589, %fixslow1899 ]
  %t5591 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t5591)
  %t5592 = and i64 %t5591, -8
  %t5593 = inttoptr i64 %t5592 to ptr
  %t5594 = load i64, ptr %t5593
  %t5595 = inttoptr i64 %t5594 to ptr
  %t5596 = musttail call fastcc i64 %t5595(i64 %t5591, i64 4, i64 %a0, i64 %a1, i64 %t5590, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5596
else1897:
  %t5597 = or i64 %t5464, 280
  %t5598 = and i64 %t5597, 7
  %t5599 = icmp eq i64 %t5598, 0
  br i1 %t5599, label %fixfast1901, label %fixslow1902
fixfast1901:
  %t5600 = icmp eq i64 %t5464, 280
  %t5601 = select i1 %t5600, i64 257, i64 1
  br label %fixmerge1903
fixslow1902:
  %t5602 = call i64 @rt_num_eq(i64 %t5464, i64 280)
  br label %fixmerge1903
fixmerge1903:
  %t5603 = phi i64 [ %t5601, %fixfast1901 ], [ %t5602, %fixslow1902 ]
  %t5604 = icmp ne i64 %t5603, 1
  br i1 %t5604, label %then1904, label %else1905
then1904:
  %t5605 = or i64 %a2, 8
  %t5606 = and i64 %t5605, 7
  %t5607 = icmp eq i64 %t5606, 0
  br i1 %t5607, label %fixfast1906, label %fixslow1907
fixfast1906:
  %t5608 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5609 = extractvalue {i64, i1} %t5608, 0
  %t5610 = extractvalue {i64, i1} %t5608, 1
  br i1 %t5610, label %fixslow1907, label %fixmerge1908
fixslow1907:
  %t5611 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1908
fixmerge1908:
  %t5612 = phi i64 [ %t5609, %fixfast1906 ], [ %t5611, %fixslow1907 ]
  %t5613 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t5613)
  %t5614 = and i64 %t5613, -8
  %t5615 = inttoptr i64 %t5614 to ptr
  %t5616 = load i64, ptr %t5615
  %t5617 = inttoptr i64 %t5616 to ptr
  %t5618 = musttail call fastcc i64 %t5617(i64 %t5613, i64 4, i64 %a0, i64 %a1, i64 %t5612, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5618
else1905:
  %t5619 = or i64 %t5464, 992
  %t5620 = and i64 %t5619, 7
  %t5621 = icmp eq i64 %t5620, 0
  br i1 %t5621, label %fixfast1909, label %fixslow1910
fixfast1909:
  %t5622 = icmp eq i64 %t5464, 992
  %t5623 = select i1 %t5622, i64 257, i64 1
  br label %fixmerge1911
fixslow1910:
  %t5624 = call i64 @rt_num_eq(i64 %t5464, i64 992)
  br label %fixmerge1911
fixmerge1911:
  %t5625 = phi i64 [ %t5623, %fixfast1909 ], [ %t5624, %fixslow1910 ]
  %t5626 = icmp ne i64 %t5625, 1
  br i1 %t5626, label %then1912, label %else1913
then1912:
  %t5627 = or i64 %a2, 8
  %t5628 = and i64 %t5627, 7
  %t5629 = icmp eq i64 %t5628, 0
  br i1 %t5629, label %fixfast1914, label %fixslow1915
fixfast1914:
  %t5630 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5631 = extractvalue {i64, i1} %t5630, 0
  %t5632 = extractvalue {i64, i1} %t5630, 1
  br i1 %t5632, label %fixslow1915, label %fixmerge1916
fixslow1915:
  %t5633 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1916
fixmerge1916:
  %t5634 = phi i64 [ %t5631, %fixfast1914 ], [ %t5633, %fixslow1915 ]
  %t5635 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t5635)
  %t5636 = and i64 %t5635, -8
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = load i64, ptr %t5637
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = musttail call fastcc i64 %t5639(i64 %t5635, i64 4, i64 %a0, i64 %a1, i64 %t5634, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5640
else1913:
  %t5641 = or i64 %t5464, 328
  %t5642 = and i64 %t5641, 7
  %t5643 = icmp eq i64 %t5642, 0
  br i1 %t5643, label %fixfast1917, label %fixslow1918
fixfast1917:
  %t5644 = icmp eq i64 %t5464, 328
  %t5645 = select i1 %t5644, i64 257, i64 1
  br label %fixmerge1919
fixslow1918:
  %t5646 = call i64 @rt_num_eq(i64 %t5464, i64 328)
  br label %fixmerge1919
fixmerge1919:
  %t5647 = phi i64 [ %t5645, %fixfast1917 ], [ %t5646, %fixslow1918 ]
  %t5648 = icmp ne i64 %t5647, 1
  br i1 %t5648, label %then1920, label %else1921
then1920:
  br label %merge1922
else1921:
  %t5649 = or i64 %t5464, 744
  %t5650 = and i64 %t5649, 7
  %t5651 = icmp eq i64 %t5650, 0
  br i1 %t5651, label %fixfast1923, label %fixslow1924
fixfast1923:
  %t5652 = icmp eq i64 %t5464, 744
  %t5653 = select i1 %t5652, i64 257, i64 1
  br label %fixmerge1925
fixslow1924:
  %t5654 = call i64 @rt_num_eq(i64 %t5464, i64 744)
  br label %fixmerge1925
fixmerge1925:
  %t5655 = phi i64 [ %t5653, %fixfast1923 ], [ %t5654, %fixslow1924 ]
  br label %merge1922
merge1922:
  %t5656 = phi i64 [ %t5647, %then1920 ], [ %t5655, %fixmerge1925 ]
  %t5657 = icmp ne i64 %t5656, 1
  br i1 %t5657, label %then1926, label %else1927
then1926:
  %t5658 = call i64 @rt_intern(ptr @.str.sym.11)
  %t5659 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5659)
  %t5660 = and i64 %t5659, -8
  %t5661 = inttoptr i64 %t5660 to ptr
  %t5662 = load i64, ptr %t5661
  %t5663 = inttoptr i64 %t5662 to ptr
  %t5664 = musttail call fastcc i64 %t5663(i64 %t5659, i64 2, i64 %t5658, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5664
else1927:
  %t5665 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5665)
  %t5666 = and i64 %t5665, -8
  %t5667 = inttoptr i64 %t5666 to ptr
  %t5668 = load i64, ptr %t5667
  %t5669 = inttoptr i64 %t5668 to ptr
  %t5670 = call fastcc i64%t5669(i64 %t5665, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5671 = icmp ne i64 %t5670, 1
  br i1 %t5671, label %then1928, label %else1929
then1928:
  %t5672 = call i64 @rt_intern(ptr @.str.sym.11)
  %t5673 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5673)
  %t5674 = and i64 %t5673, -8
  %t5675 = inttoptr i64 %t5674 to ptr
  %t5676 = load i64, ptr %t5675
  %t5677 = inttoptr i64 %t5676 to ptr
  %t5678 = musttail call fastcc i64 %t5677(i64 %t5673, i64 2, i64 %t5672, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5678
else1929:
  %t5679 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t5679)
  %t5680 = and i64 %t5679, -8
  %t5681 = inttoptr i64 %t5680 to ptr
  %t5682 = load i64, ptr %t5681
  %t5683 = inttoptr i64 %t5682 to ptr
  %t5684 = musttail call fastcc i64 %t5683(i64 %t5679, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5684
else1852:
  %t5685 = or i64 %a2, 0
  %t5686 = and i64 %t5685, 7
  %t5687 = icmp eq i64 %t5686, 0
  br i1 %t5687, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t5688 = icmp slt i64 %a2, 0
  %t5689 = select i1 %t5688, i64 257, i64 1
  br label %fixmerge1932
fixslow1931:
  %t5690 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge1932
fixmerge1932:
  %t5691 = phi i64 [ %t5689, %fixfast1930 ], [ %t5690, %fixslow1931 ]
  %t5692 = icmp ne i64 %t5691, 1
  br i1 %t5692, label %then1933, label %else1934
then1933:
  %t5693 = call i64 @rt_intern(ptr @.str.sym.45)
  %t5694 = call i64 @rt_cons(i64 %t5693, i64 %a2)
  ret i64 %t5694
else1934:
  %t5695 = call i64 @rt_intern(ptr @.str.sym.20)
  %t5696 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5696)
  %t5697 = and i64 %t5696, -8
  %t5698 = inttoptr i64 %t5697 to ptr
  %t5699 = load i64, ptr %t5698
  %t5700 = inttoptr i64 %t5699 to ptr
  %t5701 = musttail call fastcc i64 %t5700(i64 %t5696, i64 2, i64 %t5695, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5701
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5707 = icmp eq i64 %argc, 0
  br i1 %t5707, label %argok1936, label %arityerr1935
arityerr1935:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1936:
  %t5708 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t5709 = icmp ne i64 %t5708, 1
  br i1 %t5709, label %then1937, label %else1938
then1937:
  %t5710 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5710
else1938:
  %t5711 = call i64 @rt_make_string(ptr @.str.lit.47, i64 4)
  %t5712 = call i64 @rt_make_record_type(i64 %t5711)
  %t5713 = call i64 @rt_root(i64 %t5712)
  store i64 %t5713, ptr @"emit.internal:%port-rtd-cell"
  %t5714 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5714
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5719 = icmp eq i64 %argc, 6
  br i1 %t5719, label %argok1940, label %arityerr1939
arityerr1939:
  call void @rt_arity_error(i64 6, i64 %argc)
  unreachable
argok1940:
  %t5720 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5720)
  %t5721 = and i64 %t5720, -8
  %t5722 = inttoptr i64 %t5721 to ptr
  %t5723 = load i64, ptr %t5722
  %t5724 = inttoptr i64 %t5723 to ptr
  %t5725 = call fastcc i64%t5724(i64 %t5720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5726 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5726)
  %t5727 = and i64 %t5726, -8
  %t5728 = inttoptr i64 %t5727 to ptr
  %t5729 = load i64, ptr %t5728
  %t5730 = inttoptr i64 %t5729 to ptr
  %t5731 = call fastcc i64%t5730(i64 %t5726, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5732 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t5732)
  %t5733 = and i64 %t5732, -8
  %t5734 = inttoptr i64 %t5733 to ptr
  %t5735 = load i64, ptr %t5734
  %t5736 = inttoptr i64 %t5735 to ptr
  %t5737 = call fastcc i64%t5736(i64 %t5732, i64 1, i64 %t5731, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5738 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5738)
  %t5739 = and i64 %t5738, -8
  %t5740 = inttoptr i64 %t5739 to ptr
  %t5741 = load i64, ptr %t5740
  %t5742 = inttoptr i64 %t5741 to ptr
  %t5743 = call fastcc i64%t5742(i64 %t5738, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t5737, i64 1, ptr null)
  %t5744 = call i64 @rt_make_record(i64 %t5725, i64 %t5743)
  ret i64 %t5744
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5749 = icmp eq i64 %argc, 4
  br i1 %t5749, label %argok1942, label %arityerr1941
arityerr1941:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok1942:
  %t5750 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5750)
  %t5751 = and i64 %t5750, -8
  %t5752 = inttoptr i64 %t5751 to ptr
  %t5753 = load i64, ptr %t5752
  %t5754 = inttoptr i64 %t5753 to ptr
  %t5755 = call fastcc i64%t5754(i64 %t5750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5756 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5756)
  %t5757 = and i64 %t5756, -8
  %t5758 = inttoptr i64 %t5757 to ptr
  %t5759 = load i64, ptr %t5758
  %t5760 = inttoptr i64 %t5759 to ptr
  %t5761 = call fastcc i64%t5760(i64 %t5756, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t5762 = call i64 @rt_make_record(i64 %t5755, i64 %t5761)
  ret i64 %t5762
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5767 = icmp eq i64 %argc, 1
  br i1 %t5767, label %argok1944, label %arityerr1943
arityerr1943:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1944:
  %t5768 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t5769 = icmp ne i64 %t5768, 1
  br i1 %t5769, label %then1945, label %else1946
then1945:
  ret i64 %t5768
else1946:
  %t5770 = call i64 @rt_read_all_stdin()
  %t5771 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t5770)
  ret i64 %t5770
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
  %t370 = call ptr @rt_alloc_words(i64 1)
  %t371 = ptrtoint ptr %t370 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%digit-in-radix" to i64), ptr %t370
  %t372 = or i64 %t371, 4
  %t373 = call i64 @rt_root(i64 %t372)
  store i64 %t373, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t422 = call ptr @rt_alloc_words(i64 1)
  %t423 = ptrtoint ptr %t422 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%radix-digits" to i64), ptr %t422
  %t424 = or i64 %t423, 4
  %t425 = call i64 @rt_root(i64 %t424)
  store i64 %t425, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t492 = call ptr @rt_alloc_words(i64 1)
  %t493 = ptrtoint ptr %t492 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%string->int" to i64), ptr %t492
  %t494 = or i64 %t493, 4
  %t495 = call i64 @rt_root(i64 %t494)
  store i64 %t495, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t533 = call ptr @rt_alloc_words(i64 1)
  %t534 = ptrtoint ptr %t533 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:list->vector" to i64), ptr %t533
  %t535 = or i64 %t534, 4
  %t536 = call i64 @rt_root(i64 %t535)
  store i64 %t536, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t574 = call ptr @rt_alloc_words(i64 1)
  %t575 = ptrtoint ptr %t574 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:list->bytevector" to i64), ptr %t574
  %t576 = or i64 %t575, 4
  %t577 = call i64 @rt_root(i64 %t576)
  store i64 %t577, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t627 = call ptr @rt_alloc_words(i64 1)
  %t628 = ptrtoint ptr %t627 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-ws?" to i64), ptr %t627
  %t629 = or i64 %t628, 4
  %t630 = call i64 @rt_root(i64 %t629)
  store i64 %t630, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t648 = call ptr @rt_alloc_words(i64 1)
  %t649 = ptrtoint ptr %t648 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digit?" to i64), ptr %t648
  %t650 = or i64 %t649, 4
  %t651 = call i64 @rt_root(i64 %t650)
  store i64 %t651, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t708 = call ptr @rt_alloc_words(i64 1)
  %t709 = ptrtoint ptr %t708 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-delim?" to i64), ptr %t708
  %t710 = or i64 %t709, 4
  %t711 = call i64 @rt_root(i64 %t710)
  store i64 %t711, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t721 = call ptr @rt_alloc_words(i64 1)
  %t722 = ptrtoint ptr %t721 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail-code" to i64), ptr %t721
  %t723 = or i64 %t722, 4
  %t724 = call i64 @rt_root(i64 %t723)
  store i64 %t724, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t733 = call ptr @rt_alloc_words(i64 1)
  %t734 = ptrtoint ptr %t733 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail?" to i64), ptr %t733
  %t735 = or i64 %t734, 4
  %t736 = call i64 @rt_root(i64 %t735)
  store i64 %t736, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t754 = call ptr @rt_alloc_words(i64 1)
  %t755 = ptrtoint ptr %t754 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail-pos" to i64), ptr %t754
  %t756 = or i64 %t755, 4
  %t757 = call i64 @rt_root(i64 %t756)
  store i64 %t757, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t766 = call ptr @rt_alloc_words(i64 1)
  %t767 = ptrtoint ptr %t766 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail" to i64), ptr %t766
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root(i64 %t768)
  store i64 %t769, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t807 = call ptr @rt_alloc_words(i64 1)
  %t808 = ptrtoint ptr %t807 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state" to i64), ptr %t807
  %t809 = or i64 %t808, 4
  %t810 = call i64 @rt_root(i64 %t809)
  store i64 %t810, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t836 = call ptr @rt_alloc_words(i64 1)
  %t837 = ptrtoint ptr %t836 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state-from-cell" to i64), ptr %t836
  %t838 = or i64 %t837, 4
  %t839 = call i64 @rt_root(i64 %t838)
  store i64 %t839, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t848 = call ptr @rt_alloc_words(i64 1)
  %t849 = ptrtoint ptr %t848 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state-child" to i64), ptr %t848
  %t850 = or i64 %t849, 4
  %t851 = call i64 @rt_root(i64 %t850)
  store i64 %t851, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t855 = call ptr @rt_alloc_words(i64 1)
  %t856 = ptrtoint ptr %t855 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold?" to i64), ptr %t855
  %t857 = or i64 %t856, 4
  %t858 = call i64 @rt_root(i64 %t857)
  store i64 %t858, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t862 = call ptr @rt_alloc_words(i64 1)
  %t863 = ptrtoint ptr %t862 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-set-fold!" to i64), ptr %t862
  %t864 = or i64 %t863, 4
  %t865 = call i64 @rt_root(i64 %t864)
  store i64 %t865, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t956 = call ptr @rt_alloc_words(i64 1)
  %t957 = ptrtoint ptr %t956 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-match-at?" to i64), ptr %t956
  %t958 = or i64 %t957, 4
  %t959 = call i64 @rt_root(i64 %t958)
  store i64 %t959, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t994 = call ptr @rt_alloc_words(i64 1)
  %t995 = ptrtoint ptr %t994 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-directive-end" to i64), ptr %t994
  %t996 = or i64 %t995, 4
  %t997 = call i64 @rt_root(i64 %t996)
  store i64 %t997, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t1039 = call ptr @rt_alloc_words(i64 1)
  %t1040 = ptrtoint ptr %t1039 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-line" to i64), ptr %t1039
  %t1041 = or i64 %t1040, 4
  %t1042 = call i64 @rt_root(i64 %t1041)
  store i64 %t1042, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t1087 = call ptr @rt_alloc_words(i64 1)
  %t1088 = ptrtoint ptr %t1087 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-block-open?" to i64), ptr %t1087
  %t1089 = or i64 %t1088, 4
  %t1090 = call i64 @rt_root(i64 %t1089)
  store i64 %t1090, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t1234 = call ptr @rt_alloc_words(i64 1)
  %t1235 = ptrtoint ptr %t1234 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-block" to i64), ptr %t1234
  %t1236 = or i64 %t1235, 4
  %t1237 = call i64 @rt_root(i64 %t1236)
  store i64 %t1237, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t1390 = call ptr @rt_alloc_words(i64 1)
  %t1391 = ptrtoint ptr %t1390 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-ws" to i64), ptr %t1390
  %t1392 = or i64 %t1391, 4
  %t1393 = call i64 @rt_root(i64 %t1392)
  store i64 %t1393, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t1425 = call ptr @rt_alloc_words(i64 1)
  %t1426 = ptrtoint ptr %t1425 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-token-end" to i64), ptr %t1425
  %t1427 = or i64 %t1426, 4
  %t1428 = call i64 @rt_root(i64 %t1427)
  store i64 %t1428, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t1460 = call ptr @rt_alloc_words(i64 1)
  %t1461 = ptrtoint ptr %t1460 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-all-digits?" to i64), ptr %t1460
  %t1462 = or i64 %t1461, 4
  %t1463 = call i64 @rt_root(i64 %t1462)
  store i64 %t1463, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1521 = call ptr @rt_alloc_words(i64 1)
  %t1522 = ptrtoint ptr %t1521 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-numeric?" to i64), ptr %t1521
  %t1523 = or i64 %t1522, 4
  %t1524 = call i64 @rt_root(i64 %t1523)
  store i64 %t1524, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1575 = call ptr @rt_alloc_words(i64 1)
  %t1576 = ptrtoint ptr %t1575 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digits" to i64), ptr %t1575
  %t1577 = or i64 %t1576, 4
  %t1578 = call i64 @rt_root(i64 %t1577)
  store i64 %t1578, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1629 = call ptr @rt_alloc_words(i64 1)
  %t1630 = ptrtoint ptr %t1629 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digits-neg" to i64), ptr %t1629
  %t1631 = or i64 %t1630, 4
  %t1632 = call i64 @rt_root(i64 %t1631)
  store i64 %t1632, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1671 = call ptr @rt_alloc_words(i64 1)
  %t1672 = ptrtoint ptr %t1671 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-parse-int" to i64), ptr %t1671
  %t1673 = or i64 %t1672, 4
  %t1674 = call i64 @rt_root(i64 %t1673)
  store i64 %t1674, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1684 = call ptr @rt_alloc_words(i64 1)
  %t1685 = ptrtoint ptr %t1684 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-dotchar?" to i64), ptr %t1684
  %t1686 = or i64 %t1685, 4
  %t1687 = call i64 @rt_root(i64 %t1686)
  store i64 %t1687, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1705 = call ptr @rt_alloc_words(i64 1)
  %t1706 = ptrtoint ptr %t1705 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exp-char?" to i64), ptr %t1705
  %t1707 = or i64 %t1706, 4
  %t1708 = call i64 @rt_root(i64 %t1707)
  store i64 %t1708, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1726 = call ptr @rt_alloc_words(i64 1)
  %t1727 = ptrtoint ptr %t1726 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-sign-char?" to i64), ptr %t1726
  %t1728 = or i64 %t1727, 4
  %t1729 = call i64 @rt_root(i64 %t1728)
  store i64 %t1729, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1762 = call ptr @rt_alloc_words(i64 1)
  %t1763 = ptrtoint ptr %t1762 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-scan-digits" to i64), ptr %t1762
  %t1764 = or i64 %t1763, 4
  %t1765 = call i64 @rt_root(i64 %t1764)
  store i64 %t1765, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1954 = call ptr @rt_alloc_words(i64 1)
  %t1955 = ptrtoint ptr %t1954 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-flonum?" to i64), ptr %t1954
  %t1956 = or i64 %t1955, 4
  %t1957 = call i64 @rt_root(i64 %t1956)
  store i64 %t1957, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t2025 = call ptr @rt_alloc_words(i64 1)
  %t2026 = ptrtoint ptr %t2025 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-ci=?" to i64), ptr %t2025
  %t2027 = or i64 %t2026, 4
  %t2028 = call i64 @rt_root(i64 %t2027)
  store i64 %t2028, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t2060 = call ptr @rt_alloc_words(i64 1)
  %t2061 = ptrtoint ptr %t2060 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-nonfinite" to i64), ptr %t2060
  %t2062 = or i64 %t2061, 4
  %t2063 = call i64 @rt_root(i64 %t2062)
  store i64 %t2063, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t2134 = call ptr @rt_alloc_words(i64 1)
  %t2135 = ptrtoint ptr %t2134 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-radix-letter" to i64), ptr %t2134
  %t2136 = or i64 %t2135, 4
  %t2137 = call i64 @rt_root(i64 %t2136)
  store i64 %t2137, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t2174 = call ptr @rt_alloc_words(i64 1)
  %t2175 = ptrtoint ptr %t2174 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-letter" to i64), ptr %t2174
  %t2176 = or i64 %t2175, 4
  %t2177 = call i64 @rt_root(i64 %t2176)
  store i64 %t2177, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t2278 = call ptr @rt_alloc_words(i64 1)
  %t2279 = ptrtoint ptr %t2278 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-scan-prefixes" to i64), ptr %t2278
  %t2280 = or i64 %t2279, 4
  %t2281 = call i64 @rt_root(i64 %t2280)
  store i64 %t2281, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t2314 = call ptr @rt_alloc_words(i64 1)
  %t2315 = ptrtoint ptr %t2314 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-radix-scan" to i64), ptr %t2314
  %t2316 = or i64 %t2315, 4
  %t2317 = call i64 @rt_root(i64 %t2316)
  store i64 %t2317, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t2414 = call ptr @rt_alloc_words(i64 1)
  %t2415 = ptrtoint ptr %t2414 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-rational-body?" to i64), ptr %t2414
  %t2416 = or i64 %t2415, 4
  %t2417 = call i64 @rt_root(i64 %t2416)
  store i64 %t2417, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t2443 = call ptr @rt_alloc_words(i64 1)
  %t2444 = ptrtoint ptr %t2443 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-apply" to i64), ptr %t2443
  %t2445 = or i64 %t2444, 4
  %t2446 = call i64 @rt_root(i64 %t2445)
  store i64 %t2446, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2529 = call ptr @rt_alloc_words(i64 1)
  %t2530 = ptrtoint ptr %t2529 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-body-number" to i64), ptr %t2529
  %t2531 = or i64 %t2530, 4
  %t2532 = call i64 @rt_root(i64 %t2531)
  store i64 %t2532, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2615 = call ptr @rt_alloc_words(i64 1)
  %t2616 = ptrtoint ptr %t2615 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-number" to i64), ptr %t2615
  %t2617 = or i64 %t2616, 4
  %t2618 = call i64 @rt_root(i64 %t2617)
  store i64 %t2618, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2625 = call ptr @rt_alloc_words(i64 1)
  %t2626 = ptrtoint ptr %t2625 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-number-reason?" to i64), ptr %t2625
  %t2627 = or i64 %t2626, 4
  %t2628 = call i64 @rt_root(i64 %t2627)
  store i64 %t2628, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2657 = call ptr @rt_alloc_words(i64 1)
  %t2658 = ptrtoint ptr %t2657 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold-char" to i64), ptr %t2657
  %t2659 = or i64 %t2658, 4
  %t2660 = call i64 @rt_root(i64 %t2659)
  store i64 %t2660, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2711 = call ptr @rt_alloc_words(i64 1)
  %t2712 = ptrtoint ptr %t2711 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold-token" to i64), ptr %t2711
  %t2713 = or i64 %t2712, 4
  %t2714 = call i64 @rt_root(i64 %t2713)
  store i64 %t2714, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2777 = call ptr @rt_alloc_words(i64 1)
  %t2778 = ptrtoint ptr %t2777 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-atom" to i64), ptr %t2777
  %t2779 = or i64 %t2778, 4
  %t2780 = call i64 @rt_root(i64 %t2779)
  store i64 %t2780, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2824 = call ptr @rt_alloc_words(i64 1)
  %t2825 = ptrtoint ptr %t2824 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-token-at" to i64), ptr %t2824
  %t2826 = or i64 %t2825, 4
  %t2827 = call i64 @rt_root(i64 %t2826)
  store i64 %t2827, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2905 = call ptr @rt_alloc_words(i64 1)
  %t2906 = ptrtoint ptr %t2905 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit" to i64), ptr %t2905
  %t2907 = or i64 %t2906, 4
  %t2908 = call i64 @rt_root(i64 %t2907)
  store i64 %t2908, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2962 = call ptr @rt_alloc_words(i64 1)
  %t2963 = ptrtoint ptr %t2962 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit?" to i64), ptr %t2962
  %t2964 = or i64 %t2963, 4
  %t2965 = call i64 @rt_root(i64 %t2964)
  store i64 %t2965, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t3033 = call ptr @rt_alloc_words(i64 1)
  %t3034 = ptrtoint ptr %t3033 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex" to i64), ptr %t3033
  %t3035 = or i64 %t3034, 4
  %t3036 = call i64 @rt_root(i64 %t3035)
  store i64 %t3036, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t3084 = call ptr @rt_alloc_words(i64 1)
  %t3085 = ptrtoint ptr %t3084 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-str-esc" to i64), ptr %t3084
  %t3086 = or i64 %t3085, 4
  %t3087 = call i64 @rt_root(i64 %t3086)
  store i64 %t3087, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t3130 = call ptr @rt_alloc_words(i64 1)
  %t3131 = ptrtoint ptr %t3130 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-intraline" to i64), ptr %t3130
  %t3132 = or i64 %t3131, 4
  %t3133 = call i64 @rt_root(i64 %t3132)
  store i64 %t3133, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t3247 = call ptr @rt_alloc_words(i64 1)
  %t3248 = ptrtoint ptr %t3247 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-line-continuation" to i64), ptr %t3247
  %t3249 = or i64 %t3248, 4
  %t3250 = call i64 @rt_root(i64 %t3249)
  store i64 %t3250, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t3461 = call ptr @rt_alloc_words(i64 1)
  %t3462 = ptrtoint ptr %t3461 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-string" to i64), ptr %t3461
  %t3463 = or i64 %t3462, 4
  %t3464 = call i64 @rt_root(i64 %t3463)
  store i64 %t3464, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3493 = call ptr @rt_alloc_words(i64 1)
  %t3494 = ptrtoint ptr %t3493 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-find" to i64), ptr %t3493
  %t3495 = or i64 %t3494, 4
  %t3496 = call i64 @rt_root(i64 %t3495)
  store i64 %t3496, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3515 = call ptr @rt_alloc_words(i64 1)
  %t3516 = ptrtoint ptr %t3515 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-add!" to i64), ptr %t3515
  %t3517 = or i64 %t3516, 4
  %t3518 = call i64 @rt_root(i64 %t3517)
  store i64 %t3518, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3533 = call ptr @rt_alloc_words(i64 1)
  %t3534 = ptrtoint ptr %t3533 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder" to i64), ptr %t3533
  %t3535 = or i64 %t3534, 4
  %t3536 = call i64 @rt_root(i64 %t3535)
  store i64 %t3536, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3552 = call ptr @rt_alloc_words(i64 1)
  %t3553 = ptrtoint ptr %t3552 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder?" to i64), ptr %t3552
  %t3554 = or i64 %t3553, 4
  %t3555 = call i64 @rt_root(i64 %t3554)
  store i64 %t3555, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3558 = call ptr @rt_alloc_words(i64 1)
  %t3559 = ptrtoint ptr %t3558 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder-entry" to i64), ptr %t3558
  %t3560 = or i64 %t3559, 4
  %t3561 = call i64 @rt_root(i64 %t3560)
  store i64 %t3561, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3575 = call ptr @rt_alloc_words(i64 1)
  %t3576 = ptrtoint ptr %t3575 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-seen?" to i64), ptr %t3575
  %t3577 = or i64 %t3576, 4
  %t3578 = call i64 @rt_root(i64 %t3577)
  store i64 %t3578, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3611 = call ptr @rt_alloc_words(i64 1)
  %t3612 = ptrtoint ptr %t3611 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-scan" to i64), ptr %t3611
  %t3613 = or i64 %t3612, 4
  %t3614 = call i64 @rt_root(i64 %t3613)
  store i64 %t3614, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3733 = call ptr @rt_alloc_words(i64 1)
  %t3734 = ptrtoint ptr %t3733 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-resolve" to i64), ptr %t3733
  %t3735 = or i64 %t3734, 4
  %t3736 = call i64 @rt_root(i64 %t3735)
  store i64 %t3736, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3755 = call ptr @rt_alloc_words(i64 1)
  %t3756 = ptrtoint ptr %t3755 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-finish" to i64), ptr %t3755
  %t3757 = or i64 %t3756, 4
  %t3758 = call i64 @rt_root(i64 %t3757)
  store i64 %t3758, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t4024 = call ptr @rt_alloc_words(i64 1)
  %t4025 = ptrtoint ptr %t4024 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label" to i64), ptr %t4024
  %t4026 = or i64 %t4025, 4
  %t4027 = call i64 @rt_root(i64 %t4026)
  store i64 %t4027, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t4431 = call ptr @rt_alloc_words(i64 1)
  %t4432 = ptrtoint ptr %t4431 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hash" to i64), ptr %t4431
  %t4433 = or i64 %t4432, 4
  %t4434 = call i64 @rt_root(i64 %t4433)
  store i64 %t4434, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t4488 = call ptr @rt_alloc_words(i64 1)
  %t4489 = ptrtoint ptr %t4488 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char-name" to i64), ptr %t4488
  %t4490 = or i64 %t4489, 4
  %t4491 = call i64 @rt_root(i64 %t4490)
  store i64 %t4491, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t4568 = call ptr @rt_alloc_words(i64 1)
  %t4569 = ptrtoint ptr %t4568 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char-hex" to i64), ptr %t4568
  %t4570 = or i64 %t4569, 4
  %t4571 = call i64 @rt_root(i64 %t4570)
  store i64 %t4571, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t4653 = call ptr @rt_alloc_words(i64 1)
  %t4654 = ptrtoint ptr %t4653 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char" to i64), ptr %t4653
  %t4655 = or i64 %t4654, 4
  %t4656 = call i64 @rt_root(i64 %t4655)
  store i64 %t4656, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t4825 = call ptr @rt_alloc_words(i64 1)
  %t4826 = ptrtoint ptr %t4825 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-bar" to i64), ptr %t4825
  %t4827 = or i64 %t4826, 4
  %t4828 = call i64 @rt_root(i64 %t4827)
  store i64 %t4828, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t4860 = call ptr @rt_alloc_words(i64 1)
  %t4861 = ptrtoint ptr %t4860 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-quote" to i64), ptr %t4860
  %t4862 = or i64 %t4861, 4
  %t4863 = call i64 @rt_root(i64 %t4862)
  store i64 %t4863, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t4895 = call ptr @rt_alloc_words(i64 1)
  %t4896 = ptrtoint ptr %t4895 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-quasi" to i64), ptr %t4895
  %t4897 = or i64 %t4896, 4
  %t4898 = call i64 @rt_root(i64 %t4897)
  store i64 %t4898, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t4987 = call ptr @rt_alloc_words(i64 1)
  %t4988 = ptrtoint ptr %t4987 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-unquote" to i64), ptr %t4987
  %t4989 = or i64 %t4988, 4
  %t4990 = call i64 @rt_root(i64 %t4989)
  store i64 %t4990, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t5031 = call ptr @rt_alloc_words(i64 1)
  %t5032 = ptrtoint ptr %t5031 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-dot?" to i64), ptr %t5031
  %t5033 = or i64 %t5032, 4
  %t5034 = call i64 @rt_root(i64 %t5033)
  store i64 %t5034, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t5047 = call ptr @rt_alloc_words(i64 1)
  %t5048 = ptrtoint ptr %t5047 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-append-reverse" to i64), ptr %t5047
  %t5049 = or i64 %t5048, 4
  %t5050 = call i64 @rt_root(i64 %t5049)
  store i64 %t5050, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t5095 = call ptr @rt_alloc_words(i64 1)
  %t5096 = ptrtoint ptr %t5095 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-datum-comment?" to i64), ptr %t5095
  %t5097 = or i64 %t5096, 4
  %t5098 = call i64 @rt_root(i64 %t5097)
  store i64 %t5098, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t5299 = call ptr @rt_alloc_words(i64 1)
  %t5300 = ptrtoint ptr %t5299 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-list" to i64), ptr %t5299
  %t5301 = or i64 %t5300, 4
  %t5302 = call i64 @rt_root(i64 %t5301)
  store i64 %t5302, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t5432 = call ptr @rt_alloc_words(i64 1)
  %t5433 = ptrtoint ptr %t5432 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-list-close" to i64), ptr %t5432
  %t5434 = or i64 %t5433, 4
  %t5435 = call i64 @rt_root(i64 %t5434)
  store i64 %t5435, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t5702 = call ptr @rt_alloc_words(i64 1)
  %t5703 = ptrtoint ptr %t5702 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-datum" to i64), ptr %t5702
  %t5704 = or i64 %t5703, 4
  %t5705 = call i64 @rt_root(i64 %t5704)
  store i64 %t5705, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t5706 = call i64 @rt_root(i64 1)
  store i64 %t5706, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5715 = call ptr @rt_alloc_words(i64 1)
  %t5716 = ptrtoint ptr %t5715 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%port-rtd" to i64), ptr %t5715
  %t5717 = or i64 %t5716, 4
  %t5718 = call i64 @rt_root(i64 %t5717)
  store i64 %t5718, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5745 = call ptr @rt_alloc_words(i64 1)
  %t5746 = ptrtoint ptr %t5745 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%make-port" to i64), ptr %t5745
  %t5747 = or i64 %t5746, 4
  %t5748 = call i64 @rt_root(i64 %t5747)
  store i64 %t5748, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5763 = call ptr @rt_alloc_words(i64 1)
  %t5764 = ptrtoint ptr %t5763 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%make-binary-port" to i64), ptr %t5763
  %t5765 = or i64 %t5764, 4
  %t5766 = call i64 @rt_root(i64 %t5765)
  store i64 %t5766, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5772 = call ptr @rt_alloc_words(i64 1)
  %t5773 = ptrtoint ptr %t5772 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%port-buf" to i64), ptr %t5772
  %t5774 = or i64 %t5773, 4
  %t5775 = call i64 @rt_root(i64 %t5774)
  store i64 %t5775, ptr @"emit.internal:%port-buf"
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

