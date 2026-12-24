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
declare i64 @rt_port_write_u8(i64, i64)
declare i64 @rt_port_write_bytes(i64, i64, i64, i64)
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
declare i64 @rt_string_append_list(i64)
declare i64 @rt_mutable_p(i64)
declare i64 @rt_freeze(i64)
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
declare i64 @rt_stdin_refill(i64)
declare i64 @rt_stdin_drop(i64)
declare i64 @rt_stdin_ready()
declare i64 @rt_file_source_open(i64, i64)
declare i64 @rt_input_refill(i64)
declare i64 @rt_input_drop(i64, i64)
declare i64 @rt_input_ready(i64)
declare i64 @rt_input_close(i64)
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
declare i64 @rt_root_slot(ptr, i64)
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
@.str.obj.11 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 2, i64 2, ptr @.str.lit.10, ptr null }, align 8
@"clo.emit.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%raise-kinded" to i64)], align 8
@.str.proc.12 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@.str.sym.14 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.15 = private global i64 0, align 8
@"clo.emit.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%read-error" to i64)], align 8
@"clo.emit.base:code_82" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_82" to i64)], align 8
@"clo.emit.base:code_86" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_86" to i64)], align 8
@.str.proc.16 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.emit.base:code_78" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_78" to i64)], align 8
@"clo.emit.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:with-parameters" to i64)], align 8
@.str.proc.18 = private unnamed_addr constant [16 x i8] c"make-hash-table\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@"clo.emit.base:code:make-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-hash-table" to i64)], align 8
@.str.proc.20 = private unnamed_addr constant [19 x i8] c"make-eq-hash-table\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@"clo.emit.base:code:make-eq-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-eq-hash-table" to i64)], align 8
@.str.proc.22 = private unnamed_addr constant [12 x i8] c"hash-table?\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@"clo.emit.base:code:hash-table?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table?" to i64)], align 8
@.str.proc.24 = private unnamed_addr constant [10 x i8] c"%ht-count\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@"clo.emit.base:code:%ht-count" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-count" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [12 x i8] c"%ht-buckets\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.emit.base:code:%ht-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-buckets" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [14 x i8] c"%ht-identity?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.emit.base:code:%ht-identity?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-identity?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [15 x i8] c"%ht-set-count!\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-count!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-count!" to i64)], align 8
@.str.proc.32 = private unnamed_addr constant [17 x i8] c"%ht-set-buckets!\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-buckets!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-buckets!" to i64)], align 8
@.str.proc.34 = private unnamed_addr constant [9 x i8] c"%ht-hash\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@"clo.emit.base:code:%ht-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-hash" to i64)], align 8
@.str.proc.36 = private unnamed_addr constant [10 x i8] c"%ht-key=?\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@"clo.emit.base:code:%ht-key=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-key=?" to i64)], align 8
@.str.proc.38 = private unnamed_addr constant [10 x i8] c"%ht-index\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@"clo.emit.base:code:%ht-index" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-index" to i64)], align 8
@.str.proc.40 = private unnamed_addr constant [10 x i8] c"%ht-assoc\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@"clo.emit.base:code:%ht-assoc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-assoc" to i64)], align 8
@.str.proc.42 = private unnamed_addr constant [11 x i8] c"%ht-remove\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@"clo.emit.base:code:%ht-remove" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-remove" to i64)], align 8
@.str.proc.44 = private unnamed_addr constant [23 x i8] c"hash-table-ref/default\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-ref/default" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref/default" to i64)], align 8
@.str.proc.46 = private unnamed_addr constant [21 x i8] c"hash-table-contains?\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-contains?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-contains?" to i64)], align 8
@.str.proc.48 = private unnamed_addr constant [15 x i8] c"hash-table-ref\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@.str.lit.50 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.obj.51 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.50, ptr null }, align 8
@"clo.emit.base:code:hash-table-ref" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [16 x i8] c"hash-table-set!\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-set!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-set!" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [19 x i8] c"hash-table-delete!\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-delete!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-delete!" to i64)], align 8
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"bloop\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@.str.proc.58 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@.str.proc.60 = private unnamed_addr constant [10 x i8] c"%ht-grow!\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@"clo.emit.base:code:%ht-grow!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-grow!" to i64)], align 8
@.str.proc.62 = private unnamed_addr constant [16 x i8] c"hash-table-size\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-size" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-size" to i64)], align 8
@.str.proc.64 = private unnamed_addr constant [17 x i8] c"%ht-fold-buckets\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@"clo.emit.base:code:%ht-fold-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-fold-buckets" to i64)], align 8
@.str.proc.66 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@.str.proc.68 = private unnamed_addr constant [18 x i8] c"hash-table->alist\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@"clo.emit.base:code:hash-table->alist" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table->alist" to i64)], align 8
@.str.proc.70 = private unnamed_addr constant [16 x i8] c"hash-table-keys\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@"clo.emit.base:code_192" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_192" to i64)], align 8
@"clo.emit.base:code:hash-table-keys" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-keys" to i64)], align 8
@.str.proc.72 = private unnamed_addr constant [18 x i8] c"hash-table-values\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@"clo.emit.base:code_197" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_197" to i64)], align 8
@"clo.emit.base:code:hash-table-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-values" to i64)], align 8
@.str.proc.74 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@.str.lit.76 = private unnamed_addr constant [2 x i8] c":\00"
@.str.obj.77 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.76, ptr null }, align 8
@.str.lit.78 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.obj.79 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 8, i64 8, ptr @.str.lit.78, ptr null }, align 8
@.str.proc.80 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@.str.sym.82 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.83 = private global i64 0, align 8
@.str.lit.84 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.obj.85 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.84, ptr null }, align 8
@.str.lit.86 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.obj.87 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.86, ptr null }, align 8
@.str.sym.88 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.89 = private global i64 0, align 8
@.str.lit.90 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.obj.91 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.90, ptr null }, align 8
@.str.sym.92 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.93 = private global i64 0, align 8
@.str.lit.94 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.obj.95 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.94, ptr null }, align 8
@.str.lit.96 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.obj.97 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.96, ptr null }, align 8
@.str.lit.98 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.obj.99 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 15, i64 15, ptr @.str.lit.98, ptr null }, align 8
@.str.lit.100 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.obj.101 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.100, ptr null }, align 8
@.str.lit.102 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.obj.103 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.102, ptr null }, align 8
@.str.sym.104 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.105 = private global i64 0, align 8
@.str.lit.106 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.obj.107 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.106, ptr null }, align 8
@.str.sym.108 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.109 = private global i64 0, align 8
@.str.lit.110 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.obj.111 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 22, i64 22, ptr @.str.lit.110, ptr null }, align 8
@.str.sym.112 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.113 = private global i64 0, align 8
@.str.lit.114 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.obj.115 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.114, ptr null }, align 8
@.str.sym.116 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.117 = private global i64 0, align 8
@.str.lit.118 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.obj.119 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.118, ptr null }, align 8
@.str.sym.120 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.121 = private global i64 0, align 8
@.str.lit.122 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.obj.123 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 47, i64 47, ptr @.str.lit.122, ptr null }, align 8
@.str.sym.124 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.125 = private global i64 0, align 8
@.str.lit.126 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.obj.127 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 55, i64 55, ptr @.str.lit.126, ptr null }, align 8
@.str.sym.128 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.129 = private global i64 0, align 8
@.str.lit.130 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.obj.131 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.130, ptr null }, align 8
@.str.sym.132 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.133 = private global i64 0, align 8
@.str.lit.134 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.obj.135 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.134, ptr null }, align 8
@.str.lit.136 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.obj.137 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.136, ptr null }, align 8
@.str.sym.138 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.139 = private global i64 0, align 8
@.str.lit.140 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.obj.141 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.140, ptr null }, align 8
@.str.sym.142 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.143 = private global i64 0, align 8
@.str.lit.144 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.obj.145 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 56, i64 56, ptr @.str.lit.144, ptr null }, align 8
@.str.lit.146 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.obj.147 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.146, ptr null }, align 8
@.str.lit.148 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.obj.149 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.148, ptr null }, align 8
@"clo.emit.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-report" to i64)], align 8
@.str.proc.150 = private unnamed_addr constant [17 x i8] c"read-from-string\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@"clo.emit.base:code:read-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-from-string" to i64)], align 8
@.str.proc.152 = private unnamed_addr constant [21 x i8] c"read-all-from-string\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string" to i64)], align 8
@.str.proc.154 = private unnamed_addr constant [24 x i8] c"read-all-from-string-ci\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string-ci" to i64)], align 8
@.str.proc.156 = private unnamed_addr constant [21 x i8] c"read-all-from-source\00"
@.proc.157 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.156, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source" to i64)], align 8
@.str.proc.158 = private unnamed_addr constant [24 x i8] c"read-all-from-source-ci\00"
@.proc.159 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.158, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source-ci" to i64)], align 8
@.str.proc.160 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.161 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.160, ptr null, i64 0 }
@.str.proc.162 = private unnamed_addr constant [7 x i8] c"rd-all\00"
@.proc.163 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.162, ptr null, i64 0 }
@"clo.emit.base:code:rd-all" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-all" to i64)], align 8
@.str.proc.164 = private unnamed_addr constant [13 x i8] c"port-closed?\00"
@.proc.165 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.164, ptr null, i64 0 }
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
@"emit.internal:rd-set-more!" = external global i64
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
declare fastcc i64 @"emit.internal:code:rd-set-more!"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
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
  %t91 = ptrtoint ptr @.str.obj.11 to i64
  %t92 = or i64 %t91, 7
  %t93 = call i64 @rt_car(i64 %a2)
  %t94 = call i64 @rt_string_append(i64 %t92, i64 %t93)
  %t95 = call i64 @rt_string_append(i64 %t90, i64 %t94)
  %t96 = call i64 @rt_cdr(i64 %a2)
  %t97 = call i64 @rt_make_error_object_kind(i64 %t95, i64 %t96, i64 %a0)
  %t98 = load i64, ptr @"scheme.base:raise"
  %t99 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t98, i64 1, i64 %t97, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t99
}

define fastcc i64 @"emit.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t103 = icmp sge i64 %argc, 1
  br i1 %t103, label %argok29, label %arityerr28
arityerr28:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok29:
  %t104 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t104
  %t105 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t105
  %t106 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t106
  %t107 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t107
  %t108 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t108
  %t109 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t109
  %t110 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t110
  %t111 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t111
  %t112 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t113 = load i64, ptr @.sym.slot.15
  %t114 = icmp eq i64 %t113, 0
  br i1 %t114, label %intern30, label %interned31
intern30:
  %t115 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t115, ptr @.sym.slot.15
  br label %interned31
interned31:
  %t116 = phi i64 [ %t113, %argok29 ], [ %t115, %intern30 ]
  %t117 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t117)
  %t118 = and i64 %t117, -8
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = load i64, ptr %t119
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = musttail call fastcc i64 %t121(i64 %t117, i64 3, i64 %t116, i64 %a0, i64 %t112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t122
}

define fastcc i64 @"min-entry:$emit.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t123 = load i64, ptr @.sym.slot.15
  %t124 = icmp eq i64 %t123, 0
  br i1 %t124, label %intern32, label %interned33
intern32:
  %t125 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t125, ptr @.sym.slot.15
  br label %interned33
interned33:
  %t126 = phi i64 [ %t123, %entry ], [ %t125, %intern32 ]
  %t127 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t127)
  %t128 = and i64 %t127, -8
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = load i64, ptr %t129
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = musttail call fastcc i64 %t131(i64 %t127, i64 3, i64 %t126, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t132
}

define fastcc i64 @"emit.base:code_78"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t136 = icmp eq i64 %argc, 1
  br i1 %t136, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok35:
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
  br i1 %t142, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok37:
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
  br i1 %t148, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok39:
  %t149 = ptrtoint ptr @"clo.emit.base:code_82" to i64
  %t150 = or i64 %t149, 4
  %t151 = and i64 %self, -8
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 1
  %t154 = load i64, ptr %t153
  %t155 = and i64 %self, -8
  %t156 = inttoptr i64 %t155 to ptr
  %t157 = getelementptr i64, ptr %t156, i64 2
  %t158 = load i64, ptr %t157
  %t159 = load i64, ptr @"scheme.base:for-each"
  %t160 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t159, i64 3, i64 %t150, i64 %t154, i64 %t158, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t160
}

define fastcc i64 @"emit.base:code_86"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t161 = icmp eq i64 %argc, 2
  br i1 %t161, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok41:
  call void @rt_check_callable(i64 %a0)
  %t162 = and i64 %a0, -8
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = load i64, ptr %t163
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = musttail call fastcc i64 %t165(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t166
}

define fastcc i64 @"emit.base:code_84"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t167 = icmp eq i64 %argc, 0
  br i1 %t167, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok43:
  %t168 = ptrtoint ptr @"clo.emit.base:code_86" to i64
  %t169 = or i64 %t168, 4
  %t170 = and i64 %self, -8
  %t171 = inttoptr i64 %t170 to ptr
  %t172 = getelementptr i64, ptr %t171, i64 1
  %t173 = load i64, ptr %t172
  %t174 = and i64 %self, -8
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr i64, ptr %t175, i64 2
  %t177 = load i64, ptr %t176
  %t178 = load i64, ptr @"scheme.base:for-each"
  %t179 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t178, i64 3, i64 %t169, i64 %t173, i64 %t177, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t179
}

define fastcc i64 @"emit.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t180 = icmp eq i64 %argc, 3
  br i1 %t180, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.17)
  unreachable
argok45:
  %t181 = ptrtoint ptr @"clo.emit.base:code_78" to i64
  %t182 = or i64 %t181, 4
  %t183 = load i64, ptr @"scheme.base:map"
  %t184 = call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t183, i64 2, i64 %t182, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t185 = call ptr @rt_alloc_words(i64 3)
  %t186 = ptrtoint ptr %t185 to i64
  store i64 ptrtoint (ptr @"emit.base:code_80" to i64), ptr %t185
  %t187 = getelementptr i64, ptr %t185, i64 1
  store i64 %a0, ptr %t187
  %t188 = getelementptr i64, ptr %t185, i64 2
  store i64 %a1, ptr %t188
  %t189 = or i64 %t186, 4
  %t190 = call ptr @rt_alloc_words(i64 3)
  %t191 = ptrtoint ptr %t190 to i64
  store i64 ptrtoint (ptr @"emit.base:code_84" to i64), ptr %t190
  %t192 = getelementptr i64, ptr %t190, i64 1
  store i64 %a0, ptr %t192
  %t193 = getelementptr i64, ptr %t190, i64 2
  store i64 %t184, ptr %t193
  %t194 = or i64 %t191, 4
  %t195 = load i64, ptr @"emit.internal:dynamic-wind"
  %t196 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t195, i64 3, i64 %t189, i64 %a2, i64 %t194, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t196
}

