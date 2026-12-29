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
  %t12 = musttail call fastcc i64 @"emit.base:code:fold-left"(i64 %t11, i64 3, i64 %a0, i64 %t9, i64 %t10, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t12
}

define fastcc i64 @"emit.base:code:andmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t16 = icmp eq i64 %argc, 2
  br i1 %t16, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.3)
  unreachable
argok6:
  %t17 = call i64 @rt_null_p(i64 %a1)
  %t18 = icmp ne i64 %t17, 1
  br i1 %t18, label %then7, label %else8
then7:
  ret i64 257
else8:
  %t19 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t20 = and i64 %a0, -8
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = load i64, ptr %t21
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = call fastcc i64%t23(i64 %a0, i64 1, i64 %t19, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t25 = icmp ne i64 %t24, 1
  br i1 %t25, label %then9, label %else10
then9:
  %t26 = call i64 @rt_cdr(i64 %a1)
  %t27 = load i64, ptr @"emit.base:andmap"
  call void @rt_check_callable(i64 %t27)
  %t28 = musttail call fastcc i64 @"emit.base:code:andmap"(i64 %t27, i64 2, i64 %a0, i64 %t26, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t28
else10:
  ret i64 1
}

define fastcc i64 @"emit.base:code:memp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t32 = icmp eq i64 %argc, 2
  br i1 %t32, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.5)
  unreachable
argok12:
  %t33 = call i64 @rt_null_p(i64 %a1)
  %t34 = icmp ne i64 %t33, 1
  br i1 %t34, label %then13, label %else14
then13:
  ret i64 1
else14:
  %t35 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t36 = and i64 %a0, -8
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = load i64, ptr %t37
  %t39 = inttoptr i64 %t38 to ptr
  %t40 = call fastcc i64%t39(i64 %a0, i64 1, i64 %t35, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t41 = icmp ne i64 %t40, 1
  br i1 %t41, label %then15, label %else16
then15:
  ret i64 %a1
else16:
  %t42 = call i64 @rt_cdr(i64 %a1)
  %t43 = load i64, ptr @"emit.base:memp"
  call void @rt_check_callable(i64 %t43)
  %t44 = musttail call fastcc i64 @"emit.base:code:memp"(i64 %t43, i64 2, i64 %a0, i64 %t42, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t44
}

define fastcc i64 @"emit.base:code:list-head"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t48 = icmp eq i64 %argc, 2
  br i1 %t48, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.7)
  unreachable
argok18:
  %t49 = load i64, ptr @"scheme.base:zero?"
  %t50 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t49, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t51 = icmp ne i64 %t50, 1
  br i1 %t51, label %then19, label %else20
then19:
  ret i64 2
else20:
  %t52 = call i64 @rt_car(i64 %a0)
  %t53 = call i64 @rt_cdr(i64 %a0)
  %t54 = or i64 %a1, 8
  %t55 = and i64 %t54, 7
  %t56 = icmp eq i64 %t55, 0
  br i1 %t56, label %fixfast21, label %fixslow22
fixfast21:
  %t57 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t58 = extractvalue {i64, i1} %t57, 0
  %t59 = extractvalue {i64, i1} %t57, 1
  br i1 %t59, label %fixslow22, label %fixmerge23
fixslow22:
  %t60 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge23
fixmerge23:
  %t61 = phi i64 [ %t58, %fixfast21 ], [ %t60, %fixslow22 ]
  %t62 = load i64, ptr @"emit.base:list-head"
  call void @rt_check_callable(i64 %t62)
  %t63 = call fastcc i64 @"emit.base:code:list-head"(i64 %t62, i64 2, i64 %t53, i64 %t61, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t64 = call i64 @rt_cons(i64 %t52, i64 %t63)
  ret i64 %t64
}

define fastcc i64 @"emit.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t68 = icmp eq i64 %argc, 3
  br i1 %t68, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.9)
  unreachable
argok25:
  %t69 = call i64 @rt_string_p(i64 %a1)
  %t70 = icmp ne i64 %t69, 1
  br i1 %t70, label %then26, label %else27
then26:
  %t71 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t72 = load i64, ptr @"scheme.base:raise"
  %t73 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t72, i64 1, i64 %t71, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t73
else27:
  %t74 = call i64 @rt_symbol_to_string(i64 %a1)
  %t75 = ptrtoint ptr @.str.obj.11 to i64
  %t76 = or i64 %t75, 7
  %t77 = call i64 @rt_car(i64 %a2)
  %t78 = call i64 @rt_string_append(i64 %t76, i64 %t77)
  %t79 = call i64 @rt_string_append(i64 %t74, i64 %t78)
  %t80 = call i64 @rt_cdr(i64 %a2)
  %t81 = call i64 @rt_make_error_object_kind(i64 %t79, i64 %t80, i64 %a0)
  %t82 = load i64, ptr @"scheme.base:raise"
  %t83 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t82, i64 1, i64 %t81, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t83
}

define fastcc i64 @"emit.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t87 = icmp sge i64 %argc, 1
  br i1 %t87, label %argok29, label %arityerr28
arityerr28:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok29:
  %t88 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t88
  %t89 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t89
  %t90 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t90
  %t91 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t91
  %t92 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t92
  %t93 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t93
  %t94 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t94
  %t95 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t95
  %t96 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t97 = load i64, ptr @.sym.slot.15
  %t98 = icmp eq i64 %t97, 0
  br i1 %t98, label %intern30, label %interned31
intern30:
  %t99 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t99, ptr @.sym.slot.15
  br label %interned31
interned31:
  %t100 = phi i64 [ %t97, %argok29 ], [ %t99, %intern30 ]
  %t101 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t101)
  %t102 = musttail call fastcc i64 @"emit.base:code:%raise-kinded"(i64 %t101, i64 3, i64 %t100, i64 %a0, i64 %t96, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t102
}

define fastcc i64 @"min-entry:$emit.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t103 = load i64, ptr @.sym.slot.15
  %t104 = icmp eq i64 %t103, 0
  br i1 %t104, label %intern32, label %interned33
intern32:
  %t105 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t105, ptr @.sym.slot.15
  br label %interned33
interned33:
  %t106 = phi i64 [ %t103, %entry ], [ %t105, %intern32 ]
  %t107 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t107)
  %t108 = musttail call fastcc i64 @"emit.base:code:%raise-kinded"(i64 %t107, i64 3, i64 %t106, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t108
}

define fastcc i64 @"emit.base:code_78"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t112 = icmp eq i64 %argc, 1
  br i1 %t112, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok35:
  call void @rt_check_callable(i64 %a0)
  %t113 = and i64 %a0, -8
  %t114 = inttoptr i64 %t113 to ptr
  %t115 = load i64, ptr %t114
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = musttail call fastcc i64 %t116(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t117
}

define fastcc i64 @"emit.base:code_82"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t118 = icmp eq i64 %argc, 2
  br i1 %t118, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok37:
  call void @rt_check_callable(i64 %a0)
  %t119 = and i64 %a0, -8
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = load i64, ptr %t120
  %t122 = inttoptr i64 %t121 to ptr
  %t123 = musttail call fastcc i64 %t122(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t123
}

define fastcc i64 @"emit.base:code_80"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t124 = icmp eq i64 %argc, 0
  br i1 %t124, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok39:
  %t125 = ptrtoint ptr @"clo.emit.base:code_82" to i64
  %t126 = or i64 %t125, 4
  %t127 = and i64 %self, -8
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr i64, ptr %t128, i64 1
  %t130 = load i64, ptr %t129
  %t131 = and i64 %self, -8
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = getelementptr i64, ptr %t132, i64 2
  %t134 = load i64, ptr %t133
  %t135 = load i64, ptr @"scheme.base:for-each"
  %t136 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t135, i64 3, i64 %t126, i64 %t130, i64 %t134, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t136
}

define fastcc i64 @"emit.base:code_86"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t137 = icmp eq i64 %argc, 2
  br i1 %t137, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok41:
  call void @rt_check_callable(i64 %a0)
  %t138 = and i64 %a0, -8
  %t139 = inttoptr i64 %t138 to ptr
  %t140 = load i64, ptr %t139
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = musttail call fastcc i64 %t141(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t142
}

define fastcc i64 @"emit.base:code_84"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t143 = icmp eq i64 %argc, 0
  br i1 %t143, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok43:
  %t144 = ptrtoint ptr @"clo.emit.base:code_86" to i64
  %t145 = or i64 %t144, 4
  %t146 = and i64 %self, -8
  %t147 = inttoptr i64 %t146 to ptr
  %t148 = getelementptr i64, ptr %t147, i64 1
  %t149 = load i64, ptr %t148
  %t150 = and i64 %self, -8
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr i64, ptr %t151, i64 2
  %t153 = load i64, ptr %t152
  %t154 = load i64, ptr @"scheme.base:for-each"
  %t155 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t154, i64 3, i64 %t145, i64 %t149, i64 %t153, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t155
}

define fastcc i64 @"emit.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t156 = icmp eq i64 %argc, 3
  br i1 %t156, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.17)
  unreachable
argok45:
  %t157 = ptrtoint ptr @"clo.emit.base:code_78" to i64
  %t158 = or i64 %t157, 4
  %t159 = load i64, ptr @"scheme.base:map"
  %t160 = call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t159, i64 2, i64 %t158, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t161 = call ptr @rt_alloc_words(i64 3)
  %t162 = ptrtoint ptr %t161 to i64
  store i64 ptrtoint (ptr @"emit.base:code_80" to i64), ptr %t161
  %t163 = getelementptr i64, ptr %t161, i64 1
  store i64 %a0, ptr %t163
  %t164 = getelementptr i64, ptr %t161, i64 2
  store i64 %a1, ptr %t164
  %t165 = or i64 %t162, 4
  %t166 = call ptr @rt_alloc_words(i64 3)
  %t167 = ptrtoint ptr %t166 to i64
  store i64 ptrtoint (ptr @"emit.base:code_84" to i64), ptr %t166
  %t168 = getelementptr i64, ptr %t166, i64 1
  store i64 %a0, ptr %t168
  %t169 = getelementptr i64, ptr %t166, i64 2
  store i64 %t160, ptr %t169
  %t170 = or i64 %t167, 4
  %t171 = load i64, ptr @"emit.internal:dynamic-wind"
  %t172 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t171, i64 3, i64 %t165, i64 %a2, i64 %t170, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t172
}

define fastcc i64 @"emit.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t178 = icmp eq i64 %argc, 0
  br i1 %t178, label %argok47, label %arityerr46
arityerr46:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.19)
  unreachable
argok47:
  %t179 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t180 = call i64 @rt_make_vector(i64 %t179, i64 2)
  %t181 = load i64, ptr @"scheme.base:vector"
  %t182 = call fastcc i64 @"scheme.base:code:vector"(i64 %t181, i64 3, i64 0, i64 %t180, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t183 = call i64 @rt_make_hash_table(i64 %t182)
  ret i64 %t183
}

define fastcc i64 @"emit.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t187 = icmp eq i64 %argc, 0
  br i1 %t187, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.21)
  unreachable
argok49:
  %t188 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t189 = call i64 @rt_make_vector(i64 %t188, i64 2)
  %t190 = load i64, ptr @"scheme.base:vector"
  %t191 = call fastcc i64 @"scheme.base:code:vector"(i64 %t190, i64 3, i64 0, i64 %t189, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t192 = call i64 @rt_make_hash_table(i64 %t191)
  ret i64 %t192
}

define fastcc i64 @"emit.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t196 = icmp eq i64 %argc, 1
  br i1 %t196, label %argok51, label %arityerr50
arityerr50:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok51:
  %t197 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t197
}

define fastcc i64 @"emit.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t201 = icmp eq i64 %argc, 1
  br i1 %t201, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok53:
  %t202 = call i64 @rt_hash_table_spine(i64 %a0)
  %t203 = call i64 @rt_vector_ref(i64 %t202, i64 0)
  ret i64 %t203
}

define fastcc i64 @"emit.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t207 = icmp eq i64 %argc, 1
  br i1 %t207, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.27)
  unreachable
argok55:
  %t208 = call i64 @rt_hash_table_spine(i64 %a0)
  %t209 = call i64 @rt_vector_ref(i64 %t208, i64 8)
  ret i64 %t209
}

define fastcc i64 @"emit.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t213 = icmp eq i64 %argc, 1
  br i1 %t213, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok57:
  %t214 = call i64 @rt_hash_table_spine(i64 %a0)
  %t215 = call i64 @rt_vector_ref(i64 %t214, i64 16)
  ret i64 %t215
}

define fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t219 = icmp eq i64 %argc, 2
  br i1 %t219, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok59:
  %t220 = call i64 @rt_hash_table_spine(i64 %a0)
  %t221 = call i64 @rt_vector_set(i64 %t220, i64 0, i64 %a1)
  ret i64 %t221
}

define fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t225 = icmp eq i64 %argc, 2
  br i1 %t225, label %argok61, label %arityerr60
arityerr60:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok61:
  %t226 = call i64 @rt_hash_table_spine(i64 %a0)
  %t227 = call i64 @rt_vector_set(i64 %t226, i64 8, i64 %a1)
  ret i64 %t227
}

