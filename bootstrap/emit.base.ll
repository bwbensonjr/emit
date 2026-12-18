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

@.str.proc.0 = private unnamed_addr constant [10 x i8] c"fold-left\00"
@.proc.1 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.0, ptr null, i64 0 }
@"clo.emit.base:code:fold-left" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:fold-left" to i64)], align 8
@.str.proc.2 = private unnamed_addr constant [7 x i8] c"andmap\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@"clo.emit.base:code:andmap" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:andmap" to i64)], align 8
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"memp\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@"clo.emit.base:code:memp" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:memp" to i64)], align 8
@.str.proc.6 = private unnamed_addr constant [10 x i8] c"list-head\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@"clo.emit.base:code:list-head" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:list-head" to i64)], align 8
@.str.proc.8 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@.str.lit.10 = private unnamed_addr constant [3 x i8] c": \00"
@"clo.emit.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%raise-kinded" to i64)], align 8
@.str.proc.11 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.12 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.11, ptr null, i64 0 }
@.str.sym.13 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.14 = private global i64 0, align 8
@"clo.emit.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%read-error" to i64)], align 8
@"clo.emit.base:code_82" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_82" to i64)], align 8
@"clo.emit.base:code_86" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_86" to i64)], align 8
@.str.proc.15 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.16 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.15, ptr null, i64 0 }
@"clo.emit.base:code_78" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_78" to i64)], align 8
@"clo.emit.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:with-parameters" to i64)], align 8
@.str.proc.17 = private unnamed_addr constant [16 x i8] c"make-hash-table\00"
@.proc.18 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.17, ptr null, i64 0 }
@"clo.emit.base:code:make-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-hash-table" to i64)], align 8
@.str.proc.19 = private unnamed_addr constant [19 x i8] c"make-eq-hash-table\00"
@.proc.20 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.19, ptr null, i64 0 }
@"clo.emit.base:code:make-eq-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-eq-hash-table" to i64)], align 8
@.str.proc.21 = private unnamed_addr constant [12 x i8] c"hash-table?\00"
@.proc.22 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.21, ptr null, i64 0 }
@"clo.emit.base:code:hash-table?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table?" to i64)], align 8
@.str.proc.23 = private unnamed_addr constant [10 x i8] c"%ht-count\00"
@.proc.24 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.23, ptr null, i64 0 }
@"clo.emit.base:code:%ht-count" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-count" to i64)], align 8
@.str.proc.25 = private unnamed_addr constant [12 x i8] c"%ht-buckets\00"
@.proc.26 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.25, ptr null, i64 0 }
@"clo.emit.base:code:%ht-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-buckets" to i64)], align 8
@.str.proc.27 = private unnamed_addr constant [14 x i8] c"%ht-identity?\00"
@.proc.28 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.27, ptr null, i64 0 }
@"clo.emit.base:code:%ht-identity?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-identity?" to i64)], align 8
@.str.proc.29 = private unnamed_addr constant [15 x i8] c"%ht-set-count!\00"
@.proc.30 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.29, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-count!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-count!" to i64)], align 8
@.str.proc.31 = private unnamed_addr constant [17 x i8] c"%ht-set-buckets!\00"
@.proc.32 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.31, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-buckets!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-buckets!" to i64)], align 8
@.str.proc.33 = private unnamed_addr constant [9 x i8] c"%ht-hash\00"
@.proc.34 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.33, ptr null, i64 0 }
@"clo.emit.base:code:%ht-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-hash" to i64)], align 8
@.str.proc.35 = private unnamed_addr constant [10 x i8] c"%ht-key=?\00"
@.proc.36 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.35, ptr null, i64 0 }
@"clo.emit.base:code:%ht-key=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-key=?" to i64)], align 8
@.str.proc.37 = private unnamed_addr constant [10 x i8] c"%ht-index\00"
@.proc.38 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.37, ptr null, i64 0 }
@"clo.emit.base:code:%ht-index" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-index" to i64)], align 8
@.str.proc.39 = private unnamed_addr constant [10 x i8] c"%ht-assoc\00"
@.proc.40 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.39, ptr null, i64 0 }
@"clo.emit.base:code:%ht-assoc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-assoc" to i64)], align 8
@.str.proc.41 = private unnamed_addr constant [11 x i8] c"%ht-remove\00"
@.proc.42 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.41, ptr null, i64 0 }
@"clo.emit.base:code:%ht-remove" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-remove" to i64)], align 8
@.str.proc.43 = private unnamed_addr constant [23 x i8] c"hash-table-ref/default\00"
@.proc.44 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.43, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-ref/default" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref/default" to i64)], align 8
@.str.proc.45 = private unnamed_addr constant [21 x i8] c"hash-table-contains?\00"
@.proc.46 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.45, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-contains?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-contains?" to i64)], align 8
@.str.proc.47 = private unnamed_addr constant [15 x i8] c"hash-table-ref\00"
@.proc.48 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.47, ptr null, i64 0 }
@.str.lit.49 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@"clo.emit.base:code:hash-table-ref" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref" to i64)], align 8
@.str.proc.50 = private unnamed_addr constant [16 x i8] c"hash-table-set!\00"
@.proc.51 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.50, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-set!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-set!" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [19 x i8] c"hash-table-delete!\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-delete!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-delete!" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [6 x i8] c"bloop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@.str.proc.58 = private unnamed_addr constant [10 x i8] c"%ht-grow!\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@"clo.emit.base:code:%ht-grow!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-grow!" to i64)], align 8
@.str.proc.60 = private unnamed_addr constant [16 x i8] c"hash-table-size\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-size" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-size" to i64)], align 8
@.str.proc.62 = private unnamed_addr constant [17 x i8] c"%ht-fold-buckets\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@"clo.emit.base:code:%ht-fold-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-fold-buckets" to i64)], align 8
@.str.proc.64 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@.str.proc.66 = private unnamed_addr constant [18 x i8] c"hash-table->alist\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@"clo.emit.base:code:hash-table->alist" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table->alist" to i64)], align 8
@.str.proc.68 = private unnamed_addr constant [16 x i8] c"hash-table-keys\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@"clo.emit.base:code_192" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_192" to i64)], align 8
@"clo.emit.base:code:hash-table-keys" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-keys" to i64)], align 8
@.str.proc.70 = private unnamed_addr constant [18 x i8] c"hash-table-values\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@"clo.emit.base:code_197" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_197" to i64)], align 8
@"clo.emit.base:code:hash-table-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-values" to i64)], align 8
@.str.proc.72 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@.str.lit.74 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.75 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.76 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.proc.77 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.78 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.77, ptr null, i64 0 }
@.str.sym.79 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.80 = private global i64 0, align 8
@.str.lit.81 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.lit.82 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.83 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.84 = private global i64 0, align 8
@.str.lit.85 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.lit.86 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.87 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.88 = private global i64 0, align 8
@.str.lit.89 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.90 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.91 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.92 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.93 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.94 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.95 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.96 = private global i64 0, align 8
@.str.lit.97 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.lit.98 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.99 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.100 = private global i64 0, align 8
@.str.lit.101 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.102 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.103 = private global i64 0, align 8
@.str.lit.104 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.105 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.106 = private global i64 0, align 8
@.str.lit.107 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.108 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.109 = private global i64 0, align 8
@.str.lit.110 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.111 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.112 = private global i64 0, align 8
@.str.lit.113 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.114 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.115 = private global i64 0, align 8
@.str.lit.116 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.117 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.118 = private global i64 0, align 8
@.str.lit.119 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.lit.120 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.121 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.122 = private global i64 0, align 8
@.str.lit.123 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.lit.124 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.125 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.126 = private global i64 0, align 8
@.str.lit.127 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.128 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.129 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@"clo.emit.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-report" to i64)], align 8
@.str.proc.130 = private unnamed_addr constant [17 x i8] c"read-from-string\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"clo.emit.base:code:read-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-from-string" to i64)], align 8
@.str.proc.132 = private unnamed_addr constant [21 x i8] c"read-all-from-string\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string" to i64)], align 8
@.str.proc.134 = private unnamed_addr constant [24 x i8] c"read-all-from-string-ci\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string-ci" to i64)], align 8
@.str.proc.136 = private unnamed_addr constant [21 x i8] c"read-all-from-source\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source" to i64)], align 8
@.str.proc.138 = private unnamed_addr constant [24 x i8] c"read-all-from-source-ci\00"
@.proc.139 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.138, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source-ci" to i64)], align 8
@.str.proc.140 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.141 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.140, ptr null, i64 0 }
@.str.proc.142 = private unnamed_addr constant [7 x i8] c"rd-all\00"
@.proc.143 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.142, ptr null, i64 0 }
@"clo.emit.base:code:rd-all" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-all" to i64)], align 8
@.str.proc.144 = private unnamed_addr constant [13 x i8] c"port-closed?\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@"clo.emit.base:code:port-closed?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:port-closed?" to i64)], align 8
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
  %t20 = icmp eq i64 %argc, 2
  br i1 %t20, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.3)
  unreachable
argok6:
  %t21 = call i64 @rt_null_p(i64 %a1)
  %t22 = icmp ne i64 %t21, 1
  br i1 %t22, label %then7, label %else8
then7:
  ret i64 257
else8:
  %t23 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t24 = and i64 %a0, -8
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = load i64, ptr %t25
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = call fastcc i64%t27(i64 %a0, i64 1, i64 %t23, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t29 = icmp ne i64 %t28, 1
  br i1 %t29, label %then9, label %else10
then9:
  %t30 = call i64 @rt_cdr(i64 %a1)
  %t31 = load i64, ptr @"emit.base:andmap"
  call void @rt_check_callable(i64 %t31)
  %t32 = and i64 %t31, -8
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = load i64, ptr %t33
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = musttail call fastcc i64 %t35(i64 %t31, i64 2, i64 %a0, i64 %t30, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t36
else10:
  ret i64 1
}

define fastcc i64 @"emit.base:code:memp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t40 = icmp eq i64 %argc, 2
  br i1 %t40, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.5)
  unreachable
argok12:
  %t41 = call i64 @rt_null_p(i64 %a1)
  %t42 = icmp ne i64 %t41, 1
  br i1 %t42, label %then13, label %else14
then13:
  ret i64 1
else14:
  %t43 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t44 = and i64 %a0, -8
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = load i64, ptr %t45
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = call fastcc i64%t47(i64 %a0, i64 1, i64 %t43, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t49 = icmp ne i64 %t48, 1
  br i1 %t49, label %then15, label %else16
then15:
  ret i64 %a1
else16:
  %t50 = call i64 @rt_cdr(i64 %a1)
  %t51 = load i64, ptr @"emit.base:memp"
  call void @rt_check_callable(i64 %t51)
  %t52 = and i64 %t51, -8
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = load i64, ptr %t53
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = musttail call fastcc i64 %t55(i64 %t51, i64 2, i64 %a0, i64 %t50, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t56
}

define fastcc i64 @"emit.base:code:list-head"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t60 = icmp eq i64 %argc, 2
  br i1 %t60, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.7)
  unreachable
argok18:
  %t61 = load i64, ptr @"scheme.base:zero?"
  %t62 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t61, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t63 = icmp ne i64 %t62, 1
  br i1 %t63, label %then19, label %else20
then19:
  ret i64 2
else20:
  %t64 = call i64 @rt_car(i64 %a0)
  %t65 = call i64 @rt_cdr(i64 %a0)
  %t66 = or i64 %a1, 8
  %t67 = and i64 %t66, 7
  %t68 = icmp eq i64 %t67, 0
  br i1 %t68, label %fixfast21, label %fixslow22
fixfast21:
  %t69 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t70 = extractvalue {i64, i1} %t69, 0
  %t71 = extractvalue {i64, i1} %t69, 1
  br i1 %t71, label %fixslow22, label %fixmerge23
fixslow22:
  %t72 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge23
fixmerge23:
  %t73 = phi i64 [ %t70, %fixfast21 ], [ %t72, %fixslow22 ]
  %t74 = load i64, ptr @"emit.base:list-head"
  call void @rt_check_callable(i64 %t74)
  %t75 = and i64 %t74, -8
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = load i64, ptr %t76
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = call fastcc i64%t78(i64 %t74, i64 2, i64 %t65, i64 %t73, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t80 = call i64 @rt_cons(i64 %t64, i64 %t79)
  ret i64 %t80
}

define fastcc i64 @"emit.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t84 = icmp eq i64 %argc, 3
  br i1 %t84, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.9)
  unreachable
argok25:
  %t85 = call i64 @rt_string_p(i64 %a1)
  %t86 = icmp ne i64 %t85, 1
  br i1 %t86, label %then26, label %else27
then26:
  %t87 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t88 = load i64, ptr @"scheme.base:raise"
  %t89 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t88, i64 1, i64 %t87, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t89
else27:
  %t90 = call i64 @rt_symbol_to_string(i64 %a1)
  %t91 = call i64 @rt_make_string(ptr @.str.lit.10, i64 2)
  %t92 = call i64 @rt_car(i64 %a2)
  %t93 = call i64 @rt_string_append(i64 %t91, i64 %t92)
  %t94 = call i64 @rt_string_append(i64 %t90, i64 %t93)
  %t95 = call i64 @rt_cdr(i64 %a2)
  %t96 = call i64 @rt_make_error_object_kind(i64 %t94, i64 %t95, i64 %a0)
  %t97 = load i64, ptr @"scheme.base:raise"
  %t98 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t97, i64 1, i64 %t96, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t98
}

define fastcc i64 @"emit.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t102 = icmp sge i64 %argc, 1
  br i1 %t102, label %argok29, label %arityerr28
arityerr28:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.12)
  unreachable
argok29:
  %t103 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t103
  %t104 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t104
  %t105 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t105
  %t106 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t106
  %t107 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t107
  %t108 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t108
  %t109 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t109
  %t110 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t110
  %t111 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t112 = load i64, ptr @.sym.slot.14
  %t113 = icmp eq i64 %t112, 0
  br i1 %t113, label %intern30, label %interned31