define fastcc i64 @"emit.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t202 = icmp eq i64 %argc, 0
  br i1 %t202, label %argok47, label %arityerr46
arityerr46:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.19)
  unreachable
argok47:
  %t203 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t204 = call i64 @rt_make_vector(i64 %t203, i64 2)
  %t205 = load i64, ptr @"scheme.base:vector"
  %t206 = call fastcc i64 @"scheme.base:code:vector"(i64 %t205, i64 3, i64 0, i64 %t204, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t207 = call i64 @rt_make_hash_table(i64 %t206)
  ret i64 %t207
}

define fastcc i64 @"emit.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t211 = icmp eq i64 %argc, 0
  br i1 %t211, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.21)
  unreachable
argok49:
  %t212 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t213 = call i64 @rt_make_vector(i64 %t212, i64 2)
  %t214 = load i64, ptr @"scheme.base:vector"
  %t215 = call fastcc i64 @"scheme.base:code:vector"(i64 %t214, i64 3, i64 0, i64 %t213, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t216 = call i64 @rt_make_hash_table(i64 %t215)
  ret i64 %t216
}

define fastcc i64 @"emit.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t220 = icmp eq i64 %argc, 1
  br i1 %t220, label %argok51, label %arityerr50
arityerr50:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok51:
  %t221 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t221
}

define fastcc i64 @"emit.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t225 = icmp eq i64 %argc, 1
  br i1 %t225, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok53:
  %t226 = call i64 @rt_hash_table_spine(i64 %a0)
  %t227 = call i64 @rt_vector_ref(i64 %t226, i64 0)
  ret i64 %t227
}

define fastcc i64 @"emit.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t231 = icmp eq i64 %argc, 1
  br i1 %t231, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.27)
  unreachable
argok55:
  %t232 = call i64 @rt_hash_table_spine(i64 %a0)
  %t233 = call i64 @rt_vector_ref(i64 %t232, i64 8)
  ret i64 %t233
}

define fastcc i64 @"emit.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t237 = icmp eq i64 %argc, 1
  br i1 %t237, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok57:
  %t238 = call i64 @rt_hash_table_spine(i64 %a0)
  %t239 = call i64 @rt_vector_ref(i64 %t238, i64 16)
  ret i64 %t239
}

define fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t243 = icmp eq i64 %argc, 2
  br i1 %t243, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok59:
  %t244 = call i64 @rt_hash_table_spine(i64 %a0)
  %t245 = call i64 @rt_vector_set(i64 %t244, i64 0, i64 %a1)
  ret i64 %t245
}

define fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t249 = icmp eq i64 %argc, 2
  br i1 %t249, label %argok61, label %arityerr60
arityerr60:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok61:
  %t250 = call i64 @rt_hash_table_spine(i64 %a0)
  %t251 = call i64 @rt_vector_set(i64 %t250, i64 8, i64 %a1)
  ret i64 %t251
}

define fastcc i64 @"emit.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t255 = icmp eq i64 %argc, 2
  br i1 %t255, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok63:
  %t256 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t256)
  %t257 = and i64 %t256, -8
  %t258 = inttoptr i64 %t257 to ptr
  %t259 = load i64, ptr %t258
  %t260 = inttoptr i64 %t259 to ptr
  %t261 = call fastcc i64%t260(i64 %t256, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t262 = icmp ne i64 %t261, 1
  br i1 %t262, label %then64, label %else65
then64:
  %t263 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t263
else65:
  %t264 = call i64 @rt_hash(i64 %a1)
  ret i64 %t264
}

define fastcc i64 @"emit.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t268 = icmp eq i64 %argc, 3
  br i1 %t268, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok67:
  %t269 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t269)
  %t270 = and i64 %t269, -8
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = load i64, ptr %t271
  %t273 = inttoptr i64 %t272 to ptr
  %t274 = call fastcc i64%t273(i64 %t269, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t275 = icmp ne i64 %t274, 1
  br i1 %t275, label %then68, label %else69
then68:
  %t276 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t276
else69:
  %t277 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t277
}

define fastcc i64 @"emit.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t281 = icmp eq i64 %argc, 3
  br i1 %t281, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.39)
  unreachable
argok71:
  %t282 = load i64, ptr @"emit.base:%ht-hash"
  call void @rt_check_callable(i64 %t282)
  %t283 = and i64 %t282, -8
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = load i64, ptr %t284
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = call fastcc i64%t286(i64 %t282, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t288 = call i64 @rt_remainder(i64 %t287, i64 %a2)
  ret i64 %t288
}

define fastcc i64 @"emit.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t292 = icmp eq i64 %argc, 3
  br i1 %t292, label %argok73, label %arityerr72
arityerr72:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.41)
  unreachable
argok73:
  %t293 = call i64 @rt_null_p(i64 %a2)
  %t294 = icmp ne i64 %t293, 1
  br i1 %t294, label %then74, label %else75
then74:
  ret i64 1
else75:
  %t295 = call i64 @rt_car(i64 %a2)
  %t296 = call i64 @rt_car(i64 %t295)
  %t297 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t297)
  %t298 = and i64 %t297, -8
  %t299 = inttoptr i64 %t298 to ptr
  %t300 = load i64, ptr %t299
  %t301 = inttoptr i64 %t300 to ptr
  %t302 = call fastcc i64%t301(i64 %t297, i64 3, i64 %a0, i64 %a1, i64 %t296, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t303 = icmp ne i64 %t302, 1
  br i1 %t303, label %then76, label %else77
then76:
  %t304 = call i64 @rt_car(i64 %a2)
  ret i64 %t304
else77:
  %t305 = call i64 @rt_cdr(i64 %a2)
  %t306 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t306)
  %t307 = and i64 %t306, -8
  %t308 = inttoptr i64 %t307 to ptr
  %t309 = load i64, ptr %t308
  %t310 = inttoptr i64 %t309 to ptr
  %t311 = musttail call fastcc i64 %t310(i64 %t306, i64 3, i64 %a0, i64 %a1, i64 %t305, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t311
}

define fastcc i64 @"emit.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t315 = icmp eq i64 %argc, 3
  br i1 %t315, label %argok79, label %arityerr78
arityerr78:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok79:
  %t316 = call i64 @rt_null_p(i64 %a2)
  %t317 = icmp ne i64 %t316, 1
  br i1 %t317, label %then80, label %else81
then80:
  ret i64 2
else81:
  %t318 = call i64 @rt_car(i64 %a2)
  %t319 = call i64 @rt_car(i64 %t318)
  %t320 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t320)
  %t321 = and i64 %t320, -8
  %t322 = inttoptr i64 %t321 to ptr
  %t323 = load i64, ptr %t322
  %t324 = inttoptr i64 %t323 to ptr
  %t325 = call fastcc i64%t324(i64 %t320, i64 3, i64 %a0, i64 %a1, i64 %t319, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t326 = icmp ne i64 %t325, 1
  br i1 %t326, label %then82, label %else83
then82:
  %t327 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t327
else83:
  %t328 = call i64 @rt_car(i64 %a2)
  %t329 = call i64 @rt_cdr(i64 %a2)
  %t330 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t330)
  %t331 = and i64 %t330, -8
  %t332 = inttoptr i64 %t331 to ptr
  %t333 = load i64, ptr %t332
  %t334 = inttoptr i64 %t333 to ptr
  %t335 = call fastcc i64%t334(i64 %t330, i64 3, i64 %a0, i64 %a1, i64 %t329, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t336 = call i64 @rt_cons(i64 %t328, i64 %t335)
  ret i64 %t336
}

define fastcc i64 @"emit.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t340 = icmp eq i64 %argc, 3
  br i1 %t340, label %argok85, label %arityerr84
arityerr84:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.45)
  unreachable
argok85:
  %t341 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t341)
  %t342 = and i64 %t341, -8
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = load i64, ptr %t343
  %t345 = inttoptr i64 %t344 to ptr
  %t346 = call fastcc i64%t345(i64 %t341, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t347 = call i64 @rt_vector_length(i64 %t346)
  %t348 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t348)
  %t349 = and i64 %t348, -8
  %t350 = inttoptr i64 %t349 to ptr
  %t351 = load i64, ptr %t350
  %t352 = inttoptr i64 %t351 to ptr
  %t353 = call fastcc i64%t352(i64 %t348, i64 3, i64 %a0, i64 %a1, i64 %t347, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t354 = call i64 @rt_vector_ref(i64 %t346, i64 %t353)
  %t355 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t355)
  %t356 = and i64 %t355, -8
  %t357 = inttoptr i64 %t356 to ptr
  %t358 = load i64, ptr %t357
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = call fastcc i64%t359(i64 %t355, i64 3, i64 %a0, i64 %a1, i64 %t354, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t361 = icmp ne i64 %t360, 1
  br i1 %t361, label %then86, label %else87
then86:
  %t362 = call i64 @rt_cdr(i64 %t360)
  ret i64 %t362
else87:
  ret i64 %a2
}

define fastcc i64 @"emit.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t366 = icmp eq i64 %argc, 2
  br i1 %t366, label %argok89, label %arityerr88
arityerr88:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok89:
  %t367 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t367)
  %t368 = and i64 %t367, -8
  %t369 = inttoptr i64 %t368 to ptr
  %t370 = load i64, ptr %t369
  %t371 = inttoptr i64 %t370 to ptr
  %t372 = call fastcc i64%t371(i64 %t367, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t373 = call i64 @rt_vector_length(i64 %t372)
  %t374 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t374)
  %t375 = and i64 %t374, -8
  %t376 = inttoptr i64 %t375 to ptr
  %t377 = load i64, ptr %t376
  %t378 = inttoptr i64 %t377 to ptr
  %t379 = call fastcc i64%t378(i64 %t374, i64 3, i64 %a0, i64 %a1, i64 %t373, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t380 = call i64 @rt_vector_ref(i64 %t372, i64 %t379)
  %t381 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t381)
  %t382 = and i64 %t381, -8
  %t383 = inttoptr i64 %t382 to ptr
  %t384 = load i64, ptr %t383
  %t385 = inttoptr i64 %t384 to ptr
  %t386 = call fastcc i64%t385(i64 %t381, i64 3, i64 %a0, i64 %a1, i64 %t380, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t387 = icmp ne i64 %t386, 1
  br i1 %t387, label %then90, label %else91
then90:
  ret i64 257
else91:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t391 = icmp eq i64 %argc, 2
  br i1 %t391, label %argok93, label %arityerr92
arityerr92:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok93:
  %t392 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t392)
  %t393 = and i64 %t392, -8
  %t394 = inttoptr i64 %t393 to ptr
  %t395 = load i64, ptr %t394
  %t396 = inttoptr i64 %t395 to ptr
  %t397 = call fastcc i64%t396(i64 %t392, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t398 = call i64 @rt_vector_length(i64 %t397)
  %t399 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t399)
  %t400 = and i64 %t399, -8
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = load i64, ptr %t401
  %t403 = inttoptr i64 %t402 to ptr
  %t404 = call fastcc i64%t403(i64 %t399, i64 3, i64 %a0, i64 %a1, i64 %t398, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t405 = call i64 @rt_vector_ref(i64 %t397, i64 %t404)
  %t406 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t406)
  %t407 = and i64 %t406, -8
  %t408 = inttoptr i64 %t407 to ptr
  %t409 = load i64, ptr %t408
  %t410 = inttoptr i64 %t409 to ptr
  %t411 = call fastcc i64%t410(i64 %t406, i64 3, i64 %a0, i64 %a1, i64 %t405, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t412 = icmp ne i64 %t411, 1
  br i1 %t412, label %then94, label %else95
then94:
  %t413 = call i64 @rt_cdr(i64 %t411)
  ret i64 %t413
else95:
  %t414 = ptrtoint ptr @.str.obj.51 to i64
  %t415 = or i64 %t414, 7
  %t416 = load i64, ptr @"scheme.base:error"
  %t417 = musttail call fastcc i64 @"scheme.base:code:error"(i64 %t416, i64 2, i64 %t415, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t417
}

define fastcc i64 @"emit.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t421 = icmp eq i64 %argc, 3
  br i1 %t421, label %argok97, label %arityerr96
arityerr96:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.53)
  unreachable
argok97:
  %t422 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t422)
  %t423 = and i64 %t422, -8
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = load i64, ptr %t424
  %t426 = inttoptr i64 %t425 to ptr
  %t427 = call fastcc i64%t426(i64 %t422, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t428 = call i64 @rt_vector_length(i64 %t427)
  %t429 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t429)
  %t430 = and i64 %t429, -8
  %t431 = inttoptr i64 %t430 to ptr
  %t432 = load i64, ptr %t431
  %t433 = inttoptr i64 %t432 to ptr
  %t434 = call fastcc i64%t433(i64 %t429, i64 3, i64 %a0, i64 %a1, i64 %t428, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t435 = call i64 @rt_vector_ref(i64 %t427, i64 %t434)
  %t436 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t436)
  %t437 = and i64 %t436, -8
  %t438 = inttoptr i64 %t437 to ptr
  %t439 = load i64, ptr %t438
  %t440 = inttoptr i64 %t439 to ptr
  %t441 = call fastcc i64%t440(i64 %t436, i64 3, i64 %a0, i64 %a1, i64 %t435, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t442 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t443 = icmp ne i64 %t441, 1
  br i1 %t443, label %then98, label %else99
then98:
  %t444 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t444)
  %t445 = and i64 %t444, -8
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = load i64, ptr %t446
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = call fastcc i64%t448(i64 %t444, i64 3, i64 %a0, i64 %a1, i64 %t435, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge100
else99:
  br label %merge100
merge100:
  %t450 = phi i64 [ %t449, %then98 ], [ %t435, %else99 ]
  %t451 = call i64 @rt_cons(i64 %t442, i64 %t450)
  %t452 = call i64 @rt_vector_set(i64 %t427, i64 %t434, i64 %t451)
  %t453 = icmp ne i64 %t441, 1
  br i1 %t453, label %then101, label %else102
then101:
  ret i64 1
else102:
  %t454 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t454)
  %t455 = and i64 %t454, -8
  %t456 = inttoptr i64 %t455 to ptr
  %t457 = load i64, ptr %t456
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = call fastcc i64%t458(i64 %t454, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t460 = or i64 %t459, 8
  %t461 = and i64 %t460, 7
  %t462 = icmp eq i64 %t461, 0
  br i1 %t462, label %fixfast103, label %fixslow104
fixfast103:
  %t463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t459, i64 8)
  %t464 = extractvalue {i64, i1} %t463, 0
  %t465 = extractvalue {i64, i1} %t463, 1
  br i1 %t465, label %fixslow104, label %fixmerge105
fixslow104:
  %t466 = call i64 @rt_add(i64 %t459, i64 8)
  br label %fixmerge105