define fastcc i64 @"emit.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t231 = icmp eq i64 %argc, 2
  br i1 %t231, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok63:
  %t232 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t232)
  %t233 = call fastcc i64 @"emit.base:code:%ht-identity?"(i64 %t232, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t234 = icmp ne i64 %t233, 1
  br i1 %t234, label %then64, label %else65
then64:
  %t235 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t235
else65:
  %t236 = call i64 @rt_hash(i64 %a1)
  ret i64 %t236
}

define fastcc i64 @"emit.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t240 = icmp eq i64 %argc, 3
  br i1 %t240, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok67:
  %t241 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t241)
  %t242 = call fastcc i64 @"emit.base:code:%ht-identity?"(i64 %t241, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t243 = icmp ne i64 %t242, 1
  br i1 %t243, label %then68, label %else69
then68:
  %t244 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t244
else69:
  %t245 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t245
}

define fastcc i64 @"emit.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t249 = icmp eq i64 %argc, 3
  br i1 %t249, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.39)
  unreachable
argok71:
  %t250 = load i64, ptr @"emit.base:%ht-hash"
  call void @rt_check_callable(i64 %t250)
  %t251 = call fastcc i64 @"emit.base:code:%ht-hash"(i64 %t250, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t252 = call i64 @rt_remainder(i64 %t251, i64 %a2)
  ret i64 %t252
}

define fastcc i64 @"emit.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t256 = icmp eq i64 %argc, 3
  br i1 %t256, label %argok73, label %arityerr72
arityerr72:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.41)
  unreachable
argok73:
  %t257 = call i64 @rt_null_p(i64 %a2)
  %t258 = icmp ne i64 %t257, 1
  br i1 %t258, label %then74, label %else75
then74:
  ret i64 1
else75:
  %t259 = call i64 @rt_car(i64 %a2)
  %t260 = call i64 @rt_car(i64 %t259)
  %t261 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t261)
  %t262 = call fastcc i64 @"emit.base:code:%ht-key=?"(i64 %t261, i64 3, i64 %a0, i64 %a1, i64 %t260, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t263 = icmp ne i64 %t262, 1
  br i1 %t263, label %then76, label %else77
then76:
  %t264 = call i64 @rt_car(i64 %a2)
  ret i64 %t264
else77:
  %t265 = call i64 @rt_cdr(i64 %a2)
  %t266 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t266)
  %t267 = musttail call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t266, i64 3, i64 %a0, i64 %a1, i64 %t265, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t267
}

define fastcc i64 @"emit.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t271 = icmp eq i64 %argc, 3
  br i1 %t271, label %argok79, label %arityerr78
arityerr78:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok79:
  %t272 = call i64 @rt_null_p(i64 %a2)
  %t273 = icmp ne i64 %t272, 1
  br i1 %t273, label %then80, label %else81
then80:
  ret i64 2
else81:
  %t274 = call i64 @rt_car(i64 %a2)
  %t275 = call i64 @rt_car(i64 %t274)
  %t276 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t276)
  %t277 = call fastcc i64 @"emit.base:code:%ht-key=?"(i64 %t276, i64 3, i64 %a0, i64 %a1, i64 %t275, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t278 = icmp ne i64 %t277, 1
  br i1 %t278, label %then82, label %else83
then82:
  %t279 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t279
else83:
  %t280 = call i64 @rt_car(i64 %a2)
  %t281 = call i64 @rt_cdr(i64 %a2)
  %t282 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t282)
  %t283 = call fastcc i64 @"emit.base:code:%ht-remove"(i64 %t282, i64 3, i64 %a0, i64 %a1, i64 %t281, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t284 = call i64 @rt_cons(i64 %t280, i64 %t283)
  ret i64 %t284
}

define fastcc i64 @"emit.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t288 = icmp eq i64 %argc, 3
  br i1 %t288, label %argok85, label %arityerr84
arityerr84:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.45)
  unreachable
argok85:
  %t289 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t289)
  %t290 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t289, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t291 = call i64 @rt_vector_length(i64 %t290)
  %t292 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t292)
  %t293 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t292, i64 3, i64 %a0, i64 %a1, i64 %t291, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t294 = call i64 @rt_vector_ref(i64 %t290, i64 %t293)
  %t295 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t295)
  %t296 = call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t295, i64 3, i64 %a0, i64 %a1, i64 %t294, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t297 = icmp ne i64 %t296, 1
  br i1 %t297, label %then86, label %else87
then86:
  %t298 = call i64 @rt_cdr(i64 %t296)
  ret i64 %t298
else87:
  ret i64 %a2
}

define fastcc i64 @"emit.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t302 = icmp eq i64 %argc, 2
  br i1 %t302, label %argok89, label %arityerr88
arityerr88:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok89:
  %t303 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t303)
  %t304 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t303, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t305 = call i64 @rt_vector_length(i64 %t304)
  %t306 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t306)
  %t307 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t306, i64 3, i64 %a0, i64 %a1, i64 %t305, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t308 = call i64 @rt_vector_ref(i64 %t304, i64 %t307)
  %t309 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t309)
  %t310 = call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t309, i64 3, i64 %a0, i64 %a1, i64 %t308, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t311 = icmp ne i64 %t310, 1
  br i1 %t311, label %then90, label %else91
then90:
  ret i64 257
else91:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t315 = icmp eq i64 %argc, 2
  br i1 %t315, label %argok93, label %arityerr92
arityerr92:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok93:
  %t316 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t316)
  %t317 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t316, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t318 = call i64 @rt_vector_length(i64 %t317)
  %t319 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t319)
  %t320 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t319, i64 3, i64 %a0, i64 %a1, i64 %t318, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t321 = call i64 @rt_vector_ref(i64 %t317, i64 %t320)
  %t322 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t322)
  %t323 = call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t322, i64 3, i64 %a0, i64 %a1, i64 %t321, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t324 = icmp ne i64 %t323, 1
  br i1 %t324, label %then94, label %else95
then94:
  %t325 = call i64 @rt_cdr(i64 %t323)
  ret i64 %t325
else95:
  %t326 = ptrtoint ptr @.str.obj.51 to i64
  %t327 = or i64 %t326, 7
  %t328 = load i64, ptr @"scheme.base:error"
  %t329 = musttail call fastcc i64 @"scheme.base:code:error"(i64 %t328, i64 2, i64 %t327, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t329
}

define fastcc i64 @"emit.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t333 = icmp eq i64 %argc, 3
  br i1 %t333, label %argok97, label %arityerr96
arityerr96:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.53)
  unreachable
argok97:
  %t334 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t334)
  %t335 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t334, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t336 = call i64 @rt_vector_length(i64 %t335)
  %t337 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t337)
  %t338 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t337, i64 3, i64 %a0, i64 %a1, i64 %t336, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t339 = call i64 @rt_vector_ref(i64 %t335, i64 %t338)
  %t340 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t340)
  %t341 = call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t340, i64 3, i64 %a0, i64 %a1, i64 %t339, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t342 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t343 = icmp ne i64 %t341, 1
  br i1 %t343, label %then98, label %else99
then98:
  %t344 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t344)
  %t345 = call fastcc i64 @"emit.base:code:%ht-remove"(i64 %t344, i64 3, i64 %a0, i64 %a1, i64 %t339, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge100
else99:
  br label %merge100
merge100:
  %t346 = phi i64 [ %t345, %then98 ], [ %t339, %else99 ]
  %t347 = call i64 @rt_cons(i64 %t342, i64 %t346)
  %t348 = call i64 @rt_vector_set(i64 %t335, i64 %t338, i64 %t347)
  %t349 = icmp ne i64 %t341, 1
  br i1 %t349, label %then101, label %else102
then101:
  ret i64 1
else102:
  %t350 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t350)
  %t351 = call fastcc i64 @"emit.base:code:%ht-count"(i64 %t350, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t352 = or i64 %t351, 8
  %t353 = and i64 %t352, 7
  %t354 = icmp eq i64 %t353, 0
  br i1 %t354, label %fixfast103, label %fixslow104
fixfast103:
  %t355 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t351, i64 8)
  %t356 = extractvalue {i64, i1} %t355, 0
  %t357 = extractvalue {i64, i1} %t355, 1
  br i1 %t357, label %fixslow104, label %fixmerge105
fixslow104:
  %t358 = call i64 @rt_add(i64 %t351, i64 8)
  br label %fixmerge105
fixmerge105:
  %t359 = phi i64 [ %t356, %fixfast103 ], [ %t358, %fixslow104 ]
  %t360 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t360)
  %t361 = call fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %t360, i64 2, i64 %a0, i64 %t359, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t362 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t362)
  %t363 = call fastcc i64 @"emit.base:code:%ht-count"(i64 %t362, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t364 = load i64, ptr @"emit.base:%ht-load-factor"
  %t365 = or i64 %t364, %t336
  %t366 = and i64 %t365, 7
  %t367 = icmp eq i64 %t366, 0
  br i1 %t367, label %fixfast106, label %fixslow107
fixfast106:
  %t368 = ashr i64 %t364, 3
  %t369 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t368, i64 %t336)
  %t370 = extractvalue {i64, i1} %t369, 0
  %t371 = extractvalue {i64, i1} %t369, 1
  br i1 %t371, label %fixslow107, label %fixmerge108
fixslow107:
  %t372 = call i64 @rt_mul(i64 %t364, i64 %t336)
  br label %fixmerge108
fixmerge108:
  %t373 = phi i64 [ %t370, %fixfast106 ], [ %t372, %fixslow107 ]
  %t374 = or i64 %t373, %t363
  %t375 = and i64 %t374, 7
  %t376 = icmp eq i64 %t375, 0
  br i1 %t376, label %fixfast109, label %fixslow110
fixfast109:
  %t377 = icmp slt i64 %t373, %t363
  %t378 = select i1 %t377, i64 257, i64 1
  br label %fixmerge111
fixslow110:
  %t379 = call i64 @rt_lt(i64 %t373, i64 %t363)
  br label %fixmerge111
fixmerge111:
  %t380 = phi i64 [ %t378, %fixfast109 ], [ %t379, %fixslow110 ]
  %t381 = icmp ne i64 %t380, 1
  br i1 %t381, label %then112, label %else113
then112:
  %t382 = load i64, ptr @"emit.base:%ht-grow!"
  call void @rt_check_callable(i64 %t382)
  %t383 = musttail call fastcc i64 @"emit.base:code:%ht-grow!"(i64 %t382, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t383
else113:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t387 = icmp eq i64 %argc, 2
  br i1 %t387, label %argok115, label %arityerr114
arityerr114:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok115:
  %t388 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t388)
  %t389 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t388, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t390 = call i64 @rt_vector_length(i64 %t389)
  %t391 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t391)
  %t392 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t391, i64 3, i64 %a0, i64 %a1, i64 %t390, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t393 = call i64 @rt_vector_ref(i64 %t389, i64 %t392)
  %t394 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t394)
  %t395 = call fastcc i64 @"emit.base:code:%ht-assoc"(i64 %t394, i64 3, i64 %a0, i64 %a1, i64 %t393, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t396 = icmp ne i64 %t395, 1
  br i1 %t396, label %then116, label %else117
then116:
  %t397 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t397)
  %t398 = call fastcc i64 @"emit.base:code:%ht-remove"(i64 %t397, i64 3, i64 %a0, i64 %a1, i64 %t393, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t399 = call i64 @rt_vector_set(i64 %t389, i64 %t392, i64 %t398)
  %t400 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t400)
  %t401 = call fastcc i64 @"emit.base:code:%ht-count"(i64 %t400, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t402 = or i64 %t401, 8
  %t403 = and i64 %t402, 7
  %t404 = icmp eq i64 %t403, 0
  br i1 %t404, label %fixfast118, label %fixslow119
fixfast118:
  %t405 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t401, i64 8)
  %t406 = extractvalue {i64, i1} %t405, 0
  %t407 = extractvalue {i64, i1} %t405, 1
  br i1 %t407, label %fixslow119, label %fixmerge120
fixslow119:
  %t408 = call i64 @rt_sub(i64 %t401, i64 8)
  br label %fixmerge120
fixmerge120:
  %t409 = phi i64 [ %t406, %fixfast118 ], [ %t408, %fixslow119 ]
  %t410 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t410)
  %t411 = musttail call fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %t410, i64 2, i64 %a0, i64 %t409, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t411
else117:
  ret i64 1
}