intern30:
  %t114 = call i64 @rt_intern(ptr @.str.sym.13)
  store i64 %t114, ptr @.sym.slot.14
  br label %interned31
interned31:
  %t115 = phi i64 [ %t112, %argok29 ], [ %t114, %intern30 ]
  %t116 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t116)
  %t117 = and i64 %t116, -8
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = load i64, ptr %t118
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = musttail call fastcc i64 %t120(i64 %t116, i64 3, i64 %t115, i64 %a0, i64 %t111, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t121
}

define fastcc i64 @"min-entry:$emit.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t122 = load i64, ptr @.sym.slot.14
  %t123 = icmp eq i64 %t122, 0
  br i1 %t123, label %intern32, label %interned33
intern32:
  %t124 = call i64 @rt_intern(ptr @.str.sym.13)
  store i64 %t124, ptr @.sym.slot.14
  br label %interned33
interned33:
  %t125 = phi i64 [ %t122, %entry ], [ %t124, %intern32 ]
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
  %t135 = icmp eq i64 %argc, 1
  br i1 %t135, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok35:
  call void @rt_check_callable(i64 %a0)
  %t136 = and i64 %a0, -8
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = load i64, ptr %t137
  %t139 = inttoptr i64 %t138 to ptr
  %t140 = musttail call fastcc i64 %t139(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t140
}

define fastcc i64 @"emit.base:code_82"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t141 = icmp eq i64 %argc, 2
  br i1 %t141, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok37:
  call void @rt_check_callable(i64 %a0)
  %t142 = and i64 %a0, -8
  %t143 = inttoptr i64 %t142 to ptr
  %t144 = load i64, ptr %t143
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = musttail call fastcc i64 %t145(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t146
}

define fastcc i64 @"emit.base:code_80"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t147 = icmp eq i64 %argc, 0
  br i1 %t147, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok39:
  %t148 = ptrtoint ptr @"clo.emit.base:code_82" to i64
  %t149 = or i64 %t148, 4
  %t150 = and i64 %self, -8
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr i64, ptr %t151, i64 1
  %t153 = load i64, ptr %t152
  %t154 = and i64 %self, -8
  %t155 = inttoptr i64 %t154 to ptr
  %t156 = getelementptr i64, ptr %t155, i64 2
  %t157 = load i64, ptr %t156
  %t158 = load i64, ptr @"scheme.base:for-each"
  %t159 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t158, i64 3, i64 %t149, i64 %t153, i64 %t157, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t159
}

define fastcc i64 @"emit.base:code_86"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t160 = icmp eq i64 %argc, 2
  br i1 %t160, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok41:
  call void @rt_check_callable(i64 %a0)
  %t161 = and i64 %a0, -8
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = load i64, ptr %t162
  %t164 = inttoptr i64 %t163 to ptr
  %t165 = musttail call fastcc i64 %t164(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t165
}

define fastcc i64 @"emit.base:code_84"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t166 = icmp eq i64 %argc, 0
  br i1 %t166, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok43:
  %t167 = ptrtoint ptr @"clo.emit.base:code_86" to i64
  %t168 = or i64 %t167, 4
  %t169 = and i64 %self, -8
  %t170 = inttoptr i64 %t169 to ptr
  %t171 = getelementptr i64, ptr %t170, i64 1
  %t172 = load i64, ptr %t171
  %t173 = and i64 %self, -8
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = getelementptr i64, ptr %t174, i64 2
  %t176 = load i64, ptr %t175
  %t177 = load i64, ptr @"scheme.base:for-each"
  %t178 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t177, i64 3, i64 %t168, i64 %t172, i64 %t176, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t178
}

define fastcc i64 @"emit.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t179 = icmp eq i64 %argc, 3
  br i1 %t179, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.16)
  unreachable
argok45:
  %t180 = ptrtoint ptr @"clo.emit.base:code_78" to i64
  %t181 = or i64 %t180, 4
  %t182 = load i64, ptr @"scheme.base:map"
  %t183 = call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t182, i64 2, i64 %t181, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t184 = call ptr @rt_alloc_words(i64 3)
  %t185 = ptrtoint ptr %t184 to i64
  store i64 ptrtoint (ptr @"emit.base:code_80" to i64), ptr %t184
  %t186 = getelementptr i64, ptr %t184, i64 1
  store i64 %a0, ptr %t186
  %t187 = getelementptr i64, ptr %t184, i64 2
  store i64 %a1, ptr %t187
  %t188 = or i64 %t185, 4
  %t189 = call ptr @rt_alloc_words(i64 3)
  %t190 = ptrtoint ptr %t189 to i64
  store i64 ptrtoint (ptr @"emit.base:code_84" to i64), ptr %t189
  %t191 = getelementptr i64, ptr %t189, i64 1
  store i64 %a0, ptr %t191
  %t192 = getelementptr i64, ptr %t189, i64 2
  store i64 %t183, ptr %t192
  %t193 = or i64 %t190, 4
  %t194 = load i64, ptr @"emit.internal:dynamic-wind"
  %t195 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t194, i64 3, i64 %t188, i64 %a2, i64 %t193, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t195
}

define fastcc i64 @"emit.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t201 = icmp eq i64 %argc, 0
  br i1 %t201, label %argok47, label %arityerr46
arityerr46:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.18)
  unreachable
argok47:
  %t202 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t203 = call i64 @rt_make_vector(i64 %t202, i64 2)
  %t204 = load i64, ptr @"scheme.base:vector"
  %t205 = call fastcc i64 @"scheme.base:code:vector"(i64 %t204, i64 3, i64 0, i64 %t203, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t206 = call i64 @rt_make_hash_table(i64 %t205)
  ret i64 %t206
}

define fastcc i64 @"emit.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t210 = icmp eq i64 %argc, 0
  br i1 %t210, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.20)
  unreachable
argok49:
  %t211 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t212 = call i64 @rt_make_vector(i64 %t211, i64 2)
  %t213 = load i64, ptr @"scheme.base:vector"
  %t214 = call fastcc i64 @"scheme.base:code:vector"(i64 %t213, i64 3, i64 0, i64 %t212, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t215 = call i64 @rt_make_hash_table(i64 %t214)
  ret i64 %t215
}

define fastcc i64 @"emit.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t219 = icmp eq i64 %argc, 1
  br i1 %t219, label %argok51, label %arityerr50
arityerr50:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.22)
  unreachable
argok51:
  %t220 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t220
}

define fastcc i64 @"emit.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t224 = icmp eq i64 %argc, 1
  br i1 %t224, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.24)
  unreachable
argok53:
  %t225 = call i64 @rt_hash_table_spine(i64 %a0)
  %t226 = call i64 @rt_vector_ref(i64 %t225, i64 0)
  ret i64 %t226
}

define fastcc i64 @"emit.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t230 = icmp eq i64 %argc, 1
  br i1 %t230, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.26)
  unreachable
argok55:
  %t231 = call i64 @rt_hash_table_spine(i64 %a0)
  %t232 = call i64 @rt_vector_ref(i64 %t231, i64 8)
  ret i64 %t232
}

define fastcc i64 @"emit.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t236 = icmp eq i64 %argc, 1
  br i1 %t236, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.28)
  unreachable
argok57:
  %t237 = call i64 @rt_hash_table_spine(i64 %a0)
  %t238 = call i64 @rt_vector_ref(i64 %t237, i64 16)
  ret i64 %t238
}

define fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t242 = icmp eq i64 %argc, 2
  br i1 %t242, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.30)
  unreachable
argok59:
  %t243 = call i64 @rt_hash_table_spine(i64 %a0)
  %t244 = call i64 @rt_vector_set(i64 %t243, i64 0, i64 %a1)
  ret i64 %t244
}

define fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t248 = icmp eq i64 %argc, 2
  br i1 %t248, label %argok61, label %arityerr60
arityerr60:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.32)
  unreachable
argok61:
  %t249 = call i64 @rt_hash_table_spine(i64 %a0)
  %t250 = call i64 @rt_vector_set(i64 %t249, i64 8, i64 %a1)
  ret i64 %t250
}

define fastcc i64 @"emit.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t254 = icmp eq i64 %argc, 2
  br i1 %t254, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.34)
  unreachable
argok63:
  %t255 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t255)
  %t256 = and i64 %t255, -8
  %t257 = inttoptr i64 %t256 to ptr
  %t258 = load i64, ptr %t257
  %t259 = inttoptr i64 %t258 to ptr
  %t260 = call fastcc i64%t259(i64 %t255, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t261 = icmp ne i64 %t260, 1
  br i1 %t261, label %then64, label %else65
then64:
  %t262 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t262
else65:
  %t263 = call i64 @rt_hash(i64 %a1)
  ret i64 %t263
}

define fastcc i64 @"emit.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t267 = icmp eq i64 %argc, 3
  br i1 %t267, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.36)
  unreachable
argok67:
  %t268 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t268)
  %t269 = and i64 %t268, -8
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = load i64, ptr %t270
  %t272 = inttoptr i64 %t271 to ptr
  %t273 = call fastcc i64%t272(i64 %t268, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t274 = icmp ne i64 %t273, 1
  br i1 %t274, label %then68, label %else69
then68:
  %t275 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t275
else69:
  %t276 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t276
}

define fastcc i64 @"emit.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t280 = icmp eq i64 %argc, 3
  br i1 %t280, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.38)
  unreachable
argok71:
  %t281 = load i64, ptr @"emit.base:%ht-hash"
  call void @rt_check_callable(i64 %t281)
  %t282 = and i64 %t281, -8
  %t283 = inttoptr i64 %t282 to ptr
  %t284 = load i64, ptr %t283
  %t285 = inttoptr i64 %t284 to ptr
  %t286 = call fastcc i64%t285(i64 %t281, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t287 = call i64 @rt_remainder(i64 %t286, i64 %a2)
  ret i64 %t287
}

define fastcc i64 @"emit.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t291 = icmp eq i64 %argc, 3
  br i1 %t291, label %argok73, label %arityerr72
arityerr72:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.40)
  unreachable
argok73:
  %t292 = call i64 @rt_null_p(i64 %a2)
  %t293 = icmp ne i64 %t292, 1
  br i1 %t293, label %then74, label %else75
then74:
  ret i64 1
else75:
  %t294 = call i64 @rt_car(i64 %a2)
  %t295 = call i64 @rt_car(i64 %t294)
  %t296 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t296)
  %t297 = and i64 %t296, -8
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = load i64, ptr %t298
  %t300 = inttoptr i64 %t299 to ptr
  %t301 = call fastcc i64%t300(i64 %t296, i64 3, i64 %a0, i64 %a1, i64 %t295, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t302 = icmp ne i64 %t301, 1
  br i1 %t302, label %then76, label %else77
then76:
  %t303 = call i64 @rt_car(i64 %a2)
  ret i64 %t303
else77:
  %t304 = call i64 @rt_cdr(i64 %a2)
  %t305 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t305)
  %t306 = and i64 %t305, -8
  %t307 = inttoptr i64 %t306 to ptr
  %t308 = load i64, ptr %t307
  %t309 = inttoptr i64 %t308 to ptr
  %t310 = musttail call fastcc i64 %t309(i64 %t305, i64 3, i64 %a0, i64 %a1, i64 %t304, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t310
}

define fastcc i64 @"emit.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t314 = icmp eq i64 %argc, 3
  br i1 %t314, label %argok79, label %arityerr78
arityerr78:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.42)
  unreachable
argok79:
  %t315 = call i64 @rt_null_p(i64 %a2)
  %t316 = icmp ne i64 %t315, 1
  br i1 %t316, label %then80, label %else81
then80:
  ret i64 2
else81:
  %t317 = call i64 @rt_car(i64 %a2)
  %t318 = call i64 @rt_car(i64 %t317)
  %t319 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t319)
  %t320 = and i64 %t319, -8
  %t321 = inttoptr i64 %t320 to ptr
  %t322 = load i64, ptr %t321
  %t323 = inttoptr i64 %t322 to ptr
  %t324 = call fastcc i64%t323(i64 %t319, i64 3, i64 %a0, i64 %a1, i64 %t318, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t325 = icmp ne i64 %t324, 1
  br i1 %t325, label %then82, label %else83
then82:
  %t326 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t326
else83:
  %t327 = call i64 @rt_car(i64 %a2)
  %t328 = call i64 @rt_cdr(i64 %a2)
  %t329 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t329)
  %t330 = and i64 %t329, -8
  %t331 = inttoptr i64 %t330 to ptr
  %t332 = load i64, ptr %t331
  %t333 = inttoptr i64 %t332 to ptr
  %t334 = call fastcc i64%t333(i64 %t329, i64 3, i64 %a0, i64 %a1, i64 %t328, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t335 = call i64 @rt_cons(i64 %t327, i64 %t334)
  ret i64 %t335
}

define fastcc i64 @"emit.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t339 = icmp eq i64 %argc, 3
  br i1 %t339, label %argok85, label %arityerr84
arityerr84:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.44)
  unreachable
argok85:
  %t340 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t340)
  %t341 = and i64 %t340, -8
  %t342 = inttoptr i64 %t341 to ptr
  %t343 = load i64, ptr %t342
  %t344 = inttoptr i64 %t343 to ptr
  %t345 = call fastcc i64%t344(i64 %t340, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t346 = call i64 @rt_vector_length(i64 %t345)
  %t347 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t347)
  %t348 = and i64 %t347, -8
  %t349 = inttoptr i64 %t348 to ptr
  %t350 = load i64, ptr %t349
  %t351 = inttoptr i64 %t350 to ptr
  %t352 = call fastcc i64%t351(i64 %t347, i64 3, i64 %a0, i64 %a1, i64 %t346, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t353 = call i64 @rt_vector_ref(i64 %t345, i64 %t352)
  %t354 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t354)
  %t355 = and i64 %t354, -8
  %t356 = inttoptr i64 %t355 to ptr
  %t357 = load i64, ptr %t356
  %t358 = inttoptr i64 %t357 to ptr
  %t359 = call fastcc i64%t358(i64 %t354, i64 3, i64 %a0, i64 %a1, i64 %t353, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t360 = icmp ne i64 %t359, 1
  br i1 %t360, label %then86, label %else87
then86:
  %t361 = call i64 @rt_cdr(i64 %t359)
  ret i64 %t361
else87:
  ret i64 %a2
}