fixmerge105:
  %t467 = phi i64 [ %t464, %fixfast103 ], [ %t466, %fixslow104 ]
  %t468 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t468)
  %t469 = and i64 %t468, -8
  %t470 = inttoptr i64 %t469 to ptr
  %t471 = load i64, ptr %t470
  %t472 = inttoptr i64 %t471 to ptr
  %t473 = call fastcc i64%t472(i64 %t468, i64 2, i64 %a0, i64 %t467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t474 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t474)
  %t475 = and i64 %t474, -8
  %t476 = inttoptr i64 %t475 to ptr
  %t477 = load i64, ptr %t476
  %t478 = inttoptr i64 %t477 to ptr
  %t479 = call fastcc i64%t478(i64 %t474, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t480 = load i64, ptr @"emit.base:%ht-load-factor"
  %t481 = or i64 %t480, %t428
  %t482 = and i64 %t481, 7
  %t483 = icmp eq i64 %t482, 0
  br i1 %t483, label %fixfast106, label %fixslow107
fixfast106:
  %t484 = ashr i64 %t480, 3
  %t485 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t484, i64 %t428)
  %t486 = extractvalue {i64, i1} %t485, 0
  %t487 = extractvalue {i64, i1} %t485, 1
  br i1 %t487, label %fixslow107, label %fixmerge108
fixslow107:
  %t488 = call i64 @rt_mul(i64 %t480, i64 %t428)
  br label %fixmerge108
fixmerge108:
  %t489 = phi i64 [ %t486, %fixfast106 ], [ %t488, %fixslow107 ]
  %t490 = or i64 %t489, %t479
  %t491 = and i64 %t490, 7
  %t492 = icmp eq i64 %t491, 0
  br i1 %t492, label %fixfast109, label %fixslow110
fixfast109:
  %t493 = icmp slt i64 %t489, %t479
  %t494 = select i1 %t493, i64 257, i64 1
  br label %fixmerge111
fixslow110:
  %t495 = call i64 @rt_lt(i64 %t489, i64 %t479)
  br label %fixmerge111
fixmerge111:
  %t496 = phi i64 [ %t494, %fixfast109 ], [ %t495, %fixslow110 ]
  %t497 = icmp ne i64 %t496, 1
  br i1 %t497, label %then112, label %else113
then112:
  %t498 = load i64, ptr @"emit.base:%ht-grow!"
  call void @rt_check_callable(i64 %t498)
  %t499 = and i64 %t498, -8
  %t500 = inttoptr i64 %t499 to ptr
  %t501 = load i64, ptr %t500
  %t502 = inttoptr i64 %t501 to ptr
  %t503 = musttail call fastcc i64 %t502(i64 %t498, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t503
else113:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t507 = icmp eq i64 %argc, 2
  br i1 %t507, label %argok115, label %arityerr114
arityerr114:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok115:
  %t508 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t508)
  %t509 = and i64 %t508, -8
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = load i64, ptr %t510
  %t512 = inttoptr i64 %t511 to ptr
  %t513 = call fastcc i64%t512(i64 %t508, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t514 = call i64 @rt_vector_length(i64 %t513)
  %t515 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t515)
  %t516 = and i64 %t515, -8
  %t517 = inttoptr i64 %t516 to ptr
  %t518 = load i64, ptr %t517
  %t519 = inttoptr i64 %t518 to ptr
  %t520 = call fastcc i64%t519(i64 %t515, i64 3, i64 %a0, i64 %a1, i64 %t514, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t521 = call i64 @rt_vector_ref(i64 %t513, i64 %t520)
  %t522 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t522)
  %t523 = and i64 %t522, -8
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = load i64, ptr %t524
  %t526 = inttoptr i64 %t525 to ptr
  %t527 = call fastcc i64%t526(i64 %t522, i64 3, i64 %a0, i64 %a1, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t528 = icmp ne i64 %t527, 1
  br i1 %t528, label %then116, label %else117
then116:
  %t529 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t529)
  %t530 = and i64 %t529, -8
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = load i64, ptr %t531
  %t533 = inttoptr i64 %t532 to ptr
  %t534 = call fastcc i64%t533(i64 %t529, i64 3, i64 %a0, i64 %a1, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t535 = call i64 @rt_vector_set(i64 %t513, i64 %t520, i64 %t534)
  %t536 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t536)
  %t537 = and i64 %t536, -8
  %t538 = inttoptr i64 %t537 to ptr
  %t539 = load i64, ptr %t538
  %t540 = inttoptr i64 %t539 to ptr
  %t541 = call fastcc i64%t540(i64 %t536, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t542 = or i64 %t541, 8
  %t543 = and i64 %t542, 7
  %t544 = icmp eq i64 %t543, 0
  br i1 %t544, label %fixfast118, label %fixslow119
fixfast118:
  %t545 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t541, i64 8)
  %t546 = extractvalue {i64, i1} %t545, 0
  %t547 = extractvalue {i64, i1} %t545, 1
  br i1 %t547, label %fixslow119, label %fixmerge120
fixslow119:
  %t548 = call i64 @rt_sub(i64 %t541, i64 8)
  br label %fixmerge120
fixmerge120:
  %t549 = phi i64 [ %t546, %fixfast118 ], [ %t548, %fixslow119 ]
  %t550 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t550)
  %t551 = and i64 %t550, -8
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = load i64, ptr %t552
  %t554 = inttoptr i64 %t553 to ptr
  %t555 = musttail call fastcc i64 %t554(i64 %t550, i64 2, i64 %a0, i64 %t549, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t555
else117:
  ret i64 1
}

define fastcc i64 @"emit.base:code_172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t559 = icmp eq i64 %argc, 1
  br i1 %t559, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok122:
  %t560 = call i64 @rt_null_p(i64 %a0)
  %t561 = icmp ne i64 %t560, 1
  br i1 %t561, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t562 = call i64 @rt_car(i64 %a0)
  %t563 = and i64 %self, -8
  %t564 = inttoptr i64 %t563 to ptr
  %t565 = getelementptr i64, ptr %t564, i64 1
  %t566 = load i64, ptr %t565
  %t567 = call i64 @rt_car(i64 %t562)
  %t568 = and i64 %self, -8
  %t569 = inttoptr i64 %t568 to ptr
  %t570 = getelementptr i64, ptr %t569, i64 2
  %t571 = load i64, ptr %t570
  %t572 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t572)
  %t573 = and i64 %t572, -8
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = load i64, ptr %t574
  %t576 = inttoptr i64 %t575 to ptr
  %t577 = call fastcc i64%t576(i64 %t572, i64 3, i64 %t566, i64 %t567, i64 %t571, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t578 = and i64 %self, -8
  %t579 = inttoptr i64 %t578 to ptr
  %t580 = getelementptr i64, ptr %t579, i64 3
  %t581 = load i64, ptr %t580
  %t582 = and i64 %self, -8
  %t583 = inttoptr i64 %t582 to ptr
  %t584 = getelementptr i64, ptr %t583, i64 3
  %t585 = load i64, ptr %t584
  %t586 = call i64 @rt_vector_ref(i64 %t585, i64 %t577)
  %t587 = call i64 @rt_cons(i64 %t562, i64 %t586)
  %t588 = call i64 @rt_vector_set(i64 %t581, i64 %t577, i64 %t587)
  %t589 = call i64 @rt_cdr(i64 %a0)
  %t590 = musttail call fastcc i64 @"emit.base:code_172"(i64 %self, i64 1, i64 %t589, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t590
}

define fastcc i64 @"emit.base:code_170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t591 = icmp eq i64 %argc, 1
  br i1 %t591, label %argok126, label %arityerr125
arityerr125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok126:
  %t592 = and i64 %self, -8
  %t593 = inttoptr i64 %t592 to ptr
  %t594 = getelementptr i64, ptr %t593, i64 1
  %t595 = load i64, ptr %t594
  %t596 = call i64 @rt_vector_length(i64 %t595)
  %t597 = or i64 %a0, %t596
  %t598 = and i64 %t597, 7
  %t599 = icmp eq i64 %t598, 0
  br i1 %t599, label %fixfast127, label %fixslow128
fixfast127:
  %t600 = icmp slt i64 %a0, %t596
  %t601 = select i1 %t600, i64 257, i64 1
  br label %fixmerge129
fixslow128:
  %t602 = call i64 @rt_lt(i64 %a0, i64 %t596)
  br label %fixmerge129
fixmerge129:
  %t603 = phi i64 [ %t601, %fixfast127 ], [ %t602, %fixslow128 ]
  %t604 = icmp ne i64 %t603, 1
  br i1 %t604, label %then130, label %else131
then130:
  %t605 = call ptr @rt_alloc_words(i64 5)
  %t606 = ptrtoint ptr %t605 to i64
  store i64 ptrtoint (ptr @"emit.base:code_172" to i64), ptr %t605
  %t607 = or i64 %t606, 4
  %t608 = and i64 %self, -8
  %t609 = inttoptr i64 %t608 to ptr
  %t610 = getelementptr i64, ptr %t609, i64 2
  %t611 = load i64, ptr %t610
  %t612 = getelementptr i64, ptr %t605, i64 1
  store i64 %t611, ptr %t612
  %t613 = and i64 %self, -8
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = getelementptr i64, ptr %t614, i64 3
  %t616 = load i64, ptr %t615
  %t617 = getelementptr i64, ptr %t605, i64 2
  store i64 %t616, ptr %t617
  %t618 = and i64 %self, -8
  %t619 = inttoptr i64 %t618 to ptr
  %t620 = getelementptr i64, ptr %t619, i64 4
  %t621 = load i64, ptr %t620
  %t622 = getelementptr i64, ptr %t605, i64 3
  store i64 %t621, ptr %t622
  %t623 = getelementptr i64, ptr %t605, i64 4
  store i64 %t607, ptr %t623
  %t624 = and i64 %self, -8
  %t625 = inttoptr i64 %t624 to ptr
  %t626 = getelementptr i64, ptr %t625, i64 1
  %t627 = load i64, ptr %t626
  %t628 = call i64 @rt_vector_ref(i64 %t627, i64 %a0)
  %t629 = call fastcc i64 @"emit.base:code_172"(i64 %t607, i64 1, i64 %t628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t630 = or i64 %a0, 8
  %t631 = and i64 %t630, 7
  %t632 = icmp eq i64 %t631, 0
  br i1 %t632, label %fixfast132, label %fixslow133
fixfast132:
  %t633 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t634 = extractvalue {i64, i1} %t633, 0
  %t635 = extractvalue {i64, i1} %t633, 1
  br i1 %t635, label %fixslow133, label %fixmerge134
fixslow133:
  %t636 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge134
fixmerge134:
  %t637 = phi i64 [ %t634, %fixfast132 ], [ %t636, %fixslow133 ]
  %t638 = musttail call fastcc i64 @"emit.base:code_170"(i64 %self, i64 1, i64 %t637, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t638
else131:
  ret i64 1
}

define fastcc i64 @"emit.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t639 = icmp eq i64 %argc, 1
  br i1 %t639, label %argok136, label %arityerr135
arityerr135:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok136:
  %t640 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t640)
  %t641 = and i64 %t640, -8
  %t642 = inttoptr i64 %t641 to ptr
  %t643 = load i64, ptr %t642
  %t644 = inttoptr i64 %t643 to ptr
  %t645 = call fastcc i64%t644(i64 %t640, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t646 = call i64 @rt_vector_length(i64 %t645)
  %t647 = or i64 16, %t646
  %t648 = and i64 %t647, 7
  %t649 = icmp eq i64 %t648, 0
  br i1 %t649, label %fixfast137, label %fixslow138
fixfast137:
  %t650 = ashr i64 16, 3
  %t651 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t650, i64 %t646)
  %t652 = extractvalue {i64, i1} %t651, 0
  %t653 = extractvalue {i64, i1} %t651, 1
  br i1 %t653, label %fixslow138, label %fixmerge139
fixslow138:
  %t654 = call i64 @rt_mul(i64 16, i64 %t646)
  br label %fixmerge139
fixmerge139:
  %t655 = phi i64 [ %t652, %fixfast137 ], [ %t654, %fixslow138 ]
  %t656 = call i64 @rt_make_vector(i64 %t655, i64 2)
  %t657 = call ptr @rt_alloc_words(i64 6)
  %t658 = ptrtoint ptr %t657 to i64
  store i64 ptrtoint (ptr @"emit.base:code_170" to i64), ptr %t657
  %t659 = or i64 %t658, 4
  %t660 = getelementptr i64, ptr %t657, i64 1
  store i64 %t645, ptr %t660
  %t661 = getelementptr i64, ptr %t657, i64 2
  store i64 %a0, ptr %t661
  %t662 = getelementptr i64, ptr %t657, i64 3
  store i64 %t655, ptr %t662
  %t663 = getelementptr i64, ptr %t657, i64 4
  store i64 %t656, ptr %t663
  %t664 = getelementptr i64, ptr %t657, i64 5
  store i64 %t659, ptr %t664
  %t665 = call fastcc i64 @"emit.base:code_170"(i64 %t659, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t666 = load i64, ptr @"emit.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t666)
  %t667 = and i64 %t666, -8
  %t668 = inttoptr i64 %t667 to ptr
  %t669 = load i64, ptr %t668
  %t670 = inttoptr i64 %t669 to ptr
  %t671 = musttail call fastcc i64 %t670(i64 %t666, i64 2, i64 %a0, i64 %t656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t671
}

define fastcc i64 @"emit.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t675 = icmp eq i64 %argc, 1
  br i1 %t675, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.63)
  unreachable
argok141:
  %t676 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t676)
  %t677 = and i64 %t676, -8
  %t678 = inttoptr i64 %t677 to ptr
  %t679 = load i64, ptr %t678
  %t680 = inttoptr i64 %t679 to ptr
  %t681 = musttail call fastcc i64 %t680(i64 %t676, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t681
}

define fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t685 = icmp eq i64 %argc, 2
  br i1 %t685, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.65)
  unreachable
argok143:
  %t686 = call i64 @rt_null_p(i64 %a0)
  %t687 = icmp ne i64 %t686, 1
  br i1 %t687, label %then144, label %else145
then144:
  ret i64 %a1
else145:
  %t688 = call i64 @rt_car(i64 %a0)
  %t689 = call i64 @rt_car(i64 %t688)
  %t690 = call i64 @rt_car(i64 %a0)
  %t691 = call i64 @rt_cdr(i64 %t690)
  %t692 = call i64 @rt_cons(i64 %t689, i64 %t691)
  %t693 = call i64 @rt_cdr(i64 %a0)
  %t694 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t694)
  %t695 = and i64 %t694, -8
  %t696 = inttoptr i64 %t695 to ptr
  %t697 = load i64, ptr %t696
  %t698 = inttoptr i64 %t697 to ptr
  %t699 = call fastcc i64%t698(i64 %t694, i64 2, i64 %t693, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t700 = call i64 @rt_cons(i64 %t692, i64 %t699)
  ret i64 %t700
}