define fastcc i64 @"emit.base:code_172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t415 = icmp eq i64 %argc, 1
  br i1 %t415, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok122:
  %t416 = call i64 @rt_null_p(i64 %a0)
  %t417 = icmp ne i64 %t416, 1
  br i1 %t417, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t418 = call i64 @rt_car(i64 %a0)
  %t419 = and i64 %self, -8
  %t420 = inttoptr i64 %t419 to ptr
  %t421 = getelementptr i64, ptr %t420, i64 1
  %t422 = load i64, ptr %t421
  %t423 = call i64 @rt_car(i64 %t418)
  %t424 = and i64 %self, -8
  %t425 = inttoptr i64 %t424 to ptr
  %t426 = getelementptr i64, ptr %t425, i64 2
  %t427 = load i64, ptr %t426
  %t428 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t428)
  %t429 = call fastcc i64 @"emit.base:code:%ht-index"(i64 %t428, i64 3, i64 %t422, i64 %t423, i64 %t427, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t430 = and i64 %self, -8
  %t431 = inttoptr i64 %t430 to ptr
  %t432 = getelementptr i64, ptr %t431, i64 3
  %t433 = load i64, ptr %t432
  %t434 = and i64 %self, -8
  %t435 = inttoptr i64 %t434 to ptr
  %t436 = getelementptr i64, ptr %t435, i64 3
  %t437 = load i64, ptr %t436
  %t438 = call i64 @rt_vector_ref(i64 %t437, i64 %t429)
  %t439 = call i64 @rt_cons(i64 %t418, i64 %t438)
  %t440 = call i64 @rt_vector_set(i64 %t433, i64 %t429, i64 %t439)
  %t441 = call i64 @rt_cdr(i64 %a0)
  %t442 = musttail call fastcc i64 @"emit.base:code_172"(i64 %self, i64 1, i64 %t441, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t442
}

define fastcc i64 @"emit.base:code_170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t443 = icmp eq i64 %argc, 1
  br i1 %t443, label %argok126, label %arityerr125
arityerr125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok126:
  %t444 = and i64 %self, -8
  %t445 = inttoptr i64 %t444 to ptr
  %t446 = getelementptr i64, ptr %t445, i64 1
  %t447 = load i64, ptr %t446
  %t448 = call i64 @rt_vector_length(i64 %t447)
  %t449 = or i64 %a0, %t448
  %t450 = and i64 %t449, 7
  %t451 = icmp eq i64 %t450, 0
  br i1 %t451, label %fixfast127, label %fixslow128
fixfast127:
  %t452 = icmp slt i64 %a0, %t448
  %t453 = select i1 %t452, i64 257, i64 1
  br label %fixmerge129
fixslow128:
  %t454 = call i64 @rt_lt(i64 %a0, i64 %t448)
  br label %fixmerge129
fixmerge129:
  %t455 = phi i64 [ %t453, %fixfast127 ], [ %t454, %fixslow128 ]
  %t456 = icmp ne i64 %t455, 1
  br i1 %t456, label %then130, label %else131
then130:
  %t457 = call ptr @rt_alloc_words(i64 5)
  %t458 = ptrtoint ptr %t457 to i64
  store i64 ptrtoint (ptr @"emit.base:code_172" to i64), ptr %t457
  %t459 = or i64 %t458, 4
  %t460 = and i64 %self, -8
  %t461 = inttoptr i64 %t460 to ptr
  %t462 = getelementptr i64, ptr %t461, i64 2
  %t463 = load i64, ptr %t462
  %t464 = getelementptr i64, ptr %t457, i64 1
  store i64 %t463, ptr %t464
  %t465 = and i64 %self, -8
  %t466 = inttoptr i64 %t465 to ptr
  %t467 = getelementptr i64, ptr %t466, i64 3
  %t468 = load i64, ptr %t467
  %t469 = getelementptr i64, ptr %t457, i64 2
  store i64 %t468, ptr %t469
  %t470 = and i64 %self, -8
  %t471 = inttoptr i64 %t470 to ptr
  %t472 = getelementptr i64, ptr %t471, i64 4
  %t473 = load i64, ptr %t472
  %t474 = getelementptr i64, ptr %t457, i64 3
  store i64 %t473, ptr %t474
  %t475 = getelementptr i64, ptr %t457, i64 4
  store i64 %t459, ptr %t475
  %t476 = and i64 %self, -8
  %t477 = inttoptr i64 %t476 to ptr
  %t478 = getelementptr i64, ptr %t477, i64 1
  %t479 = load i64, ptr %t478
  %t480 = call i64 @rt_vector_ref(i64 %t479, i64 %a0)
  %t481 = call fastcc i64 @"emit.base:code_172"(i64 %t459, i64 1, i64 %t480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t482 = or i64 %a0, 8
  %t483 = and i64 %t482, 7
  %t484 = icmp eq i64 %t483, 0
  br i1 %t484, label %fixfast132, label %fixslow133
fixfast132:
  %t485 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t486 = extractvalue {i64, i1} %t485, 0
  %t487 = extractvalue {i64, i1} %t485, 1
  br i1 %t487, label %fixslow133, label %fixmerge134
fixslow133:
  %t488 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge134
fixmerge134:
  %t489 = phi i64 [ %t486, %fixfast132 ], [ %t488, %fixslow133 ]
  %t490 = musttail call fastcc i64 @"emit.base:code_170"(i64 %self, i64 1, i64 %t489, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t490
else131:
  ret i64 1
}

define fastcc i64 @"emit.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t491 = icmp eq i64 %argc, 1
  br i1 %t491, label %argok136, label %arityerr135
arityerr135:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok136:
  %t492 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t492)
  %t493 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t492, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t494 = call i64 @rt_vector_length(i64 %t493)
  %t495 = or i64 16, %t494
  %t496 = and i64 %t495, 7
  %t497 = icmp eq i64 %t496, 0
  br i1 %t497, label %fixfast137, label %fixslow138
fixfast137:
  %t498 = ashr i64 16, 3
  %t499 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t498, i64 %t494)
  %t500 = extractvalue {i64, i1} %t499, 0
  %t501 = extractvalue {i64, i1} %t499, 1
  br i1 %t501, label %fixslow138, label %fixmerge139
fixslow138:
  %t502 = call i64 @rt_mul(i64 16, i64 %t494)
  br label %fixmerge139
fixmerge139:
  %t503 = phi i64 [ %t500, %fixfast137 ], [ %t502, %fixslow138 ]
  %t504 = call i64 @rt_make_vector(i64 %t503, i64 2)
  %t505 = call ptr @rt_alloc_words(i64 6)
  %t506 = ptrtoint ptr %t505 to i64
  store i64 ptrtoint (ptr @"emit.base:code_170" to i64), ptr %t505
  %t507 = or i64 %t506, 4
  %t508 = getelementptr i64, ptr %t505, i64 1
  store i64 %t493, ptr %t508
  %t509 = getelementptr i64, ptr %t505, i64 2
  store i64 %a0, ptr %t509
  %t510 = getelementptr i64, ptr %t505, i64 3
  store i64 %t503, ptr %t510
  %t511 = getelementptr i64, ptr %t505, i64 4
  store i64 %t504, ptr %t511
  %t512 = getelementptr i64, ptr %t505, i64 5
  store i64 %t507, ptr %t512
  %t513 = call fastcc i64 @"emit.base:code_170"(i64 %t507, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t514 = load i64, ptr @"emit.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t514)
  %t515 = musttail call fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %t514, i64 2, i64 %a0, i64 %t504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t515
}

define fastcc i64 @"emit.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t519 = icmp eq i64 %argc, 1
  br i1 %t519, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.63)
  unreachable
argok141:
  %t520 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t520)
  %t521 = musttail call fastcc i64 @"emit.base:code:%ht-count"(i64 %t520, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t521
}

define fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t525 = icmp eq i64 %argc, 2
  br i1 %t525, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.65)
  unreachable
argok143:
  %t526 = call i64 @rt_null_p(i64 %a0)
  %t527 = icmp ne i64 %t526, 1
  br i1 %t527, label %then144, label %else145
then144:
  ret i64 %a1
else145:
  %t528 = call i64 @rt_car(i64 %a0)
  %t529 = call i64 @rt_car(i64 %t528)
  %t530 = call i64 @rt_car(i64 %a0)
  %t531 = call i64 @rt_cdr(i64 %t530)
  %t532 = call i64 @rt_cons(i64 %t529, i64 %t531)
  %t533 = call i64 @rt_cdr(i64 %a0)
  %t534 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t534)
  %t535 = call fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %t534, i64 2, i64 %t533, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t536 = call i64 @rt_cons(i64 %t532, i64 %t535)
  ret i64 %t536
}

define fastcc i64 @"emit.base:code_187"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t540 = icmp eq i64 %argc, 2
  br i1 %t540, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok147:
  %t541 = and i64 %self, -8
  %t542 = inttoptr i64 %t541 to ptr
  %t543 = getelementptr i64, ptr %t542, i64 1
  %t544 = load i64, ptr %t543
  %t545 = call i64 @rt_vector_length(i64 %t544)
  %t546 = or i64 %a0, %t545
  %t547 = and i64 %t546, 7
  %t548 = icmp eq i64 %t547, 0
  br i1 %t548, label %fixfast148, label %fixslow149
fixfast148:
  %t549 = icmp slt i64 %a0, %t545
  %t550 = select i1 %t549, i64 257, i64 1
  br label %fixmerge150
fixslow149:
  %t551 = call i64 @rt_lt(i64 %a0, i64 %t545)
  br label %fixmerge150
fixmerge150:
  %t552 = phi i64 [ %t550, %fixfast148 ], [ %t551, %fixslow149 ]
  %t553 = icmp ne i64 %t552, 1
  br i1 %t553, label %then151, label %else152
then151:
  %t554 = or i64 %a0, 8
  %t555 = and i64 %t554, 7
  %t556 = icmp eq i64 %t555, 0
  br i1 %t556, label %fixfast153, label %fixslow154
fixfast153:
  %t557 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t558 = extractvalue {i64, i1} %t557, 0
  %t559 = extractvalue {i64, i1} %t557, 1
  br i1 %t559, label %fixslow154, label %fixmerge155
fixslow154:
  %t560 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge155
fixmerge155:
  %t561 = phi i64 [ %t558, %fixfast153 ], [ %t560, %fixslow154 ]
  %t562 = and i64 %self, -8
  %t563 = inttoptr i64 %t562 to ptr
  %t564 = getelementptr i64, ptr %t563, i64 1
  %t565 = load i64, ptr %t564
  %t566 = call i64 @rt_vector_ref(i64 %t565, i64 %a0)
  %t567 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t567)
  %t568 = call fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %t567, i64 2, i64 %t566, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t569 = musttail call fastcc i64 @"emit.base:code_187"(i64 %self, i64 2, i64 %t561, i64 %t568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t569
else152:
  ret i64 %a1
}

define fastcc i64 @"emit.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t570 = icmp eq i64 %argc, 1
  br i1 %t570, label %argok157, label %arityerr156
arityerr156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok157:
  %t571 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t571)
  %t572 = call fastcc i64 @"emit.base:code:%ht-buckets"(i64 %t571, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t573 = call ptr @rt_alloc_words(i64 3)
  %t574 = ptrtoint ptr %t573 to i64
  store i64 ptrtoint (ptr @"emit.base:code_187" to i64), ptr %t573
  %t575 = or i64 %t574, 4
  %t576 = getelementptr i64, ptr %t573, i64 1
  store i64 %t572, ptr %t576
  %t577 = getelementptr i64, ptr %t573, i64 2
  store i64 %t575, ptr %t577
  %t578 = musttail call fastcc i64 @"emit.base:code_187"(i64 %t575, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t578
}

define fastcc i64 @"emit.base:code_192"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t582 = icmp eq i64 %argc, 1
  br i1 %t582, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok159:
  %t583 = call i64 @rt_car(i64 %a0)
  ret i64 %t583
}

define fastcc i64 @"emit.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t584 = icmp eq i64 %argc, 1
  br i1 %t584, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok161:
  %t585 = ptrtoint ptr @"clo.emit.base:code_192" to i64
  %t586 = or i64 %t585, 4
  %t587 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t587)
  %t588 = call fastcc i64 @"emit.base:code:hash-table->alist"(i64 %t587, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t589 = load i64, ptr @"scheme.base:map"
  %t590 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t589, i64 2, i64 %t586, i64 %t588, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t590
}

define fastcc i64 @"emit.base:code_197"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t594 = icmp eq i64 %argc, 1
  br i1 %t594, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok163:
  %t595 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t595
}

define fastcc i64 @"emit.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t596 = icmp eq i64 %argc, 1
  br i1 %t596, label %argok165, label %arityerr164
arityerr164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok165:
  %t597 = ptrtoint ptr @"clo.emit.base:code_197" to i64
  %t598 = or i64 %t597, 4
  %t599 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t599)
  %t600 = call fastcc i64 @"emit.base:code:hash-table->alist"(i64 %t599, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t601 = load i64, ptr @"scheme.base:map"
  %t602 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t601, i64 2, i64 %t598, i64 %t600, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t602
}

define fastcc i64 @"emit.base:code_253"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t606 = icmp eq i64 %argc, 3
  br i1 %t606, label %argok167, label %arityerr166
arityerr166:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.75)
  unreachable
argok167:
  %t607 = call i64 @rt_flonum_p(i64 %a1)
  %t608 = icmp ne i64 %t607, 1
  br i1 %t608, label %loopinit168, label %loopgeneric170
loopinit168:
  %t613 = and i64 %a1, -8
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = getelementptr i64, ptr %t614, i64 1
  %t616 = load double, ptr %t615
  br label %floloop169
floloop169:
  %t609 = phi i64 [ %a0, %loopinit168 ], [ %t695, %fixmerge205 ], [ %t732, %fixmerge208 ]
  %t610 = phi double [ %t616, %loopinit168 ], [ %t716, %fixmerge205 ], [ %t610, %fixmerge208 ]
  %t611 = phi i64 [ %a1, %loopinit168 ], [ 0, %fixmerge205 ], [ %t611, %fixmerge208 ]
  %t612 = phi i64 [ %a2, %loopinit168 ], [ %t724, %fixmerge205 ], [ %t612, %fixmerge208 ]
  %t617 = and i64 %self, -8
  %t618 = inttoptr i64 %t617 to ptr
  %t619 = getelementptr i64, ptr %t618, i64 1
  %t620 = load i64, ptr %t619
  %t621 = or i64 %t620, %t609
  %t622 = and i64 %t621, 7
  %t623 = icmp eq i64 %t622, 0
  br i1 %t623, label %fixfast171, label %fixslow172