define fastcc i64 @"emit.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t365 = icmp eq i64 %argc, 2
  br i1 %t365, label %argok89, label %arityerr88
arityerr88:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.46)
  unreachable
argok89:
  %t366 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t366)
  %t367 = and i64 %t366, -8
  %t368 = inttoptr i64 %t367 to ptr
  %t369 = load i64, ptr %t368
  %t370 = inttoptr i64 %t369 to ptr
  %t371 = call fastcc i64%t370(i64 %t366, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t372 = call i64 @rt_vector_length(i64 %t371)
  %t373 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t373)
  %t374 = and i64 %t373, -8
  %t375 = inttoptr i64 %t374 to ptr
  %t376 = load i64, ptr %t375
  %t377 = inttoptr i64 %t376 to ptr
  %t378 = call fastcc i64%t377(i64 %t373, i64 3, i64 %a0, i64 %a1, i64 %t372, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t379 = call i64 @rt_vector_ref(i64 %t371, i64 %t378)
  %t380 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t380)
  %t381 = and i64 %t380, -8
  %t382 = inttoptr i64 %t381 to ptr
  %t383 = load i64, ptr %t382
  %t384 = inttoptr i64 %t383 to ptr
  %t385 = call fastcc i64%t384(i64 %t380, i64 3, i64 %a0, i64 %a1, i64 %t379, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t386 = icmp ne i64 %t385, 1
  br i1 %t386, label %then90, label %else91
then90:
  ret i64 257
else91:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t390 = icmp eq i64 %argc, 2
  br i1 %t390, label %argok93, label %arityerr92
arityerr92:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.48)
  unreachable
argok93:
  %t391 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t391)
  %t392 = and i64 %t391, -8
  %t393 = inttoptr i64 %t392 to ptr
  %t394 = load i64, ptr %t393
  %t395 = inttoptr i64 %t394 to ptr
  %t396 = call fastcc i64%t395(i64 %t391, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t397 = call i64 @rt_vector_length(i64 %t396)
  %t398 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t398)
  %t399 = and i64 %t398, -8
  %t400 = inttoptr i64 %t399 to ptr
  %t401 = load i64, ptr %t400
  %t402 = inttoptr i64 %t401 to ptr
  %t403 = call fastcc i64%t402(i64 %t398, i64 3, i64 %a0, i64 %a1, i64 %t397, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t404 = call i64 @rt_vector_ref(i64 %t396, i64 %t403)
  %t405 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t405)
  %t406 = and i64 %t405, -8
  %t407 = inttoptr i64 %t406 to ptr
  %t408 = load i64, ptr %t407
  %t409 = inttoptr i64 %t408 to ptr
  %t410 = call fastcc i64%t409(i64 %t405, i64 3, i64 %a0, i64 %a1, i64 %t404, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t411 = icmp ne i64 %t410, 1
  br i1 %t411, label %then94, label %else95
then94:
  %t412 = call i64 @rt_cdr(i64 %t410)
  ret i64 %t412
else95:
  %t413 = call i64 @rt_make_string(ptr @.str.lit.49, i64 29)
  %t414 = load i64, ptr @"scheme.base:error"
  %t415 = musttail call fastcc i64 @"scheme.base:code:error"(i64 %t414, i64 2, i64 %t413, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t415
}

define fastcc i64 @"emit.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t419 = icmp eq i64 %argc, 3
  br i1 %t419, label %argok97, label %arityerr96
arityerr96:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.51)
  unreachable
argok97:
  %t420 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t420)
  %t421 = and i64 %t420, -8
  %t422 = inttoptr i64 %t421 to ptr
  %t423 = load i64, ptr %t422
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = call fastcc i64%t424(i64 %t420, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t426 = call i64 @rt_vector_length(i64 %t425)
  %t427 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t427)
  %t428 = and i64 %t427, -8
  %t429 = inttoptr i64 %t428 to ptr
  %t430 = load i64, ptr %t429
  %t431 = inttoptr i64 %t430 to ptr
  %t432 = call fastcc i64%t431(i64 %t427, i64 3, i64 %a0, i64 %a1, i64 %t426, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t433 = call i64 @rt_vector_ref(i64 %t425, i64 %t432)
  %t434 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t434)
  %t435 = and i64 %t434, -8
  %t436 = inttoptr i64 %t435 to ptr
  %t437 = load i64, ptr %t436
  %t438 = inttoptr i64 %t437 to ptr
  %t439 = call fastcc i64%t438(i64 %t434, i64 3, i64 %a0, i64 %a1, i64 %t433, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t440 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t441 = icmp ne i64 %t439, 1
  br i1 %t441, label %then98, label %else99
then98:
  %t442 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t442)
  %t443 = and i64 %t442, -8
  %t444 = inttoptr i64 %t443 to ptr
  %t445 = load i64, ptr %t444
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = call fastcc i64%t446(i64 %t442, i64 3, i64 %a0, i64 %a1, i64 %t433, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge100
else99:
  br label %merge100
merge100:
  %t448 = phi i64 [ %t447, %then98 ], [ %t433, %else99 ]
  %t449 = call i64 @rt_cons(i64 %t440, i64 %t448)
  %t450 = call i64 @rt_vector_set(i64 %t425, i64 %t432, i64 %t449)
  %t451 = icmp ne i64 %t439, 1
  br i1 %t451, label %then101, label %else102
then101:
  ret i64 1
else102:
  %t452 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t452)
  %t453 = and i64 %t452, -8
  %t454 = inttoptr i64 %t453 to ptr
  %t455 = load i64, ptr %t454
  %t456 = inttoptr i64 %t455 to ptr
  %t457 = call fastcc i64%t456(i64 %t452, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t458 = or i64 %t457, 8
  %t459 = and i64 %t458, 7
  %t460 = icmp eq i64 %t459, 0
  br i1 %t460, label %fixfast103, label %fixslow104
fixfast103:
  %t461 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t457, i64 8)
  %t462 = extractvalue {i64, i1} %t461, 0
  %t463 = extractvalue {i64, i1} %t461, 1
  br i1 %t463, label %fixslow104, label %fixmerge105
fixslow104:
  %t464 = call i64 @rt_add(i64 %t457, i64 8)
  br label %fixmerge105
fixmerge105:
  %t465 = phi i64 [ %t462, %fixfast103 ], [ %t464, %fixslow104 ]
  %t466 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t466)
  %t467 = and i64 %t466, -8
  %t468 = inttoptr i64 %t467 to ptr
  %t469 = load i64, ptr %t468
  %t470 = inttoptr i64 %t469 to ptr
  %t471 = call fastcc i64%t470(i64 %t466, i64 2, i64 %a0, i64 %t465, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t472 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t472)
  %t473 = and i64 %t472, -8
  %t474 = inttoptr i64 %t473 to ptr
  %t475 = load i64, ptr %t474
  %t476 = inttoptr i64 %t475 to ptr
  %t477 = call fastcc i64%t476(i64 %t472, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t478 = load i64, ptr @"emit.base:%ht-load-factor"
  %t479 = or i64 %t478, %t426
  %t480 = and i64 %t479, 7
  %t481 = icmp eq i64 %t480, 0
  br i1 %t481, label %fixfast106, label %fixslow107
fixfast106:
  %t482 = ashr i64 %t478, 3
  %t483 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t482, i64 %t426)
  %t484 = extractvalue {i64, i1} %t483, 0
  %t485 = extractvalue {i64, i1} %t483, 1
  br i1 %t485, label %fixslow107, label %fixmerge108
fixslow107:
  %t486 = call i64 @rt_mul(i64 %t478, i64 %t426)
  br label %fixmerge108
fixmerge108:
  %t487 = phi i64 [ %t484, %fixfast106 ], [ %t486, %fixslow107 ]
  %t488 = or i64 %t487, %t477
  %t489 = and i64 %t488, 7
  %t490 = icmp eq i64 %t489, 0
  br i1 %t490, label %fixfast109, label %fixslow110
fixfast109:
  %t491 = icmp slt i64 %t487, %t477
  %t492 = select i1 %t491, i64 257, i64 1
  br label %fixmerge111
fixslow110:
  %t493 = call i64 @rt_lt(i64 %t487, i64 %t477)
  br label %fixmerge111
fixmerge111:
  %t494 = phi i64 [ %t492, %fixfast109 ], [ %t493, %fixslow110 ]
  %t495 = icmp ne i64 %t494, 1
  br i1 %t495, label %then112, label %else113
then112:
  %t496 = load i64, ptr @"emit.base:%ht-grow!"
  call void @rt_check_callable(i64 %t496)
  %t497 = and i64 %t496, -8
  %t498 = inttoptr i64 %t497 to ptr
  %t499 = load i64, ptr %t498
  %t500 = inttoptr i64 %t499 to ptr
  %t501 = musttail call fastcc i64 %t500(i64 %t496, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t501
else113:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t505 = icmp eq i64 %argc, 2
  br i1 %t505, label %argok115, label %arityerr114
arityerr114:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok115:
  %t506 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t506)
  %t507 = and i64 %t506, -8
  %t508 = inttoptr i64 %t507 to ptr
  %t509 = load i64, ptr %t508
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = call fastcc i64%t510(i64 %t506, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t512 = call i64 @rt_vector_length(i64 %t511)
  %t513 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t513)
  %t514 = and i64 %t513, -8
  %t515 = inttoptr i64 %t514 to ptr
  %t516 = load i64, ptr %t515
  %t517 = inttoptr i64 %t516 to ptr
  %t518 = call fastcc i64%t517(i64 %t513, i64 3, i64 %a0, i64 %a1, i64 %t512, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t519 = call i64 @rt_vector_ref(i64 %t511, i64 %t518)
  %t520 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t520)
  %t521 = and i64 %t520, -8
  %t522 = inttoptr i64 %t521 to ptr
  %t523 = load i64, ptr %t522
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = call fastcc i64%t524(i64 %t520, i64 3, i64 %a0, i64 %a1, i64 %t519, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t526 = icmp ne i64 %t525, 1
  br i1 %t526, label %then116, label %else117
then116:
  %t527 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t527)
  %t528 = and i64 %t527, -8
  %t529 = inttoptr i64 %t528 to ptr
  %t530 = load i64, ptr %t529
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = call fastcc i64%t531(i64 %t527, i64 3, i64 %a0, i64 %a1, i64 %t519, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t533 = call i64 @rt_vector_set(i64 %t511, i64 %t518, i64 %t532)
  %t534 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t534)
  %t535 = and i64 %t534, -8
  %t536 = inttoptr i64 %t535 to ptr
  %t537 = load i64, ptr %t536
  %t538 = inttoptr i64 %t537 to ptr
  %t539 = call fastcc i64%t538(i64 %t534, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t540 = or i64 %t539, 8
  %t541 = and i64 %t540, 7
  %t542 = icmp eq i64 %t541, 0
  br i1 %t542, label %fixfast118, label %fixslow119
fixfast118:
  %t543 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t539, i64 8)
  %t544 = extractvalue {i64, i1} %t543, 0
  %t545 = extractvalue {i64, i1} %t543, 1
  br i1 %t545, label %fixslow119, label %fixmerge120
fixslow119:
  %t546 = call i64 @rt_sub(i64 %t539, i64 8)
  br label %fixmerge120
fixmerge120:
  %t547 = phi i64 [ %t544, %fixfast118 ], [ %t546, %fixslow119 ]
  %t548 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t548)
  %t549 = and i64 %t548, -8
  %t550 = inttoptr i64 %t549 to ptr
  %t551 = load i64, ptr %t550
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = musttail call fastcc i64 %t552(i64 %t548, i64 2, i64 %a0, i64 %t547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t553
else117:
  ret i64 1
}

define fastcc i64 @"emit.base:code_172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t557 = icmp eq i64 %argc, 1
  br i1 %t557, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.55)
  unreachable