define fastcc i64 @"emit.base:code_187"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t704 = icmp eq i64 %argc, 2
  br i1 %t704, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok147:
  %t705 = and i64 %self, -8
  %t706 = inttoptr i64 %t705 to ptr
  %t707 = getelementptr i64, ptr %t706, i64 1
  %t708 = load i64, ptr %t707
  %t709 = call i64 @rt_vector_length(i64 %t708)
  %t710 = or i64 %a0, %t709
  %t711 = and i64 %t710, 7
  %t712 = icmp eq i64 %t711, 0
  br i1 %t712, label %fixfast148, label %fixslow149
fixfast148:
  %t713 = icmp slt i64 %a0, %t709
  %t714 = select i1 %t713, i64 257, i64 1
  br label %fixmerge150
fixslow149:
  %t715 = call i64 @rt_lt(i64 %a0, i64 %t709)
  br label %fixmerge150
fixmerge150:
  %t716 = phi i64 [ %t714, %fixfast148 ], [ %t715, %fixslow149 ]
  %t717 = icmp ne i64 %t716, 1
  br i1 %t717, label %then151, label %else152
then151:
  %t718 = or i64 %a0, 8
  %t719 = and i64 %t718, 7
  %t720 = icmp eq i64 %t719, 0
  br i1 %t720, label %fixfast153, label %fixslow154
fixfast153:
  %t721 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t722 = extractvalue {i64, i1} %t721, 0
  %t723 = extractvalue {i64, i1} %t721, 1
  br i1 %t723, label %fixslow154, label %fixmerge155
fixslow154:
  %t724 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge155
fixmerge155:
  %t725 = phi i64 [ %t722, %fixfast153 ], [ %t724, %fixslow154 ]
  %t726 = and i64 %self, -8
  %t727 = inttoptr i64 %t726 to ptr
  %t728 = getelementptr i64, ptr %t727, i64 1
  %t729 = load i64, ptr %t728
  %t730 = call i64 @rt_vector_ref(i64 %t729, i64 %a0)
  %t731 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t731)
  %t732 = and i64 %t731, -8
  %t733 = inttoptr i64 %t732 to ptr
  %t734 = load i64, ptr %t733
  %t735 = inttoptr i64 %t734 to ptr
  %t736 = call fastcc i64%t735(i64 %t731, i64 2, i64 %t730, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t737 = musttail call fastcc i64 @"emit.base:code_187"(i64 %self, i64 2, i64 %t725, i64 %t736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t737
else152:
  ret i64 %a1
}

define fastcc i64 @"emit.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t738 = icmp eq i64 %argc, 1
  br i1 %t738, label %argok157, label %arityerr156
arityerr156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok157:
  %t739 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t739)
  %t740 = and i64 %t739, -8
  %t741 = inttoptr i64 %t740 to ptr
  %t742 = load i64, ptr %t741
  %t743 = inttoptr i64 %t742 to ptr
  %t744 = call fastcc i64%t743(i64 %t739, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t745 = call ptr @rt_alloc_words(i64 3)
  %t746 = ptrtoint ptr %t745 to i64
  store i64 ptrtoint (ptr @"emit.base:code_187" to i64), ptr %t745
  %t747 = or i64 %t746, 4
  %t748 = getelementptr i64, ptr %t745, i64 1
  store i64 %t744, ptr %t748
  %t749 = getelementptr i64, ptr %t745, i64 2
  store i64 %t747, ptr %t749
  %t750 = musttail call fastcc i64 @"emit.base:code_187"(i64 %t747, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t750
}

define fastcc i64 @"emit.base:code_192"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t754 = icmp eq i64 %argc, 1
  br i1 %t754, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok159:
  %t755 = call i64 @rt_car(i64 %a0)
  ret i64 %t755
}

define fastcc i64 @"emit.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t756 = icmp eq i64 %argc, 1
  br i1 %t756, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok161:
  %t757 = ptrtoint ptr @"clo.emit.base:code_192" to i64
  %t758 = or i64 %t757, 4
  %t759 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t759)
  %t760 = and i64 %t759, -8
  %t761 = inttoptr i64 %t760 to ptr
  %t762 = load i64, ptr %t761
  %t763 = inttoptr i64 %t762 to ptr
  %t764 = call fastcc i64%t763(i64 %t759, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t765 = load i64, ptr @"scheme.base:map"
  %t766 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t765, i64 2, i64 %t758, i64 %t764, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t766
}

define fastcc i64 @"emit.base:code_197"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 1
  br i1 %t770, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok163:
  %t771 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t771
}

define fastcc i64 @"emit.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t772 = icmp eq i64 %argc, 1
  br i1 %t772, label %argok165, label %arityerr164
arityerr164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok165:
  %t773 = ptrtoint ptr @"clo.emit.base:code_197" to i64
  %t774 = or i64 %t773, 4
  %t775 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t775)
  %t776 = and i64 %t775, -8
  %t777 = inttoptr i64 %t776 to ptr
  %t778 = load i64, ptr %t777
  %t779 = inttoptr i64 %t778 to ptr
  %t780 = call fastcc i64%t779(i64 %t775, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t781 = load i64, ptr @"scheme.base:map"
  %t782 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t781, i64 2, i64 %t774, i64 %t780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t782
}

define fastcc i64 @"emit.base:code_253"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t786 = icmp eq i64 %argc, 3
  br i1 %t786, label %argok167, label %arityerr166
arityerr166:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.75)
  unreachable
argok167:
  %t787 = call i64 @rt_flonum_p(i64 %a1)
  %t788 = icmp ne i64 %t787, 1
  br i1 %t788, label %loopinit168, label %loopgeneric170
loopinit168:
  %t793 = and i64 %a1, -8
  %t794 = inttoptr i64 %t793 to ptr
  %t795 = getelementptr i64, ptr %t794, i64 1
  %t796 = load double, ptr %t795
  br label %floloop169
floloop169:
  %t789 = phi i64 [ %a0, %loopinit168 ], [ %t875, %fixmerge205 ], [ %t912, %fixmerge208 ]
  %t790 = phi double [ %t796, %loopinit168 ], [ %t896, %fixmerge205 ], [ %t790, %fixmerge208 ]
  %t791 = phi i64 [ %a1, %loopinit168 ], [ 0, %fixmerge205 ], [ %t791, %fixmerge208 ]
  %t792 = phi i64 [ %a2, %loopinit168 ], [ %t904, %fixmerge205 ], [ %t792, %fixmerge208 ]
  %t797 = and i64 %self, -8
  %t798 = inttoptr i64 %t797 to ptr
  %t799 = getelementptr i64, ptr %t798, i64 1
  %t800 = load i64, ptr %t799
  %t801 = or i64 %t800, %t789
  %t802 = and i64 %t801, 7
  %t803 = icmp eq i64 %t802, 0
  br i1 %t803, label %fixfast171, label %fixslow172
fixfast171:
  %t804 = icmp slt i64 %t800, %t789
  %t805 = select i1 %t804, i64 257, i64 1
  br label %fixmerge173
fixslow172:
  %t806 = call i64 @rt_lt(i64 %t800, i64 %t789)
  br label %fixmerge173
fixmerge173:
  %t807 = phi i64 [ %t805, %fixfast171 ], [ %t806, %fixslow172 ]
  %t808 = icmp ne i64 %t807, 1
  br i1 %t808, label %then174, label %else175
then174:
  br label %merge176
else175:
  %t809 = or i64 %t789, %t800
  %t810 = and i64 %t809, 7
  %t811 = icmp eq i64 %t810, 0
  br i1 %t811, label %fixfast177, label %fixslow178
fixfast177:
  %t812 = icmp eq i64 %t789, %t800
  %t813 = select i1 %t812, i64 257, i64 1
  br label %fixmerge179
fixslow178:
  %t814 = call i64 @rt_num_eq(i64 %t789, i64 %t800)
  br label %fixmerge179
fixmerge179:
  %t815 = phi i64 [ %t813, %fixfast177 ], [ %t814, %fixslow178 ]
  br label %merge176
merge176:
  %t816 = phi i64 [ 257, %then174 ], [ %t815, %fixmerge179 ]
  %t817 = icmp ne i64 %t816, 1
  br i1 %t817, label %then180, label %else181
then180:
  %t818 = icmp eq i64 %t791, 0
  br i1 %t818, label %loopbox182, label %loopboxed183
loopbox182:
  %t819 = call i64 @rt_make_flonum(double %t790)
  br label %loopboxed183
loopboxed183:
  %t820 = phi i64 [ %t791, %then180 ], [ %t819, %loopbox182 ]
  %t821 = and i64 %self, -8
  %t822 = inttoptr i64 %t821 to ptr
  %t823 = getelementptr i64, ptr %t822, i64 2
  %t824 = load i64, ptr %t823
  %t825 = ptrtoint ptr @.str.obj.77 to i64
  %t826 = or i64 %t825, 7
  %t827 = call i64 @rt_string_append(i64 %t824, i64 %t826)
  %t828 = load i64, ptr @"scheme.base:number->string"
  %t829 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t828, i64 1, i64 %t820, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t830 = call i64 @rt_string_append(i64 %t827, i64 %t829)
  %t831 = ptrtoint ptr @.str.obj.77 to i64
  %t832 = or i64 %t831, 7
  %t833 = call i64 @rt_string_append(i64 %t830, i64 %t832)
  %t834 = and i64 %self, -8
  %t835 = inttoptr i64 %t834 to ptr
  %t836 = getelementptr i64, ptr %t835, i64 1
  %t837 = load i64, ptr %t836
  %t838 = or i64 %t837, %t792
  %t839 = and i64 %t838, 7
  %t840 = icmp eq i64 %t839, 0
  br i1 %t840, label %fixfast184, label %fixslow185
fixfast184:
  %t841 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t837, i64 %t792)
  %t842 = extractvalue {i64, i1} %t841, 0
  %t843 = extractvalue {i64, i1} %t841, 1
  br i1 %t843, label %fixslow185, label %fixmerge186
fixslow185:
  %t844 = call i64 @rt_sub(i64 %t837, i64 %t792)
  br label %fixmerge186
fixmerge186:
  %t845 = phi i64 [ %t842, %fixfast184 ], [ %t844, %fixslow185 ]
  %t846 = or i64 %t845, 8
  %t847 = and i64 %t846, 7
  %t848 = icmp eq i64 %t847, 0
  br i1 %t848, label %fixfast187, label %fixslow188
fixfast187:
  %t849 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t845, i64 8)
  %t850 = extractvalue {i64, i1} %t849, 0
  %t851 = extractvalue {i64, i1} %t849, 1
  br i1 %t851, label %fixslow188, label %fixmerge189
fixslow188:
  %t852 = call i64 @rt_add(i64 %t845, i64 8)
  br label %fixmerge189
fixmerge189:
  %t853 = phi i64 [ %t850, %fixfast187 ], [ %t852, %fixslow188 ]
  %t854 = load i64, ptr @"scheme.base:number->string"
  %t855 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t854, i64 1, i64 %t853, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t856 = call i64 @rt_string_append(i64 %t833, i64 %t855)
  %t857 = ptrtoint ptr @.str.obj.79 to i64
  %t858 = or i64 %t857, 7
  %t859 = call i64 @rt_string_append(i64 %t856, i64 %t858)
  ret i64 %t859
else181:
  %t860 = and i64 %self, -8
  %t861 = inttoptr i64 %t860 to ptr
  %t862 = getelementptr i64, ptr %t861, i64 3
  %t863 = load i64, ptr %t862
  %t864 = call i64 @rt_string_ref(i64 %t863, i64 %t789)
  %t865 = load i64, ptr @"scheme.base:char=?"
  %t866 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t865, i64 2, i64 %t864, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t867 = icmp ne i64 %t866, 1
  br i1 %t867, label %then190, label %else191
then190:
  %t868 = or i64 %t789, 8
  %t869 = and i64 %t868, 7
  %t870 = icmp eq i64 %t869, 0
  br i1 %t870, label %fixfast192, label %fixslow193
fixfast192:
  %t871 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t789, i64 8)
  %t872 = extractvalue {i64, i1} %t871, 0
  %t873 = extractvalue {i64, i1} %t871, 1
  br i1 %t873, label %fixslow193, label %fixmerge194
fixslow193:
  %t874 = call i64 @rt_add(i64 %t789, i64 8)
  br label %fixmerge194
fixmerge194:
  %t875 = phi i64 [ %t872, %fixfast192 ], [ %t874, %fixslow193 ]
  %t876 = call i64 @rt_flonum_p(i64 8)
  %t877 = icmp ne i64 %t876, 1
  br i1 %t877, label %loopoperandflo195, label %loopoperandtag196
loopoperandflo195:
  %t878 = and i64 8, -8
  %t879 = inttoptr i64 %t878 to ptr
  %t880 = getelementptr i64, ptr %t879, i64 1
  %t881 = load double, ptr %t880
  br label %looparith199
loopoperandtag196:
  %t882 = and i64 8, 7
  %t883 = icmp eq i64 %t882, 0
  br i1 %t883, label %loopoperandfix197, label %loopoperandslow198
loopoperandfix197:
  %t884 = ashr i64 8, 3
  %t885 = sitofp i64 %t884 to double
  br label %looparith199
looparith199:
  %t886 = phi double [ %t881, %loopoperandflo195 ], [ %t885, %loopoperandfix197 ]
  %t887 = fadd double %t790, %t886
  br label %looparithdone200
loopoperandslow198:
  %t888 = icmp eq i64 %t791, 0
  br i1 %t888, label %loopbox201, label %loopboxed202
loopbox201:
  %t889 = call i64 @rt_make_flonum(double %t790)
  br label %loopboxed202
loopboxed202:
  %t890 = phi i64 [ %t791, %loopoperandslow198 ], [ %t889, %loopbox201 ]
  %t891 = call i64 @rt_add(i64 %t890, i64 8)
  %t892 = and i64 %t891, -8
  %t893 = inttoptr i64 %t892 to ptr
  %t894 = getelementptr i64, ptr %t893, i64 1
  %t895 = load double, ptr %t894
  br label %looparithdone200
looparithdone200:
  %t896 = phi double [ %t887, %looparith199 ], [ %t895, %loopboxed202 ]
  %t897 = or i64 %t789, 8
  %t898 = and i64 %t897, 7
  %t899 = icmp eq i64 %t898, 0
  br i1 %t899, label %fixfast203, label %fixslow204
fixfast203:
  %t900 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t789, i64 8)
  %t901 = extractvalue {i64, i1} %t900, 0
  %t902 = extractvalue {i64, i1} %t900, 1
  br i1 %t902, label %fixslow204, label %fixmerge205
fixslow204:
  %t903 = call i64 @rt_add(i64 %t789, i64 8)
  br label %fixmerge205
fixmerge205:
  %t904 = phi i64 [ %t901, %fixfast203 ], [ %t903, %fixslow204 ]
  br label %floloop169
else191:
  %t905 = or i64 %t789, 8
  %t906 = and i64 %t905, 7
  %t907 = icmp eq i64 %t906, 0
  br i1 %t907, label %fixfast206, label %fixslow207