fixfast171:
  %t624 = icmp slt i64 %t620, %t609
  %t625 = select i1 %t624, i64 257, i64 1
  br label %fixmerge173
fixslow172:
  %t626 = call i64 @rt_lt(i64 %t620, i64 %t609)
  br label %fixmerge173
fixmerge173:
  %t627 = phi i64 [ %t625, %fixfast171 ], [ %t626, %fixslow172 ]
  %t628 = icmp ne i64 %t627, 1
  br i1 %t628, label %then174, label %else175
then174:
  br label %merge176
else175:
  %t629 = or i64 %t609, %t620
  %t630 = and i64 %t629, 7
  %t631 = icmp eq i64 %t630, 0
  br i1 %t631, label %fixfast177, label %fixslow178
fixfast177:
  %t632 = icmp eq i64 %t609, %t620
  %t633 = select i1 %t632, i64 257, i64 1
  br label %fixmerge179
fixslow178:
  %t634 = call i64 @rt_num_eq(i64 %t609, i64 %t620)
  br label %fixmerge179
fixmerge179:
  %t635 = phi i64 [ %t633, %fixfast177 ], [ %t634, %fixslow178 ]
  br label %merge176
merge176:
  %t636 = phi i64 [ 257, %then174 ], [ %t635, %fixmerge179 ]
  %t637 = icmp ne i64 %t636, 1
  br i1 %t637, label %then180, label %else181
then180:
  %t638 = icmp eq i64 %t611, 0
  br i1 %t638, label %loopbox182, label %loopboxed183
loopbox182:
  %t639 = call i64 @rt_make_flonum(double %t610)
  br label %loopboxed183
loopboxed183:
  %t640 = phi i64 [ %t611, %then180 ], [ %t639, %loopbox182 ]
  %t641 = and i64 %self, -8
  %t642 = inttoptr i64 %t641 to ptr
  %t643 = getelementptr i64, ptr %t642, i64 2
  %t644 = load i64, ptr %t643
  %t645 = ptrtoint ptr @.str.obj.77 to i64
  %t646 = or i64 %t645, 7
  %t647 = call i64 @rt_string_append(i64 %t644, i64 %t646)
  %t648 = load i64, ptr @"scheme.base:number->string"
  %t649 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t648, i64 1, i64 %t640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t650 = call i64 @rt_string_append(i64 %t647, i64 %t649)
  %t651 = ptrtoint ptr @.str.obj.77 to i64
  %t652 = or i64 %t651, 7
  %t653 = call i64 @rt_string_append(i64 %t650, i64 %t652)
  %t654 = and i64 %self, -8
  %t655 = inttoptr i64 %t654 to ptr
  %t656 = getelementptr i64, ptr %t655, i64 1
  %t657 = load i64, ptr %t656
  %t658 = or i64 %t657, %t612
  %t659 = and i64 %t658, 7
  %t660 = icmp eq i64 %t659, 0
  br i1 %t660, label %fixfast184, label %fixslow185
fixfast184:
  %t661 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t657, i64 %t612)
  %t662 = extractvalue {i64, i1} %t661, 0
  %t663 = extractvalue {i64, i1} %t661, 1
  br i1 %t663, label %fixslow185, label %fixmerge186
fixslow185:
  %t664 = call i64 @rt_sub(i64 %t657, i64 %t612)
  br label %fixmerge186
fixmerge186:
  %t665 = phi i64 [ %t662, %fixfast184 ], [ %t664, %fixslow185 ]
  %t666 = or i64 %t665, 8
  %t667 = and i64 %t666, 7
  %t668 = icmp eq i64 %t667, 0
  br i1 %t668, label %fixfast187, label %fixslow188
fixfast187:
  %t669 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t665, i64 8)
  %t670 = extractvalue {i64, i1} %t669, 0
  %t671 = extractvalue {i64, i1} %t669, 1
  br i1 %t671, label %fixslow188, label %fixmerge189
fixslow188:
  %t672 = call i64 @rt_add(i64 %t665, i64 8)
  br label %fixmerge189
fixmerge189:
  %t673 = phi i64 [ %t670, %fixfast187 ], [ %t672, %fixslow188 ]
  %t674 = load i64, ptr @"scheme.base:number->string"
  %t675 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t674, i64 1, i64 %t673, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t676 = call i64 @rt_string_append(i64 %t653, i64 %t675)
  %t677 = ptrtoint ptr @.str.obj.79 to i64
  %t678 = or i64 %t677, 7
  %t679 = call i64 @rt_string_append(i64 %t676, i64 %t678)
  ret i64 %t679
else181:
  %t680 = and i64 %self, -8
  %t681 = inttoptr i64 %t680 to ptr
  %t682 = getelementptr i64, ptr %t681, i64 3
  %t683 = load i64, ptr %t682
  %t684 = call i64 @rt_string_ref(i64 %t683, i64 %t609)
  %t685 = load i64, ptr @"scheme.base:char=?"
  %t686 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t685, i64 2, i64 %t684, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t687 = icmp ne i64 %t686, 1
  br i1 %t687, label %then190, label %else191
then190:
  %t688 = or i64 %t609, 8
  %t689 = and i64 %t688, 7
  %t690 = icmp eq i64 %t689, 0
  br i1 %t690, label %fixfast192, label %fixslow193
fixfast192:
  %t691 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t609, i64 8)
  %t692 = extractvalue {i64, i1} %t691, 0
  %t693 = extractvalue {i64, i1} %t691, 1
  br i1 %t693, label %fixslow193, label %fixmerge194
fixslow193:
  %t694 = call i64 @rt_add(i64 %t609, i64 8)
  br label %fixmerge194
fixmerge194:
  %t695 = phi i64 [ %t692, %fixfast192 ], [ %t694, %fixslow193 ]
  %t696 = call i64 @rt_flonum_p(i64 8)
  %t697 = icmp ne i64 %t696, 1
  br i1 %t697, label %loopoperandflo195, label %loopoperandtag196
loopoperandflo195:
  %t698 = and i64 8, -8
  %t699 = inttoptr i64 %t698 to ptr
  %t700 = getelementptr i64, ptr %t699, i64 1
  %t701 = load double, ptr %t700
  br label %looparith199
loopoperandtag196:
  %t702 = and i64 8, 7
  %t703 = icmp eq i64 %t702, 0
  br i1 %t703, label %loopoperandfix197, label %loopoperandslow198
loopoperandfix197:
  %t704 = ashr i64 8, 3
  %t705 = sitofp i64 %t704 to double
  br label %looparith199
looparith199:
  %t706 = phi double [ %t701, %loopoperandflo195 ], [ %t705, %loopoperandfix197 ]
  %t707 = fadd double %t610, %t706
  br label %looparithdone200
loopoperandslow198:
  %t708 = icmp eq i64 %t611, 0
  br i1 %t708, label %loopbox201, label %loopboxed202
loopbox201:
  %t709 = call i64 @rt_make_flonum(double %t610)
  br label %loopboxed202
loopboxed202:
  %t710 = phi i64 [ %t611, %loopoperandslow198 ], [ %t709, %loopbox201 ]
  %t711 = call i64 @rt_add(i64 %t710, i64 8)
  %t712 = and i64 %t711, -8
  %t713 = inttoptr i64 %t712 to ptr
  %t714 = getelementptr i64, ptr %t713, i64 1
  %t715 = load double, ptr %t714
  br label %looparithdone200
looparithdone200:
  %t716 = phi double [ %t707, %looparith199 ], [ %t715, %loopboxed202 ]
  %t717 = or i64 %t609, 8
  %t718 = and i64 %t717, 7
  %t719 = icmp eq i64 %t718, 0
  br i1 %t719, label %fixfast203, label %fixslow204
fixfast203:
  %t720 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t609, i64 8)
  %t721 = extractvalue {i64, i1} %t720, 0
  %t722 = extractvalue {i64, i1} %t720, 1
  br i1 %t722, label %fixslow204, label %fixmerge205
fixslow204:
  %t723 = call i64 @rt_add(i64 %t609, i64 8)
  br label %fixmerge205
fixmerge205:
  %t724 = phi i64 [ %t721, %fixfast203 ], [ %t723, %fixslow204 ]
  br label %floloop169
else191:
  %t725 = or i64 %t609, 8
  %t726 = and i64 %t725, 7
  %t727 = icmp eq i64 %t726, 0
  br i1 %t727, label %fixfast206, label %fixslow207
fixfast206:
  %t728 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t609, i64 8)
  %t729 = extractvalue {i64, i1} %t728, 0
  %t730 = extractvalue {i64, i1} %t728, 1
  br i1 %t730, label %fixslow207, label %fixmerge208
fixslow207:
  %t731 = call i64 @rt_add(i64 %t609, i64 8)
  br label %fixmerge208
fixmerge208:
  %t732 = phi i64 [ %t729, %fixfast206 ], [ %t731, %fixslow207 ]
  br label %floloop169
loopgeneric170:
  %t733 = and i64 %self, -8
  %t734 = inttoptr i64 %t733 to ptr
  %t735 = getelementptr i64, ptr %t734, i64 1
  %t736 = load i64, ptr %t735
  %t737 = or i64 %t736, %a0
  %t738 = and i64 %t737, 7
  %t739 = icmp eq i64 %t738, 0
  br i1 %t739, label %fixfast209, label %fixslow210
fixfast209:
  %t740 = icmp slt i64 %t736, %a0
  %t741 = select i1 %t740, i64 257, i64 1
  br label %fixmerge211
fixslow210:
  %t742 = call i64 @rt_lt(i64 %t736, i64 %a0)
  br label %fixmerge211
fixmerge211:
  %t743 = phi i64 [ %t741, %fixfast209 ], [ %t742, %fixslow210 ]
  %t744 = icmp ne i64 %t743, 1
  br i1 %t744, label %then212, label %else213
then212:
  br label %merge214
else213:
  %t745 = or i64 %a0, %t736
  %t746 = and i64 %t745, 7
  %t747 = icmp eq i64 %t746, 0
  br i1 %t747, label %fixfast215, label %fixslow216
fixfast215:
  %t748 = icmp eq i64 %a0, %t736
  %t749 = select i1 %t748, i64 257, i64 1
  br label %fixmerge217
fixslow216:
  %t750 = call i64 @rt_num_eq(i64 %a0, i64 %t736)
  br label %fixmerge217
fixmerge217:
  %t751 = phi i64 [ %t749, %fixfast215 ], [ %t750, %fixslow216 ]
  br label %merge214
merge214:
  %t752 = phi i64 [ 257, %then212 ], [ %t751, %fixmerge217 ]
  %t753 = icmp ne i64 %t752, 1
  br i1 %t753, label %then218, label %else219
then218:
  %t754 = and i64 %self, -8
  %t755 = inttoptr i64 %t754 to ptr
  %t756 = getelementptr i64, ptr %t755, i64 2
  %t757 = load i64, ptr %t756
  %t758 = ptrtoint ptr @.str.obj.77 to i64
  %t759 = or i64 %t758, 7
  %t760 = call i64 @rt_string_append(i64 %t757, i64 %t759)
  %t761 = load i64, ptr @"scheme.base:number->string"
  %t762 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t761, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t763 = call i64 @rt_string_append(i64 %t760, i64 %t762)
  %t764 = ptrtoint ptr @.str.obj.77 to i64
  %t765 = or i64 %t764, 7
  %t766 = call i64 @rt_string_append(i64 %t763, i64 %t765)
  %t767 = and i64 %self, -8
  %t768 = inttoptr i64 %t767 to ptr
  %t769 = getelementptr i64, ptr %t768, i64 1
  %t770 = load i64, ptr %t769
  %t771 = or i64 %t770, %a2
  %t772 = and i64 %t771, 7
  %t773 = icmp eq i64 %t772, 0
  br i1 %t773, label %fixfast220, label %fixslow221
fixfast220:
  %t774 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t770, i64 %a2)
  %t775 = extractvalue {i64, i1} %t774, 0
  %t776 = extractvalue {i64, i1} %t774, 1
  br i1 %t776, label %fixslow221, label %fixmerge222
fixslow221:
  %t777 = call i64 @rt_sub(i64 %t770, i64 %a2)
  br label %fixmerge222
fixmerge222:
  %t778 = phi i64 [ %t775, %fixfast220 ], [ %t777, %fixslow221 ]
  %t779 = or i64 %t778, 8
  %t780 = and i64 %t779, 7
  %t781 = icmp eq i64 %t780, 0
  br i1 %t781, label %fixfast223, label %fixslow224
fixfast223:
  %t782 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t778, i64 8)
  %t783 = extractvalue {i64, i1} %t782, 0
  %t784 = extractvalue {i64, i1} %t782, 1
  br i1 %t784, label %fixslow224, label %fixmerge225
fixslow224:
  %t785 = call i64 @rt_add(i64 %t778, i64 8)
  br label %fixmerge225