argok122:
  %t558 = call i64 @rt_null_p(i64 %a0)
  %t559 = icmp ne i64 %t558, 1
  br i1 %t559, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t560 = call i64 @rt_car(i64 %a0)
  %t561 = and i64 %self, -8
  %t562 = inttoptr i64 %t561 to ptr
  %t563 = getelementptr i64, ptr %t562, i64 1
  %t564 = load i64, ptr %t563
  %t565 = call i64 @rt_car(i64 %t560)
  %t566 = and i64 %self, -8
  %t567 = inttoptr i64 %t566 to ptr
  %t568 = getelementptr i64, ptr %t567, i64 2
  %t569 = load i64, ptr %t568
  %t570 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t570)
  %t571 = and i64 %t570, -8
  %t572 = inttoptr i64 %t571 to ptr
  %t573 = load i64, ptr %t572
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = call fastcc i64%t574(i64 %t570, i64 3, i64 %t564, i64 %t565, i64 %t569, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t576 = and i64 %self, -8
  %t577 = inttoptr i64 %t576 to ptr
  %t578 = getelementptr i64, ptr %t577, i64 3
  %t579 = load i64, ptr %t578
  %t580 = and i64 %self, -8
  %t581 = inttoptr i64 %t580 to ptr
  %t582 = getelementptr i64, ptr %t581, i64 3
  %t583 = load i64, ptr %t582
  %t584 = call i64 @rt_vector_ref(i64 %t583, i64 %t575)
  %t585 = call i64 @rt_cons(i64 %t560, i64 %t584)
  %t586 = call i64 @rt_vector_set(i64 %t579, i64 %t575, i64 %t585)
  %t587 = call i64 @rt_cdr(i64 %a0)
  %t588 = musttail call fastcc i64 @"emit.base:code_172"(i64 %self, i64 1, i64 %t587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t588
}

define fastcc i64 @"emit.base:code_170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t589 = icmp eq i64 %argc, 1
  br i1 %t589, label %argok126, label %arityerr125
arityerr125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok126:
  %t590 = and i64 %self, -8
  %t591 = inttoptr i64 %t590 to ptr
  %t592 = getelementptr i64, ptr %t591, i64 1
  %t593 = load i64, ptr %t592
  %t594 = call i64 @rt_vector_length(i64 %t593)
  %t595 = or i64 %a0, %t594
  %t596 = and i64 %t595, 7
  %t597 = icmp eq i64 %t596, 0
  br i1 %t597, label %fixfast127, label %fixslow128
fixfast127:
  %t598 = icmp slt i64 %a0, %t594
  %t599 = select i1 %t598, i64 257, i64 1
  br label %fixmerge129
fixslow128:
  %t600 = call i64 @rt_lt(i64 %a0, i64 %t594)
  br label %fixmerge129
fixmerge129:
  %t601 = phi i64 [ %t599, %fixfast127 ], [ %t600, %fixslow128 ]
  %t602 = icmp ne i64 %t601, 1
  br i1 %t602, label %then130, label %else131
then130:
  %t603 = call ptr @rt_alloc_words(i64 5)
  %t604 = ptrtoint ptr %t603 to i64
  store i64 ptrtoint (ptr @"emit.base:code_172" to i64), ptr %t603
  %t605 = or i64 %t604, 4
  %t606 = and i64 %self, -8
  %t607 = inttoptr i64 %t606 to ptr
  %t608 = getelementptr i64, ptr %t607, i64 2
  %t609 = load i64, ptr %t608
  %t610 = getelementptr i64, ptr %t603, i64 1
  store i64 %t609, ptr %t610
  %t611 = and i64 %self, -8
  %t612 = inttoptr i64 %t611 to ptr
  %t613 = getelementptr i64, ptr %t612, i64 3
  %t614 = load i64, ptr %t613
  %t615 = getelementptr i64, ptr %t603, i64 2
  store i64 %t614, ptr %t615
  %t616 = and i64 %self, -8
  %t617 = inttoptr i64 %t616 to ptr
  %t618 = getelementptr i64, ptr %t617, i64 4
  %t619 = load i64, ptr %t618
  %t620 = getelementptr i64, ptr %t603, i64 3
  store i64 %t619, ptr %t620
  %t621 = getelementptr i64, ptr %t603, i64 4
  store i64 %t605, ptr %t621
  %t622 = and i64 %self, -8
  %t623 = inttoptr i64 %t622 to ptr
  %t624 = getelementptr i64, ptr %t623, i64 1
  %t625 = load i64, ptr %t624
  %t626 = call i64 @rt_vector_ref(i64 %t625, i64 %a0)
  %t627 = call fastcc i64 @"emit.base:code_172"(i64 %t605, i64 1, i64 %t626, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t628 = or i64 %a0, 8
  %t629 = and i64 %t628, 7
  %t630 = icmp eq i64 %t629, 0
  br i1 %t630, label %fixfast132, label %fixslow133
fixfast132:
  %t631 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t632 = extractvalue {i64, i1} %t631, 0
  %t633 = extractvalue {i64, i1} %t631, 1
  br i1 %t633, label %fixslow133, label %fixmerge134
fixslow133:
  %t634 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge134
fixmerge134:
  %t635 = phi i64 [ %t632, %fixfast132 ], [ %t634, %fixslow133 ]
  %t636 = musttail call fastcc i64 @"emit.base:code_170"(i64 %self, i64 1, i64 %t635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t636
else131:
  ret i64 1
}

define fastcc i64 @"emit.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t637 = icmp eq i64 %argc, 1
  br i1 %t637, label %argok136, label %arityerr135
arityerr135:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok136:
  %t638 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t638)
  %t639 = and i64 %t638, -8
  %t640 = inttoptr i64 %t639 to ptr
  %t641 = load i64, ptr %t640
  %t642 = inttoptr i64 %t641 to ptr
  %t643 = call fastcc i64%t642(i64 %t638, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t644 = call i64 @rt_vector_length(i64 %t643)
  %t645 = or i64 16, %t644
  %t646 = and i64 %t645, 7
  %t647 = icmp eq i64 %t646, 0
  br i1 %t647, label %fixfast137, label %fixslow138
fixfast137:
  %t648 = ashr i64 16, 3
  %t649 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t648, i64 %t644)
  %t650 = extractvalue {i64, i1} %t649, 0
  %t651 = extractvalue {i64, i1} %t649, 1
  br i1 %t651, label %fixslow138, label %fixmerge139
fixslow138:
  %t652 = call i64 @rt_mul(i64 16, i64 %t644)
  br label %fixmerge139
fixmerge139:
  %t653 = phi i64 [ %t650, %fixfast137 ], [ %t652, %fixslow138 ]
  %t654 = call i64 @rt_make_vector(i64 %t653, i64 2)
  %t655 = call ptr @rt_alloc_words(i64 6)
  %t656 = ptrtoint ptr %t655 to i64
  store i64 ptrtoint (ptr @"emit.base:code_170" to i64), ptr %t655
  %t657 = or i64 %t656, 4
  %t658 = getelementptr i64, ptr %t655, i64 1
  store i64 %t643, ptr %t658
  %t659 = getelementptr i64, ptr %t655, i64 2
  store i64 %a0, ptr %t659
  %t660 = getelementptr i64, ptr %t655, i64 3
  store i64 %t653, ptr %t660
  %t661 = getelementptr i64, ptr %t655, i64 4
  store i64 %t654, ptr %t661
  %t662 = getelementptr i64, ptr %t655, i64 5
  store i64 %t657, ptr %t662
  %t663 = call fastcc i64 @"emit.base:code_170"(i64 %t657, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t664 = load i64, ptr @"emit.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t664)
  %t665 = and i64 %t664, -8
  %t666 = inttoptr i64 %t665 to ptr
  %t667 = load i64, ptr %t666
  %t668 = inttoptr i64 %t667 to ptr
  %t669 = musttail call fastcc i64 %t668(i64 %t664, i64 2, i64 %a0, i64 %t654, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t669
}

define fastcc i64 @"emit.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t673 = icmp eq i64 %argc, 1
  br i1 %t673, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok141:
  %t674 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t674)
  %t675 = and i64 %t674, -8
  %t676 = inttoptr i64 %t675 to ptr
  %t677 = load i64, ptr %t676
  %t678 = inttoptr i64 %t677 to ptr
  %t679 = musttail call fastcc i64 %t678(i64 %t674, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t679
}

define fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t683 = icmp eq i64 %argc, 2
  br i1 %t683, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok143:
  %t684 = call i64 @rt_null_p(i64 %a0)
  %t685 = icmp ne i64 %t684, 1
  br i1 %t685, label %then144, label %else145
then144:
  ret i64 %a1
else145:
  %t686 = call i64 @rt_car(i64 %a0)
  %t687 = call i64 @rt_car(i64 %t686)
  %t688 = call i64 @rt_car(i64 %a0)
  %t689 = call i64 @rt_cdr(i64 %t688)
  %t690 = call i64 @rt_cons(i64 %t687, i64 %t689)
  %t691 = call i64 @rt_cdr(i64 %a0)
  %t692 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t692)
  %t693 = and i64 %t692, -8
  %t694 = inttoptr i64 %t693 to ptr
  %t695 = load i64, ptr %t694
  %t696 = inttoptr i64 %t695 to ptr
  %t697 = call fastcc i64%t696(i64 %t692, i64 2, i64 %t691, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t698 = call i64 @rt_cons(i64 %t690, i64 %t697)
  ret i64 %t698
}

define fastcc i64 @"emit.base:code_187"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t702 = icmp eq i64 %argc, 2
  br i1 %t702, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.65)
  unreachable
argok147:
  %t703 = and i64 %self, -8
  %t704 = inttoptr i64 %t703 to ptr
  %t705 = getelementptr i64, ptr %t704, i64 1
  %t706 = load i64, ptr %t705
  %t707 = call i64 @rt_vector_length(i64 %t706)
  %t708 = or i64 %a0, %t707
  %t709 = and i64 %t708, 7
  %t710 = icmp eq i64 %t709, 0
  br i1 %t710, label %fixfast148, label %fixslow149
fixfast148:
  %t711 = icmp slt i64 %a0, %t707
  %t712 = select i1 %t711, i64 257, i64 1
  br label %fixmerge150
fixslow149:
  %t713 = call i64 @rt_lt(i64 %a0, i64 %t707)
  br label %fixmerge150
fixmerge150:
  %t714 = phi i64 [ %t712, %fixfast148 ], [ %t713, %fixslow149 ]
  %t715 = icmp ne i64 %t714, 1
  br i1 %t715, label %then151, label %else152
then151:
  %t716 = or i64 %a0, 8
  %t717 = and i64 %t716, 7
  %t718 = icmp eq i64 %t717, 0
  br i1 %t718, label %fixfast153, label %fixslow154
fixfast153:
  %t719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t720 = extractvalue {i64, i1} %t719, 0
  %t721 = extractvalue {i64, i1} %t719, 1
  br i1 %t721, label %fixslow154, label %fixmerge155
fixslow154:
  %t722 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge155
fixmerge155:
  %t723 = phi i64 [ %t720, %fixfast153 ], [ %t722, %fixslow154 ]
  %t724 = and i64 %self, -8
  %t725 = inttoptr i64 %t724 to ptr
  %t726 = getelementptr i64, ptr %t725, i64 1
  %t727 = load i64, ptr %t726
  %t728 = call i64 @rt_vector_ref(i64 %t727, i64 %a0)
  %t729 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t729)
  %t730 = and i64 %t729, -8
  %t731 = inttoptr i64 %t730 to ptr
  %t732 = load i64, ptr %t731
  %t733 = inttoptr i64 %t732 to ptr
  %t734 = call fastcc i64%t733(i64 %t729, i64 2, i64 %t728, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t735 = musttail call fastcc i64 @"emit.base:code_187"(i64 %self, i64 2, i64 %t723, i64 %t734, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t735
else152:
  ret i64 %a1
}

define fastcc i64 @"emit.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t736 = icmp eq i64 %argc, 1
  br i1 %t736, label %argok157, label %arityerr156
arityerr156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.67)
  unreachable
argok157:
  %t737 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t737)
  %t738 = and i64 %t737, -8
  %t739 = inttoptr i64 %t738 to ptr
  %t740 = load i64, ptr %t739
  %t741 = inttoptr i64 %t740 to ptr
  %t742 = call fastcc i64%t741(i64 %t737, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t743 = call ptr @rt_alloc_words(i64 3)
  %t744 = ptrtoint ptr %t743 to i64
  store i64 ptrtoint (ptr @"emit.base:code_187" to i64), ptr %t743
  %t745 = or i64 %t744, 4
  %t746 = getelementptr i64, ptr %t743, i64 1
  store i64 %t742, ptr %t746
  %t747 = getelementptr i64, ptr %t743, i64 2
  store i64 %t745, ptr %t747
  %t748 = musttail call fastcc i64 @"emit.base:code_187"(i64 %t745, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t748
}

define fastcc i64 @"emit.base:code_192"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t752 = icmp eq i64 %argc, 1
  br i1 %t752, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok159:
  %t753 = call i64 @rt_car(i64 %a0)
  ret i64 %t753
}

define fastcc i64 @"emit.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t754 = icmp eq i64 %argc, 1
  br i1 %t754, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok161:
  %t755 = ptrtoint ptr @"clo.emit.base:code_192" to i64
  %t756 = or i64 %t755, 4
  %t757 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t757)
  %t758 = and i64 %t757, -8
  %t759 = inttoptr i64 %t758 to ptr
  %t760 = load i64, ptr %t759
  %t761 = inttoptr i64 %t760 to ptr
  %t762 = call fastcc i64%t761(i64 %t757, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t763 = load i64, ptr @"scheme.base:map"
  %t764 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t763, i64 2, i64 %t756, i64 %t762, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t764
}

define fastcc i64 @"emit.base:code_197"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t768 = icmp eq i64 %argc, 1
  br i1 %t768, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok163:
  %t769 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t769
}

define fastcc i64 @"emit.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 1
  br i1 %t770, label %argok165, label %arityerr164
arityerr164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok165:
  %t771 = ptrtoint ptr @"clo.emit.base:code_197" to i64
  %t772 = or i64 %t771, 4
  %t773 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t773)
  %t774 = and i64 %t773, -8
  %t775 = inttoptr i64 %t774 to ptr
  %t776 = load i64, ptr %t775
  %t777 = inttoptr i64 %t776 to ptr
  %t778 = call fastcc i64%t777(i64 %t773, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t779 = load i64, ptr @"scheme.base:map"
  %t780 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t779, i64 2, i64 %t772, i64 %t778, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t780
}

define fastcc i64 @"emit.base:code_253"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t784 = icmp eq i64 %argc, 3
  br i1 %t784, label %argok167, label %arityerr166
arityerr166:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok167:
  %t785 = and i64 %self, -8
  %t786 = inttoptr i64 %t785 to ptr
  %t787 = getelementptr i64, ptr %t786, i64 1
  %t788 = load i64, ptr %t787
  %t789 = or i64 %t788, %a0
  %t790 = and i64 %t789, 7
  %t791 = icmp eq i64 %t790, 0
  br i1 %t791, label %fixfast168, label %fixslow169
fixfast168:
  %t792 = icmp slt i64 %t788, %a0
  %t793 = select i1 %t792, i64 257, i64 1
  br label %fixmerge170
fixslow169:
  %t794 = call i64 @rt_lt(i64 %t788, i64 %a0)
  br label %fixmerge170
fixmerge170:
  %t795 = phi i64 [ %t793, %fixfast168 ], [ %t794, %fixslow169 ]
  %t796 = icmp ne i64 %t795, 1
  br i1 %t796, label %then171, label %else172
then171:
  br label %merge173