fixfast206:
  %t908 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t789, i64 8)
  %t909 = extractvalue {i64, i1} %t908, 0
  %t910 = extractvalue {i64, i1} %t908, 1
  br i1 %t910, label %fixslow207, label %fixmerge208
fixslow207:
  %t911 = call i64 @rt_add(i64 %t789, i64 8)
  br label %fixmerge208
fixmerge208:
  %t912 = phi i64 [ %t909, %fixfast206 ], [ %t911, %fixslow207 ]
  br label %floloop169
loopgeneric170:
  %t913 = and i64 %self, -8
  %t914 = inttoptr i64 %t913 to ptr
  %t915 = getelementptr i64, ptr %t914, i64 1
  %t916 = load i64, ptr %t915
  %t917 = or i64 %t916, %a0
  %t918 = and i64 %t917, 7
  %t919 = icmp eq i64 %t918, 0
  br i1 %t919, label %fixfast209, label %fixslow210
fixfast209:
  %t920 = icmp slt i64 %t916, %a0
  %t921 = select i1 %t920, i64 257, i64 1
  br label %fixmerge211
fixslow210:
  %t922 = call i64 @rt_lt(i64 %t916, i64 %a0)
  br label %fixmerge211
fixmerge211:
  %t923 = phi i64 [ %t921, %fixfast209 ], [ %t922, %fixslow210 ]
  %t924 = icmp ne i64 %t923, 1
  br i1 %t924, label %then212, label %else213
then212:
  br label %merge214
else213:
  %t925 = or i64 %a0, %t916
  %t926 = and i64 %t925, 7
  %t927 = icmp eq i64 %t926, 0
  br i1 %t927, label %fixfast215, label %fixslow216
fixfast215:
  %t928 = icmp eq i64 %a0, %t916
  %t929 = select i1 %t928, i64 257, i64 1
  br label %fixmerge217
fixslow216:
  %t930 = call i64 @rt_num_eq(i64 %a0, i64 %t916)
  br label %fixmerge217
fixmerge217:
  %t931 = phi i64 [ %t929, %fixfast215 ], [ %t930, %fixslow216 ]
  br label %merge214
merge214:
  %t932 = phi i64 [ 257, %then212 ], [ %t931, %fixmerge217 ]
  %t933 = icmp ne i64 %t932, 1
  br i1 %t933, label %then218, label %else219
then218:
  %t934 = and i64 %self, -8
  %t935 = inttoptr i64 %t934 to ptr
  %t936 = getelementptr i64, ptr %t935, i64 2
  %t937 = load i64, ptr %t936
  %t938 = ptrtoint ptr @.str.obj.77 to i64
  %t939 = or i64 %t938, 7
  %t940 = call i64 @rt_string_append(i64 %t937, i64 %t939)
  %t941 = load i64, ptr @"scheme.base:number->string"
  %t942 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t941, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t943 = call i64 @rt_string_append(i64 %t940, i64 %t942)
  %t944 = ptrtoint ptr @.str.obj.77 to i64
  %t945 = or i64 %t944, 7
  %t946 = call i64 @rt_string_append(i64 %t943, i64 %t945)
  %t947 = and i64 %self, -8
  %t948 = inttoptr i64 %t947 to ptr
  %t949 = getelementptr i64, ptr %t948, i64 1
  %t950 = load i64, ptr %t949
  %t951 = or i64 %t950, %a2
  %t952 = and i64 %t951, 7
  %t953 = icmp eq i64 %t952, 0
  br i1 %t953, label %fixfast220, label %fixslow221
fixfast220:
  %t954 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t950, i64 %a2)
  %t955 = extractvalue {i64, i1} %t954, 0
  %t956 = extractvalue {i64, i1} %t954, 1
  br i1 %t956, label %fixslow221, label %fixmerge222
fixslow221:
  %t957 = call i64 @rt_sub(i64 %t950, i64 %a2)
  br label %fixmerge222
fixmerge222:
  %t958 = phi i64 [ %t955, %fixfast220 ], [ %t957, %fixslow221 ]
  %t959 = or i64 %t958, 8
  %t960 = and i64 %t959, 7
  %t961 = icmp eq i64 %t960, 0
  br i1 %t961, label %fixfast223, label %fixslow224
fixfast223:
  %t962 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t958, i64 8)
  %t963 = extractvalue {i64, i1} %t962, 0
  %t964 = extractvalue {i64, i1} %t962, 1
  br i1 %t964, label %fixslow224, label %fixmerge225
fixslow224:
  %t965 = call i64 @rt_add(i64 %t958, i64 8)
  br label %fixmerge225
fixmerge225:
  %t966 = phi i64 [ %t963, %fixfast223 ], [ %t965, %fixslow224 ]
  %t967 = load i64, ptr @"scheme.base:number->string"
  %t968 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t967, i64 1, i64 %t966, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t969 = call i64 @rt_string_append(i64 %t946, i64 %t968)
  %t970 = ptrtoint ptr @.str.obj.79 to i64
  %t971 = or i64 %t970, 7
  %t972 = call i64 @rt_string_append(i64 %t969, i64 %t971)
  ret i64 %t972
else219:
  %t973 = and i64 %self, -8
  %t974 = inttoptr i64 %t973 to ptr
  %t975 = getelementptr i64, ptr %t974, i64 3
  %t976 = load i64, ptr %t975
  %t977 = call i64 @rt_string_ref(i64 %t976, i64 %a0)
  %t978 = load i64, ptr @"scheme.base:char=?"
  %t979 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t978, i64 2, i64 %t977, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t980 = icmp ne i64 %t979, 1
  br i1 %t980, label %then226, label %else227
then226:
  %t981 = or i64 %a0, 8
  %t982 = and i64 %t981, 7
  %t983 = icmp eq i64 %t982, 0
  br i1 %t983, label %fixfast228, label %fixslow229
fixfast228:
  %t984 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t985 = extractvalue {i64, i1} %t984, 0
  %t986 = extractvalue {i64, i1} %t984, 1
  br i1 %t986, label %fixslow229, label %fixmerge230
fixslow229:
  %t987 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge230
fixmerge230:
  %t988 = phi i64 [ %t985, %fixfast228 ], [ %t987, %fixslow229 ]
  %t989 = or i64 %a1, 8
  %t990 = and i64 %t989, 7
  %t991 = icmp eq i64 %t990, 0
  br i1 %t991, label %fixfast231, label %fixslow232
fixfast231:
  %t992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t993 = extractvalue {i64, i1} %t992, 0
  %t994 = extractvalue {i64, i1} %t992, 1
  br i1 %t994, label %fixslow232, label %fixmerge233
fixslow232:
  %t995 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge233
fixmerge233:
  %t996 = phi i64 [ %t993, %fixfast231 ], [ %t995, %fixslow232 ]
  %t997 = or i64 %a0, 8
  %t998 = and i64 %t997, 7
  %t999 = icmp eq i64 %t998, 0
  br i1 %t999, label %fixfast234, label %fixslow235
fixfast234:
  %t1000 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t1001 = extractvalue {i64, i1} %t1000, 0
  %t1002 = extractvalue {i64, i1} %t1000, 1
  br i1 %t1002, label %fixslow235, label %fixmerge236
fixslow235:
  %t1003 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge236
fixmerge236:
  %t1004 = phi i64 [ %t1001, %fixfast234 ], [ %t1003, %fixslow235 ]
  %t1005 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t988, i64 %t996, i64 %t1004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1005
else227:
  %t1006 = or i64 %a0, 8
  %t1007 = and i64 %t1006, 7
  %t1008 = icmp eq i64 %t1007, 0
  br i1 %t1008, label %fixfast237, label %fixslow238
fixfast237:
  %t1009 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t1010 = extractvalue {i64, i1} %t1009, 0
  %t1011 = extractvalue {i64, i1} %t1009, 1
  br i1 %t1011, label %fixslow238, label %fixmerge239
fixslow238:
  %t1012 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge239
fixmerge239:
  %t1013 = phi i64 [ %t1010, %fixfast237 ], [ %t1012, %fixslow238 ]
  %t1014 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t1013, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1014
}

define fastcc i64 @"emit.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1015 = icmp eq i64 %argc, 4
  br i1 %t1015, label %argok241, label %arityerr240
arityerr240:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.81)
  unreachable
argok241:
  %t1016 = call i64 @rt_car(i64 %a2)
  %t1017 = call i64 @rt_cdr(i64 %a2)
  %t1018 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t1019 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t1018, i64 1, i64 %t1017, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1020 = load i64, ptr @.sym.slot.83
  %t1021 = icmp eq i64 %t1020, 0
  br i1 %t1021, label %intern242, label %interned243
intern242:
  %t1022 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t1022, ptr @.sym.slot.83
  br label %interned243
interned243:
  %t1023 = phi i64 [ %t1020, %argok241 ], [ %t1022, %intern242 ]
  %t1024 = call i64 @rt_eq_p(i64 %t1016, i64 %t1023)
  %t1025 = icmp ne i64 %t1024, 1
  br i1 %t1025, label %then244, label %else245
then244:
  %t1026 = ptrtoint ptr @.str.obj.85 to i64
  %t1027 = or i64 %t1026, 7
  %t1028 = ptrtoint ptr @.str.obj.87 to i64
  %t1029 = or i64 %t1028, 7
  %t1030 = call i64 @rt_cons(i64 %t1027, i64 %t1029)
  br label %merge246
else245:
  %t1031 = load i64, ptr @.sym.slot.89
  %t1032 = icmp eq i64 %t1031, 0
  br i1 %t1032, label %intern247, label %interned248
intern247:
  %t1033 = call i64 @rt_intern(ptr @.str.sym.88)
  store i64 %t1033, ptr @.sym.slot.89
  br label %interned248
interned248:
  %t1034 = phi i64 [ %t1031, %else245 ], [ %t1033, %intern247 ]
  %t1035 = call i64 @rt_eq_p(i64 %t1016, i64 %t1034)
  %t1036 = icmp ne i64 %t1035, 1
  br i1 %t1036, label %then249, label %else250
then249:
  %t1037 = ptrtoint ptr @.str.obj.91 to i64
  %t1038 = or i64 %t1037, 7
  %t1039 = ptrtoint ptr @.str.obj.87 to i64
  %t1040 = or i64 %t1039, 7
  %t1041 = call i64 @rt_cons(i64 %t1038, i64 %t1040)
  br label %merge251
else250:
  %t1042 = load i64, ptr @.sym.slot.93
  %t1043 = icmp eq i64 %t1042, 0
  br i1 %t1043, label %intern252, label %interned253
intern252:
  %t1044 = call i64 @rt_intern(ptr @.str.sym.92)
  store i64 %t1044, ptr @.sym.slot.93
  br label %interned253
interned253:
  %t1045 = phi i64 [ %t1042, %else250 ], [ %t1044, %intern252 ]
  %t1046 = call i64 @rt_eq_p(i64 %t1016, i64 %t1045)
  %t1047 = icmp ne i64 %t1046, 1
  br i1 %t1047, label %then254, label %else255
then254:
  %t1048 = ptrtoint ptr @.str.obj.95 to i64
  %t1049 = or i64 %t1048, 7
  %t1050 = call i64 @rt_string_ref(i64 %a0, i64 %t1019)
  %t1051 = call i64 @rt_char_to_integer(i64 %t1050)
  %t1052 = or i64 %t1051, 728
  %t1053 = and i64 %t1052, 7
  %t1054 = icmp eq i64 %t1053, 0
  br i1 %t1054, label %fixfast257, label %fixslow258
fixfast257:
  %t1055 = icmp eq i64 %t1051, 728
  %t1056 = select i1 %t1055, i64 257, i64 1
  br label %fixmerge259
fixslow258:
  %t1057 = call i64 @rt_num_eq(i64 %t1051, i64 728)
  br label %fixmerge259
fixmerge259:
  %t1058 = phi i64 [ %t1056, %fixfast257 ], [ %t1057, %fixslow258 ]
  %t1059 = icmp ne i64 %t1058, 1
  br i1 %t1059, label %then260, label %else261
then260:
  %t1060 = ptrtoint ptr @.str.obj.97 to i64
  %t1061 = or i64 %t1060, 7
  br label %merge262
else261:
  %t1062 = or i64 %t1051, 280
  %t1063 = and i64 %t1062, 7
  %t1064 = icmp eq i64 %t1063, 0
  br i1 %t1064, label %fixfast263, label %fixslow264
fixfast263:
  %t1065 = icmp eq i64 %t1051, 280
  %t1066 = select i1 %t1065, i64 257, i64 1
  br label %fixmerge265
fixslow264:
  %t1067 = call i64 @rt_num_eq(i64 %t1051, i64 280)
  br label %fixmerge265
fixmerge265:
  %t1068 = phi i64 [ %t1066, %fixfast263 ], [ %t1067, %fixslow264 ]
  %t1069 = icmp ne i64 %t1068, 1
  br i1 %t1069, label %then266, label %else267
then266:
  %t1070 = or i64 %t1019, 8
  %t1071 = and i64 %t1070, 7
  %t1072 = icmp eq i64 %t1071, 0
  br i1 %t1072, label %fixfast269, label %fixslow270
fixfast269:
  %t1073 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1019, i64 8)
  %t1074 = extractvalue {i64, i1} %t1073, 0
  %t1075 = extractvalue {i64, i1} %t1073, 1
  br i1 %t1075, label %fixslow270, label %fixmerge271
fixslow270:
  %t1076 = call i64 @rt_add(i64 %t1019, i64 8)
  br label %fixmerge271
fixmerge271:
  %t1077 = phi i64 [ %t1074, %fixfast269 ], [ %t1076, %fixslow270 ]
  %t1078 = or i64 %t1077, %a1
  %t1079 = and i64 %t1078, 7
  %t1080 = icmp eq i64 %t1079, 0
  br i1 %t1080, label %fixfast272, label %fixslow273
fixfast272:
  %t1081 = icmp slt i64 %t1077, %a1
  %t1082 = select i1 %t1081, i64 257, i64 1
  br label %fixmerge274
fixslow273:
  %t1083 = call i64 @rt_lt(i64 %t1077, i64 %a1)
  br label %fixmerge274
fixmerge274:
  %t1084 = phi i64 [ %t1082, %fixfast272 ], [ %t1083, %fixslow273 ]
  %t1085 = icmp ne i64 %t1084, 1
  br i1 %t1085, label %then275, label %else276
then275:
  %t1086 = or i64 %t1019, 8
  %t1087 = and i64 %t1086, 7
  %t1088 = icmp eq i64 %t1087, 0
  br i1 %t1088, label %fixfast278, label %fixslow279
fixfast278:
  %t1089 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1019, i64 8)
  %t1090 = extractvalue {i64, i1} %t1089, 0
  %t1091 = extractvalue {i64, i1} %t1089, 1
  br i1 %t1091, label %fixslow279, label %fixmerge280