fixmerge225:
  %t786 = phi i64 [ %t783, %fixfast223 ], [ %t785, %fixslow224 ]
  %t787 = load i64, ptr @"scheme.base:number->string"
  %t788 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t787, i64 1, i64 %t786, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t789 = call i64 @rt_string_append(i64 %t766, i64 %t788)
  %t790 = ptrtoint ptr @.str.obj.79 to i64
  %t791 = or i64 %t790, 7
  %t792 = call i64 @rt_string_append(i64 %t789, i64 %t791)
  ret i64 %t792
else219:
  %t793 = and i64 %self, -8
  %t794 = inttoptr i64 %t793 to ptr
  %t795 = getelementptr i64, ptr %t794, i64 3
  %t796 = load i64, ptr %t795
  %t797 = call i64 @rt_string_ref(i64 %t796, i64 %a0)
  %t798 = load i64, ptr @"scheme.base:char=?"
  %t799 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t798, i64 2, i64 %t797, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t800 = icmp ne i64 %t799, 1
  br i1 %t800, label %then226, label %else227
then226:
  %t801 = or i64 %a0, 8
  %t802 = and i64 %t801, 7
  %t803 = icmp eq i64 %t802, 0
  br i1 %t803, label %fixfast228, label %fixslow229
fixfast228:
  %t804 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t805 = extractvalue {i64, i1} %t804, 0
  %t806 = extractvalue {i64, i1} %t804, 1
  br i1 %t806, label %fixslow229, label %fixmerge230
fixslow229:
  %t807 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge230
fixmerge230:
  %t808 = phi i64 [ %t805, %fixfast228 ], [ %t807, %fixslow229 ]
  %t809 = or i64 %a1, 8
  %t810 = and i64 %t809, 7
  %t811 = icmp eq i64 %t810, 0
  br i1 %t811, label %fixfast231, label %fixslow232
fixfast231:
  %t812 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t813 = extractvalue {i64, i1} %t812, 0
  %t814 = extractvalue {i64, i1} %t812, 1
  br i1 %t814, label %fixslow232, label %fixmerge233
fixslow232:
  %t815 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge233
fixmerge233:
  %t816 = phi i64 [ %t813, %fixfast231 ], [ %t815, %fixslow232 ]
  %t817 = or i64 %a0, 8
  %t818 = and i64 %t817, 7
  %t819 = icmp eq i64 %t818, 0
  br i1 %t819, label %fixfast234, label %fixslow235
fixfast234:
  %t820 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t821 = extractvalue {i64, i1} %t820, 0
  %t822 = extractvalue {i64, i1} %t820, 1
  br i1 %t822, label %fixslow235, label %fixmerge236
fixslow235:
  %t823 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge236
fixmerge236:
  %t824 = phi i64 [ %t821, %fixfast234 ], [ %t823, %fixslow235 ]
  %t825 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t808, i64 %t816, i64 %t824, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t825
else227:
  %t826 = or i64 %a0, 8
  %t827 = and i64 %t826, 7
  %t828 = icmp eq i64 %t827, 0
  br i1 %t828, label %fixfast237, label %fixslow238
fixfast237:
  %t829 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t830 = extractvalue {i64, i1} %t829, 0
  %t831 = extractvalue {i64, i1} %t829, 1
  br i1 %t831, label %fixslow238, label %fixmerge239
fixslow238:
  %t832 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge239
fixmerge239:
  %t833 = phi i64 [ %t830, %fixfast237 ], [ %t832, %fixslow238 ]
  %t834 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t833, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t834
}

define fastcc i64 @"emit.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t835 = icmp eq i64 %argc, 4
  br i1 %t835, label %argok241, label %arityerr240
arityerr240:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.81)
  unreachable
argok241:
  %t836 = call i64 @rt_car(i64 %a2)
  %t837 = call i64 @rt_cdr(i64 %a2)
  %t838 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t839 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t838, i64 1, i64 %t837, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t840 = load i64, ptr @.sym.slot.83
  %t841 = icmp eq i64 %t840, 0
  br i1 %t841, label %intern242, label %interned243
intern242:
  %t842 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t842, ptr @.sym.slot.83
  br label %interned243
interned243:
  %t843 = phi i64 [ %t840, %argok241 ], [ %t842, %intern242 ]
  %t844 = call i64 @rt_eq_p(i64 %t836, i64 %t843)
  %t845 = icmp ne i64 %t844, 1
  br i1 %t845, label %then244, label %else245
then244:
  %t846 = ptrtoint ptr @.str.obj.85 to i64
  %t847 = or i64 %t846, 7
  %t848 = ptrtoint ptr @.str.obj.87 to i64
  %t849 = or i64 %t848, 7
  %t850 = call i64 @rt_cons(i64 %t847, i64 %t849)
  br label %merge246
else245:
  %t851 = load i64, ptr @.sym.slot.89
  %t852 = icmp eq i64 %t851, 0
  br i1 %t852, label %intern247, label %interned248
intern247:
  %t853 = call i64 @rt_intern(ptr @.str.sym.88)
  store i64 %t853, ptr @.sym.slot.89
  br label %interned248
interned248:
  %t854 = phi i64 [ %t851, %else245 ], [ %t853, %intern247 ]
  %t855 = call i64 @rt_eq_p(i64 %t836, i64 %t854)
  %t856 = icmp ne i64 %t855, 1
  br i1 %t856, label %then249, label %else250
then249:
  %t857 = ptrtoint ptr @.str.obj.91 to i64
  %t858 = or i64 %t857, 7
  %t859 = ptrtoint ptr @.str.obj.87 to i64
  %t860 = or i64 %t859, 7
  %t861 = call i64 @rt_cons(i64 %t858, i64 %t860)
  br label %merge251
else250:
  %t862 = load i64, ptr @.sym.slot.93
  %t863 = icmp eq i64 %t862, 0
  br i1 %t863, label %intern252, label %interned253
intern252:
  %t864 = call i64 @rt_intern(ptr @.str.sym.92)
  store i64 %t864, ptr @.sym.slot.93
  br label %interned253
interned253:
  %t865 = phi i64 [ %t862, %else250 ], [ %t864, %intern252 ]
  %t866 = call i64 @rt_eq_p(i64 %t836, i64 %t865)
  %t867 = icmp ne i64 %t866, 1
  br i1 %t867, label %then254, label %else255
then254:
  %t868 = ptrtoint ptr @.str.obj.95 to i64
  %t869 = or i64 %t868, 7
  %t870 = call i64 @rt_string_ref(i64 %a0, i64 %t839)
  %t871 = call i64 @rt_char_to_integer(i64 %t870)
  %t872 = or i64 %t871, 728
  %t873 = and i64 %t872, 7
  %t874 = icmp eq i64 %t873, 0
  br i1 %t874, label %fixfast257, label %fixslow258
fixfast257:
  %t875 = icmp eq i64 %t871, 728
  %t876 = select i1 %t875, i64 257, i64 1
  br label %fixmerge259
fixslow258:
  %t877 = call i64 @rt_num_eq(i64 %t871, i64 728)
  br label %fixmerge259
fixmerge259:
  %t878 = phi i64 [ %t876, %fixfast257 ], [ %t877, %fixslow258 ]
  %t879 = icmp ne i64 %t878, 1
  br i1 %t879, label %then260, label %else261
then260:
  %t880 = ptrtoint ptr @.str.obj.97 to i64
  %t881 = or i64 %t880, 7
  br label %merge262
else261:
  %t882 = or i64 %t871, 280
  %t883 = and i64 %t882, 7
  %t884 = icmp eq i64 %t883, 0
  br i1 %t884, label %fixfast263, label %fixslow264
fixfast263:
  %t885 = icmp eq i64 %t871, 280
  %t886 = select i1 %t885, i64 257, i64 1
  br label %fixmerge265
fixslow264:
  %t887 = call i64 @rt_num_eq(i64 %t871, i64 280)
  br label %fixmerge265
fixmerge265:
  %t888 = phi i64 [ %t886, %fixfast263 ], [ %t887, %fixslow264 ]
  %t889 = icmp ne i64 %t888, 1
  br i1 %t889, label %then266, label %else267
then266:
  %t890 = or i64 %t839, 8
  %t891 = and i64 %t890, 7
  %t892 = icmp eq i64 %t891, 0
  br i1 %t892, label %fixfast269, label %fixslow270
fixfast269:
  %t893 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t839, i64 8)
  %t894 = extractvalue {i64, i1} %t893, 0
  %t895 = extractvalue {i64, i1} %t893, 1
  br i1 %t895, label %fixslow270, label %fixmerge271
fixslow270:
  %t896 = call i64 @rt_add(i64 %t839, i64 8)
  br label %fixmerge271
fixmerge271:
  %t897 = phi i64 [ %t894, %fixfast269 ], [ %t896, %fixslow270 ]
  %t898 = or i64 %t897, %a1
  %t899 = and i64 %t898, 7
  %t900 = icmp eq i64 %t899, 0
  br i1 %t900, label %fixfast272, label %fixslow273
fixfast272:
  %t901 = icmp slt i64 %t897, %a1
  %t902 = select i1 %t901, i64 257, i64 1
  br label %fixmerge274
fixslow273:
  %t903 = call i64 @rt_lt(i64 %t897, i64 %a1)
  br label %fixmerge274
fixmerge274:
  %t904 = phi i64 [ %t902, %fixfast272 ], [ %t903, %fixslow273 ]
  %t905 = icmp ne i64 %t904, 1
  br i1 %t905, label %then275, label %else276
then275:
  %t906 = or i64 %t839, 8
  %t907 = and i64 %t906, 7
  %t908 = icmp eq i64 %t907, 0
  br i1 %t908, label %fixfast278, label %fixslow279
fixfast278:
  %t909 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t839, i64 8)
  %t910 = extractvalue {i64, i1} %t909, 0
  %t911 = extractvalue {i64, i1} %t909, 1
  br i1 %t911, label %fixslow279, label %fixmerge280
fixslow279:
  %t912 = call i64 @rt_add(i64 %t839, i64 8)
  br label %fixmerge280
fixmerge280:
  %t913 = phi i64 [ %t910, %fixfast278 ], [ %t912, %fixslow279 ]
  %t914 = call i64 @rt_string_ref(i64 %a0, i64 %t913)
  %t915 = call i64 @rt_char_to_integer(i64 %t914)
  %t916 = or i64 %t915, 936
  %t917 = and i64 %t916, 7
  %t918 = icmp eq i64 %t917, 0
  br i1 %t918, label %fixfast281, label %fixslow282
fixfast281:
  %t919 = icmp eq i64 %t915, 936
  %t920 = select i1 %t919, i64 257, i64 1
  br label %fixmerge283
fixslow282:
  %t921 = call i64 @rt_num_eq(i64 %t915, i64 936)
  br label %fixmerge283
fixmerge283:
  %t922 = phi i64 [ %t920, %fixfast281 ], [ %t921, %fixslow282 ]
  br label %merge277
else276:
  br label %merge277
merge277:
  %t923 = phi i64 [ %t922, %fixmerge283 ], [ 1, %else276 ]
  br label %merge268
else267:
  br label %merge268
merge268:
  %t924 = phi i64 [ %t923, %merge277 ], [ 1, %else267 ]
  %t925 = icmp ne i64 %t924, 1
  br i1 %t925, label %then284, label %else285
then284:
  %t926 = ptrtoint ptr @.str.obj.99 to i64
  %t927 = or i64 %t926, 7
  br label %merge286
else285:
  %t928 = or i64 %t871, 280
  %t929 = and i64 %t928, 7
  %t930 = icmp eq i64 %t929, 0
  br i1 %t930, label %fixfast287, label %fixslow288
fixfast287:
  %t931 = icmp eq i64 %t871, 280
  %t932 = select i1 %t931, i64 257, i64 1
  br label %fixmerge289
fixslow288:
  %t933 = call i64 @rt_num_eq(i64 %t871, i64 280)
  br label %fixmerge289
fixmerge289:
  %t934 = phi i64 [ %t932, %fixfast287 ], [ %t933, %fixslow288 ]
  %t935 = icmp ne i64 %t934, 1
  br i1 %t935, label %then290, label %else291
then290:
  %t936 = ptrtoint ptr @.str.obj.101 to i64
  %t937 = or i64 %t936, 7
  br label %merge292
else291:
  %t938 = ptrtoint ptr @.str.obj.103 to i64
  %t939 = or i64 %t938, 7
  br label %merge292
merge292:
  %t940 = phi i64 [ %t937, %then290 ], [ %t939, %else291 ]
  br label %merge286
merge286:
  %t941 = phi i64 [ %t927, %then284 ], [ %t940, %merge292 ]
  br label %merge262
merge262:
  %t942 = phi i64 [ %t881, %then260 ], [ %t941, %merge286 ]
  %t943 = call i64 @rt_string_append(i64 %t869, i64 %t942)
  %t944 = ptrtoint ptr @.str.obj.87 to i64
  %t945 = or i64 %t944, 7
  %t946 = call i64 @rt_cons(i64 %t943, i64 %t945)
  br label %merge256
else255:
  %t947 = load i64, ptr @.sym.slot.105
  %t948 = icmp eq i64 %t947, 0
  br i1 %t948, label %intern293, label %interned294