else172:
  %t797 = or i64 %a0, %t788
  %t798 = and i64 %t797, 7
  %t799 = icmp eq i64 %t798, 0
  br i1 %t799, label %fixfast174, label %fixslow175
fixfast174:
  %t800 = icmp eq i64 %a0, %t788
  %t801 = select i1 %t800, i64 257, i64 1
  br label %fixmerge176
fixslow175:
  %t802 = call i64 @rt_num_eq(i64 %a0, i64 %t788)
  br label %fixmerge176
fixmerge176:
  %t803 = phi i64 [ %t801, %fixfast174 ], [ %t802, %fixslow175 ]
  br label %merge173
merge173:
  %t804 = phi i64 [ 257, %then171 ], [ %t803, %fixmerge176 ]
  %t805 = icmp ne i64 %t804, 1
  br i1 %t805, label %then177, label %else178
then177:
  %t806 = and i64 %self, -8
  %t807 = inttoptr i64 %t806 to ptr
  %t808 = getelementptr i64, ptr %t807, i64 2
  %t809 = load i64, ptr %t808
  %t810 = call i64 @rt_make_string(ptr @.str.lit.74, i64 1)
  %t811 = call i64 @rt_string_append(i64 %t809, i64 %t810)
  %t812 = load i64, ptr @"scheme.base:number->string"
  %t813 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t812, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t814 = call i64 @rt_string_append(i64 %t811, i64 %t813)
  %t815 = call i64 @rt_make_string(ptr @.str.lit.75, i64 1)
  %t816 = call i64 @rt_string_append(i64 %t814, i64 %t815)
  %t817 = and i64 %self, -8
  %t818 = inttoptr i64 %t817 to ptr
  %t819 = getelementptr i64, ptr %t818, i64 1
  %t820 = load i64, ptr %t819
  %t821 = or i64 %t820, %a2
  %t822 = and i64 %t821, 7
  %t823 = icmp eq i64 %t822, 0
  br i1 %t823, label %fixfast179, label %fixslow180
fixfast179:
  %t824 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t820, i64 %a2)
  %t825 = extractvalue {i64, i1} %t824, 0
  %t826 = extractvalue {i64, i1} %t824, 1
  br i1 %t826, label %fixslow180, label %fixmerge181
fixslow180:
  %t827 = call i64 @rt_sub(i64 %t820, i64 %a2)
  br label %fixmerge181
fixmerge181:
  %t828 = phi i64 [ %t825, %fixfast179 ], [ %t827, %fixslow180 ]
  %t829 = or i64 %t828, 8
  %t830 = and i64 %t829, 7
  %t831 = icmp eq i64 %t830, 0
  br i1 %t831, label %fixfast182, label %fixslow183
fixfast182:
  %t832 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t828, i64 8)
  %t833 = extractvalue {i64, i1} %t832, 0
  %t834 = extractvalue {i64, i1} %t832, 1
  br i1 %t834, label %fixslow183, label %fixmerge184
fixslow183:
  %t835 = call i64 @rt_add(i64 %t828, i64 8)
  br label %fixmerge184
fixmerge184:
  %t836 = phi i64 [ %t833, %fixfast182 ], [ %t835, %fixslow183 ]
  %t837 = load i64, ptr @"scheme.base:number->string"
  %t838 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t837, i64 1, i64 %t836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t839 = call i64 @rt_string_append(i64 %t816, i64 %t838)
  %t840 = call i64 @rt_make_string(ptr @.str.lit.76, i64 8)
  %t841 = call i64 @rt_string_append(i64 %t839, i64 %t840)
  ret i64 %t841
else178:
  %t842 = and i64 %self, -8
  %t843 = inttoptr i64 %t842 to ptr
  %t844 = getelementptr i64, ptr %t843, i64 3
  %t845 = load i64, ptr %t844
  %t846 = call i64 @rt_string_ref(i64 %t845, i64 %a0)
  %t847 = load i64, ptr @"scheme.base:char=?"
  %t848 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t847, i64 2, i64 %t846, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t849 = icmp ne i64 %t848, 1
  br i1 %t849, label %then185, label %else186
then185:
  %t850 = or i64 %a0, 8
  %t851 = and i64 %t850, 7
  %t852 = icmp eq i64 %t851, 0
  br i1 %t852, label %fixfast187, label %fixslow188
fixfast187:
  %t853 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t854 = extractvalue {i64, i1} %t853, 0
  %t855 = extractvalue {i64, i1} %t853, 1
  br i1 %t855, label %fixslow188, label %fixmerge189
fixslow188:
  %t856 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge189
fixmerge189:
  %t857 = phi i64 [ %t854, %fixfast187 ], [ %t856, %fixslow188 ]
  %t858 = or i64 %a1, 8
  %t859 = and i64 %t858, 7
  %t860 = icmp eq i64 %t859, 0
  br i1 %t860, label %fixfast190, label %fixslow191
fixfast190:
  %t861 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t862 = extractvalue {i64, i1} %t861, 0
  %t863 = extractvalue {i64, i1} %t861, 1
  br i1 %t863, label %fixslow191, label %fixmerge192
fixslow191:
  %t864 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge192
fixmerge192:
  %t865 = phi i64 [ %t862, %fixfast190 ], [ %t864, %fixslow191 ]
  %t866 = or i64 %a0, 8
  %t867 = and i64 %t866, 7
  %t868 = icmp eq i64 %t867, 0
  br i1 %t868, label %fixfast193, label %fixslow194
fixfast193:
  %t869 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t870 = extractvalue {i64, i1} %t869, 0
  %t871 = extractvalue {i64, i1} %t869, 1
  br i1 %t871, label %fixslow194, label %fixmerge195
fixslow194:
  %t872 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge195
fixmerge195:
  %t873 = phi i64 [ %t870, %fixfast193 ], [ %t872, %fixslow194 ]
  %t874 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t857, i64 %t865, i64 %t873, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t874
else186:
  %t875 = or i64 %a0, 8
  %t876 = and i64 %t875, 7
  %t877 = icmp eq i64 %t876, 0
  br i1 %t877, label %fixfast196, label %fixslow197
fixfast196:
  %t878 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t879 = extractvalue {i64, i1} %t878, 0
  %t880 = extractvalue {i64, i1} %t878, 1
  br i1 %t880, label %fixslow197, label %fixmerge198
fixslow197:
  %t881 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge198
fixmerge198:
  %t882 = phi i64 [ %t879, %fixfast196 ], [ %t881, %fixslow197 ]
  %t883 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t882, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t883
}

define fastcc i64 @"emit.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t884 = icmp eq i64 %argc, 4
  br i1 %t884, label %argok200, label %arityerr199
arityerr199:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.78)
  unreachable
argok200:
  %t885 = call i64 @rt_car(i64 %a2)
  %t886 = call i64 @rt_cdr(i64 %a2)
  %t887 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t888 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t887, i64 1, i64 %t886, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t889 = load i64, ptr @.sym.slot.80
  %t890 = icmp eq i64 %t889, 0
  br i1 %t890, label %intern201, label %interned202
intern201:
  %t891 = call i64 @rt_intern(ptr @.str.sym.79)
  store i64 %t891, ptr @.sym.slot.80
  br label %interned202
interned202:
  %t892 = phi i64 [ %t889, %argok200 ], [ %t891, %intern201 ]
  %t893 = call i64 @rt_eq_p(i64 %t885, i64 %t892)
  %t894 = icmp ne i64 %t893, 1
  br i1 %t894, label %then203, label %else204
then203:
  %t895 = call i64 @rt_make_string(ptr @.str.lit.81, i64 29)
  %t896 = call i64 @rt_make_string(ptr @.str.lit.82, i64 16)
  %t897 = call i64 @rt_cons(i64 %t895, i64 %t896)
  br label %merge205
else204:
  %t898 = load i64, ptr @.sym.slot.84
  %t899 = icmp eq i64 %t898, 0
  br i1 %t899, label %intern206, label %interned207
intern206:
  %t900 = call i64 @rt_intern(ptr @.str.sym.83)
  store i64 %t900, ptr @.sym.slot.84
  br label %interned207
interned207:
  %t901 = phi i64 [ %t898, %else204 ], [ %t900, %intern206 ]
  %t902 = call i64 @rt_eq_p(i64 %t885, i64 %t901)
  %t903 = icmp ne i64 %t902, 1
  br i1 %t903, label %then208, label %else209
then208:
  %t904 = call i64 @rt_make_string(ptr @.str.lit.85, i64 25)
  %t905 = call i64 @rt_make_string(ptr @.str.lit.86, i64 16)
  %t906 = call i64 @rt_cons(i64 %t904, i64 %t905)
  br label %merge210
else209:
  %t907 = load i64, ptr @.sym.slot.88
  %t908 = icmp eq i64 %t907, 0
  br i1 %t908, label %intern211, label %interned212
intern211:
  %t909 = call i64 @rt_intern(ptr @.str.sym.87)
  store i64 %t909, ptr @.sym.slot.88
  br label %interned212
interned212:
  %t910 = phi i64 [ %t907, %else209 ], [ %t909, %intern211 ]
  %t911 = call i64 @rt_eq_p(i64 %t885, i64 %t910)
  %t912 = icmp ne i64 %t911, 1
  br i1 %t912, label %then213, label %else214
then213:
  %t913 = call i64 @rt_make_string(ptr @.str.lit.89, i64 13)
  %t914 = call i64 @rt_string_ref(i64 %a0, i64 %t888)
  %t915 = call i64 @rt_char_to_integer(i64 %t914)
  %t916 = or i64 %t915, 728
  %t917 = and i64 %t916, 7
  %t918 = icmp eq i64 %t917, 0
  br i1 %t918, label %fixfast216, label %fixslow217
fixfast216:
  %t919 = icmp eq i64 %t915, 728
  %t920 = select i1 %t919, i64 257, i64 1
  br label %fixmerge218
fixslow217:
  %t921 = call i64 @rt_num_eq(i64 %t915, i64 728)
  br label %fixmerge218
fixmerge218:
  %t922 = phi i64 [ %t920, %fixfast216 ], [ %t921, %fixslow217 ]
  %t923 = icmp ne i64 %t922, 1
  br i1 %t923, label %then219, label %else220
then219:
  %t924 = call i64 @rt_make_string(ptr @.str.lit.90, i64 6)
  br label %merge221
else220:
  %t925 = or i64 %t915, 280
  %t926 = and i64 %t925, 7
  %t927 = icmp eq i64 %t926, 0
  br i1 %t927, label %fixfast222, label %fixslow223
fixfast222:
  %t928 = icmp eq i64 %t915, 280
  %t929 = select i1 %t928, i64 257, i64 1
  br label %fixmerge224
fixslow223:
  %t930 = call i64 @rt_num_eq(i64 %t915, i64 280)
  br label %fixmerge224
fixmerge224:
  %t931 = phi i64 [ %t929, %fixfast222 ], [ %t930, %fixslow223 ]
  %t932 = icmp ne i64 %t931, 1
  br i1 %t932, label %then225, label %else226
then225:
  %t933 = or i64 %t888, 8
  %t934 = and i64 %t933, 7
  %t935 = icmp eq i64 %t934, 0
  br i1 %t935, label %fixfast228, label %fixslow229
fixfast228:
  %t936 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t888, i64 8)
  %t937 = extractvalue {i64, i1} %t936, 0
  %t938 = extractvalue {i64, i1} %t936, 1
  br i1 %t938, label %fixslow229, label %fixmerge230
fixslow229:
  %t939 = call i64 @rt_add(i64 %t888, i64 8)
  br label %fixmerge230
fixmerge230:
  %t940 = phi i64 [ %t937, %fixfast228 ], [ %t939, %fixslow229 ]
  %t941 = or i64 %t940, %a1
  %t942 = and i64 %t941, 7
  %t943 = icmp eq i64 %t942, 0
  br i1 %t943, label %fixfast231, label %fixslow232
fixfast231:
  %t944 = icmp slt i64 %t940, %a1
  %t945 = select i1 %t944, i64 257, i64 1
  br label %fixmerge233
fixslow232:
  %t946 = call i64 @rt_lt(i64 %t940, i64 %a1)
  br label %fixmerge233
fixmerge233:
  %t947 = phi i64 [ %t945, %fixfast231 ], [ %t946, %fixslow232 ]
  %t948 = icmp ne i64 %t947, 1
  br i1 %t948, label %then234, label %else235
then234:
  %t949 = or i64 %t888, 8
  %t950 = and i64 %t949, 7
  %t951 = icmp eq i64 %t950, 0
  br i1 %t951, label %fixfast237, label %fixslow238
fixfast237:
  %t952 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t888, i64 8)
  %t953 = extractvalue {i64, i1} %t952, 0
  %t954 = extractvalue {i64, i1} %t952, 1
  br i1 %t954, label %fixslow238, label %fixmerge239
fixslow238:
  %t955 = call i64 @rt_add(i64 %t888, i64 8)
  br label %fixmerge239
fixmerge239:
  %t956 = phi i64 [ %t953, %fixfast237 ], [ %t955, %fixslow238 ]
  %t957 = call i64 @rt_string_ref(i64 %a0, i64 %t956)
  %t958 = call i64 @rt_char_to_integer(i64 %t957)
  %t959 = or i64 %t958, 936
  %t960 = and i64 %t959, 7
  %t961 = icmp eq i64 %t960, 0
  br i1 %t961, label %fixfast240, label %fixslow241
fixfast240:
  %t962 = icmp eq i64 %t958, 936
  %t963 = select i1 %t962, i64 257, i64 1
  br label %fixmerge242
fixslow241:
  %t964 = call i64 @rt_num_eq(i64 %t958, i64 936)
  br label %fixmerge242
fixmerge242:
  %t965 = phi i64 [ %t963, %fixfast240 ], [ %t964, %fixslow241 ]
  br label %merge236
else235:
  br label %merge236
merge236:
  %t966 = phi i64 [ %t965, %fixmerge242 ], [ 1, %else235 ]
  br label %merge227