fixslow279:
  %t1092 = call i64 @rt_add(i64 %t1019, i64 8)
  br label %fixmerge280
fixmerge280:
  %t1093 = phi i64 [ %t1090, %fixfast278 ], [ %t1092, %fixslow279 ]
  %t1094 = call i64 @rt_string_ref(i64 %a0, i64 %t1093)
  %t1095 = call i64 @rt_char_to_integer(i64 %t1094)
  %t1096 = or i64 %t1095, 936
  %t1097 = and i64 %t1096, 7
  %t1098 = icmp eq i64 %t1097, 0
  br i1 %t1098, label %fixfast281, label %fixslow282
fixfast281:
  %t1099 = icmp eq i64 %t1095, 936
  %t1100 = select i1 %t1099, i64 257, i64 1
  br label %fixmerge283
fixslow282:
  %t1101 = call i64 @rt_num_eq(i64 %t1095, i64 936)
  br label %fixmerge283
fixmerge283:
  %t1102 = phi i64 [ %t1100, %fixfast281 ], [ %t1101, %fixslow282 ]
  br label %merge277
else276:
  br label %merge277
merge277:
  %t1103 = phi i64 [ %t1102, %fixmerge283 ], [ 1, %else276 ]
  br label %merge268
else267:
  br label %merge268
merge268:
  %t1104 = phi i64 [ %t1103, %merge277 ], [ 1, %else267 ]
  %t1105 = icmp ne i64 %t1104, 1
  br i1 %t1105, label %then284, label %else285
then284:
  %t1106 = ptrtoint ptr @.str.obj.99 to i64
  %t1107 = or i64 %t1106, 7
  br label %merge286
else285:
  %t1108 = or i64 %t1051, 280
  %t1109 = and i64 %t1108, 7
  %t1110 = icmp eq i64 %t1109, 0
  br i1 %t1110, label %fixfast287, label %fixslow288
fixfast287:
  %t1111 = icmp eq i64 %t1051, 280
  %t1112 = select i1 %t1111, i64 257, i64 1
  br label %fixmerge289
fixslow288:
  %t1113 = call i64 @rt_num_eq(i64 %t1051, i64 280)
  br label %fixmerge289
fixmerge289:
  %t1114 = phi i64 [ %t1112, %fixfast287 ], [ %t1113, %fixslow288 ]
  %t1115 = icmp ne i64 %t1114, 1
  br i1 %t1115, label %then290, label %else291
then290:
  %t1116 = ptrtoint ptr @.str.obj.101 to i64
  %t1117 = or i64 %t1116, 7
  br label %merge292
else291:
  %t1118 = ptrtoint ptr @.str.obj.103 to i64
  %t1119 = or i64 %t1118, 7
  br label %merge292
merge292:
  %t1120 = phi i64 [ %t1117, %then290 ], [ %t1119, %else291 ]
  br label %merge286
merge286:
  %t1121 = phi i64 [ %t1107, %then284 ], [ %t1120, %merge292 ]
  br label %merge262
merge262:
  %t1122 = phi i64 [ %t1061, %then260 ], [ %t1121, %merge286 ]
  %t1123 = call i64 @rt_string_append(i64 %t1049, i64 %t1122)
  %t1124 = ptrtoint ptr @.str.obj.87 to i64
  %t1125 = or i64 %t1124, 7
  %t1126 = call i64 @rt_cons(i64 %t1123, i64 %t1125)
  br label %merge256
else255:
  %t1127 = load i64, ptr @.sym.slot.105
  %t1128 = icmp eq i64 %t1127, 0
  br i1 %t1128, label %intern293, label %interned294
intern293:
  %t1129 = call i64 @rt_intern(ptr @.str.sym.104)
  store i64 %t1129, ptr @.sym.slot.105
  br label %interned294
interned294:
  %t1130 = phi i64 [ %t1127, %else255 ], [ %t1129, %intern293 ]
  %t1131 = call i64 @rt_eq_p(i64 %t1016, i64 %t1130)
  %t1132 = icmp ne i64 %t1131, 1
  br i1 %t1132, label %then295, label %else296
then295:
  %t1133 = ptrtoint ptr @.str.obj.107 to i64
  %t1134 = or i64 %t1133, 7
  %t1135 = ptrtoint ptr @.str.obj.87 to i64
  %t1136 = or i64 %t1135, 7
  %t1137 = call i64 @rt_cons(i64 %t1134, i64 %t1136)
  br label %merge297
else296:
  %t1138 = load i64, ptr @.sym.slot.109
  %t1139 = icmp eq i64 %t1138, 0
  br i1 %t1139, label %intern298, label %interned299
intern298:
  %t1140 = call i64 @rt_intern(ptr @.str.sym.108)
  store i64 %t1140, ptr @.sym.slot.109
  br label %interned299
interned299:
  %t1141 = phi i64 [ %t1138, %else296 ], [ %t1140, %intern298 ]
  %t1142 = call i64 @rt_eq_p(i64 %t1016, i64 %t1141)
  %t1143 = icmp ne i64 %t1142, 1
  br i1 %t1143, label %then300, label %else301
then300:
  %t1144 = ptrtoint ptr @.str.obj.111 to i64
  %t1145 = or i64 %t1144, 7
  %t1146 = call i64 @rt_cons(i64 %t1145, i64 1)
  br label %merge302
else301:
  %t1147 = load i64, ptr @.sym.slot.113
  %t1148 = icmp eq i64 %t1147, 0
  br i1 %t1148, label %intern303, label %interned304
intern303:
  %t1149 = call i64 @rt_intern(ptr @.str.sym.112)
  store i64 %t1149, ptr @.sym.slot.113
  br label %interned304
interned304:
  %t1150 = phi i64 [ %t1147, %else301 ], [ %t1149, %intern303 ]
  %t1151 = call i64 @rt_eq_p(i64 %t1016, i64 %t1150)
  %t1152 = icmp ne i64 %t1151, 1
  br i1 %t1152, label %then305, label %else306
then305:
  %t1153 = ptrtoint ptr @.str.obj.115 to i64
  %t1154 = or i64 %t1153, 7
  %t1155 = call i64 @rt_cons(i64 %t1154, i64 1)
  br label %merge307
else306:
  %t1156 = load i64, ptr @.sym.slot.117
  %t1157 = icmp eq i64 %t1156, 0
  br i1 %t1157, label %intern308, label %interned309
intern308:
  %t1158 = call i64 @rt_intern(ptr @.str.sym.116)
  store i64 %t1158, ptr @.sym.slot.117
  br label %interned309
interned309:
  %t1159 = phi i64 [ %t1156, %else306 ], [ %t1158, %intern308 ]
  %t1160 = call i64 @rt_eq_p(i64 %t1016, i64 %t1159)
  %t1161 = icmp ne i64 %t1160, 1
  br i1 %t1161, label %then310, label %else311
then310:
  %t1162 = ptrtoint ptr @.str.obj.119 to i64
  %t1163 = or i64 %t1162, 7
  %t1164 = call i64 @rt_cons(i64 %t1163, i64 1)
  br label %merge312
else311:
  %t1165 = load i64, ptr @.sym.slot.121
  %t1166 = icmp eq i64 %t1165, 0
  br i1 %t1166, label %intern313, label %interned314
intern313:
  %t1167 = call i64 @rt_intern(ptr @.str.sym.120)
  store i64 %t1167, ptr @.sym.slot.121
  br label %interned314
interned314:
  %t1168 = phi i64 [ %t1165, %else311 ], [ %t1167, %intern313 ]
  %t1169 = call i64 @rt_eq_p(i64 %t1016, i64 %t1168)
  %t1170 = icmp ne i64 %t1169, 1
  br i1 %t1170, label %then315, label %else316
then315:
  %t1171 = ptrtoint ptr @.str.obj.123 to i64
  %t1172 = or i64 %t1171, 7
  %t1173 = call i64 @rt_cons(i64 %t1172, i64 1)
  br label %merge317
else316:
  %t1174 = load i64, ptr @.sym.slot.125
  %t1175 = icmp eq i64 %t1174, 0
  br i1 %t1175, label %intern318, label %interned319
intern318:
  %t1176 = call i64 @rt_intern(ptr @.str.sym.124)
  store i64 %t1176, ptr @.sym.slot.125
  br label %interned319
interned319:
  %t1177 = phi i64 [ %t1174, %else316 ], [ %t1176, %intern318 ]
  %t1178 = call i64 @rt_eq_p(i64 %t1016, i64 %t1177)
  %t1179 = icmp ne i64 %t1178, 1
  br i1 %t1179, label %then320, label %else321
then320:
  %t1180 = ptrtoint ptr @.str.obj.127 to i64
  %t1181 = or i64 %t1180, 7
  %t1182 = call i64 @rt_cons(i64 %t1181, i64 1)
  br label %merge322
else321:
  %t1183 = load i64, ptr @.sym.slot.129
  %t1184 = icmp eq i64 %t1183, 0
  br i1 %t1184, label %intern323, label %interned324
intern323:
  %t1185 = call i64 @rt_intern(ptr @.str.sym.128)
  store i64 %t1185, ptr @.sym.slot.129
  br label %interned324
interned324:
  %t1186 = phi i64 [ %t1183, %else321 ], [ %t1185, %intern323 ]
  %t1187 = call i64 @rt_eq_p(i64 %t1016, i64 %t1186)
  %t1188 = icmp ne i64 %t1187, 1
  br i1 %t1188, label %then325, label %else326
then325:
  %t1189 = ptrtoint ptr @.str.obj.131 to i64
  %t1190 = or i64 %t1189, 7
  %t1191 = call i64 @rt_cons(i64 %t1190, i64 1)
  br label %merge327
else326:
  %t1192 = load i64, ptr @.sym.slot.133
  %t1193 = icmp eq i64 %t1192, 0
  br i1 %t1193, label %intern328, label %interned329
intern328:
  %t1194 = call i64 @rt_intern(ptr @.str.sym.132)
  store i64 %t1194, ptr @.sym.slot.133
  br label %interned329
interned329:
  %t1195 = phi i64 [ %t1192, %else326 ], [ %t1194, %intern328 ]
  %t1196 = call i64 @rt_eq_p(i64 %t1016, i64 %t1195)
  %t1197 = icmp ne i64 %t1196, 1
  br i1 %t1197, label %then330, label %else331
then330:
  %t1198 = ptrtoint ptr @.str.obj.135 to i64
  %t1199 = or i64 %t1198, 7
  %t1200 = ptrtoint ptr @.str.obj.137 to i64
  %t1201 = or i64 %t1200, 7
  %t1202 = call i64 @rt_cons(i64 %t1199, i64 %t1201)
  br label %merge332
else331:
  %t1203 = load i64, ptr @.sym.slot.139
  %t1204 = icmp eq i64 %t1203, 0
  br i1 %t1204, label %intern333, label %interned334
intern333:
  %t1205 = call i64 @rt_intern(ptr @.str.sym.138)
  store i64 %t1205, ptr @.sym.slot.139
  br label %interned334
interned334:
  %t1206 = phi i64 [ %t1203, %else331 ], [ %t1205, %intern333 ]
  %t1207 = call i64 @rt_eq_p(i64 %t1016, i64 %t1206)
  %t1208 = icmp ne i64 %t1207, 1
  br i1 %t1208, label %then335, label %else336
then335:
  %t1209 = ptrtoint ptr @.str.obj.141 to i64
  %t1210 = or i64 %t1209, 7
  %t1211 = ptrtoint ptr @.str.obj.137 to i64
  %t1212 = or i64 %t1211, 7
  %t1213 = call i64 @rt_cons(i64 %t1210, i64 %t1212)
  br label %merge337
else336:
  %t1214 = load i64, ptr @.sym.slot.143
  %t1215 = icmp eq i64 %t1214, 0
  br i1 %t1215, label %intern338, label %interned339
intern338:
  %t1216 = call i64 @rt_intern(ptr @.str.sym.142)
  store i64 %t1216, ptr @.sym.slot.143
  br label %interned339
interned339:
  %t1217 = phi i64 [ %t1214, %else336 ], [ %t1216, %intern338 ]
  %t1218 = call i64 @rt_eq_p(i64 %t1016, i64 %t1217)
  %t1219 = icmp ne i64 %t1218, 1
  br i1 %t1219, label %then340, label %else341
then340:
  %t1220 = ptrtoint ptr @.str.obj.145 to i64
  %t1221 = or i64 %t1220, 7
  %t1222 = ptrtoint ptr @.str.obj.147 to i64
  %t1223 = or i64 %t1222, 7
  %t1224 = call i64 @rt_string_append(i64 %t1221, i64 %t1223)
  %t1225 = call i64 @rt_cons(i64 %t1224, i64 1)
  br label %merge342
else341:
  %t1226 = ptrtoint ptr @.str.obj.149 to i64
  %t1227 = or i64 %t1226, 7
  %t1228 = call i64 @rt_cons(i64 %t1227, i64 1)
  br label %merge342
merge342:
  %t1229 = phi i64 [ %t1225, %then340 ], [ %t1228, %else341 ]
  br label %merge337
merge337:
  %t1230 = phi i64 [ %t1213, %then335 ], [ %t1229, %merge342 ]
  br label %merge332
merge332:
  %t1231 = phi i64 [ %t1202, %then330 ], [ %t1230, %merge337 ]
  br label %merge327
merge327:
  %t1232 = phi i64 [ %t1191, %then325 ], [ %t1231, %merge332 ]
  br label %merge322
merge322:
  %t1233 = phi i64 [ %t1182, %then320 ], [ %t1232, %merge327 ]
  br label %merge317
merge317:
  %t1234 = phi i64 [ %t1173, %then315 ], [ %t1233, %merge322 ]
  br label %merge312
merge312:
  %t1235 = phi i64 [ %t1164, %then310 ], [ %t1234, %merge317 ]
  br label %merge307
merge307:
  %t1236 = phi i64 [ %t1155, %then305 ], [ %t1235, %merge312 ]
  br label %merge302
merge302:
  %t1237 = phi i64 [ %t1146, %then300 ], [ %t1236, %merge307 ]
  br label %merge297
merge297:
  %t1238 = phi i64 [ %t1137, %then295 ], [ %t1237, %merge302 ]
  br label %merge256
merge256:
  %t1239 = phi i64 [ %t1126, %merge262 ], [ %t1238, %merge297 ]
  br label %merge251
merge251:
  %t1240 = phi i64 [ %t1041, %then249 ], [ %t1239, %merge256 ]
  br label %merge246
merge246:
  %t1241 = phi i64 [ %t1030, %then244 ], [ %t1240, %merge251 ]
  %t1242 = call i64 @rt_car(i64 %t1241)
  %t1243 = call i64 @rt_cdr(i64 %t1241)
  %t1244 = icmp ne i64 %a3, 1
  br i1 %t1244, label %then343, label %else344