intern293:
  %t949 = call i64 @rt_intern(ptr @.str.sym.104)
  store i64 %t949, ptr @.sym.slot.105
  br label %interned294
interned294:
  %t950 = phi i64 [ %t947, %else255 ], [ %t949, %intern293 ]
  %t951 = call i64 @rt_eq_p(i64 %t836, i64 %t950)
  %t952 = icmp ne i64 %t951, 1
  br i1 %t952, label %then295, label %else296
then295:
  %t953 = ptrtoint ptr @.str.obj.107 to i64
  %t954 = or i64 %t953, 7
  %t955 = ptrtoint ptr @.str.obj.87 to i64
  %t956 = or i64 %t955, 7
  %t957 = call i64 @rt_cons(i64 %t954, i64 %t956)
  br label %merge297
else296:
  %t958 = load i64, ptr @.sym.slot.109
  %t959 = icmp eq i64 %t958, 0
  br i1 %t959, label %intern298, label %interned299
intern298:
  %t960 = call i64 @rt_intern(ptr @.str.sym.108)
  store i64 %t960, ptr @.sym.slot.109
  br label %interned299
interned299:
  %t961 = phi i64 [ %t958, %else296 ], [ %t960, %intern298 ]
  %t962 = call i64 @rt_eq_p(i64 %t836, i64 %t961)
  %t963 = icmp ne i64 %t962, 1
  br i1 %t963, label %then300, label %else301
then300:
  %t964 = ptrtoint ptr @.str.obj.111 to i64
  %t965 = or i64 %t964, 7
  %t966 = call i64 @rt_cons(i64 %t965, i64 1)
  br label %merge302
else301:
  %t967 = load i64, ptr @.sym.slot.113
  %t968 = icmp eq i64 %t967, 0
  br i1 %t968, label %intern303, label %interned304
intern303:
  %t969 = call i64 @rt_intern(ptr @.str.sym.112)
  store i64 %t969, ptr @.sym.slot.113
  br label %interned304
interned304:
  %t970 = phi i64 [ %t967, %else301 ], [ %t969, %intern303 ]
  %t971 = call i64 @rt_eq_p(i64 %t836, i64 %t970)
  %t972 = icmp ne i64 %t971, 1
  br i1 %t972, label %then305, label %else306
then305:
  %t973 = ptrtoint ptr @.str.obj.115 to i64
  %t974 = or i64 %t973, 7
  %t975 = call i64 @rt_cons(i64 %t974, i64 1)
  br label %merge307
else306:
  %t976 = load i64, ptr @.sym.slot.117
  %t977 = icmp eq i64 %t976, 0
  br i1 %t977, label %intern308, label %interned309
intern308:
  %t978 = call i64 @rt_intern(ptr @.str.sym.116)
  store i64 %t978, ptr @.sym.slot.117
  br label %interned309
interned309:
  %t979 = phi i64 [ %t976, %else306 ], [ %t978, %intern308 ]
  %t980 = call i64 @rt_eq_p(i64 %t836, i64 %t979)
  %t981 = icmp ne i64 %t980, 1
  br i1 %t981, label %then310, label %else311
then310:
  %t982 = ptrtoint ptr @.str.obj.119 to i64
  %t983 = or i64 %t982, 7
  %t984 = call i64 @rt_cons(i64 %t983, i64 1)
  br label %merge312
else311:
  %t985 = load i64, ptr @.sym.slot.121
  %t986 = icmp eq i64 %t985, 0
  br i1 %t986, label %intern313, label %interned314
intern313:
  %t987 = call i64 @rt_intern(ptr @.str.sym.120)
  store i64 %t987, ptr @.sym.slot.121
  br label %interned314
interned314:
  %t988 = phi i64 [ %t985, %else311 ], [ %t987, %intern313 ]
  %t989 = call i64 @rt_eq_p(i64 %t836, i64 %t988)
  %t990 = icmp ne i64 %t989, 1
  br i1 %t990, label %then315, label %else316
then315:
  %t991 = ptrtoint ptr @.str.obj.123 to i64
  %t992 = or i64 %t991, 7
  %t993 = call i64 @rt_cons(i64 %t992, i64 1)
  br label %merge317
else316:
  %t994 = load i64, ptr @.sym.slot.125
  %t995 = icmp eq i64 %t994, 0
  br i1 %t995, label %intern318, label %interned319
intern318:
  %t996 = call i64 @rt_intern(ptr @.str.sym.124)
  store i64 %t996, ptr @.sym.slot.125
  br label %interned319
interned319:
  %t997 = phi i64 [ %t994, %else316 ], [ %t996, %intern318 ]
  %t998 = call i64 @rt_eq_p(i64 %t836, i64 %t997)
  %t999 = icmp ne i64 %t998, 1
  br i1 %t999, label %then320, label %else321
then320:
  %t1000 = ptrtoint ptr @.str.obj.127 to i64
  %t1001 = or i64 %t1000, 7
  %t1002 = call i64 @rt_cons(i64 %t1001, i64 1)
  br label %merge322
else321:
  %t1003 = load i64, ptr @.sym.slot.129
  %t1004 = icmp eq i64 %t1003, 0
  br i1 %t1004, label %intern323, label %interned324
intern323:
  %t1005 = call i64 @rt_intern(ptr @.str.sym.128)
  store i64 %t1005, ptr @.sym.slot.129
  br label %interned324
interned324:
  %t1006 = phi i64 [ %t1003, %else321 ], [ %t1005, %intern323 ]
  %t1007 = call i64 @rt_eq_p(i64 %t836, i64 %t1006)
  %t1008 = icmp ne i64 %t1007, 1
  br i1 %t1008, label %then325, label %else326
then325:
  %t1009 = ptrtoint ptr @.str.obj.131 to i64
  %t1010 = or i64 %t1009, 7
  %t1011 = call i64 @rt_cons(i64 %t1010, i64 1)
  br label %merge327
else326:
  %t1012 = load i64, ptr @.sym.slot.133
  %t1013 = icmp eq i64 %t1012, 0
  br i1 %t1013, label %intern328, label %interned329
intern328:
  %t1014 = call i64 @rt_intern(ptr @.str.sym.132)
  store i64 %t1014, ptr @.sym.slot.133
  br label %interned329
interned329:
  %t1015 = phi i64 [ %t1012, %else326 ], [ %t1014, %intern328 ]
  %t1016 = call i64 @rt_eq_p(i64 %t836, i64 %t1015)
  %t1017 = icmp ne i64 %t1016, 1
  br i1 %t1017, label %then330, label %else331
then330:
  %t1018 = ptrtoint ptr @.str.obj.135 to i64
  %t1019 = or i64 %t1018, 7
  %t1020 = ptrtoint ptr @.str.obj.137 to i64
  %t1021 = or i64 %t1020, 7
  %t1022 = call i64 @rt_cons(i64 %t1019, i64 %t1021)
  br label %merge332
else331:
  %t1023 = load i64, ptr @.sym.slot.139
  %t1024 = icmp eq i64 %t1023, 0
  br i1 %t1024, label %intern333, label %interned334
intern333:
  %t1025 = call i64 @rt_intern(ptr @.str.sym.138)
  store i64 %t1025, ptr @.sym.slot.139
  br label %interned334
interned334:
  %t1026 = phi i64 [ %t1023, %else331 ], [ %t1025, %intern333 ]
  %t1027 = call i64 @rt_eq_p(i64 %t836, i64 %t1026)
  %t1028 = icmp ne i64 %t1027, 1
  br i1 %t1028, label %then335, label %else336
then335:
  %t1029 = ptrtoint ptr @.str.obj.141 to i64
  %t1030 = or i64 %t1029, 7
  %t1031 = ptrtoint ptr @.str.obj.137 to i64
  %t1032 = or i64 %t1031, 7
  %t1033 = call i64 @rt_cons(i64 %t1030, i64 %t1032)
  br label %merge337
else336:
  %t1034 = load i64, ptr @.sym.slot.143
  %t1035 = icmp eq i64 %t1034, 0
  br i1 %t1035, label %intern338, label %interned339
intern338:
  %t1036 = call i64 @rt_intern(ptr @.str.sym.142)
  store i64 %t1036, ptr @.sym.slot.143
  br label %interned339
interned339:
  %t1037 = phi i64 [ %t1034, %else336 ], [ %t1036, %intern338 ]
  %t1038 = call i64 @rt_eq_p(i64 %t836, i64 %t1037)
  %t1039 = icmp ne i64 %t1038, 1
  br i1 %t1039, label %then340, label %else341
then340:
  %t1040 = ptrtoint ptr @.str.obj.145 to i64
  %t1041 = or i64 %t1040, 7
  %t1042 = ptrtoint ptr @.str.obj.147 to i64
  %t1043 = or i64 %t1042, 7
  %t1044 = call i64 @rt_string_append(i64 %t1041, i64 %t1043)
  %t1045 = call i64 @rt_cons(i64 %t1044, i64 1)
  br label %merge342
else341:
  %t1046 = ptrtoint ptr @.str.obj.149 to i64
  %t1047 = or i64 %t1046, 7
  %t1048 = call i64 @rt_cons(i64 %t1047, i64 1)
  br label %merge342
merge342:
  %t1049 = phi i64 [ %t1045, %then340 ], [ %t1048, %else341 ]
  br label %merge337
merge337:
  %t1050 = phi i64 [ %t1033, %then335 ], [ %t1049, %merge342 ]
  br label %merge332
merge332:
  %t1051 = phi i64 [ %t1022, %then330 ], [ %t1050, %merge337 ]
  br label %merge327
merge327:
  %t1052 = phi i64 [ %t1011, %then325 ], [ %t1051, %merge332 ]
  br label %merge322
merge322:
  %t1053 = phi i64 [ %t1002, %then320 ], [ %t1052, %merge327 ]
  br label %merge317
merge317:
  %t1054 = phi i64 [ %t993, %then315 ], [ %t1053, %merge322 ]
  br label %merge312
merge312:
  %t1055 = phi i64 [ %t984, %then310 ], [ %t1054, %merge317 ]
  br label %merge307
merge307:
  %t1056 = phi i64 [ %t975, %then305 ], [ %t1055, %merge312 ]
  br label %merge302
merge302:
  %t1057 = phi i64 [ %t966, %then300 ], [ %t1056, %merge307 ]
  br label %merge297
merge297:
  %t1058 = phi i64 [ %t957, %then295 ], [ %t1057, %merge302 ]
  br label %merge256
merge256:
  %t1059 = phi i64 [ %t946, %merge262 ], [ %t1058, %merge297 ]
  br label %merge251
merge251:
  %t1060 = phi i64 [ %t861, %then249 ], [ %t1059, %merge256 ]
  br label %merge246
merge246:
  %t1061 = phi i64 [ %t850, %then244 ], [ %t1060, %merge251 ]
  %t1062 = call i64 @rt_car(i64 %t1061)
  %t1063 = call i64 @rt_cdr(i64 %t1061)
  %t1064 = icmp ne i64 %a3, 1
  br i1 %t1064, label %then343, label %else344
then343:
  %t1065 = call ptr @rt_alloc_words(i64 5)
  %t1066 = ptrtoint ptr %t1065 to i64
  store i64 ptrtoint (ptr @"emit.base:code_253" to i64), ptr %t1065
  %t1067 = or i64 %t1066, 4
  %t1068 = getelementptr i64, ptr %t1065, i64 1
  store i64 %t839, ptr %t1068
  %t1069 = getelementptr i64, ptr %t1065, i64 2
  store i64 %a3, ptr %t1069
  %t1070 = getelementptr i64, ptr %t1065, i64 3
  store i64 %a0, ptr %t1070
  %t1071 = getelementptr i64, ptr %t1065, i64 4
  store i64 %t1067, ptr %t1071
  %t1072 = call fastcc i64 @"emit.base:code_253"(i64 %t1067, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1073 = icmp ne i64 %t1063, 1
  br i1 %t1073, label %then345, label %else346
then345:
  %t1074 = call i64 @rt_string_append(i64 %t1072, i64 %t1062)
  %t1075 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1075)
  %t1076 = and i64 %t1075, -8
  %t1077 = inttoptr i64 %t1076 to ptr
  %t1078 = load i64, ptr %t1077
  %t1079 = inttoptr i64 %t1078 to ptr
  %t1080 = musttail call fastcc i64 %t1079(i64 %t1075, i64 1, i64 %t1074, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1080
else346:
  %t1081 = call i64 @rt_string_append(i64 %t1072, i64 %t1062)
  %t1082 = load i64, ptr @"emit.internal:rd-token-at"
  %t1083 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1082, i64 3, i64 %a0, i64 %a1, i64 %t839, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1084 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1084)
  %t1085 = and i64 %t1084, -8
  %t1086 = inttoptr i64 %t1085 to ptr
  %t1087 = load i64, ptr %t1086
  %t1088 = inttoptr i64 %t1087 to ptr
  %t1089 = musttail call fastcc i64 %t1088(i64 %t1084, i64 2, i64 %t1081, i64 %t1083, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1089
else344:
  %t1090 = icmp ne i64 %t1063, 1
  br i1 %t1090, label %then347, label %else348
then347:
  %t1091 = load i64, ptr @.sym.slot.15
  %t1092 = icmp eq i64 %t1091, 0
  br i1 %t1092, label %intern349, label %interned350
intern349:
  %t1093 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1093, ptr @.sym.slot.15
  br label %interned350
interned350:
  %t1094 = phi i64 [ %t1091, %then347 ], [ %t1093, %intern349 ]
  %t1095 = call i64 @rt_string_append(i64 %t1062, i64 %t1063)
  %t1096 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1096)
  %t1097 = and i64 %t1096, -8
  %t1098 = inttoptr i64 %t1097 to ptr
  %t1099 = load i64, ptr %t1098
  %t1100 = inttoptr i64 %t1099 to ptr
  %t1101 = musttail call fastcc i64 %t1100(i64 %t1096, i64 3, i64 %t1094, i64 %t1095, i64 %t839, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1101
else348:
  %t1102 = load i64, ptr @.sym.slot.15
  %t1103 = icmp eq i64 %t1102, 0
  br i1 %t1103, label %intern351, label %interned352
intern351:
  %t1104 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1104, ptr @.sym.slot.15
  br label %interned352
interned352:
  %t1105 = phi i64 [ %t1102, %else348 ], [ %t1104, %intern351 ]
  %t1106 = load i64, ptr @"emit.internal:rd-token-at"
  %t1107 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1106, i64 3, i64 %a0, i64 %a1, i64 %t839, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1108 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1108)
  %t1109 = and i64 %t1108, -8
  %t1110 = inttoptr i64 %t1109 to ptr
  %t1111 = load i64, ptr %t1110
  %t1112 = inttoptr i64 %t1111 to ptr
  %t1113 = musttail call fastcc i64 %t1112(i64 %t1108, i64 3, i64 %t1105, i64 %t1062, i64 %t1107, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1113
}