else226:
  br label %merge227
merge227:
  %t967 = phi i64 [ %t966, %merge236 ], [ 1, %else226 ]
  %t968 = icmp ne i64 %t967, 1
  br i1 %t968, label %then243, label %else244
then243:
  %t969 = call i64 @rt_make_string(ptr @.str.lit.91, i64 15)
  br label %merge245
else244:
  %t970 = or i64 %t915, 280
  %t971 = and i64 %t970, 7
  %t972 = icmp eq i64 %t971, 0
  br i1 %t972, label %fixfast246, label %fixslow247
fixfast246:
  %t973 = icmp eq i64 %t915, 280
  %t974 = select i1 %t973, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t975 = call i64 @rt_num_eq(i64 %t915, i64 280)
  br label %fixmerge248
fixmerge248:
  %t976 = phi i64 [ %t974, %fixfast246 ], [ %t975, %fixslow247 ]
  %t977 = icmp ne i64 %t976, 1
  br i1 %t977, label %then249, label %else250
then249:
  %t978 = call i64 @rt_make_string(ptr @.str.lit.92, i64 9)
  br label %merge251
else250:
  %t979 = call i64 @rt_make_string(ptr @.str.lit.93, i64 6)
  br label %merge251
merge251:
  %t980 = phi i64 [ %t978, %then249 ], [ %t979, %else250 ]
  br label %merge245
merge245:
  %t981 = phi i64 [ %t969, %then243 ], [ %t980, %merge251 ]
  br label %merge221
merge221:
  %t982 = phi i64 [ %t924, %then219 ], [ %t981, %merge245 ]
  %t983 = call i64 @rt_string_append(i64 %t913, i64 %t982)
  %t984 = call i64 @rt_make_string(ptr @.str.lit.94, i64 16)
  %t985 = call i64 @rt_cons(i64 %t983, i64 %t984)
  br label %merge215
else214:
  %t986 = load i64, ptr @.sym.slot.96
  %t987 = icmp eq i64 %t986, 0
  br i1 %t987, label %intern252, label %interned253
intern252:
  %t988 = call i64 @rt_intern(ptr @.str.sym.95)
  store i64 %t988, ptr @.sym.slot.96
  br label %interned253
interned253:
  %t989 = phi i64 [ %t986, %else214 ], [ %t988, %intern252 ]
  %t990 = call i64 @rt_eq_p(i64 %t885, i64 %t989)
  %t991 = icmp ne i64 %t990, 1
  br i1 %t991, label %then254, label %else255
then254:
  %t992 = call i64 @rt_make_string(ptr @.str.lit.97, i64 21)
  %t993 = call i64 @rt_make_string(ptr @.str.lit.98, i64 16)
  %t994 = call i64 @rt_cons(i64 %t992, i64 %t993)
  br label %merge256
else255:
  %t995 = load i64, ptr @.sym.slot.100
  %t996 = icmp eq i64 %t995, 0
  br i1 %t996, label %intern257, label %interned258
intern257:
  %t997 = call i64 @rt_intern(ptr @.str.sym.99)
  store i64 %t997, ptr @.sym.slot.100
  br label %interned258
interned258:
  %t998 = phi i64 [ %t995, %else255 ], [ %t997, %intern257 ]
  %t999 = call i64 @rt_eq_p(i64 %t885, i64 %t998)
  %t1000 = icmp ne i64 %t999, 1
  br i1 %t1000, label %then259, label %else260
then259:
  %t1001 = call i64 @rt_make_string(ptr @.str.lit.101, i64 22)
  %t1002 = call i64 @rt_cons(i64 %t1001, i64 1)
  br label %merge261
else260:
  %t1003 = load i64, ptr @.sym.slot.103
  %t1004 = icmp eq i64 %t1003, 0
  br i1 %t1004, label %intern262, label %interned263
intern262:
  %t1005 = call i64 @rt_intern(ptr @.str.sym.102)
  store i64 %t1005, ptr @.sym.slot.103
  br label %interned263
interned263:
  %t1006 = phi i64 [ %t1003, %else260 ], [ %t1005, %intern262 ]
  %t1007 = call i64 @rt_eq_p(i64 %t885, i64 %t1006)
  %t1008 = icmp ne i64 %t1007, 1
  br i1 %t1008, label %then264, label %else265
then264:
  %t1009 = call i64 @rt_make_string(ptr @.str.lit.104, i64 44)
  %t1010 = call i64 @rt_cons(i64 %t1009, i64 1)
  br label %merge266
else265:
  %t1011 = load i64, ptr @.sym.slot.106
  %t1012 = icmp eq i64 %t1011, 0
  br i1 %t1012, label %intern267, label %interned268
intern267:
  %t1013 = call i64 @rt_intern(ptr @.str.sym.105)
  store i64 %t1013, ptr @.sym.slot.106
  br label %interned268
interned268:
  %t1014 = phi i64 [ %t1011, %else265 ], [ %t1013, %intern267 ]
  %t1015 = call i64 @rt_eq_p(i64 %t885, i64 %t1014)
  %t1016 = icmp ne i64 %t1015, 1
  br i1 %t1016, label %then269, label %else270
then269:
  %t1017 = call i64 @rt_make_string(ptr @.str.lit.107, i64 21)
  %t1018 = call i64 @rt_cons(i64 %t1017, i64 1)
  br label %merge271
else270:
  %t1019 = load i64, ptr @.sym.slot.109
  %t1020 = icmp eq i64 %t1019, 0
  br i1 %t1020, label %intern272, label %interned273
intern272:
  %t1021 = call i64 @rt_intern(ptr @.str.sym.108)
  store i64 %t1021, ptr @.sym.slot.109
  br label %interned273
interned273:
  %t1022 = phi i64 [ %t1019, %else270 ], [ %t1021, %intern272 ]
  %t1023 = call i64 @rt_eq_p(i64 %t885, i64 %t1022)
  %t1024 = icmp ne i64 %t1023, 1
  br i1 %t1024, label %then274, label %else275
then274:
  %t1025 = call i64 @rt_make_string(ptr @.str.lit.110, i64 47)
  %t1026 = call i64 @rt_cons(i64 %t1025, i64 1)
  br label %merge276
else275:
  %t1027 = load i64, ptr @.sym.slot.112
  %t1028 = icmp eq i64 %t1027, 0
  br i1 %t1028, label %intern277, label %interned278
intern277:
  %t1029 = call i64 @rt_intern(ptr @.str.sym.111)
  store i64 %t1029, ptr @.sym.slot.112
  br label %interned278
interned278:
  %t1030 = phi i64 [ %t1027, %else275 ], [ %t1029, %intern277 ]
  %t1031 = call i64 @rt_eq_p(i64 %t885, i64 %t1030)
  %t1032 = icmp ne i64 %t1031, 1
  br i1 %t1032, label %then279, label %else280
then279:
  %t1033 = call i64 @rt_make_string(ptr @.str.lit.113, i64 55)
  %t1034 = call i64 @rt_cons(i64 %t1033, i64 1)
  br label %merge281
else280:
  %t1035 = load i64, ptr @.sym.slot.115
  %t1036 = icmp eq i64 %t1035, 0
  br i1 %t1036, label %intern282, label %interned283
intern282:
  %t1037 = call i64 @rt_intern(ptr @.str.sym.114)
  store i64 %t1037, ptr @.sym.slot.115
  br label %interned283
interned283:
  %t1038 = phi i64 [ %t1035, %else280 ], [ %t1037, %intern282 ]
  %t1039 = call i64 @rt_eq_p(i64 %t885, i64 %t1038)
  %t1040 = icmp ne i64 %t1039, 1
  br i1 %t1040, label %then284, label %else285
then284:
  %t1041 = call i64 @rt_make_string(ptr @.str.lit.116, i64 21)
  %t1042 = call i64 @rt_cons(i64 %t1041, i64 1)
  br label %merge286
else285:
  %t1043 = load i64, ptr @.sym.slot.118
  %t1044 = icmp eq i64 %t1043, 0
  br i1 %t1044, label %intern287, label %interned288
intern287:
  %t1045 = call i64 @rt_intern(ptr @.str.sym.117)
  store i64 %t1045, ptr @.sym.slot.118
  br label %interned288
interned288:
  %t1046 = phi i64 [ %t1043, %else285 ], [ %t1045, %intern287 ]
  %t1047 = call i64 @rt_eq_p(i64 %t885, i64 %t1046)
  %t1048 = icmp ne i64 %t1047, 1
  br i1 %t1048, label %then289, label %else290
then289:
  %t1049 = call i64 @rt_make_string(ptr @.str.lit.119, i64 39)
  %t1050 = call i64 @rt_make_string(ptr @.str.lit.120, i64 10)
  %t1051 = call i64 @rt_cons(i64 %t1049, i64 %t1050)
  br label %merge291
else290:
  %t1052 = load i64, ptr @.sym.slot.122
  %t1053 = icmp eq i64 %t1052, 0
  br i1 %t1053, label %intern292, label %interned293
intern292:
  %t1054 = call i64 @rt_intern(ptr @.str.sym.121)
  store i64 %t1054, ptr @.sym.slot.122
  br label %interned293
interned293:
  %t1055 = phi i64 [ %t1052, %else290 ], [ %t1054, %intern292 ]
  %t1056 = call i64 @rt_eq_p(i64 %t885, i64 %t1055)
  %t1057 = icmp ne i64 %t1056, 1
  br i1 %t1057, label %then294, label %else295
then294:
  %t1058 = call i64 @rt_make_string(ptr @.str.lit.123, i64 13)
  %t1059 = call i64 @rt_make_string(ptr @.str.lit.124, i64 10)
  %t1060 = call i64 @rt_cons(i64 %t1058, i64 %t1059)
  br label %merge296
else295:
  %t1061 = load i64, ptr @.sym.slot.126
  %t1062 = icmp eq i64 %t1061, 0
  br i1 %t1062, label %intern297, label %interned298
intern297:
  %t1063 = call i64 @rt_intern(ptr @.str.sym.125)
  store i64 %t1063, ptr @.sym.slot.126
  br label %interned298
interned298:
  %t1064 = phi i64 [ %t1061, %else295 ], [ %t1063, %intern297 ]
  %t1065 = call i64 @rt_eq_p(i64 %t885, i64 %t1064)
  %t1066 = icmp ne i64 %t1065, 1
  br i1 %t1066, label %then299, label %else300
then299:
  %t1067 = call i64 @rt_make_string(ptr @.str.lit.127, i64 56)
  %t1068 = call i64 @rt_make_string(ptr @.str.lit.128, i64 38)
  %t1069 = call i64 @rt_string_append(i64 %t1067, i64 %t1068)
  %t1070 = call i64 @rt_cons(i64 %t1069, i64 1)
  br label %merge301
else300:
  %t1071 = call i64 @rt_make_string(ptr @.str.lit.129, i64 19)
  %t1072 = call i64 @rt_cons(i64 %t1071, i64 1)
  br label %merge301
merge301:
  %t1073 = phi i64 [ %t1070, %then299 ], [ %t1072, %else300 ]
  br label %merge296
merge296:
  %t1074 = phi i64 [ %t1060, %then294 ], [ %t1073, %merge301 ]
  br label %merge291
merge291:
  %t1075 = phi i64 [ %t1051, %then289 ], [ %t1074, %merge296 ]
  br label %merge286
merge286:
  %t1076 = phi i64 [ %t1042, %then284 ], [ %t1075, %merge291 ]
  br label %merge281
merge281:
  %t1077 = phi i64 [ %t1034, %then279 ], [ %t1076, %merge286 ]
  br label %merge276
merge276:
  %t1078 = phi i64 [ %t1026, %then274 ], [ %t1077, %merge281 ]
  br label %merge271
merge271:
  %t1079 = phi i64 [ %t1018, %then269 ], [ %t1078, %merge276 ]
  br label %merge266
merge266:
  %t1080 = phi i64 [ %t1010, %then264 ], [ %t1079, %merge271 ]
  br label %merge261
merge261:
  %t1081 = phi i64 [ %t1002, %then259 ], [ %t1080, %merge266 ]
  br label %merge256
merge256:
  %t1082 = phi i64 [ %t994, %then254 ], [ %t1081, %merge261 ]
  br label %merge215
merge215:
  %t1083 = phi i64 [ %t985, %merge221 ], [ %t1082, %merge256 ]
  br label %merge210
merge210:
  %t1084 = phi i64 [ %t906, %then208 ], [ %t1083, %merge215 ]
  br label %merge205
merge205:
  %t1085 = phi i64 [ %t897, %then203 ], [ %t1084, %merge210 ]
  %t1086 = call i64 @rt_car(i64 %t1085)
  %t1087 = call i64 @rt_cdr(i64 %t1085)
  %t1088 = icmp ne i64 %a3, 1
  br i1 %t1088, label %then302, label %else303