then343:
  %t1245 = call ptr @rt_alloc_words(i64 5)
  %t1246 = ptrtoint ptr %t1245 to i64
  store i64 ptrtoint (ptr @"emit.base:code_253" to i64), ptr %t1245
  %t1247 = or i64 %t1246, 4
  %t1248 = getelementptr i64, ptr %t1245, i64 1
  store i64 %t1019, ptr %t1248
  %t1249 = getelementptr i64, ptr %t1245, i64 2
  store i64 %a3, ptr %t1249
  %t1250 = getelementptr i64, ptr %t1245, i64 3
  store i64 %a0, ptr %t1250
  %t1251 = getelementptr i64, ptr %t1245, i64 4
  store i64 %t1247, ptr %t1251
  %t1252 = call fastcc i64 @"emit.base:code_253"(i64 %t1247, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1253 = icmp ne i64 %t1243, 1
  br i1 %t1253, label %then345, label %else346
then345:
  %t1254 = call i64 @rt_string_append(i64 %t1252, i64 %t1242)
  %t1255 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1255)
  %t1256 = and i64 %t1255, -8
  %t1257 = inttoptr i64 %t1256 to ptr
  %t1258 = load i64, ptr %t1257
  %t1259 = inttoptr i64 %t1258 to ptr
  %t1260 = musttail call fastcc i64 %t1259(i64 %t1255, i64 1, i64 %t1254, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1260
else346:
  %t1261 = call i64 @rt_string_append(i64 %t1252, i64 %t1242)
  %t1262 = load i64, ptr @"emit.internal:rd-token-at"
  %t1263 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1262, i64 3, i64 %a0, i64 %a1, i64 %t1019, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1264 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1264)
  %t1265 = and i64 %t1264, -8
  %t1266 = inttoptr i64 %t1265 to ptr
  %t1267 = load i64, ptr %t1266
  %t1268 = inttoptr i64 %t1267 to ptr
  %t1269 = musttail call fastcc i64 %t1268(i64 %t1264, i64 2, i64 %t1261, i64 %t1263, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1269
else344:
  %t1270 = icmp ne i64 %t1243, 1
  br i1 %t1270, label %then347, label %else348
then347:
  %t1271 = load i64, ptr @.sym.slot.15
  %t1272 = icmp eq i64 %t1271, 0
  br i1 %t1272, label %intern349, label %interned350
intern349:
  %t1273 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1273, ptr @.sym.slot.15
  br label %interned350
interned350:
  %t1274 = phi i64 [ %t1271, %then347 ], [ %t1273, %intern349 ]
  %t1275 = call i64 @rt_string_append(i64 %t1242, i64 %t1243)
  %t1276 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1276)
  %t1277 = and i64 %t1276, -8
  %t1278 = inttoptr i64 %t1277 to ptr
  %t1279 = load i64, ptr %t1278
  %t1280 = inttoptr i64 %t1279 to ptr
  %t1281 = musttail call fastcc i64 %t1280(i64 %t1276, i64 3, i64 %t1274, i64 %t1275, i64 %t1019, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1281
else348:
  %t1282 = load i64, ptr @.sym.slot.15
  %t1283 = icmp eq i64 %t1282, 0
  br i1 %t1283, label %intern351, label %interned352
intern351:
  %t1284 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1284, ptr @.sym.slot.15
  br label %interned352
interned352:
  %t1285 = phi i64 [ %t1282, %else348 ], [ %t1284, %intern351 ]
  %t1286 = load i64, ptr @"emit.internal:rd-token-at"
  %t1287 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1286, i64 3, i64 %a0, i64 %a1, i64 %t1019, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1288 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1288)
  %t1289 = and i64 %t1288, -8
  %t1290 = inttoptr i64 %t1289 to ptr
  %t1291 = load i64, ptr %t1290
  %t1292 = inttoptr i64 %t1291 to ptr
  %t1293 = musttail call fastcc i64 %t1292(i64 %t1288, i64 3, i64 %t1285, i64 %t1242, i64 %t1287, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1293
}

define fastcc i64 @"emit.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1297 = icmp eq i64 %argc, 1
  br i1 %t1297, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.151)
  unreachable
argok354:
  %t1298 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1299 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1298, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1300 = call i64 @rt_string_length(i64 %a0)
  %t1301 = load i64, ptr @"emit.internal:rd-state"
  %t1302 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1301, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1303 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1304 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1303, i64 4, i64 %a0, i64 %t1300, i64 0, i64 %t1302, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1305 = load i64, ptr @"emit.internal:rd-datum"
  %t1306 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1305, i64 4, i64 %a0, i64 %t1300, i64 %t1304, i64 %t1302, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1307 = load i64, ptr @"emit.internal:rd-finish"
  %t1308 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1307, i64 2, i64 %t1302, i64 %t1306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1309 = call i64 @rt_cdr(i64 %t1308)
  %t1310 = load i64, ptr @"emit.internal:rd-fail?"
  %t1311 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1310, i64 1, i64 %t1309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1312 = icmp ne i64 %t1311, 1
  br i1 %t1312, label %then355, label %else356
then355:
  %t1313 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1313)
  %t1314 = and i64 %t1313, -8
  %t1315 = inttoptr i64 %t1314 to ptr
  %t1316 = load i64, ptr %t1315
  %t1317 = inttoptr i64 %t1316 to ptr
  %t1318 = musttail call fastcc i64 %t1317(i64 %t1313, i64 4, i64 %a0, i64 %t1300, i64 %t1308, i64 1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1318
else356:
  %t1319 = call i64 @rt_car(i64 %t1308)
  ret i64 %t1319
}

define fastcc i64 @"emit.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1323 = icmp eq i64 %argc, 1
  br i1 %t1323, label %argok358, label %arityerr357
arityerr357:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.153)
  unreachable
argok358:
  %t1324 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1324)
  %t1325 = and i64 %t1324, -8
  %t1326 = inttoptr i64 %t1325 to ptr
  %t1327 = load i64, ptr %t1326
  %t1328 = inttoptr i64 %t1327 to ptr
  %t1329 = musttail call fastcc i64 %t1328(i64 %t1324, i64 3, i64 %a0, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1329
}

define fastcc i64 @"emit.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1333 = icmp eq i64 %argc, 1
  br i1 %t1333, label %argok360, label %arityerr359
arityerr359:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.155)
  unreachable
argok360:
  %t1334 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1334)
  %t1335 = and i64 %t1334, -8
  %t1336 = inttoptr i64 %t1335 to ptr
  %t1337 = load i64, ptr %t1336
  %t1338 = inttoptr i64 %t1337 to ptr
  %t1339 = musttail call fastcc i64 %t1338(i64 %t1334, i64 3, i64 %a0, i64 257, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1339
}

define fastcc i64 @"emit.base:code:read-all-from-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1343 = icmp eq i64 %argc, 2
  br i1 %t1343, label %argok362, label %arityerr361
arityerr361:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.157)
  unreachable
argok362:
  %t1344 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1344)
  %t1345 = and i64 %t1344, -8
  %t1346 = inttoptr i64 %t1345 to ptr
  %t1347 = load i64, ptr %t1346
  %t1348 = inttoptr i64 %t1347 to ptr
  %t1349 = musttail call fastcc i64 %t1348(i64 %t1344, i64 3, i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1349
}

define fastcc i64 @"emit.base:code:read-all-from-source-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1353 = icmp eq i64 %argc, 2
  br i1 %t1353, label %argok364, label %arityerr363
arityerr363:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.159)
  unreachable
argok364:
  %t1354 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1354)
  %t1355 = and i64 %t1354, -8
  %t1356 = inttoptr i64 %t1355 to ptr
  %t1357 = load i64, ptr %t1356
  %t1358 = inttoptr i64 %t1357 to ptr
  %t1359 = musttail call fastcc i64 %t1358(i64 %t1354, i64 3, i64 %a0, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1359
}

define fastcc i64 @"emit.base:code_283"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1363 = icmp eq i64 %argc, 2
  br i1 %t1363, label %argok366, label %arityerr365
arityerr365:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.161)
  unreachable
argok366:
  %t1364 = load i64, ptr @"emit.internal:rd-fail?"
  %t1365 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1364, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1366 = icmp ne i64 %t1365, 1
  br i1 %t1366, label %then367, label %else368
then367:
  %t1367 = and i64 %self, -8
  %t1368 = inttoptr i64 %t1367 to ptr
  %t1369 = getelementptr i64, ptr %t1368, i64 1
  %t1370 = load i64, ptr %t1369
  %t1371 = and i64 %self, -8
  %t1372 = inttoptr i64 %t1371 to ptr
  %t1373 = getelementptr i64, ptr %t1372, i64 2
  %t1374 = load i64, ptr %t1373
  %t1375 = load i64, ptr @.sym.slot.83
  %t1376 = icmp eq i64 %t1375, 0
  br i1 %t1376, label %intern369, label %interned370
intern369:
  %t1377 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t1377, ptr @.sym.slot.83
  br label %interned370
interned370:
  %t1378 = phi i64 [ %t1375, %then367 ], [ %t1377, %intern369 ]
  %t1379 = call i64 @rt_cons(i64 %t1378, i64 %a0)
  %t1380 = and i64 %self, -8
  %t1381 = inttoptr i64 %t1380 to ptr
  %t1382 = getelementptr i64, ptr %t1381, i64 3
  %t1383 = load i64, ptr %t1382
  %t1384 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1384)
  %t1385 = and i64 %t1384, -8
  %t1386 = inttoptr i64 %t1385 to ptr
  %t1387 = load i64, ptr %t1386
  %t1388 = inttoptr i64 %t1387 to ptr
  %t1389 = musttail call fastcc i64 %t1388(i64 %t1384, i64 4, i64 %t1370, i64 %t1374, i64 %t1379, i64 %t1383, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1389
else368:
  %t1390 = and i64 %self, -8
  %t1391 = inttoptr i64 %t1390 to ptr
  %t1392 = getelementptr i64, ptr %t1391, i64 2
  %t1393 = load i64, ptr %t1392
  %t1394 = or i64 %a0, %t1393
  %t1395 = and i64 %t1394, 7
  %t1396 = icmp eq i64 %t1395, 0
  br i1 %t1396, label %fixfast371, label %fixslow372
fixfast371:
  %t1397 = icmp slt i64 %a0, %t1393
  %t1398 = select i1 %t1397, i64 257, i64 1
  br label %fixmerge373
fixslow372:
  %t1399 = call i64 @rt_lt(i64 %a0, i64 %t1393)
  br label %fixmerge373
fixmerge373:
  %t1400 = phi i64 [ %t1398, %fixfast371 ], [ %t1399, %fixslow372 ]
  %t1401 = icmp ne i64 %t1400, 1
  br i1 %t1401, label %then374, label %else375
then374:
  %t1402 = and i64 %self, -8
  %t1403 = inttoptr i64 %t1402 to ptr
  %t1404 = getelementptr i64, ptr %t1403, i64 4
  %t1405 = load i64, ptr %t1404
  %t1406 = load i64, ptr @"emit.internal:rd-state-child"
  %t1407 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t1406, i64 1, i64 %t1405, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1408 = and i64 %self, -8
  %t1409 = inttoptr i64 %t1408 to ptr
  %t1410 = getelementptr i64, ptr %t1409, i64 1
  %t1411 = load i64, ptr %t1410
  %t1412 = and i64 %self, -8
  %t1413 = inttoptr i64 %t1412 to ptr
  %t1414 = getelementptr i64, ptr %t1413, i64 2
  %t1415 = load i64, ptr %t1414
  %t1416 = load i64, ptr @"emit.internal:rd-datum"
  %t1417 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1416, i64 4, i64 %t1411, i64 %t1415, i64 %a0, i64 %t1407, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1418 = load i64, ptr @"emit.internal:rd-finish"
  %t1419 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1418, i64 2, i64 %t1407, i64 %t1417, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1420 = call i64 @rt_cdr(i64 %t1419)
  %t1421 = load i64, ptr @"emit.internal:rd-fail?"
  %t1422 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1421, i64 1, i64 %t1420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1423 = icmp ne i64 %t1422, 1
  br i1 %t1423, label %then376, label %else377
then376:
  %t1424 = and i64 %self, -8
  %t1425 = inttoptr i64 %t1424 to ptr
  %t1426 = getelementptr i64, ptr %t1425, i64 1
  %t1427 = load i64, ptr %t1426
  %t1428 = and i64 %self, -8
  %t1429 = inttoptr i64 %t1428 to ptr
  %t1430 = getelementptr i64, ptr %t1429, i64 2
  %t1431 = load i64, ptr %t1430
  %t1432 = and i64 %self, -8
  %t1433 = inttoptr i64 %t1432 to ptr
  %t1434 = getelementptr i64, ptr %t1433, i64 3
  %t1435 = load i64, ptr %t1434
  %t1436 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1436)
  %t1437 = and i64 %t1436, -8
  %t1438 = inttoptr i64 %t1437 to ptr
  %t1439 = load i64, ptr %t1438
  %t1440 = inttoptr i64 %t1439 to ptr
  %t1441 = musttail call fastcc i64 %t1440(i64 %t1436, i64 4, i64 %t1427, i64 %t1431, i64 %t1419, i64 %t1435, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1441
else377:
  %t1442 = and i64 %self, -8
  %t1443 = inttoptr i64 %t1442 to ptr
  %t1444 = getelementptr i64, ptr %t1443, i64 1
  %t1445 = load i64, ptr %t1444
  %t1446 = and i64 %self, -8
  %t1447 = inttoptr i64 %t1446 to ptr
  %t1448 = getelementptr i64, ptr %t1447, i64 2
  %t1449 = load i64, ptr %t1448
  %t1450 = call i64 @rt_cdr(i64 %t1419)
  %t1451 = and i64 %self, -8
  %t1452 = inttoptr i64 %t1451 to ptr
  %t1453 = getelementptr i64, ptr %t1452, i64 4
  %t1454 = load i64, ptr %t1453
  %t1455 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1456 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1455, i64 4, i64 %t1445, i64 %t1449, i64 %t1450, i64 %t1454, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1457 = call i64 @rt_car(i64 %t1419)
  %t1458 = call i64 @rt_cons(i64 %t1457, i64 %a1)
  %t1459 = musttail call fastcc i64 @"emit.base:code_283"(i64 %self, i64 2, i64 %t1456, i64 %t1458, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1459
else375:
  %t1460 = load i64, ptr @"scheme.base:reverse"
  %t1461 = musttail call fastcc i64 @"scheme.base:code:reverse"(i64 %t1460, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1461
}

define fastcc i64 @"emit.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1462 = icmp eq i64 %argc, 3
  br i1 %t1462, label %argok379, label %arityerr378
arityerr378:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.163)
  unreachable
argok379:
  %t1463 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1464 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1463, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1465 = call i64 @rt_string_length(i64 %a0)
  %t1466 = load i64, ptr @"emit.internal:rd-state"
  %t1467 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1466, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1468 = call ptr @rt_alloc_words(i64 6)
  %t1469 = ptrtoint ptr %t1468 to i64
  store i64 ptrtoint (ptr @"emit.base:code_283" to i64), ptr %t1468
  %t1470 = or i64 %t1469, 4
  %t1471 = getelementptr i64, ptr %t1468, i64 1
  store i64 %a0, ptr %t1471
  %t1472 = getelementptr i64, ptr %t1468, i64 2
  store i64 %t1465, ptr %t1472
  %t1473 = getelementptr i64, ptr %t1468, i64 3
  store i64 %a2, ptr %t1473
  %t1474 = getelementptr i64, ptr %t1468, i64 4
  store i64 %t1467, ptr %t1474
  %t1475 = getelementptr i64, ptr %t1468, i64 5
  store i64 %t1470, ptr %t1475
  %t1476 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1477 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1476, i64 4, i64 %a0, i64 %t1465, i64 0, i64 %t1467, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1478 = musttail call fastcc i64 @"emit.base:code_283"(i64 %t1470, i64 2, i64 %t1477, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1478
}

define fastcc i64 @"emit.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1482 = icmp eq i64 %argc, 1
  br i1 %t1482, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.165)
  unreachable