define fastcc i64 @"emit.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1117 = icmp eq i64 %argc, 1
  br i1 %t1117, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.151)
  unreachable
argok354:
  %t1118 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1119 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1118, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1120 = call i64 @rt_string_length(i64 %a0)
  %t1121 = load i64, ptr @"emit.internal:rd-state"
  %t1122 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1121, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1123 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1124 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1123, i64 4, i64 %a0, i64 %t1120, i64 0, i64 %t1122, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1125 = load i64, ptr @"emit.internal:rd-datum"
  %t1126 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1125, i64 4, i64 %a0, i64 %t1120, i64 %t1124, i64 %t1122, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1127 = load i64, ptr @"emit.internal:rd-finish"
  %t1128 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1127, i64 2, i64 %t1122, i64 %t1126, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1129 = call i64 @rt_cdr(i64 %t1128)
  %t1130 = load i64, ptr @"emit.internal:rd-fail?"
  %t1131 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1130, i64 1, i64 %t1129, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1132 = icmp ne i64 %t1131, 1
  br i1 %t1132, label %then355, label %else356
then355:
  %t1133 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1133)
  %t1134 = musttail call fastcc i64 @"emit.base:code:rd-report"(i64 %t1133, i64 4, i64 %a0, i64 %t1120, i64 %t1128, i64 1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1134
else356:
  %t1135 = call i64 @rt_car(i64 %t1128)
  ret i64 %t1135
}

define fastcc i64 @"emit.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1139 = icmp eq i64 %argc, 1
  br i1 %t1139, label %argok358, label %arityerr357
arityerr357:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.153)
  unreachable
argok358:
  %t1140 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1140)
  %t1141 = musttail call fastcc i64 @"emit.base:code:rd-all"(i64 %t1140, i64 3, i64 %a0, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1141
}

define fastcc i64 @"emit.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1145 = icmp eq i64 %argc, 1
  br i1 %t1145, label %argok360, label %arityerr359
arityerr359:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.155)
  unreachable
argok360:
  %t1146 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1146)
  %t1147 = musttail call fastcc i64 @"emit.base:code:rd-all"(i64 %t1146, i64 3, i64 %a0, i64 257, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1147
}

define fastcc i64 @"emit.base:code:read-all-from-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1151 = icmp eq i64 %argc, 2
  br i1 %t1151, label %argok362, label %arityerr361
arityerr361:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.157)
  unreachable
argok362:
  %t1152 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1152)
  %t1153 = musttail call fastcc i64 @"emit.base:code:rd-all"(i64 %t1152, i64 3, i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1153
}

define fastcc i64 @"emit.base:code:read-all-from-source-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1157 = icmp eq i64 %argc, 2
  br i1 %t1157, label %argok364, label %arityerr363
arityerr363:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.159)
  unreachable
argok364:
  %t1158 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1158)
  %t1159 = musttail call fastcc i64 @"emit.base:code:rd-all"(i64 %t1158, i64 3, i64 %a0, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1159
}

define fastcc i64 @"emit.base:code_283"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1163 = icmp eq i64 %argc, 2
  br i1 %t1163, label %argok366, label %arityerr365
arityerr365:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.161)
  unreachable
argok366:
  %t1164 = load i64, ptr @"emit.internal:rd-fail?"
  %t1165 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1164, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1166 = icmp ne i64 %t1165, 1
  br i1 %t1166, label %then367, label %else368
then367:
  %t1167 = and i64 %self, -8
  %t1168 = inttoptr i64 %t1167 to ptr
  %t1169 = getelementptr i64, ptr %t1168, i64 1
  %t1170 = load i64, ptr %t1169
  %t1171 = and i64 %self, -8
  %t1172 = inttoptr i64 %t1171 to ptr
  %t1173 = getelementptr i64, ptr %t1172, i64 2
  %t1174 = load i64, ptr %t1173
  %t1175 = load i64, ptr @.sym.slot.83
  %t1176 = icmp eq i64 %t1175, 0
  br i1 %t1176, label %intern369, label %interned370
intern369:
  %t1177 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t1177, ptr @.sym.slot.83
  br label %interned370
interned370:
  %t1178 = phi i64 [ %t1175, %then367 ], [ %t1177, %intern369 ]
  %t1179 = call i64 @rt_cons(i64 %t1178, i64 %a0)
  %t1180 = and i64 %self, -8
  %t1181 = inttoptr i64 %t1180 to ptr
  %t1182 = getelementptr i64, ptr %t1181, i64 3
  %t1183 = load i64, ptr %t1182
  %t1184 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1184)
  %t1185 = musttail call fastcc i64 @"emit.base:code:rd-report"(i64 %t1184, i64 4, i64 %t1170, i64 %t1174, i64 %t1179, i64 %t1183, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1185
else368:
  %t1186 = and i64 %self, -8
  %t1187 = inttoptr i64 %t1186 to ptr
  %t1188 = getelementptr i64, ptr %t1187, i64 2
  %t1189 = load i64, ptr %t1188
  %t1190 = or i64 %a0, %t1189
  %t1191 = and i64 %t1190, 7
  %t1192 = icmp eq i64 %t1191, 0
  br i1 %t1192, label %fixfast371, label %fixslow372
fixfast371:
  %t1193 = icmp slt i64 %a0, %t1189
  %t1194 = select i1 %t1193, i64 257, i64 1
  br label %fixmerge373
fixslow372:
  %t1195 = call i64 @rt_lt(i64 %a0, i64 %t1189)
  br label %fixmerge373
fixmerge373:
  %t1196 = phi i64 [ %t1194, %fixfast371 ], [ %t1195, %fixslow372 ]
  %t1197 = icmp ne i64 %t1196, 1
  br i1 %t1197, label %then374, label %else375
then374:
  %t1198 = and i64 %self, -8
  %t1199 = inttoptr i64 %t1198 to ptr
  %t1200 = getelementptr i64, ptr %t1199, i64 4
  %t1201 = load i64, ptr %t1200
  %t1202 = load i64, ptr @"emit.internal:rd-state-child"
  %t1203 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t1202, i64 1, i64 %t1201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1204 = and i64 %self, -8
  %t1205 = inttoptr i64 %t1204 to ptr
  %t1206 = getelementptr i64, ptr %t1205, i64 1
  %t1207 = load i64, ptr %t1206
  %t1208 = and i64 %self, -8
  %t1209 = inttoptr i64 %t1208 to ptr
  %t1210 = getelementptr i64, ptr %t1209, i64 2
  %t1211 = load i64, ptr %t1210
  %t1212 = load i64, ptr @"emit.internal:rd-datum"
  %t1213 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1212, i64 4, i64 %t1207, i64 %t1211, i64 %a0, i64 %t1203, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1214 = load i64, ptr @"emit.internal:rd-finish"
  %t1215 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1214, i64 2, i64 %t1203, i64 %t1213, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1216 = call i64 @rt_cdr(i64 %t1215)
  %t1217 = load i64, ptr @"emit.internal:rd-fail?"
  %t1218 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1217, i64 1, i64 %t1216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1219 = icmp ne i64 %t1218, 1
  br i1 %t1219, label %then376, label %else377
then376:
  %t1220 = and i64 %self, -8
  %t1221 = inttoptr i64 %t1220 to ptr
  %t1222 = getelementptr i64, ptr %t1221, i64 1
  %t1223 = load i64, ptr %t1222
  %t1224 = and i64 %self, -8
  %t1225 = inttoptr i64 %t1224 to ptr
  %t1226 = getelementptr i64, ptr %t1225, i64 2
  %t1227 = load i64, ptr %t1226
  %t1228 = and i64 %self, -8
  %t1229 = inttoptr i64 %t1228 to ptr
  %t1230 = getelementptr i64, ptr %t1229, i64 3
  %t1231 = load i64, ptr %t1230
  %t1232 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1232)
  %t1233 = musttail call fastcc i64 @"emit.base:code:rd-report"(i64 %t1232, i64 4, i64 %t1223, i64 %t1227, i64 %t1215, i64 %t1231, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1233
else377:
  %t1234 = and i64 %self, -8
  %t1235 = inttoptr i64 %t1234 to ptr
  %t1236 = getelementptr i64, ptr %t1235, i64 1
  %t1237 = load i64, ptr %t1236
  %t1238 = and i64 %self, -8
  %t1239 = inttoptr i64 %t1238 to ptr
  %t1240 = getelementptr i64, ptr %t1239, i64 2
  %t1241 = load i64, ptr %t1240
  %t1242 = call i64 @rt_cdr(i64 %t1215)
  %t1243 = and i64 %self, -8
  %t1244 = inttoptr i64 %t1243 to ptr
  %t1245 = getelementptr i64, ptr %t1244, i64 4
  %t1246 = load i64, ptr %t1245
  %t1247 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1248 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1247, i64 4, i64 %t1237, i64 %t1241, i64 %t1242, i64 %t1246, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1249 = call i64 @rt_car(i64 %t1215)
  %t1250 = call i64 @rt_cons(i64 %t1249, i64 %a1)
  %t1251 = musttail call fastcc i64 @"emit.base:code_283"(i64 %self, i64 2, i64 %t1248, i64 %t1250, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1251
else375:
  %t1252 = load i64, ptr @"scheme.base:reverse"
  %t1253 = musttail call fastcc i64 @"scheme.base:code:reverse"(i64 %t1252, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1253
}

define fastcc i64 @"emit.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1254 = icmp eq i64 %argc, 3
  br i1 %t1254, label %argok379, label %arityerr378
arityerr378:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.163)
  unreachable
argok379:
  %t1255 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1256 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1255, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1257 = call i64 @rt_string_length(i64 %a0)
  %t1258 = load i64, ptr @"emit.internal:rd-state"
  %t1259 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1258, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1260 = call ptr @rt_alloc_words(i64 6)
  %t1261 = ptrtoint ptr %t1260 to i64
  store i64 ptrtoint (ptr @"emit.base:code_283" to i64), ptr %t1260
  %t1262 = or i64 %t1261, 4
  %t1263 = getelementptr i64, ptr %t1260, i64 1
  store i64 %a0, ptr %t1263
  %t1264 = getelementptr i64, ptr %t1260, i64 2
  store i64 %t1257, ptr %t1264
  %t1265 = getelementptr i64, ptr %t1260, i64 3
  store i64 %a2, ptr %t1265
  %t1266 = getelementptr i64, ptr %t1260, i64 4
  store i64 %t1259, ptr %t1266
  %t1267 = getelementptr i64, ptr %t1260, i64 5
  store i64 %t1262, ptr %t1267
  %t1268 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1269 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1268, i64 4, i64 %a0, i64 %t1257, i64 0, i64 %t1259, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1270 = musttail call fastcc i64 @"emit.base:code_283"(i64 %t1262, i64 2, i64 %t1269, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1270
}

define fastcc i64 @"emit.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1274 = icmp eq i64 %argc, 1
  br i1 %t1274, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.165)
  unreachable
argok381:
  %t1275 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t1275
}

define i64 @"emit.base:__init_1"() {
entry:
  %t13 = ptrtoint ptr @"clo.emit.base:code:fold-left" to i64
  %t14 = or i64 %t13, 4
  %t15 = call i64 @rt_root_slot(ptr @"emit.base:fold-left", i64 %t14)
  store i64 %t15, ptr @"emit.base:fold-left"
  ret i64 17
}

define i64 @"emit.base:__init_2"() {
entry:
  %t29 = ptrtoint ptr @"clo.emit.base:code:andmap" to i64
  %t30 = or i64 %t29, 4
  %t31 = call i64 @rt_root_slot(ptr @"emit.base:andmap", i64 %t30)
  store i64 %t31, ptr @"emit.base:andmap"
  ret i64 17
}