then302:
  %t1089 = call ptr @rt_alloc_words(i64 5)
  %t1090 = ptrtoint ptr %t1089 to i64
  store i64 ptrtoint (ptr @"emit.base:code_253" to i64), ptr %t1089
  %t1091 = or i64 %t1090, 4
  %t1092 = getelementptr i64, ptr %t1089, i64 1
  store i64 %t888, ptr %t1092
  %t1093 = getelementptr i64, ptr %t1089, i64 2
  store i64 %a3, ptr %t1093
  %t1094 = getelementptr i64, ptr %t1089, i64 3
  store i64 %a0, ptr %t1094
  %t1095 = getelementptr i64, ptr %t1089, i64 4
  store i64 %t1091, ptr %t1095
  %t1096 = call fastcc i64 @"emit.base:code_253"(i64 %t1091, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1097 = icmp ne i64 %t1087, 1
  br i1 %t1097, label %then304, label %else305
then304:
  %t1098 = call i64 @rt_string_append(i64 %t1096, i64 %t1086)
  %t1099 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1099)
  %t1100 = and i64 %t1099, -8
  %t1101 = inttoptr i64 %t1100 to ptr
  %t1102 = load i64, ptr %t1101
  %t1103 = inttoptr i64 %t1102 to ptr
  %t1104 = musttail call fastcc i64 %t1103(i64 %t1099, i64 1, i64 %t1098, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1104
else305:
  %t1105 = call i64 @rt_string_append(i64 %t1096, i64 %t1086)
  %t1106 = load i64, ptr @"emit.internal:rd-token-at"
  %t1107 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1106, i64 3, i64 %a0, i64 %a1, i64 %t888, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1108 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1108)
  %t1109 = and i64 %t1108, -8
  %t1110 = inttoptr i64 %t1109 to ptr
  %t1111 = load i64, ptr %t1110
  %t1112 = inttoptr i64 %t1111 to ptr
  %t1113 = musttail call fastcc i64 %t1112(i64 %t1108, i64 2, i64 %t1105, i64 %t1107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1113
else303:
  %t1114 = icmp ne i64 %t1087, 1
  br i1 %t1114, label %then306, label %else307
then306:
  %t1115 = load i64, ptr @.sym.slot.14
  %t1116 = icmp eq i64 %t1115, 0
  br i1 %t1116, label %intern308, label %interned309
intern308:
  %t1117 = call i64 @rt_intern(ptr @.str.sym.13)
  store i64 %t1117, ptr @.sym.slot.14
  br label %interned309
interned309:
  %t1118 = phi i64 [ %t1115, %then306 ], [ %t1117, %intern308 ]
  %t1119 = call i64 @rt_string_append(i64 %t1086, i64 %t1087)
  %t1120 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1120)
  %t1121 = and i64 %t1120, -8
  %t1122 = inttoptr i64 %t1121 to ptr
  %t1123 = load i64, ptr %t1122
  %t1124 = inttoptr i64 %t1123 to ptr
  %t1125 = musttail call fastcc i64 %t1124(i64 %t1120, i64 3, i64 %t1118, i64 %t1119, i64 %t888, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1125
else307:
  %t1126 = load i64, ptr @.sym.slot.14
  %t1127 = icmp eq i64 %t1126, 0
  br i1 %t1127, label %intern310, label %interned311
intern310:
  %t1128 = call i64 @rt_intern(ptr @.str.sym.13)
  store i64 %t1128, ptr @.sym.slot.14
  br label %interned311
interned311:
  %t1129 = phi i64 [ %t1126, %else307 ], [ %t1128, %intern310 ]
  %t1130 = load i64, ptr @"emit.internal:rd-token-at"
  %t1131 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1130, i64 3, i64 %a0, i64 %a1, i64 %t888, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1132 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1132)
  %t1133 = and i64 %t1132, -8
  %t1134 = inttoptr i64 %t1133 to ptr
  %t1135 = load i64, ptr %t1134
  %t1136 = inttoptr i64 %t1135 to ptr
  %t1137 = musttail call fastcc i64 %t1136(i64 %t1132, i64 3, i64 %t1129, i64 %t1086, i64 %t1131, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1137
}

define fastcc i64 @"emit.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1141 = icmp eq i64 %argc, 1
  br i1 %t1141, label %argok313, label %arityerr312
arityerr312:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok313:
  %t1142 = call i64 @rt_string_length(i64 %a0)
  %t1143 = load i64, ptr @"emit.internal:rd-state"
  %t1144 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1143, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1145 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1146 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1145, i64 4, i64 %a0, i64 %t1142, i64 0, i64 %t1144, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1147 = load i64, ptr @"emit.internal:rd-datum"
  %t1148 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1147, i64 4, i64 %a0, i64 %t1142, i64 %t1146, i64 %t1144, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1149 = load i64, ptr @"emit.internal:rd-finish"
  %t1150 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1149, i64 2, i64 %t1144, i64 %t1148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1151 = call i64 @rt_cdr(i64 %t1150)
  %t1152 = load i64, ptr @"emit.internal:rd-fail?"
  %t1153 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1152, i64 1, i64 %t1151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1154 = icmp ne i64 %t1153, 1
  br i1 %t1154, label %then314, label %else315
then314:
  %t1155 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1155)
  %t1156 = and i64 %t1155, -8
  %t1157 = inttoptr i64 %t1156 to ptr
  %t1158 = load i64, ptr %t1157
  %t1159 = inttoptr i64 %t1158 to ptr
  %t1160 = musttail call fastcc i64 %t1159(i64 %t1155, i64 4, i64 %a0, i64 %t1142, i64 %t1150, i64 1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1160
else315:
  %t1161 = call i64 @rt_car(i64 %t1150)
  ret i64 %t1161
}

define fastcc i64 @"emit.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1165 = icmp eq i64 %argc, 1
  br i1 %t1165, label %argok317, label %arityerr316
arityerr316:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok317:
  %t1166 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1166)
  %t1167 = and i64 %t1166, -8
  %t1168 = inttoptr i64 %t1167 to ptr
  %t1169 = load i64, ptr %t1168
  %t1170 = inttoptr i64 %t1169 to ptr
  %t1171 = musttail call fastcc i64 %t1170(i64 %t1166, i64 3, i64 %a0, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1171
}

define fastcc i64 @"emit.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1175 = icmp eq i64 %argc, 1
  br i1 %t1175, label %argok319, label %arityerr318
arityerr318:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.135)
  unreachable
argok319:
  %t1176 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1176)
  %t1177 = and i64 %t1176, -8
  %t1178 = inttoptr i64 %t1177 to ptr
  %t1179 = load i64, ptr %t1178
  %t1180 = inttoptr i64 %t1179 to ptr
  %t1181 = musttail call fastcc i64 %t1180(i64 %t1176, i64 3, i64 %a0, i64 257, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1181
}

define fastcc i64 @"emit.base:code:read-all-from-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1185 = icmp eq i64 %argc, 2
  br i1 %t1185, label %argok321, label %arityerr320
arityerr320:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.137)
  unreachable
argok321:
  %t1186 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1186)
  %t1187 = and i64 %t1186, -8
  %t1188 = inttoptr i64 %t1187 to ptr
  %t1189 = load i64, ptr %t1188
  %t1190 = inttoptr i64 %t1189 to ptr
  %t1191 = musttail call fastcc i64 %t1190(i64 %t1186, i64 3, i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1191
}

define fastcc i64 @"emit.base:code:read-all-from-source-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1195 = icmp eq i64 %argc, 2
  br i1 %t1195, label %argok323, label %arityerr322
arityerr322:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.139)
  unreachable
argok323:
  %t1196 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1196)
  %t1197 = and i64 %t1196, -8
  %t1198 = inttoptr i64 %t1197 to ptr
  %t1199 = load i64, ptr %t1198
  %t1200 = inttoptr i64 %t1199 to ptr
  %t1201 = musttail call fastcc i64 %t1200(i64 %t1196, i64 3, i64 %a0, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1201
}

define fastcc i64 @"emit.base:code_283"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1205 = icmp eq i64 %argc, 2
  br i1 %t1205, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.141)
  unreachable
argok325:
  %t1206 = load i64, ptr @"emit.internal:rd-fail?"
  %t1207 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1206, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1208 = icmp ne i64 %t1207, 1
  br i1 %t1208, label %then326, label %else327
then326:
  %t1209 = and i64 %self, -8
  %t1210 = inttoptr i64 %t1209 to ptr
  %t1211 = getelementptr i64, ptr %t1210, i64 1
  %t1212 = load i64, ptr %t1211
  %t1213 = and i64 %self, -8
  %t1214 = inttoptr i64 %t1213 to ptr
  %t1215 = getelementptr i64, ptr %t1214, i64 2
  %t1216 = load i64, ptr %t1215
  %t1217 = load i64, ptr @.sym.slot.80
  %t1218 = icmp eq i64 %t1217, 0
  br i1 %t1218, label %intern328, label %interned329
intern328:
  %t1219 = call i64 @rt_intern(ptr @.str.sym.79)
  store i64 %t1219, ptr @.sym.slot.80
  br label %interned329
interned329:
  %t1220 = phi i64 [ %t1217, %then326 ], [ %t1219, %intern328 ]
  %t1221 = call i64 @rt_cons(i64 %t1220, i64 %a0)
  %t1222 = and i64 %self, -8
  %t1223 = inttoptr i64 %t1222 to ptr
  %t1224 = getelementptr i64, ptr %t1223, i64 3
  %t1225 = load i64, ptr %t1224
  %t1226 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1226)
  %t1227 = and i64 %t1226, -8
  %t1228 = inttoptr i64 %t1227 to ptr
  %t1229 = load i64, ptr %t1228
  %t1230 = inttoptr i64 %t1229 to ptr
  %t1231 = musttail call fastcc i64 %t1230(i64 %t1226, i64 4, i64 %t1212, i64 %t1216, i64 %t1221, i64 %t1225, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1231
else327:
  %t1232 = and i64 %self, -8
  %t1233 = inttoptr i64 %t1232 to ptr
  %t1234 = getelementptr i64, ptr %t1233, i64 2
  %t1235 = load i64, ptr %t1234
  %t1236 = or i64 %a0, %t1235
  %t1237 = and i64 %t1236, 7
  %t1238 = icmp eq i64 %t1237, 0
  br i1 %t1238, label %fixfast330, label %fixslow331
fixfast330:
  %t1239 = icmp slt i64 %a0, %t1235
  %t1240 = select i1 %t1239, i64 257, i64 1
  br label %fixmerge332
fixslow331:
  %t1241 = call i64 @rt_lt(i64 %a0, i64 %t1235)
  br label %fixmerge332
fixmerge332:
  %t1242 = phi i64 [ %t1240, %fixfast330 ], [ %t1241, %fixslow331 ]
  %t1243 = icmp ne i64 %t1242, 1
  br i1 %t1243, label %then333, label %else334
then333:
  %t1244 = and i64 %self, -8
  %t1245 = inttoptr i64 %t1244 to ptr
  %t1246 = getelementptr i64, ptr %t1245, i64 4
  %t1247 = load i64, ptr %t1246
  %t1248 = load i64, ptr @"emit.internal:rd-state-child"
  %t1249 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t1248, i64 1, i64 %t1247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1250 = and i64 %self, -8
  %t1251 = inttoptr i64 %t1250 to ptr
  %t1252 = getelementptr i64, ptr %t1251, i64 1
  %t1253 = load i64, ptr %t1252
  %t1254 = and i64 %self, -8
  %t1255 = inttoptr i64 %t1254 to ptr
  %t1256 = getelementptr i64, ptr %t1255, i64 2
  %t1257 = load i64, ptr %t1256
  %t1258 = load i64, ptr @"emit.internal:rd-datum"
  %t1259 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1258, i64 4, i64 %t1253, i64 %t1257, i64 %a0, i64 %t1249, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1260 = load i64, ptr @"emit.internal:rd-finish"
  %t1261 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1260, i64 2, i64 %t1249, i64 %t1259, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1262 = call i64 @rt_cdr(i64 %t1261)
  %t1263 = load i64, ptr @"emit.internal:rd-fail?"
  %t1264 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1263, i64 1, i64 %t1262, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1265 = icmp ne i64 %t1264, 1
  br i1 %t1265, label %then335, label %else336
then335:
  %t1266 = and i64 %self, -8
  %t1267 = inttoptr i64 %t1266 to ptr
  %t1268 = getelementptr i64, ptr %t1267, i64 1
  %t1269 = load i64, ptr %t1268
  %t1270 = and i64 %self, -8
  %t1271 = inttoptr i64 %t1270 to ptr
  %t1272 = getelementptr i64, ptr %t1271, i64 2
  %t1273 = load i64, ptr %t1272
  %t1274 = and i64 %self, -8
  %t1275 = inttoptr i64 %t1274 to ptr
  %t1276 = getelementptr i64, ptr %t1275, i64 3
  %t1277 = load i64, ptr %t1276
  %t1278 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1278)
  %t1279 = and i64 %t1278, -8
  %t1280 = inttoptr i64 %t1279 to ptr
  %t1281 = load i64, ptr %t1280
  %t1282 = inttoptr i64 %t1281 to ptr
  %t1283 = musttail call fastcc i64 %t1282(i64 %t1278, i64 4, i64 %t1269, i64 %t1273, i64 %t1261, i64 %t1277, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1283
else336:
  %t1284 = and i64 %self, -8
  %t1285 = inttoptr i64 %t1284 to ptr
  %t1286 = getelementptr i64, ptr %t1285, i64 1
  %t1287 = load i64, ptr %t1286
  %t1288 = and i64 %self, -8
  %t1289 = inttoptr i64 %t1288 to ptr
  %t1290 = getelementptr i64, ptr %t1289, i64 2
  %t1291 = load i64, ptr %t1290
  %t1292 = call i64 @rt_cdr(i64 %t1261)
  %t1293 = and i64 %self, -8
  %t1294 = inttoptr i64 %t1293 to ptr
  %t1295 = getelementptr i64, ptr %t1294, i64 4
  %t1296 = load i64, ptr %t1295
  %t1297 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1298 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1297, i64 4, i64 %t1287, i64 %t1291, i64 %t1292, i64 %t1296, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1299 = call i64 @rt_car(i64 %t1261)
  %t1300 = call i64 @rt_cons(i64 %t1299, i64 %a1)
  %t1301 = musttail call fastcc i64 @"emit.base:code_283"(i64 %self, i64 2, i64 %t1298, i64 %t1300, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1301
else334:
  %t1302 = load i64, ptr @"scheme.base:reverse"
  %t1303 = musttail call fastcc i64 @"scheme.base:code:reverse"(i64 %t1302, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1303
}

define fastcc i64 @"emit.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1304 = icmp eq i64 %argc, 3
  br i1 %t1304, label %argok338, label %arityerr337
arityerr337:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.143)
  unreachable
argok338:
  %t1305 = call i64 @rt_string_length(i64 %a0)
  %t1306 = load i64, ptr @"emit.internal:rd-state"
  %t1307 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1306, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1308 = call ptr @rt_alloc_words(i64 6)
  %t1309 = ptrtoint ptr %t1308 to i64
  store i64 ptrtoint (ptr @"emit.base:code_283" to i64), ptr %t1308
  %t1310 = or i64 %t1309, 4
  %t1311 = getelementptr i64, ptr %t1308, i64 1
  store i64 %a0, ptr %t1311
  %t1312 = getelementptr i64, ptr %t1308, i64 2
  store i64 %t1305, ptr %t1312
  %t1313 = getelementptr i64, ptr %t1308, i64 3
  store i64 %a2, ptr %t1313
  %t1314 = getelementptr i64, ptr %t1308, i64 4
  store i64 %t1307, ptr %t1314
  %t1315 = getelementptr i64, ptr %t1308, i64 5
  store i64 %t1310, ptr %t1315
  %t1316 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1317 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1316, i64 4, i64 %a0, i64 %t1305, i64 0, i64 %t1307, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1318 = musttail call fastcc i64 @"emit.base:code_283"(i64 %t1310, i64 2, i64 %t1317, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1318
}

define fastcc i64 @"emit.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1322 = icmp eq i64 %argc, 1
  br i1 %t1322, label %argok340, label %arityerr339
arityerr339:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.145)
  unreachable