argok381:
  %t1483 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t1483
}

define i64 @"emit.base:__init_1"() {
entry:
  %t17 = ptrtoint ptr @"clo.emit.base:code:fold-left" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root_slot(ptr @"emit.base:fold-left", i64 %t18)
  store i64 %t19, ptr @"emit.base:fold-left"
  ret i64 17
}

define i64 @"emit.base:__init_2"() {
entry:
  %t37 = ptrtoint ptr @"clo.emit.base:code:andmap" to i64
  %t38 = or i64 %t37, 4
  %t39 = call i64 @rt_root_slot(ptr @"emit.base:andmap", i64 %t38)
  store i64 %t39, ptr @"emit.base:andmap"
  ret i64 17
}

define i64 @"emit.base:__init_3"() {
entry:
  %t57 = ptrtoint ptr @"clo.emit.base:code:memp" to i64
  %t58 = or i64 %t57, 4
  %t59 = call i64 @rt_root_slot(ptr @"emit.base:memp", i64 %t58)
  store i64 %t59, ptr @"emit.base:memp"
  ret i64 17
}

define i64 @"emit.base:__init_4"() {
entry:
  %t81 = ptrtoint ptr @"clo.emit.base:code:list-head" to i64
  %t82 = or i64 %t81, 4
  %t83 = call i64 @rt_root_slot(ptr @"emit.base:list-head", i64 %t82)
  store i64 %t83, ptr @"emit.base:list-head"
  ret i64 17
}

define i64 @"emit.base:__init_5"() {
entry:
  %t100 = ptrtoint ptr @"clo.emit.base:code:%raise-kinded" to i64
  %t101 = or i64 %t100, 4
  %t102 = call i64 @rt_root_slot(ptr @"emit.base:%raise-kinded", i64 %t101)
  store i64 %t102, ptr @"emit.base:%raise-kinded"
  ret i64 17
}

define i64 @"emit.base:__init_6"() {
entry:
  %t133 = ptrtoint ptr @"clo.emit.base:code:%read-error" to i64
  %t134 = or i64 %t133, 4
  %t135 = call i64 @rt_root_slot(ptr @"emit.base:%read-error", i64 %t134)
  store i64 %t135, ptr @"emit.base:%read-error"
  ret i64 17
}

define i64 @"emit.base:__init_7"() {
entry:
  %t197 = ptrtoint ptr @"clo.emit.base:code:with-parameters" to i64
  %t198 = or i64 %t197, 4
  %t199 = call i64 @rt_root_slot(ptr @"emit.base:with-parameters", i64 %t198)
  store i64 %t199, ptr @"emit.base:with-parameters"
  ret i64 17
}

define i64 @"emit.base:__init_8"() {
entry:
  %t200 = call i64 @rt_root_slot(ptr @"emit.base:%ht-initial-buckets", i64 64)
  store i64 %t200, ptr @"emit.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_9"() {
entry:
  %t201 = call i64 @rt_root_slot(ptr @"emit.base:%ht-load-factor", i64 24)
  store i64 %t201, ptr @"emit.base:%ht-load-factor"
  ret i64 17
}

define i64 @"emit.base:__init_10"() {
entry:
  %t208 = ptrtoint ptr @"clo.emit.base:code:make-hash-table" to i64
  %t209 = or i64 %t208, 4
  %t210 = call i64 @rt_root_slot(ptr @"emit.base:make-hash-table", i64 %t209)
  store i64 %t210, ptr @"emit.base:make-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_11"() {
entry:
  %t217 = ptrtoint ptr @"clo.emit.base:code:make-eq-hash-table" to i64
  %t218 = or i64 %t217, 4
  %t219 = call i64 @rt_root_slot(ptr @"emit.base:make-eq-hash-table", i64 %t218)
  store i64 %t219, ptr @"emit.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_12"() {
entry:
  %t222 = ptrtoint ptr @"clo.emit.base:code:hash-table?" to i64
  %t223 = or i64 %t222, 4
  %t224 = call i64 @rt_root_slot(ptr @"emit.base:hash-table?", i64 %t223)
  store i64 %t224, ptr @"emit.base:hash-table?"
  ret i64 17
}

define i64 @"emit.base:__init_13"() {
entry:
  %t228 = ptrtoint ptr @"clo.emit.base:code:%ht-count" to i64
  %t229 = or i64 %t228, 4
  %t230 = call i64 @rt_root_slot(ptr @"emit.base:%ht-count", i64 %t229)
  store i64 %t230, ptr @"emit.base:%ht-count"
  ret i64 17
}

define i64 @"emit.base:__init_14"() {
entry:
  %t234 = ptrtoint ptr @"clo.emit.base:code:%ht-buckets" to i64
  %t235 = or i64 %t234, 4
  %t236 = call i64 @rt_root_slot(ptr @"emit.base:%ht-buckets", i64 %t235)
  store i64 %t236, ptr @"emit.base:%ht-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_15"() {
entry:
  %t240 = ptrtoint ptr @"clo.emit.base:code:%ht-identity?" to i64
  %t241 = or i64 %t240, 4
  %t242 = call i64 @rt_root_slot(ptr @"emit.base:%ht-identity?", i64 %t241)
  store i64 %t242, ptr @"emit.base:%ht-identity?"
  ret i64 17
}

define i64 @"emit.base:__init_16"() {
entry:
  %t246 = ptrtoint ptr @"clo.emit.base:code:%ht-set-count!" to i64
  %t247 = or i64 %t246, 4
  %t248 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-count!", i64 %t247)
  store i64 %t248, ptr @"emit.base:%ht-set-count!"
  ret i64 17
}

define i64 @"emit.base:__init_17"() {
entry:
  %t252 = ptrtoint ptr @"clo.emit.base:code:%ht-set-buckets!" to i64
  %t253 = or i64 %t252, 4
  %t254 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-buckets!", i64 %t253)
  store i64 %t254, ptr @"emit.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"emit.base:__init_18"() {
entry:
  %t265 = ptrtoint ptr @"clo.emit.base:code:%ht-hash" to i64
  %t266 = or i64 %t265, 4
  %t267 = call i64 @rt_root_slot(ptr @"emit.base:%ht-hash", i64 %t266)
  store i64 %t267, ptr @"emit.base:%ht-hash"
  ret i64 17
}

define i64 @"emit.base:__init_19"() {
entry:
  %t278 = ptrtoint ptr @"clo.emit.base:code:%ht-key=?" to i64
  %t279 = or i64 %t278, 4
  %t280 = call i64 @rt_root_slot(ptr @"emit.base:%ht-key=?", i64 %t279)
  store i64 %t280, ptr @"emit.base:%ht-key=?"
  ret i64 17
}

define i64 @"emit.base:__init_20"() {
entry:
  %t289 = ptrtoint ptr @"clo.emit.base:code:%ht-index" to i64
  %t290 = or i64 %t289, 4
  %t291 = call i64 @rt_root_slot(ptr @"emit.base:%ht-index", i64 %t290)
  store i64 %t291, ptr @"emit.base:%ht-index"
  ret i64 17
}

define i64 @"emit.base:__init_21"() {
entry:
  %t312 = ptrtoint ptr @"clo.emit.base:code:%ht-assoc" to i64
  %t313 = or i64 %t312, 4
  %t314 = call i64 @rt_root_slot(ptr @"emit.base:%ht-assoc", i64 %t313)
  store i64 %t314, ptr @"emit.base:%ht-assoc"
  ret i64 17
}

define i64 @"emit.base:__init_22"() {
entry:
  %t337 = ptrtoint ptr @"clo.emit.base:code:%ht-remove" to i64
  %t338 = or i64 %t337, 4
  %t339 = call i64 @rt_root_slot(ptr @"emit.base:%ht-remove", i64 %t338)
  store i64 %t339, ptr @"emit.base:%ht-remove"
  ret i64 17
}

define i64 @"emit.base:__init_23"() {
entry:
  %t363 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref/default" to i64
  %t364 = or i64 %t363, 4
  %t365 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref/default", i64 %t364)
  store i64 %t365, ptr @"emit.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"emit.base:__init_24"() {
entry:
  %t388 = ptrtoint ptr @"clo.emit.base:code:hash-table-contains?" to i64
  %t389 = or i64 %t388, 4
  %t390 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-contains?", i64 %t389)
  store i64 %t390, ptr @"emit.base:hash-table-contains?"
  ret i64 17
}

define i64 @"emit.base:__init_25"() {
entry:
  %t418 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref" to i64
  %t419 = or i64 %t418, 4
  %t420 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref", i64 %t419)
  store i64 %t420, ptr @"emit.base:hash-table-ref"
  ret i64 17
}

define i64 @"emit.base:__init_26"() {
entry:
  %t504 = ptrtoint ptr @"clo.emit.base:code:hash-table-set!" to i64
  %t505 = or i64 %t504, 4
  %t506 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-set!", i64 %t505)
  store i64 %t506, ptr @"emit.base:hash-table-set!"
  ret i64 17
}

define i64 @"emit.base:__init_27"() {
entry:
  %t556 = ptrtoint ptr @"clo.emit.base:code:hash-table-delete!" to i64
  %t557 = or i64 %t556, 4
  %t558 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-delete!", i64 %t557)
  store i64 %t558, ptr @"emit.base:hash-table-delete!"
  ret i64 17
}

define i64 @"emit.base:__init_28"() {
entry:
  %t672 = ptrtoint ptr @"clo.emit.base:code:%ht-grow!" to i64
  %t673 = or i64 %t672, 4
  %t674 = call i64 @rt_root_slot(ptr @"emit.base:%ht-grow!", i64 %t673)
  store i64 %t674, ptr @"emit.base:%ht-grow!"
  ret i64 17
}

define i64 @"emit.base:__init_29"() {
entry:
  %t682 = ptrtoint ptr @"clo.emit.base:code:hash-table-size" to i64
  %t683 = or i64 %t682, 4
  %t684 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-size", i64 %t683)
  store i64 %t684, ptr @"emit.base:hash-table-size"
  ret i64 17
}

define i64 @"emit.base:__init_30"() {
entry:
  %t701 = ptrtoint ptr @"clo.emit.base:code:%ht-fold-buckets" to i64
  %t702 = or i64 %t701, 4
  %t703 = call i64 @rt_root_slot(ptr @"emit.base:%ht-fold-buckets", i64 %t702)
  store i64 %t703, ptr @"emit.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_31"() {
entry:
  %t751 = ptrtoint ptr @"clo.emit.base:code:hash-table->alist" to i64
  %t752 = or i64 %t751, 4
  %t753 = call i64 @rt_root_slot(ptr @"emit.base:hash-table->alist", i64 %t752)
  store i64 %t753, ptr @"emit.base:hash-table->alist"
  ret i64 17
}

define i64 @"emit.base:__init_32"() {
entry:
  %t767 = ptrtoint ptr @"clo.emit.base:code:hash-table-keys" to i64
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-keys", i64 %t768)
  store i64 %t769, ptr @"emit.base:hash-table-keys"
  ret i64 17
}

define i64 @"emit.base:__init_33"() {
entry:
  %t783 = ptrtoint ptr @"clo.emit.base:code:hash-table-values" to i64
  %t784 = or i64 %t783, 4
  %t785 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-values", i64 %t784)
  store i64 %t785, ptr @"emit.base:hash-table-values"
  ret i64 17
}

define i64 @"emit.base:__init_34"() {
entry:
  %t1294 = ptrtoint ptr @"clo.emit.base:code:rd-report" to i64
  %t1295 = or i64 %t1294, 4
  %t1296 = call i64 @rt_root_slot(ptr @"emit.base:rd-report", i64 %t1295)
  store i64 %t1296, ptr @"emit.base:rd-report"
  ret i64 17
}

define i64 @"emit.base:__init_35"() {
entry:
  %t1320 = ptrtoint ptr @"clo.emit.base:code:read-from-string" to i64
  %t1321 = or i64 %t1320, 4
  %t1322 = call i64 @rt_root_slot(ptr @"emit.base:read-from-string", i64 %t1321)
  store i64 %t1322, ptr @"emit.base:read-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_36"() {
entry:
  %t1330 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string" to i64
  %t1331 = or i64 %t1330, 4
  %t1332 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string", i64 %t1331)
  store i64 %t1332, ptr @"emit.base:read-all-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_37"() {
entry:
  %t1340 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string-ci" to i64
  %t1341 = or i64 %t1340, 4
  %t1342 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string-ci", i64 %t1341)
  store i64 %t1342, ptr @"emit.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"emit.base:__init_38"() {
entry:
  %t1350 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source" to i64
  %t1351 = or i64 %t1350, 4
  %t1352 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source", i64 %t1351)
  store i64 %t1352, ptr @"emit.base:read-all-from-source"
  ret i64 17
}

define i64 @"emit.base:__init_39"() {
entry:
  %t1360 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source-ci" to i64
  %t1361 = or i64 %t1360, 4
  %t1362 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source-ci", i64 %t1361)
  store i64 %t1362, ptr @"emit.base:read-all-from-source-ci"
  ret i64 17
}

define i64 @"emit.base:__init_40"() {
entry:
  %t1479 = ptrtoint ptr @"clo.emit.base:code:rd-all" to i64
  %t1480 = or i64 %t1479, 4
  %t1481 = call i64 @rt_root_slot(ptr @"emit.base:rd-all", i64 %t1480)
  store i64 %t1481, ptr @"emit.base:rd-all"
  ret i64 17
}

define i64 @"emit.base:__init_41"() {
entry:
  %t1484 = ptrtoint ptr @"clo.emit.base:code:port-closed?" to i64
  %t1485 = or i64 %t1484, 4
  %t1486 = call i64 @rt_root_slot(ptr @"emit.base:port-closed?", i64 %t1485)
  store i64 %t1486, ptr @"emit.base:port-closed?"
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