define i64 @"emit.base:__init_3"() {
entry:
  %t45 = ptrtoint ptr @"clo.emit.base:code:memp" to i64
  %t46 = or i64 %t45, 4
  %t47 = call i64 @rt_root_slot(ptr @"emit.base:memp", i64 %t46)
  store i64 %t47, ptr @"emit.base:memp"
  ret i64 17
}

define i64 @"emit.base:__init_4"() {
entry:
  %t65 = ptrtoint ptr @"clo.emit.base:code:list-head" to i64
  %t66 = or i64 %t65, 4
  %t67 = call i64 @rt_root_slot(ptr @"emit.base:list-head", i64 %t66)
  store i64 %t67, ptr @"emit.base:list-head"
  ret i64 17
}

define i64 @"emit.base:__init_5"() {
entry:
  %t84 = ptrtoint ptr @"clo.emit.base:code:%raise-kinded" to i64
  %t85 = or i64 %t84, 4
  %t86 = call i64 @rt_root_slot(ptr @"emit.base:%raise-kinded", i64 %t85)
  store i64 %t86, ptr @"emit.base:%raise-kinded"
  ret i64 17
}

define i64 @"emit.base:__init_6"() {
entry:
  %t109 = ptrtoint ptr @"clo.emit.base:code:%read-error" to i64
  %t110 = or i64 %t109, 4
  %t111 = call i64 @rt_root_slot(ptr @"emit.base:%read-error", i64 %t110)
  store i64 %t111, ptr @"emit.base:%read-error"
  ret i64 17
}

define i64 @"emit.base:__init_7"() {
entry:
  %t173 = ptrtoint ptr @"clo.emit.base:code:with-parameters" to i64
  %t174 = or i64 %t173, 4
  %t175 = call i64 @rt_root_slot(ptr @"emit.base:with-parameters", i64 %t174)
  store i64 %t175, ptr @"emit.base:with-parameters"
  ret i64 17
}

define i64 @"emit.base:__init_8"() {
entry:
  %t176 = call i64 @rt_root_slot(ptr @"emit.base:%ht-initial-buckets", i64 64)
  store i64 %t176, ptr @"emit.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_9"() {
entry:
  %t177 = call i64 @rt_root_slot(ptr @"emit.base:%ht-load-factor", i64 24)
  store i64 %t177, ptr @"emit.base:%ht-load-factor"
  ret i64 17
}

define i64 @"emit.base:__init_10"() {
entry:
  %t184 = ptrtoint ptr @"clo.emit.base:code:make-hash-table" to i64
  %t185 = or i64 %t184, 4
  %t186 = call i64 @rt_root_slot(ptr @"emit.base:make-hash-table", i64 %t185)
  store i64 %t186, ptr @"emit.base:make-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_11"() {
entry:
  %t193 = ptrtoint ptr @"clo.emit.base:code:make-eq-hash-table" to i64
  %t194 = or i64 %t193, 4
  %t195 = call i64 @rt_root_slot(ptr @"emit.base:make-eq-hash-table", i64 %t194)
  store i64 %t195, ptr @"emit.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_12"() {
entry:
  %t198 = ptrtoint ptr @"clo.emit.base:code:hash-table?" to i64
  %t199 = or i64 %t198, 4
  %t200 = call i64 @rt_root_slot(ptr @"emit.base:hash-table?", i64 %t199)
  store i64 %t200, ptr @"emit.base:hash-table?"
  ret i64 17
}

define i64 @"emit.base:__init_13"() {
entry:
  %t204 = ptrtoint ptr @"clo.emit.base:code:%ht-count" to i64
  %t205 = or i64 %t204, 4
  %t206 = call i64 @rt_root_slot(ptr @"emit.base:%ht-count", i64 %t205)
  store i64 %t206, ptr @"emit.base:%ht-count"
  ret i64 17
}

define i64 @"emit.base:__init_14"() {
entry:
  %t210 = ptrtoint ptr @"clo.emit.base:code:%ht-buckets" to i64
  %t211 = or i64 %t210, 4
  %t212 = call i64 @rt_root_slot(ptr @"emit.base:%ht-buckets", i64 %t211)
  store i64 %t212, ptr @"emit.base:%ht-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_15"() {
entry:
  %t216 = ptrtoint ptr @"clo.emit.base:code:%ht-identity?" to i64
  %t217 = or i64 %t216, 4
  %t218 = call i64 @rt_root_slot(ptr @"emit.base:%ht-identity?", i64 %t217)
  store i64 %t218, ptr @"emit.base:%ht-identity?"
  ret i64 17
}

define i64 @"emit.base:__init_16"() {
entry:
  %t222 = ptrtoint ptr @"clo.emit.base:code:%ht-set-count!" to i64
  %t223 = or i64 %t222, 4
  %t224 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-count!", i64 %t223)
  store i64 %t224, ptr @"emit.base:%ht-set-count!"
  ret i64 17
}

define i64 @"emit.base:__init_17"() {
entry:
  %t228 = ptrtoint ptr @"clo.emit.base:code:%ht-set-buckets!" to i64
  %t229 = or i64 %t228, 4
  %t230 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-buckets!", i64 %t229)
  store i64 %t230, ptr @"emit.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"emit.base:__init_18"() {
entry:
  %t237 = ptrtoint ptr @"clo.emit.base:code:%ht-hash" to i64
  %t238 = or i64 %t237, 4
  %t239 = call i64 @rt_root_slot(ptr @"emit.base:%ht-hash", i64 %t238)
  store i64 %t239, ptr @"emit.base:%ht-hash"
  ret i64 17
}

define i64 @"emit.base:__init_19"() {
entry:
  %t246 = ptrtoint ptr @"clo.emit.base:code:%ht-key=?" to i64
  %t247 = or i64 %t246, 4
  %t248 = call i64 @rt_root_slot(ptr @"emit.base:%ht-key=?", i64 %t247)
  store i64 %t248, ptr @"emit.base:%ht-key=?"
  ret i64 17
}

define i64 @"emit.base:__init_20"() {
entry:
  %t253 = ptrtoint ptr @"clo.emit.base:code:%ht-index" to i64
  %t254 = or i64 %t253, 4
  %t255 = call i64 @rt_root_slot(ptr @"emit.base:%ht-index", i64 %t254)
  store i64 %t255, ptr @"emit.base:%ht-index"
  ret i64 17
}

define i64 @"emit.base:__init_21"() {
entry:
  %t268 = ptrtoint ptr @"clo.emit.base:code:%ht-assoc" to i64
  %t269 = or i64 %t268, 4
  %t270 = call i64 @rt_root_slot(ptr @"emit.base:%ht-assoc", i64 %t269)
  store i64 %t270, ptr @"emit.base:%ht-assoc"
  ret i64 17
}

define i64 @"emit.base:__init_22"() {
entry:
  %t285 = ptrtoint ptr @"clo.emit.base:code:%ht-remove" to i64
  %t286 = or i64 %t285, 4
  %t287 = call i64 @rt_root_slot(ptr @"emit.base:%ht-remove", i64 %t286)
  store i64 %t287, ptr @"emit.base:%ht-remove"
  ret i64 17
}

define i64 @"emit.base:__init_23"() {
entry:
  %t299 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref/default" to i64
  %t300 = or i64 %t299, 4
  %t301 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref/default", i64 %t300)
  store i64 %t301, ptr @"emit.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"emit.base:__init_24"() {
entry:
  %t312 = ptrtoint ptr @"clo.emit.base:code:hash-table-contains?" to i64
  %t313 = or i64 %t312, 4
  %t314 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-contains?", i64 %t313)
  store i64 %t314, ptr @"emit.base:hash-table-contains?"
  ret i64 17
}

define i64 @"emit.base:__init_25"() {
entry:
  %t330 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref" to i64
  %t331 = or i64 %t330, 4
  %t332 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref", i64 %t331)
  store i64 %t332, ptr @"emit.base:hash-table-ref"
  ret i64 17
}

define i64 @"emit.base:__init_26"() {
entry:
  %t384 = ptrtoint ptr @"clo.emit.base:code:hash-table-set!" to i64
  %t385 = or i64 %t384, 4
  %t386 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-set!", i64 %t385)
  store i64 %t386, ptr @"emit.base:hash-table-set!"
  ret i64 17
}

define i64 @"emit.base:__init_27"() {
entry:
  %t412 = ptrtoint ptr @"clo.emit.base:code:hash-table-delete!" to i64
  %t413 = or i64 %t412, 4
  %t414 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-delete!", i64 %t413)
  store i64 %t414, ptr @"emit.base:hash-table-delete!"
  ret i64 17
}

define i64 @"emit.base:__init_28"() {
entry:
  %t516 = ptrtoint ptr @"clo.emit.base:code:%ht-grow!" to i64
  %t517 = or i64 %t516, 4
  %t518 = call i64 @rt_root_slot(ptr @"emit.base:%ht-grow!", i64 %t517)
  store i64 %t518, ptr @"emit.base:%ht-grow!"
  ret i64 17
}

define i64 @"emit.base:__init_29"() {
entry:
  %t522 = ptrtoint ptr @"clo.emit.base:code:hash-table-size" to i64
  %t523 = or i64 %t522, 4
  %t524 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-size", i64 %t523)
  store i64 %t524, ptr @"emit.base:hash-table-size"
  ret i64 17
}

define i64 @"emit.base:__init_30"() {
entry:
  %t537 = ptrtoint ptr @"clo.emit.base:code:%ht-fold-buckets" to i64
  %t538 = or i64 %t537, 4
  %t539 = call i64 @rt_root_slot(ptr @"emit.base:%ht-fold-buckets", i64 %t538)
  store i64 %t539, ptr @"emit.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_31"() {
entry:
  %t579 = ptrtoint ptr @"clo.emit.base:code:hash-table->alist" to i64
  %t580 = or i64 %t579, 4
  %t581 = call i64 @rt_root_slot(ptr @"emit.base:hash-table->alist", i64 %t580)
  store i64 %t581, ptr @"emit.base:hash-table->alist"
  ret i64 17
}

define i64 @"emit.base:__init_32"() {
entry:
  %t591 = ptrtoint ptr @"clo.emit.base:code:hash-table-keys" to i64
  %t592 = or i64 %t591, 4
  %t593 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-keys", i64 %t592)
  store i64 %t593, ptr @"emit.base:hash-table-keys"
  ret i64 17
}

define i64 @"emit.base:__init_33"() {
entry:
  %t603 = ptrtoint ptr @"clo.emit.base:code:hash-table-values" to i64
  %t604 = or i64 %t603, 4
  %t605 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-values", i64 %t604)
  store i64 %t605, ptr @"emit.base:hash-table-values"
  ret i64 17
}

define i64 @"emit.base:__init_34"() {
entry:
  %t1114 = ptrtoint ptr @"clo.emit.base:code:rd-report" to i64
  %t1115 = or i64 %t1114, 4
  %t1116 = call i64 @rt_root_slot(ptr @"emit.base:rd-report", i64 %t1115)
  store i64 %t1116, ptr @"emit.base:rd-report"
  ret i64 17
}

define i64 @"emit.base:__init_35"() {
entry:
  %t1136 = ptrtoint ptr @"clo.emit.base:code:read-from-string" to i64
  %t1137 = or i64 %t1136, 4
  %t1138 = call i64 @rt_root_slot(ptr @"emit.base:read-from-string", i64 %t1137)
  store i64 %t1138, ptr @"emit.base:read-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_36"() {
entry:
  %t1142 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string" to i64
  %t1143 = or i64 %t1142, 4
  %t1144 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string", i64 %t1143)
  store i64 %t1144, ptr @"emit.base:read-all-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_37"() {
entry:
  %t1148 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string-ci" to i64
  %t1149 = or i64 %t1148, 4
  %t1150 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string-ci", i64 %t1149)
  store i64 %t1150, ptr @"emit.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"emit.base:__init_38"() {
entry:
  %t1154 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source" to i64
  %t1155 = or i64 %t1154, 4
  %t1156 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source", i64 %t1155)
  store i64 %t1156, ptr @"emit.base:read-all-from-source"
  ret i64 17
}

define i64 @"emit.base:__init_39"() {
entry:
  %t1160 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source-ci" to i64
  %t1161 = or i64 %t1160, 4
  %t1162 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source-ci", i64 %t1161)
  store i64 %t1162, ptr @"emit.base:read-all-from-source-ci"
  ret i64 17
}

define i64 @"emit.base:__init_40"() {
entry:
  %t1271 = ptrtoint ptr @"clo.emit.base:code:rd-all" to i64
  %t1272 = or i64 %t1271, 4
  %t1273 = call i64 @rt_root_slot(ptr @"emit.base:rd-all", i64 %t1272)
  store i64 %t1273, ptr @"emit.base:rd-all"
  ret i64 17
}

define i64 @"emit.base:__init_41"() {
entry:
  %t1276 = ptrtoint ptr @"clo.emit.base:code:port-closed?" to i64
  %t1277 = or i64 %t1276, 4
  %t1278 = call i64 @rt_root_slot(ptr @"emit.base:port-closed?", i64 %t1277)
  store i64 %t1278, ptr @"emit.base:port-closed?"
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