argok340:
  %t1323 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t1323
}

define i64 @"emit.base:__init_1"() {
entry:
  %t17 = ptrtoint ptr @"clo.emit.base:code:fold-left" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root(i64 %t18)
  store i64 %t19, ptr @"emit.base:fold-left"
  ret i64 17
}

define i64 @"emit.base:__init_2"() {
entry:
  %t37 = ptrtoint ptr @"clo.emit.base:code:andmap" to i64
  %t38 = or i64 %t37, 4
  %t39 = call i64 @rt_root(i64 %t38)
  store i64 %t39, ptr @"emit.base:andmap"
  ret i64 17
}

define i64 @"emit.base:__init_3"() {
entry:
  %t57 = ptrtoint ptr @"clo.emit.base:code:memp" to i64
  %t58 = or i64 %t57, 4
  %t59 = call i64 @rt_root(i64 %t58)
  store i64 %t59, ptr @"emit.base:memp"
  ret i64 17
}

define i64 @"emit.base:__init_4"() {
entry:
  %t81 = ptrtoint ptr @"clo.emit.base:code:list-head" to i64
  %t82 = or i64 %t81, 4
  %t83 = call i64 @rt_root(i64 %t82)
  store i64 %t83, ptr @"emit.base:list-head"
  ret i64 17
}

define i64 @"emit.base:__init_5"() {
entry:
  %t99 = ptrtoint ptr @"clo.emit.base:code:%raise-kinded" to i64
  %t100 = or i64 %t99, 4
  %t101 = call i64 @rt_root(i64 %t100)
  store i64 %t101, ptr @"emit.base:%raise-kinded"
  ret i64 17
}

define i64 @"emit.base:__init_6"() {
entry:
  %t132 = ptrtoint ptr @"clo.emit.base:code:%read-error" to i64
  %t133 = or i64 %t132, 4
  %t134 = call i64 @rt_root(i64 %t133)
  store i64 %t134, ptr @"emit.base:%read-error"
  ret i64 17
}

define i64 @"emit.base:__init_7"() {
entry:
  %t196 = ptrtoint ptr @"clo.emit.base:code:with-parameters" to i64
  %t197 = or i64 %t196, 4
  %t198 = call i64 @rt_root(i64 %t197)
  store i64 %t198, ptr @"emit.base:with-parameters"
  ret i64 17
}

define i64 @"emit.base:__init_8"() {
entry:
  %t199 = call i64 @rt_root(i64 64)
  store i64 %t199, ptr @"emit.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_9"() {
entry:
  %t200 = call i64 @rt_root(i64 24)
  store i64 %t200, ptr @"emit.base:%ht-load-factor"
  ret i64 17
}

define i64 @"emit.base:__init_10"() {
entry:
  %t207 = ptrtoint ptr @"clo.emit.base:code:make-hash-table" to i64
  %t208 = or i64 %t207, 4
  %t209 = call i64 @rt_root(i64 %t208)
  store i64 %t209, ptr @"emit.base:make-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_11"() {
entry:
  %t216 = ptrtoint ptr @"clo.emit.base:code:make-eq-hash-table" to i64
  %t217 = or i64 %t216, 4
  %t218 = call i64 @rt_root(i64 %t217)
  store i64 %t218, ptr @"emit.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_12"() {
entry:
  %t221 = ptrtoint ptr @"clo.emit.base:code:hash-table?" to i64
  %t222 = or i64 %t221, 4
  %t223 = call i64 @rt_root(i64 %t222)
  store i64 %t223, ptr @"emit.base:hash-table?"
  ret i64 17
}

define i64 @"emit.base:__init_13"() {
entry:
  %t227 = ptrtoint ptr @"clo.emit.base:code:%ht-count" to i64
  %t228 = or i64 %t227, 4
  %t229 = call i64 @rt_root(i64 %t228)
  store i64 %t229, ptr @"emit.base:%ht-count"
  ret i64 17
}

define i64 @"emit.base:__init_14"() {
entry:
  %t233 = ptrtoint ptr @"clo.emit.base:code:%ht-buckets" to i64
  %t234 = or i64 %t233, 4
  %t235 = call i64 @rt_root(i64 %t234)
  store i64 %t235, ptr @"emit.base:%ht-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_15"() {
entry:
  %t239 = ptrtoint ptr @"clo.emit.base:code:%ht-identity?" to i64
  %t240 = or i64 %t239, 4
  %t241 = call i64 @rt_root(i64 %t240)
  store i64 %t241, ptr @"emit.base:%ht-identity?"
  ret i64 17
}

define i64 @"emit.base:__init_16"() {
entry:
  %t245 = ptrtoint ptr @"clo.emit.base:code:%ht-set-count!" to i64
  %t246 = or i64 %t245, 4
  %t247 = call i64 @rt_root(i64 %t246)
  store i64 %t247, ptr @"emit.base:%ht-set-count!"
  ret i64 17
}

define i64 @"emit.base:__init_17"() {
entry:
  %t251 = ptrtoint ptr @"clo.emit.base:code:%ht-set-buckets!" to i64
  %t252 = or i64 %t251, 4
  %t253 = call i64 @rt_root(i64 %t252)
  store i64 %t253, ptr @"emit.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"emit.base:__init_18"() {
entry:
  %t264 = ptrtoint ptr @"clo.emit.base:code:%ht-hash" to i64
  %t265 = or i64 %t264, 4
  %t266 = call i64 @rt_root(i64 %t265)
  store i64 %t266, ptr @"emit.base:%ht-hash"
  ret i64 17
}

define i64 @"emit.base:__init_19"() {
entry:
  %t277 = ptrtoint ptr @"clo.emit.base:code:%ht-key=?" to i64
  %t278 = or i64 %t277, 4
  %t279 = call i64 @rt_root(i64 %t278)
  store i64 %t279, ptr @"emit.base:%ht-key=?"
  ret i64 17
}

define i64 @"emit.base:__init_20"() {
entry:
  %t288 = ptrtoint ptr @"clo.emit.base:code:%ht-index" to i64
  %t289 = or i64 %t288, 4
  %t290 = call i64 @rt_root(i64 %t289)
  store i64 %t290, ptr @"emit.base:%ht-index"
  ret i64 17
}

define i64 @"emit.base:__init_21"() {
entry:
  %t311 = ptrtoint ptr @"clo.emit.base:code:%ht-assoc" to i64
  %t312 = or i64 %t311, 4
  %t313 = call i64 @rt_root(i64 %t312)
  store i64 %t313, ptr @"emit.base:%ht-assoc"
  ret i64 17
}

define i64 @"emit.base:__init_22"() {
entry:
  %t336 = ptrtoint ptr @"clo.emit.base:code:%ht-remove" to i64
  %t337 = or i64 %t336, 4
  %t338 = call i64 @rt_root(i64 %t337)
  store i64 %t338, ptr @"emit.base:%ht-remove"
  ret i64 17
}

define i64 @"emit.base:__init_23"() {
entry:
  %t362 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref/default" to i64
  %t363 = or i64 %t362, 4
  %t364 = call i64 @rt_root(i64 %t363)
  store i64 %t364, ptr @"emit.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"emit.base:__init_24"() {
entry:
  %t387 = ptrtoint ptr @"clo.emit.base:code:hash-table-contains?" to i64
  %t388 = or i64 %t387, 4
  %t389 = call i64 @rt_root(i64 %t388)
  store i64 %t389, ptr @"emit.base:hash-table-contains?"
  ret i64 17
}

define i64 @"emit.base:__init_25"() {
entry:
  %t416 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref" to i64
  %t417 = or i64 %t416, 4
  %t418 = call i64 @rt_root(i64 %t417)
  store i64 %t418, ptr @"emit.base:hash-table-ref"
  ret i64 17
}

define i64 @"emit.base:__init_26"() {
entry:
  %t502 = ptrtoint ptr @"clo.emit.base:code:hash-table-set!" to i64
  %t503 = or i64 %t502, 4
  %t504 = call i64 @rt_root(i64 %t503)
  store i64 %t504, ptr @"emit.base:hash-table-set!"
  ret i64 17
}

define i64 @"emit.base:__init_27"() {
entry:
  %t554 = ptrtoint ptr @"clo.emit.base:code:hash-table-delete!" to i64
  %t555 = or i64 %t554, 4
  %t556 = call i64 @rt_root(i64 %t555)
  store i64 %t556, ptr @"emit.base:hash-table-delete!"
  ret i64 17
}

define i64 @"emit.base:__init_28"() {
entry:
  %t670 = ptrtoint ptr @"clo.emit.base:code:%ht-grow!" to i64
  %t671 = or i64 %t670, 4
  %t672 = call i64 @rt_root(i64 %t671)
  store i64 %t672, ptr @"emit.base:%ht-grow!"
  ret i64 17
}

define i64 @"emit.base:__init_29"() {
entry:
  %t680 = ptrtoint ptr @"clo.emit.base:code:hash-table-size" to i64
  %t681 = or i64 %t680, 4
  %t682 = call i64 @rt_root(i64 %t681)
  store i64 %t682, ptr @"emit.base:hash-table-size"
  ret i64 17
}

define i64 @"emit.base:__init_30"() {
entry:
  %t699 = ptrtoint ptr @"clo.emit.base:code:%ht-fold-buckets" to i64
  %t700 = or i64 %t699, 4
  %t701 = call i64 @rt_root(i64 %t700)
  store i64 %t701, ptr @"emit.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_31"() {
entry:
  %t749 = ptrtoint ptr @"clo.emit.base:code:hash-table->alist" to i64
  %t750 = or i64 %t749, 4
  %t751 = call i64 @rt_root(i64 %t750)
  store i64 %t751, ptr @"emit.base:hash-table->alist"
  ret i64 17
}

define i64 @"emit.base:__init_32"() {
entry:
  %t765 = ptrtoint ptr @"clo.emit.base:code:hash-table-keys" to i64
  %t766 = or i64 %t765, 4
  %t767 = call i64 @rt_root(i64 %t766)
  store i64 %t767, ptr @"emit.base:hash-table-keys"
  ret i64 17
}

define i64 @"emit.base:__init_33"() {
entry:
  %t781 = ptrtoint ptr @"clo.emit.base:code:hash-table-values" to i64
  %t782 = or i64 %t781, 4
  %t783 = call i64 @rt_root(i64 %t782)
  store i64 %t783, ptr @"emit.base:hash-table-values"
  ret i64 17
}

define i64 @"emit.base:__init_34"() {
entry:
  %t1138 = ptrtoint ptr @"clo.emit.base:code:rd-report" to i64
  %t1139 = or i64 %t1138, 4
  %t1140 = call i64 @rt_root(i64 %t1139)
  store i64 %t1140, ptr @"emit.base:rd-report"
  ret i64 17
}

define i64 @"emit.base:__init_35"() {
entry:
  %t1162 = ptrtoint ptr @"clo.emit.base:code:read-from-string" to i64
  %t1163 = or i64 %t1162, 4
  %t1164 = call i64 @rt_root(i64 %t1163)
  store i64 %t1164, ptr @"emit.base:read-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_36"() {
entry:
  %t1172 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string" to i64
  %t1173 = or i64 %t1172, 4
  %t1174 = call i64 @rt_root(i64 %t1173)
  store i64 %t1174, ptr @"emit.base:read-all-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_37"() {
entry:
  %t1182 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string-ci" to i64
  %t1183 = or i64 %t1182, 4
  %t1184 = call i64 @rt_root(i64 %t1183)
  store i64 %t1184, ptr @"emit.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"emit.base:__init_38"() {
entry:
  %t1192 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source" to i64
  %t1193 = or i64 %t1192, 4
  %t1194 = call i64 @rt_root(i64 %t1193)
  store i64 %t1194, ptr @"emit.base:read-all-from-source"
  ret i64 17
}

define i64 @"emit.base:__init_39"() {
entry:
  %t1202 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source-ci" to i64
  %t1203 = or i64 %t1202, 4
  %t1204 = call i64 @rt_root(i64 %t1203)
  store i64 %t1204, ptr @"emit.base:read-all-from-source-ci"
  ret i64 17
}

define i64 @"emit.base:__init_40"() {
entry:
  %t1319 = ptrtoint ptr @"clo.emit.base:code:rd-all" to i64
  %t1320 = or i64 %t1319, 4
  %t1321 = call i64 @rt_root(i64 %t1320)
  store i64 %t1321, ptr @"emit.base:rd-all"
  ret i64 17
}

define i64 @"emit.base:__init_41"() {
entry:
  %t1324 = ptrtoint ptr @"clo.emit.base:code:port-closed?" to i64
  %t1325 = or i64 %t1324, 4
  %t1326 = call i64 @rt_root(i64 %t1325)
  store i64 %t1326, ptr @"emit.base:port-closed?"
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

