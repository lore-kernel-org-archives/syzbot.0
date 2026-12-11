Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011157;
	b=ae3w4KZg+1rDYdjAfpNbVNypkum1Z8p8MPzlKvR23sqBk+MA/tzSnJZpa+AB0Il72SU2
	 q9h0JE3wHb2KQyOwgMldQCTxuUdBcYWB5sinQIMUhfkT4UukBqOrJdr4lLyumKfIHIESr
	 fa6/EEPnuxGhQAaFbk63osFERDjanriF2K23y78WDQOBnnN0Twdwo6D7hPhz8ZLSIV+R6
	 OqLipnKlOayEAICfUXYXBV/QaRa0/l9Oflf910eDcuc2abIV0MCts5V25Bd42zk8AvtS6
	 uvdca/BPzN+mBClQeNEsBGb+CcP7QiqwLyUrhCyU0JxucKLmUvPpwUnS5CvJPrBBebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011157;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KKZaEl29IrPHCcJbYiJYoh4FSj53W3UkkvXTRaSIOhY=;
	b=0vRy97l6HH/imO/gvkSsbe5JnzJiCjh4DZxsdcGszBrk//P2vOJV6GPNLii98GISIhUO
	 XmVhP30hKk19A6BOQmZUoBgvOWfq5V8ZFXe+FZOhEPViYylYqAHMo6d4tOBsrqXFRuWaO
	 bHVVQslLHPpPkofm9fYD39Hxx/871EpG78W1Cw3KHqCn1mdFcT4+noqX4RqiK/cAEcWBr
	 EDWzD44oflyv37G0b/N8QVJckrnuGFtVkEw9KRelTZ3VAMCG93vpUPggPpxu7JpKGqrmm
	 PBIqn9IjrasnaVGvvUSx9iYabagzUKG9S8GwkYe0wsd92dkPz/gCNPIubZoiipLomrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9CA606A338
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45e6091d8a1so820658fac.1
        for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 09:45:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011155; x=1797615955;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KKZaEl29IrPHCcJbYiJYoh4FSj53W3UkkvXTRaSIOhY=;
        b=cKvRstYen9oeRK0MmY3Ihw+sD+7S9pbveKniOVO8ZsVa8+syAHHuCTdAXCwu2i9bJy
         PmMvkc7J7NCBr953tfx+aW9CWO0+IWLJ5D0xwGRm2PsXBNjoftewhtaSLcF5VshESXpn
         Bxc6+syt9Z+Cmalpv61qrXy3xeNZ4S/Hk8zeatZ/hgCRWmJdWhYndqgz3lhm1cIZK8ZO
         rbWze30b59A44kurS8TuZYd/7PitoLyrIo9JY5Ew27sVHpwROuKe7UBKq16bZpcQVmz8
         pk9/lONt19BqMcTfOxcnUJhZBxd8b1uCsi943nUT/l3ILxyv0DNm0fJw1KFmdLcpM9XZ
         SWFg==
X-Gm-Message-State: APuU4Z8ah0Fj72JCMBloiBO4+7axo02ETHopOqLOOiukXAkREsVN2Kw6
	wgF8yRcDMqLUFJtyxdudbazwyiQyfVAn0K6h2NhhNU6ZnkACSc8We6OxYAOcRIXp8AhqBCMeohv
	qW/afJdJUJm5u7QPZMajHKVxoIALaEFeyX5h6VCL1gcuHr+gfBPC0xvP3xlg=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:159a:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57fc635577cmr3639113b6e.43.1797011155574; Fri, 11 Dec 2026
 09:45:55 -0800 (PST)
Date: Fri, 11 Dec 2026 09:45:55 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c36d3.77af066b.f53e0.0047.GAE@google.com>
Subject: [moderation/CI] Re: 6.12.122-rc1 review
From: syzbot ci <syzbot+cifd3f84bc58ea538f@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] 6.12.122-rc1 review
https://lore.kernel.org/all/20261210134032.263532301@linuxfoundation.org
* [PATCH 6.12 001/592] rose: answer a packet on a logical channel we do not=
 know
* [PATCH 6.12 002/592] fs: Introduce FOP_ASYNC_LOCK
* [PATCH 6.12 003/592] gfs2/ocfs2: set FOP_ASYNC_LOCK
* [PATCH 6.12 004/592] NLM/NFSD: Fix lock notifications for async-capable f=
ilesystems
* [PATCH 6.12 005/592] nfsd: fix FL_SLEEP being set unconditionally for all=
 LOCK types
* [PATCH 6.12 006/592] drm/amdgpu: clear the entire mapping when partially =
unmapping
* [PATCH 6.12 007/592] nvmet-auth: store the DH-CHAP key offset instead of =
hardcoding it
* [PATCH 6.12 008/592] gve: fix RX page refcount overflow from INT_MAX page=
cnt_bias
* [PATCH 6.12 009/592] drm/amd/display: Hold the VRR vblank reference only =
on active CRTCs
* [PATCH 6.12 010/592] nvmet: synchronize DH-CHAP secret removal
* [PATCH 6.12 011/592] Revert "mm/page_owner: use memcg_data snapshot to av=
oid TOCTOU in print_page_owner_memcg()"
* [PATCH 6.12 012/592] drm/sched: Ensure stopped entity cannot be re-added =
to the run-queue
* [PATCH 6.12 013/592] ASoC: qcom: audioreach: use a 32-bit container for S=
24_LE PCM
* [PATCH 6.12 014/592] cpufreq: Consolidate some code in cpufreq_online()
* [PATCH 6.12 015/592] cpufreq: Split cpufreq_online()
* [PATCH 6.12 016/592] cpufreq: Add and use cpufreq policy locking guards
* [PATCH 6.12 017/592] cpufreq: Skip inactive policies in cpufreq_driver_ta=
rget()
* [PATCH 6.12 018/592] KVM: x86: Grab lapic_timer in a local variable to cl=
eanup periodic code
* [PATCH 6.12 019/592] KVM: x86/mmu: Flush TLBs if child SPTE is zapped whe=
n splitting a huge SPTE
* [PATCH 6.12 020/592] KVM: x86/mmu: Propagate the return from kvm_zap_all_=
rmap_sptes() out of __rmap_add()
* [PATCH 6.12 021/592] KVM: x86: Disable hypervisor (VMX Preemption) timer =
if TSC deadline wraps
* [PATCH 6.12 022/592] KVM: x86: Reset local APIC timer metadata on RESET, =
INIT, and KVM_SET_LAPIC
* [PATCH 6.12 023/592] LoongArch: KVM: Flush TLBs *before* dropping mmu_loc=
k
* [PATCH 6.12 024/592] KVM: x86/mmu: Flush all TLB entries, not a precise r=
ange, when yielding
* [PATCH 6.12 025/592] KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if=
 the unmap may block/yield
* [PATCH 6.12 026/592] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when=
 setting event channel
* [PATCH 6.12 027/592] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifi=
er_release()
* [PATCH 6.12 028/592] KVM: WARN if there are in-flight memslot updates whe=
n a VMs process exits
* [PATCH 6.12 029/592] KVM: Set mn_active_invalidate_count when the VMs mm =
is released
* [PATCH 6.12 030/592] KVM: Invalidate all GFN=3D>PFN caches when VM and/or=
 its process is dying
* [PATCH 6.12 031/592] x86/fpu: Bail early from guest XFD update if XFD isn=
t supported
* [PATCH 6.12 032/592] x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if =
guest FPU isnt in-use
* [PATCH 6.12 033/592] x86/fpu: Ensure guest FPU is resident in hardware wh=
en updating actual XFD MSR
* [PATCH 6.12 034/592] KVM: VMX: Ensure pCPU is valid before sending IPI to=
 deliver posted IRQ
* [PATCH 6.12 035/592] dma: swiotlb: Round restricted DMA pool size down to=
 IO_TLB_SEGSIZE
* [PATCH 6.12 036/592] dma-pool: fix page leak in atomic_pool_expand() clea=
nup
* [PATCH 6.12 037/592] dma-pool: release CMA pages on atomic_pool_expand() =
error path
* [PATCH 6.12 038/592] fbcon: Avoid cancel_delayed_work_sync() in atomic co=
ntext
* [PATCH 6.12 039/592] fgraph: Give ret_stack its own kmem cache
* [PATCH 6.12 040/592] fgraph: Allocate shadow stacks inline with GFP_NOWAI=
T
* [PATCH 6.12 041/592] fgraph: Do not mark index 0 in every shadow stack fr=
ame
* [PATCH 6.12 042/592] gpio: mlxbf2: Disable interrupts around the chip loc=
k in direction ops
* [PATCH 6.12 043/592] drm/i915/display: fbdev: Move custom restore code to=
 new callback
* [PATCH 6.12 044/592] drm/i915/display: Flush the fbdev frontbuffer
* [PATCH 6.12 045/592] drm/nouveau/gsp: only handle GSP interrupts routed t=
o the host
* [PATCH 6.12 046/592] drm/xe/query: Use ordered clock reads for engine cyc=
les cpu_delta
* [PATCH 6.12 047/592] drm/syncobj: Limit the number of handles and use kvm=
alloc for user-sized arrays
* [PATCH 6.12 048/592] drm/amd/display: Keep FreeSync flip timing across pl=
ane resets
* [PATCH 6.12 049/592] drm/vc4: Fix firmware reference leak in vc4_hvs_bind=
()
* [PATCH 6.12 050/592] drm/vc4: Use DMA Resv to implement VC4 wait BO IOCTL
* [PATCH 6.12 051/592] drm/vc4: Remove BOs seqnos
* [PATCH 6.12 052/592] drm/vc4: Drop BO usecnt before releasing the old FB
* [PATCH 6.12 053/592] drm/managed: Add DRM-managed alloc_ordered_workqueue
* [PATCH 6.12 054/592] drm: Simplify drmm_alloc_ordered_workqueue return
* [PATCH 6.12 055/592] drm/vc4: Complete async page flips from an ordered w=
orkqueue
* [PATCH 6.12 056/592] rose: test the length before the next byte in the fa=
cility loops
* [PATCH 6.12 057/592] rose: count the length byte when checking the facili=
ties length
* [PATCH 6.12 058/592] net: rose: fix OOB read in CCITT facility parsing
* [PATCH 6.12 059/592] drm/vmwgfx: validate backup buffer size in command b=
uffer processing
* [PATCH 6.12 060/592] i40e: fix freeing of TX rings on RX allocation failu=
re
* [PATCH 6.12 061/592] i40e: avoid resetting BQL state when freeing tempora=
ry Tx rings in set_ringparam
* [PATCH 6.12 062/592] KVM: arm64: vgic-its: Stop the VM when handling MOVA=
LL
* [PATCH 6.12 063/592] KVM: arm64: vgic-its: Bound PINTID during ITE table =
restore
* [PATCH 6.12 064/592] irqchip/gic-v4: Contain VMAPTI vINTID to the expecte=
d boundaries
* [PATCH 6.12 065/592] KVM: arm64: vgic-its: Add signal checks in scan_its_=
table()
* [PATCH 6.12 066/592] KVM: arm64: vgic: Linearise AP list pruning process
* [PATCH 6.12 067/592] mm/huge_memory: prevent losing PG_waiters in __split=
_folio_to_order()
* [PATCH 6.12 068/592] mm/vma: undo userfaultfd unmap preparation when unma=
pping fails
* [PATCH 6.12 069/592] smb: client: do not let the server grow a write subr=
equest
* [PATCH 6.12 070/592] smb: client: fail SMB2 responses with a bad signatur=
e
* [PATCH 6.12 071/592] smb: client: fix busy dentry and inode on unmount fr=
om late oplock break
* [PATCH 6.12 072/592] ipv6: Implement limits on extension header parsing
* [PATCH 6.12 073/592] ipv6: gro: limit the number of extension headers
* [PATCH 6.12 074/592] io_uring/net: dont charge the folio offset to truesi=
ze for managed frags
* [PATCH 6.12 075/592] io_uring/net: dont copy msg_name on a recvmsg retry
* [PATCH 6.12 076/592] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer p=
ut
* [PATCH 6.12 077/592] io_uring/tctx: add separate lock for list of tctxs i=
n ctx
* [PATCH 6.12 078/592] io_uring: free the task context after a grace period
* [PATCH 6.12 079/592] io_uring: free the ring after a grace period
* [PATCH 6.12 080/592] io_uring/filetable: dont install O_PATH files
* [PATCH 6.12 081/592] io_uring: make ctx->timeout_lock a raw spinlock
* [PATCH 6.12 082/592] io_uring/timeout: flush timeouts outside of the time=
out lock
* [PATCH 6.12 083/592] io_uring/cancel: always walk links under timeout_loc=
k
* [PATCH 6.12 084/592] io_uring/net: dont count the buffers of a send bundl=
e
* [PATCH 6.12 085/592] io_uring/net: restore the cmsg buffer on recvmsg ret=
ry
* [PATCH 6.12 086/592] io_uring_poll: kill the no longer necessary barrier =
after poll_wait()
* [PATCH 6.12 087/592] io_uring: close poll activation race when enabling r=
ings
* [PATCH 6.12 088/592] io_uring/cancel: arm local work wakeups only for sub=
mitter
* [PATCH 6.12 089/592] ntfs3: fix OOB write in attr_wof_frame_info()
* [PATCH 6.12 090/592] btrfs: fix barrier usage in btrfs_record_root_in_tra=
ns()
* [PATCH 6.12 091/592] RDMA/irdma: avoid use-after-free in icrdma_remove
* [PATCH 6.12 092/592] drm/vc4: Rebuild the V3D interrupt mask on every pow=
er transition
* [PATCH 6.12 093/592] drm/vmwgfx: reserve cursor MOBs before unpinning the=
m
* [PATCH 6.12 094/592] drm/xe: Unwrap sync fences before adding them as job=
 dependencies
* [PATCH 6.12 095/592] hwmon: (nct6775) Fix target temp and tolerance for N=
CT6106/6116/6126
* [PATCH 6.12 096/592] tools/testing: include maple-shim.c in maple.c
* [PATCH 6.12 097/592] testing/radix-tree/maple: Hack around kfree_rcu not =
existing
* [PATCH 6.12 098/592] maple_tree: update internal warning and bug_on code
* [PATCH 6.12 099/592] landlock: Fix layer composition of LANDLOCK_ACCESS_F=
S_REFER
* [PATCH 6.12 100/592] ipvs: skip cport 0 connections in ip_vs_conn_out_get=
()
* [PATCH 6.12 101/592] mm: use folio_expected_ref_count() helper for refere=
nce counting
* [PATCH 6.12 102/592] mm/memfd: handle GUP pins more reliably when write-s=
ealing
* [PATCH 6.12 103/592] ring-buffer: Do not check si_mem_available() before =
deferred init completes
* [PATCH 6.12 104/592] riscv: mm: reserve the DTB before scanning reserved =
memory
* [PATCH 6.12 105/592] riscv: signal: protect regs->status RMW from concurr=
ent preemption
* [PATCH 6.12 106/592] userfaultfd: clear uffd state in child PTEs if uffd =
is released during fork
* [PATCH 6.12 107/592] userfaultfd: validate the whole range before changin=
g write protection
* [PATCH 6.12 108/592] nvme: convert timeouts to secs_to_jiffies()
* [PATCH 6.12 109/592] nvme: avoid wrapping admin_timeout and io_timeout
* [PATCH 6.12 110/592] net: stmmac: dwmac1000: stop hardware from dropping =
checksum-error packets
* [PATCH 6.12 111/592] scsi: ufs: sysfs: Propagate runtime PM resume errors
* [PATCH 6.12 112/592] smb: client: fix busy dentry on unmount from persist=
ent handle reopen
* [PATCH 6.12 113/592] tracing/filters: Fix false success return in process=
_system_preds()
* [PATCH 6.12 114/592] smb: client: optimize referral walk on failed link t=
argets
* [PATCH 6.12 115/592] smb: client: dont trust DFSREF_STORAGE_SERVER bit
* [PATCH 6.12 116/592] smb: client: fix double conversion of DFS path in se=
tup_dfs_ref()
* [PATCH 6.12 117/592] smb: client: convert path_consumed to mount charset =
units
* [PATCH 6.12 118/592] ASoC: amd: acp: fix PDM ring buffer address on ACP7.=
x resume
* [PATCH 6.12 119/592] net: stmmac: drop the rest of the frame when napi_bu=
ild_skb() fails
* [PATCH 6.12 120/592] ALSA: pcm: oss: Refine slave hw_params after setting=
 format
* [PATCH 6.12 121/592] KEYS: trusted: TEE: Synchronize session lifetime
* [PATCH 6.12 122/592] userfaultfd: clear the inherited uffd bit in move_sw=
ap_pte()
* [PATCH 6.12 123/592] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 =
15-ew0xxx
* [PATCH 6.12 124/592] vhost: reject used ring batches larger than the ring
* [PATCH 6.12 125/592] bootconfig: Avoid out-of-bounds pointer arithmetic i=
n xbc_snprint_cmdline_filter()
* [PATCH 6.12 126/592] bootconfig: Fix xbc_node_compose_key_after() for val=
ue nodes
* [PATCH 6.12 127/592] bootconfig: Fix xbc_verify_tree() to check subkeys o=
f valued keys
* [PATCH 6.12 128/592] bootconfig: Free the initrd memory used by bootconfi=
g
* [PATCH 6.12 129/592] tools/bootconfig: Reject short reads of configuratio=
n data
* [PATCH 6.12 130/592] tools/bootconfig: Report initrd append failures
* [PATCH 6.12 131/592] tls: set the copy cursor before cloning plaintext
* [PATCH 6.12 132/592] tipc: restore write readiness when a sockets group g=
oes away
* [PATCH 6.12 133/592] tcp: do not pass a BPF reqsk to an MPTCP listener
* [PATCH 6.12 134/592] tcp: fix shift-out-of-bounds in inet_csk_rto_backoff=
()
* [PATCH 6.12 135/592] r8169: clear RxOverflow before unmasking interrupts
* [PATCH 6.12 136/592] phonet: fix use-after-free in can_respond()
* [PATCH 6.12 137/592] ocfs2: dont free a NULL chunk in ocfs2_local_quota_a=
dd_chunk()
* [PATCH 6.12 138/592] ocfs2: unregister the JBD2 shrinker before journal s=
hutdown
* [PATCH 6.12 139/592] nvmet-fc: clear the DMA address of the fod that fail=
ed mapping
* [PATCH 6.12 140/592] nvmet-tcp: reserve connect header digest and align P=
DUs
* [PATCH 6.12 141/592] nvmet: fix the CSTS state iteration in debugfs
* [PATCH 6.12 142/592] nvmet: validate the LBA format count of a passthroug=
h namespace
* [PATCH 6.12 143/592] net/tcp-ao: fix reset key lookup for IPv4 segments o=
n IPv6 listeners
* [PATCH 6.12 144/592] net/x25: inherit the listening sockets security labe=
l on accept
* [PATCH 6.12 145/592] net: add __sk_net_refcnt_upgrade() with a GFP mask
* [PATCH 6.12 146/592] net: af_key: fix use-after-free in dump_sp() on poli=
cy migrate
* [PATCH 6.12 147/592] net: dsa: mv88e6xxx: do not override PHYIDs on exter=
nal MDIO
* [PATCH 6.12 148/592] net: gso: cow head on tcp fraglist fallback to skb_s=
egment
* [PATCH 6.12 149/592] net: gso: fall back to skb_segment when fraglist can=
not satisfy checksum
* [PATCH 6.12 150/592] net: openvswitch: make transport checksums writable
* [PATCH 6.12 151/592] net: release netpoll dev_lock when NETDEV_PRE_UP vet=
oes an open
* [PATCH 6.12 152/592] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_R=
EUSEPORT_BPF
* [PATCH 6.12 153/592] net: xfrm: interface: restore dst_orig on every xfrm=
 interface
* [PATCH 6.12 154/592] net: zero the tail of ha->addr when allocating addre=
ss list entries
* [PATCH 6.12 155/592] net/sched: sch_teql: unshare the header before writi=
ng and fix retry strip
* [PATCH 6.12 156/592] net/sched: act_csum: reject over-long packets before=
 adding the offset
* [PATCH 6.12 157/592] fork: clear p->mm when copy_process() fails
* [PATCH 6.12 158/592] hugetlbfs: fix integer overflow in fallocate()
* [PATCH 6.12 159/592] hugetlbfs: fix unmapping folios from private VMAs
* [PATCH 6.12 160/592] mm/hugetlb: fix mremap() racing with page migration
* [PATCH 6.12 161/592] mm/mmu_gather: delay rmap removal on UP as well
* [PATCH 6.12 162/592] mm: flush stale TLB entries before installing a CoWe=
d folio
* [PATCH 6.12 163/592] net: skbuff: limit folio refcount when splicing page=
s into skbs
* [PATCH 6.12 164/592] USB: cdc-acm: add control line state quirk for Telit=
 QCX216 modems
* [PATCH 6.12 165/592] USB: cdc-acm: refuse writes after disconnect
* [PATCH 6.12 166/592] usbip: vudc: free the unlink item if the send fails
* [PATCH 6.12 167/592] usbip: clear actual_length after a failed receive
* [PATCH 6.12 168/592] ACPI: utils: Ignore leading root scope prefix in str=
ing _UID match
* [PATCH 6.12 169/592] kernfs: recheck of->released after acquiring the act=
ive reference
* [PATCH 6.12 170/592] user: dont let a chrooted task join a user namespace
* [PATCH 6.12 171/592] inet: release newly acquired port on inet_csk_listen=
_start() hash error
* [PATCH 6.12 172/592] kcm: reject TLS on attached TCP sockets
* [PATCH 6.12 173/592] l2tp: reject short IPv6 address attributes
* [PATCH 6.12 174/592] mptcp: pm: dont let listeners pin their netns
* [PATCH 6.12 175/592] selinux: initialize sport/dport in __ad_net_init()
* [PATCH 6.12 176/592] Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->se=
ssion dereference
* [PATCH 6.12 177/592] ata: libata-core: Disable LPM on ADATA SU650 with fi=
rmware XD0R3C0F
* [PATCH 6.12 178/592] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 H=
X D8WGKG
* [PATCH 6.12 179/592] ASoC: nau8822: reprogram PLL after it has been disab=
led
* [PATCH 6.12 180/592] futex: Dont check lock_ptr of an unqueued requeue-PI=
 waiter
* [PATCH 6.12 181/592] lsm: put the copy up creds when an LSM hook fails
* [PATCH 6.12 182/592] xfrm: serialize SA activation with state deletion
* [PATCH 6.12 183/592] xfrm: keep old state references until migration dele=
tion completes
* [PATCH 6.12 184/592] media: videobuf2: finish prepared buffers in VIDIOC_=
REMOVE_BUFS
* [PATCH 6.12 185/592] xfrm: account XFRMA_MARK in xfrm_sa_len()
* [PATCH 6.12 186/592] xfrm: replay: Fix late packet handling with ESN cryp=
to offload
* [PATCH 6.12 187/592] tools/virtio/virtio-trace: fix swapped read/write la=
bel in path error
* [PATCH 6.12 188/592] tools/virtio/virtio_test: advance next_reset by rese=
t_n, not completed
* [PATCH 6.12 189/592] virtio_console: defer HVC polling out of the virtque=
ue callback
* [PATCH 6.12 190/592] virtio_balloon: drain update works on probe error pa=
ths
* [PATCH 6.12 191/592] mtd: rawnand: samsung: fix pages_per_eraseblock calc=
ulation
* [PATCH 6.12 192/592] nvme-pci: handle the missed doorbell write due to pa=
ssthrough req
* [PATCH 6.12 193/592] drm/mediatek: mtk_hdmi: Improve the secure output bi=
t toggle
* [PATCH 6.12 194/592] drm/mediatek: Simplify mtk_crtc allocation
* [PATCH 6.12 195/592] drm/mediatek: mtk_crtc: Look up connector routes in =
the CRTCs own mmsys
* [PATCH 6.12 196/592] drm/mediatek: mtk_crtc: Skip the empty connector rou=
te slot in destroy
* [PATCH 6.12 197/592] drm/mediatek: mtk_crtc: Pick the connector route on =
every CRTC enable
* [PATCH 6.12 198/592] Bluetooth: hci_event: Dont report a cancelled PA syn=
c as failed
* [PATCH 6.12 199/592] Bluetooth: hci_sync: Dont make a periodic advertisin=
g set connectable
* [PATCH 6.12 200/592] Bluetooth: hci_sync: invoke destroy callbacks outsid=
e lock
* [PATCH 6.12 201/592] Bluetooth: hci_sync: Sync to an RPA broadcaster with=
out its IRK
* [PATCH 6.12 202/592] Bluetooth: hci_sync: Write the default page timeout =
to the controller
* [PATCH 6.12 203/592] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm=
_dev_add()
* [PATCH 6.12 204/592] Bluetooth: RFCOMM: hold port reference during TTY re=
gistration
* [PATCH 6.12 205/592] Bluetooth: RFCOMM: Hold the listener across child un=
link
* [PATCH 6.12 206/592] Bluetooth: RFCOMM: Close the socket before transferr=
ing its DLC
* [PATCH 6.12 207/592] Bluetooth: SMP: Check the key size against le_min_ke=
y_size
* [PATCH 6.12 208/592] Bluetooth: hci_event: Dont keep the handle of a fail=
ed PA sync
* [PATCH 6.12 209/592] Bluetooth: hci_event: Terminate a PA sync nobody acc=
epts
* [PATCH 6.12 210/592] Bluetooth: hci_conn: Terminate a BIG before its peri=
odic advertising
* [PATCH 6.12 211/592] mac802154: Cancel scan work synchronously during har=
dware teardown
* [PATCH 6.12 212/592] mac802154: free a replaced child
* [PATCH 6.12 213/592] mac802154: look up children by extended address
* [PATCH 6.12 214/592] pinctrl: meson: meson8: fix I2S pin group names
* [PATCH 6.12 215/592] btrfs: fix anon_dev leak when snapshot creation race=
s with a root read
* [PATCH 6.12 216/592] btrfs: fix double free of anon_dev in btrfs_get_root=
_ref() on -EEXIST
* [PATCH 6.12 217/592] btrfs: zoned: dont treat a negative zone reservation=
 as free zones
* [PATCH 6.12 218/592] btrfs: tracepoints: fix wrong order when printing ex=
tent map type
* [PATCH 6.12 219/592] btrfs: zoned: dont release active zone reservations =
for conventional zones
* [PATCH 6.12 220/592] btrfs: fix return value to report partial success fo=
r direct IO writes
* [PATCH 6.12 221/592] signal: fix lockup in complete_signal() racing with =
mt exec
* [PATCH 6.12 222/592] ext4: dont use the kiocb after a direct read was que=
ued
* [PATCH 6.12 223/592] net: lan966x: use a dedicated device for DMA operati=
ons
* [PATCH 6.12 224/592] net: lan966x: return an error for XDP frames that ar=
e not queued
* [PATCH 6.12 225/592] netfilter: synproxy: prevent unbounded recursion in =
transmit path
* [PATCH 6.12 226/592] ipv6: fix ioam6_id_wide sysctl on 32-bit architectur=
es
* [PATCH 6.12 227/592] net: marvell: prestera: Fix skb leak on error in pre=
stera_rxtx_xmit()
* [PATCH 6.12 228/592] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __i=
p6_append_data()
* [PATCH 6.12 229/592] ice: dont unintentionally switch to symmetric RSS ha=
sh
* [PATCH 6.12 230/592] iavf: dont unintentionally switch to symmetric RSS h=
ash
* [PATCH 6.12 231/592] net/mlx5: E-Switch, Fix offloaded nf flowtable rules=
 never being hit
* [PATCH 6.12 232/592] net: tn40xx: terminate the PHY software node propert=
y array
* [PATCH 6.12 233/592] ieee802154: 6lowpan: validate fragment offset agains=
t datagram size
* [PATCH 6.12 234/592] tipc: compute the rekeying delay without wrapping
* [PATCH 6.12 235/592] gpio: mxc: Register syscore callbacks after the plat=
form driver
* [PATCH 6.12 236/592] xfrm: Give GC list nodes their own storage
* [PATCH 6.12 237/592] ipv6: reject released nexthop object routes in ip6_d=
st_check()
* [PATCH 6.12 238/592] net/mlx5: fix a stack over-read in the QP debugfs
* [PATCH 6.12 239/592] tcp: only release congestion control if it has been =
initialized
* [PATCH 6.12 240/592] tcp: fix CA module refcount underflow in tcp_v4_syn_=
recv_sock()
* [PATCH 6.12 241/592] net/sched: fq_pie: clear memory_usage and flow backl=
og in fq_pie_reset()
* [PATCH 6.12 242/592] gpio: loongson: Fix potential use-after-free on unbi=
nd
* [PATCH 6.12 243/592] gpio: generic: add new generic GPIO chip API
* [PATCH 6.12 244/592] gpio: sifive: use new generic GPIO chip API
* [PATCH 6.12 245/592] gpio: sifive: Unregister the GPIO chip on unbind
* [PATCH 6.12 246/592] gpio: xlp: Unregister the GPIO chip on unbind
* [PATCH 6.12 247/592] net/mlx5e: fix NULL pointer dereference in arfs_crea=
te_groups()
* [PATCH 6.12 248/592] net/ncsi: bound channel walks by a valid Channel Cou=
nt
* [PATCH 6.12 249/592] virtio_ring: reject a split ring size that is not a =
power of two again
* [PATCH 6.12 250/592] nvmet-fc: put queue ref after FCP IOD cleanup
* [PATCH 6.12 251/592] nvme-tcp: fix use of a released socket in nvme_tcp_p=
oll()
* [PATCH 6.12 252/592] nvme-auth: validate DH value length when reusing a g=
roup
* [PATCH 6.12 253/592] drm/panthor: Fix NULL pointer dereference in sync si=
gnal cleanup
* [PATCH 6.12 254/592] nvme-fc: initialize result on transport failure
* [PATCH 6.12 255/592] netfilter: nft_synproxy: only handle pure SYN and AC=
K packets
* [PATCH 6.12 256/592] netfilter: synproxy: fix double tsoff application in=
 server ACK TSecr
* [PATCH 6.12 257/592] netfilter: nf_tables: only disable tables on a dorma=
nt transition
* [PATCH 6.12 258/592] watchdog: arm_smc_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.12 259/592] net: mlx4_en: report the actual RX classification ru=
le count
* [PATCH 6.12 260/592] bpf: Prevent reopening BPF token inodes
* [PATCH 6.12 261/592] ALSA: hda/realtek: Restore headset mic COEF and rest=
art HP JD on init
* [PATCH 6.12 262/592] can: j1939: return 0 instead of user value in j1939_=
sk_setsockopt_flag()
* [PATCH 6.12 263/592] iomap: disable I/O polling when direct I/O must wait
* [PATCH 6.12 264/592] watchdog: bd96801_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.12 265/592] watchdog: ebc-c384_wdt: Set .owner =3D THIS_MODULE i=
n watchdog_ops
* [PATCH 6.12 266/592] watchdog: max77620: Set .owner =3D THIS_MODULE in wa=
tchdog_ops
* [PATCH 6.12 267/592] watchdog: meson_gxbb_wdt: Set .owner =3D THIS_MODULE=
 in watchdog_ops
* [PATCH 6.12 268/592] tipc: require a NUL-terminated media name
* [PATCH 6.12 269/592] net/mlx5e: TC, Fix parse_attr leak on branch attr al=
loc failure
* [PATCH 6.12 270/592] sctp: keep the port of a bound socket when adding an=
 address fails
* [PATCH 6.12 271/592] tipc: initialize the whole connect retry delay
* [PATCH 6.12 272/592] xsk: keep the charged page count when pinning a umem=
 fails
* [PATCH 6.12 273/592] dpll: send the device delete notification on the las=
t unregistration
* [PATCH 6.12 274/592] ipv6: skip walkers of other tables when a route leav=
es the tree
* [PATCH 6.12 275/592] vlan: drop the promisc/allmulti references on the re=
al device on delete
* [PATCH 6.12 276/592] tipc: free the tunnel packets when failover tunnelli=
ng stops early
* [PATCH 6.12 277/592] tap: do not take consumer_lock in tap_sock_destruct(=
)
* [PATCH 6.12 278/592] net/mlx5: Fix left shift overflow calculating sf_bar=
_length
* [PATCH 6.12 279/592] genetlink: Reject joining multicast groups no family=
 owns
* [PATCH 6.12 280/592] xsk: parse Tx batches in packet units for all shared=
-UMEM pools
* [PATCH 6.12 281/592] net/mlx5e: TC, use the owner eswitch for encap neigh=
 updates
* [PATCH 6.12 282/592] net: keep skbs that carry a socket out of gro_cells =
gro
* [PATCH 6.12 283/592] drm/bridge: lt9611uxc: read the flash back in read m=
ode
* [PATCH 6.12 284/592] drm/bridge: lt9611uxc: report a failed firmware upda=
te as a failure
* [PATCH 6.12 285/592] pfcp: drop packets until the device is initialised
* [PATCH 6.12 286/592] nvmet: introduce struct nvmet_passthru
* [PATCH 6.12 287/592] nvmet: use scnprintf() in the passthru device_path s=
how
* [PATCH 6.12 288/592] drm/xe: Hold a fence reference while waiting for mig=
ration
* [PATCH 6.12 289/592] drm/xe: Unplug the drm device on probe failure
* [PATCH 6.12 290/592] drm/xe/guc: Reject a duplicate deregister-done G2H
* [PATCH 6.12 291/592] um: time-travel: dont use uninitialized fds from STA=
RT ACK
* [PATCH 6.12 292/592] drm/mediatek: dsi: Dont let a signal cut the IRQ wai=
t short
* [PATCH 6.12 293/592] drm/mediatek: dp: Unregister child devices on probe =
failure
* [PATCH 6.12 294/592] drm/mediatek: dsi: return tx_len for write transfers=
 in mtk_dsi_host_transfer()
* [PATCH 6.12 295/592] tcp: fix spurious RST when SYN_RECV race is lost
* [PATCH 6.12 296/592] ipv6: advance the serial after rebalancing in fib6_i=
fup and fib6_ifdown
* [PATCH 6.12 297/592] tcp: add tcp_sock_set_maxseg
* [PATCH 6.12 298/592] tcp: annotate data-races around tp->rx_opt.user_mss
* [PATCH 6.12 299/592] bpf: Use the checked TCP header length in the syncoo=
kie helpers
* [PATCH 6.12 300/592] tcp: do not BUG on an unreadable urgent byte
* [PATCH 6.12 301/592] gpio: avoid undersized array bitmap in get fastpath
* [PATCH 6.12 302/592] gpio: virtuser: refuse the atomic attributes for lin=
es that can sleep
* [PATCH 6.12 303/592] gpio: Switch to irq_domain_create_*()
* [PATCH 6.12 304/592] gpio: Use dev_fwnode() where applicable across drive=
rs
* [PATCH 6.12 305/592] gpio: pxa: Publish the legacy IRQ domain after GPIO =
setup succeeds
* [PATCH 6.12 306/592] tcp_metrics: fix zero snd_cwnd_clamp from a half upd=
ated entry
* [PATCH 6.12 307/592] net: stmmac: Advertise TX checksum offload only when=
 supported
* [PATCH 6.12 308/592] nvme-hwmon: clamp threshold input before Kelvin conv=
ersion
* [PATCH 6.12 309/592] bpf: Reject raw tracepoint links on coming modules
* [PATCH 6.12 310/592] bpf: Use RCU in all users of __module_text_address()=
.
* [PATCH 6.12 311/592] bpf: Reject kprobe_multi links on coming modules
* [PATCH 6.12 312/592] lib/buildid: Check FMODE_READ before __kernel_read()
* [PATCH 6.12 313/592] lib/buildid: Check the offset before __kernel_read()
* [PATCH 6.12 314/592] lib/buildid: Check the file type before __kernel_rea=
d()
* [PATCH 6.12 315/592] lib/buildid: Limit the number of ELF notes per parse
* [PATCH 6.12 316/592] bpf: Fix stale skb->csum in bpf_redirect_neigh()
* [PATCH 6.12 317/592] firewire: core: fix use-after-free in build_tree() e=
rror path
* [PATCH 6.12 318/592] xfrm: state: exact mark/mask match for SPI-keyed con=
trol-plane SA lookups
* [PATCH 6.12 319/592] 9p: treat read return values of 0 as EOF
* [PATCH 6.12 320/592] 9p: fix kernel-doc warning for enum p9_session_flags
* [PATCH 6.12 321/592] wifi: ath10k: Stop unanswered temperature reads
* [PATCH 6.12 322/592] bpf: Drop percpu_counter from the htab element count
* [PATCH 6.12 323/592] ptp: vclock: preserve missing hardware timestamps
* [PATCH 6.12 324/592] bpf: Dont let bpf_arena_free_pages() see a half-set =
user range
* [PATCH 6.12 325/592] bpf: Set a dst for test runs of lwt_in progs
* [PATCH 6.12 326/592] bpf: Dont let lwt_in progs call into IPv6 when it is=
 disabled
* [PATCH 6.12 327/592] ASoC: tas2770: Configure transmit clock edge when se=
tting DAI format
* [PATCH 6.12 328/592] net: stmmac: take ownership of saved RX state at pol=
l entry
* [PATCH 6.12 329/592] net: stmmac: drop multi-buffer frames in XDP mode
* [PATCH 6.12 330/592] net: stmmac: fix VLAN tag stripping on short and non=
-linear RX frames
* [PATCH 6.12 331/592] net: stmmac: fix XDP RX buffer DMA sync length
* [PATCH 6.12 332/592] erofs: apply the stacked fs check to extra file-back=
ed devices
* [PATCH 6.12 333/592] bpf: Dont move a MAP_FIXED address in arena_get_unma=
pped_area()
* [PATCH 6.12 334/592] Bluetooth: SMP: Protect link keys during LTK derivat=
ion
* [PATCH 6.12 335/592] Bluetooth: SMP: Protect LTK encryption with RCU
* [PATCH 6.12 336/592] vhost-scsi: Allocate T10 PI structs only when enable=
d
* [PATCH 6.12 337/592] vhost-scsi: Stop duplicating se_cmd fields
* [PATCH 6.12 338/592] vhost-scsi: do not count PI bytes in the data length
* [PATCH 6.12 339/592] virtio_ring: use shadow flags when detaching split d=
escriptors
* [PATCH 6.12 340/592] blk-mq: reset queue state on scheduler teardown
* [PATCH 6.12 341/592] virtio_blk: freeze the virtqueue layout at probe tim=
e
* [PATCH 6.12 342/592] can: dev: can_tdc_fill_info(): dont read automatic T=
DCV if interface is down
* [PATCH 6.12 343/592] ipmr, ip6mr: queue netlink route queries out of band
* [PATCH 6.12 344/592] nvme-loop: delete the controller if a reset fails
* [PATCH 6.12 345/592] nvmet-auth: keep the old keys if the new ones fail
* [PATCH 6.12 346/592] ASoC: rockchip: Standardize ASoC menu
* [PATCH 6.12 347/592] ASoC: rockchip_i2s: select REGMAP_MMIO
* [PATCH 6.12 348/592] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
* [PATCH 6.12 349/592] ASoC: rockchip_pdm: select REGMAP_MMIO
* [PATCH 6.12 350/592] ASoC: rockchip_spdif: select REGMAP_MMIO
* [PATCH 6.12 351/592] ipv6: Flush rt->from in rt6_uncached_list_flush_dev(=
).
* [PATCH 6.12 352/592] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP=
 OmniBook 7
* [PATCH 6.12 353/592] bonding: fix missing down path on speed/duplex failu=
re after FAIL->UP
* [PATCH 6.12 354/592] vduse: avoid infinite loop when no affinity CPU is o=
nline
* [PATCH 6.12 355/592] wifi: ath12k: dont advertise EHT-MCS15 to firmware u=
nless we support it
* [PATCH 6.12 356/592] sched_ext: Reject scx_bpf_destroy_dsq() in tracing p=
rograms
* [PATCH 6.12 357/592] Bluetooth: L2CAP: Hold incoming data until encryptio=
n key size is known
* [PATCH 6.12 358/592] net: stmmac: Unexport stmmac_rx_offset() from stmmac=
.h
* [PATCH 6.12 359/592] net: stmmac: Switch to zero-copy in non-XDP RX path
* [PATCH 6.12 360/592] net: stmmac: set XDP metadata length on the page_poo=
l RX path
* [PATCH 6.12 361/592] netfilter: nft_set_rbtree: check catchall_sync retur=
n before queue_done
* [PATCH 6.12 362/592] gpio: regmap: free the irqchip if adding the irq dom=
ain fails
* [PATCH 6.12 363/592] libfs: end offset readdir at positions past DIR_OFFS=
ET_EOD
* [PATCH 6.12 364/592] sched/deadline: Fix this_bw on class change of a dyi=
ng task
* [PATCH 6.12 365/592] drm/xe/pat: Return error from xe_pat_init_early() on=
 unknown platform
* [PATCH 6.12 366/592] drm/xe: Prevent VF memory IRQ from accessing a torn-=
down engine
* [PATCH 6.12 367/592] drm/xe/guc: Protect timeout handling from device unp=
lug
* [PATCH 6.12 368/592] drm/xe: Access GT MMIO after pcode init
* [PATCH 6.12 369/592] drm/xe/guc: Do not attribute a TDR disable to a pend=
ing suspend
* [PATCH 6.12 370/592] gpiolib: fix GPIO descriptor leak in gpiod_get_array=
()
* [PATCH 6.12 371/592] gpiolib: fix fast-path cancellation in gpiod_get_arr=
ay()
* [PATCH 6.12 372/592] ASoC: qcom: x1e80100: recreate the headset jack on c=
ard rebind
* [PATCH 6.12 373/592] ASoC: amd: ps: guard adata->sdw dereferences with NU=
LL check in IRQ handler
* [PATCH 6.12 374/592] btrfs: zoned: fix possible UAF in wait_eb_writebacks=
()
* [PATCH 6.12 375/592] btrfs: zstd: prevent leak of workspace below maximum=
 level
* [PATCH 6.12 376/592] tcp: rate limit receive queue collapsing
* [PATCH 6.12 377/592] i40e: xsk: fix xsk_buff_add_frag() error handling in=
 Rx
* [PATCH 6.12 378/592] ice: xsk: fix leaking Rx buffers in multi-buffer pat=
h
* [PATCH 6.12 379/592] ice: xsk: do not free in-flight frags on XDP_TX comp=
letion
* [PATCH 6.12 380/592] ice: xsk: free stashed Rx frame when cleaning the ri=
ng
* [PATCH 6.12 381/592] net: raw: fix ICMP unreachable sent when receive que=
ue is full
* [PATCH 6.12 382/592] af_unix: Convert unsigned long to u64 for GC.
* [PATCH 6.12 383/592] net: mana: fix XDP_REDIRECT of pre-allocated RX buff=
ers
* [PATCH 6.12 384/592] cgroup/cpuset: Protect current->mems_allowed read in=
 cpuset_fork()
* [PATCH 6.12 385/592] NFS: dont let delegated c/mtime stamps go backward
* [PATCH 6.12 386/592] NFS: stamp after the servers ctime when truncating u=
nder delegated times
* [PATCH 6.12 387/592] NFSv4: remember that the server may send CB_NOTIFY_L=
OCK
* [PATCH 6.12 388/592] fbnic: Suspend phylink after taking the datapath dow=
n in ndo_stop
* [PATCH 6.12 389/592] net/mlx5e: Release IPsec root table reference on RX =
setup failure
* [PATCH 6.12 390/592] net/mlx5e: Serialize ipsec encap reservations with e=
switch operations
* [PATCH 6.12 391/592] net/mlx5e: Fix ipsec core device access during profi=
le changes
* [PATCH 6.12 392/592] net/mlx5e: Block E-Switch mode changes during IPsec =
policy creation
* [PATCH 6.12 393/592] net/mlx5e: Block E-Switch mode changes during IPsec =
state creation
* [PATCH 6.12 394/592] tcp: Clear DEFER_CONNECT before tcp_connect() and in=
 tcp_abort().
* [PATCH 6.12 395/592] drm/xe/pm: Apply tile workarounds after PCODE initia=
lization
* [PATCH 6.12 396/592] sched_ext: Reject DSQ iterator kfuncs in tracing pro=
grams
* [PATCH 6.12 397/592] net/mlx5e: Fix false WARN_ON_ONCE in flow steering c=
leanup on RX init failure
* [PATCH 6.12 398/592] tls: Break the connection after a burst of empty dat=
a records
* [PATCH 6.12 399/592] tls: Consume empty data records in tls_sw_splice_rea=
d()
* [PATCH 6.12 400/592] ALSA: hda/realtek: Fix the Dell XPS 8940 headset mic=
rophone
* [PATCH 6.12 401/592] kprobes: Fix double free and NULL deref in unregiste=
r_kretprobes()
* [PATCH 6.12 402/592] btrfs: use BTRFS_PATH_AUTO_FREE in btrfs_lookup_bio_=
sums()
* [PATCH 6.12 403/592] btrfs: avoid unnecessary bio dereference at run_one_=
async_done()
* [PATCH 6.12 404/592] btrfs: change return type of btrfs_lookup_bio_sums()=
 to int
* [PATCH 6.12 405/592] btrfs: change return type of btrfs_bio_csum() to int
* [PATCH 6.12 406/592] btrfs: rename ret to status in btrfs_submit_chunk()
* [PATCH 6.12 407/592] btrfs: fix bio counter and bioc leak when async chec=
ksumming fails
* [PATCH 6.12 408/592] cpufreq: Force passing target frequency to driver du=
ring resume
* [PATCH 6.12 409/592] spi: tegra210-quad: Unmap DMA buffers on transfer ti=
meout
* [PATCH 6.12 410/592] gpiolib: synchronize updates of descriptor labels
* [PATCH 6.12 411/592] mei: me: add ice lake point LP iTouch DID
* [PATCH 6.12 412/592] mm/page_alloc: cleanup flag vars in alloc_pages_bulk=
_noprof()
* [PATCH 6.12 413/592] mm/page_alloc: apply per-task GFP context in bulk al=
locator
* [PATCH 6.12 414/592] sched_ext: make DSQ iterator stay drained after NULL
* [PATCH 6.12 415/592] NFSv4: wake blocking lock waiters when a delegated l=
ock is released
* [PATCH 6.12 416/592] btrfs: fix the fsverity callback where unexpected ra=
nge is verified
* [PATCH 6.12 417/592] firmware: arm_ffa: Compare notify_id when looking up=
 notifier callbacks
* [PATCH 6.12 418/592] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only=
 on arm64
* [PATCH 6.12 419/592] firmware: arm_scmi: Free mailbox state on mapping fa=
ilure
* [PATCH 6.12 420/592] Bluetooth: L2CAP: return LE credits from recvmsg und=
er the conn lock
* [PATCH 6.12 421/592] Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_=
CREDITS
* [PATCH 6.12 422/592] s390/cert_store: Hold keyring->sem while reading the=
 keyring
* [PATCH 6.12 423/592] s390/cert_store: Fix return code handling in invalid=
ate_keyring_keys()
* [PATCH 6.12 424/592] s390/cert_store: Fix potential use-after-free in inv=
alidate_keyring_keys()
* [PATCH 6.12 425/592] s390/cert_store: Unlink before invalidate in invalid=
ate_keyring_keys()
* [PATCH 6.12 426/592] Bluetooth: hci_debugfs: Fix racy toggling of debugfs=
 controlled flags
* [PATCH 6.12 427/592] Bluetooth: hci_sync: Fix remaining advertising insta=
nce UAFs
* [PATCH 6.12 428/592] Bluetooth: hci_sync: Use controller handles for peri=
odic advertising
* [PATCH 6.12 429/592] xsk: reject TX checksum requests that overflow skb->=
csum_start
* [PATCH 6.12 430/592] net/mlx5e: SHAMPO: Do not merge packets with differe=
nt kTLS RX state
* [PATCH 6.12 431/592] tcp: initialize ir_rmt_addr and ir_loc_addr in cooki=
e_v6_check()
* [PATCH 6.12 432/592] af_packet: avoid waiting for TPACKET_V3 copies at re=
tirement
* [PATCH 6.12 433/592] scsi: ufs-mediatek: Use devm_regulator_get() for the=
 va09 regulator
* [PATCH 6.12 434/592] ASoC: fsl_asrc_dma: release DMA channels on repeated=
 hw_params
* [PATCH 6.12 435/592] cpufreq: intel_pstate: Refresh cpuinfo.max_freq when=
 a CPU goes online
* [PATCH 6.12 436/592] btrfs: zstd: fix UAF due to race between putting wor=
kspace and reclaim
* [PATCH 6.12 437/592] btrfs: fix double release of space when cloning comp=
ressed inline extent
* [PATCH 6.12 438/592] x86/efi: skip memattr table on kexec boot
* [PATCH 6.12 439/592] x86/efi: Disregard the INITRD and MEMATTR config tab=
les after kexec
* [PATCH 6.12 440/592] efi/tpm: Allocate the event log from EFI loader data=
 again
* [PATCH 6.12 441/592] drm/xe/hwmon: Unregister hwmon before the device is =
unplugged
* [PATCH 6.12 442/592] net: dsa: b53: b53_arl_read{,25}(): use the entry fo=
r comparision
* [PATCH 6.12 443/592] net: dsa: b53: clear stale state when creating an AR=
L entry
* [PATCH 6.12 444/592] gpiolib: fix inverted trace values in gpiod_get_arra=
y_value()
* [PATCH 6.12 445/592] bpf: Check that an extension fits the hook of its ta=
rget
* [PATCH 6.12 446/592] bpf: Take the attach type of the target for tail cal=
ls of an extension
* [PATCH 6.12 447/592] bpf: Compare what a hook tells next to its prototype=
 at tail calls
* [PATCH 6.12 448/592] bpf: Reserve cookie and ip in the trampoline for tai=
l calls
* [PATCH 6.12 449/592] bpf: Check that a program and a struct_ops map are f=
or the same struct
* [PATCH 6.12 450/592] bpf: Do not trust the neighbour of tp_btf/neigh_crea=
te
* [PATCH 6.12 451/592] bpf: Leave nothing behind in the frame of bpf_throw(=
)
* [PATCH 6.12 452/592] bpf: Check the attach type when a cgroup link gets a=
nother program
* [PATCH 6.12 453/592] bpf: Remove bpf_probe_write_user() warning message
* [PATCH 6.12 454/592] bpf: Refactor bpf_tracing_func_proto() and remove bp=
f_get_probe_write_proto()
* [PATCH 6.12 455/592] bpf: Add a __btf_get_by_fd helper
* [PATCH 6.12 456/592] bpf: Refactor check_pseudo_btf_id
* [PATCH 6.12 457/592] bpf: Streamline allowed helpers between tracing and =
base sets
* [PATCH 6.12 458/592] bpf: Limit reads of variables of the kernel
* [PATCH 6.12 459/592] bpf: Require CAP_PERFMON to read pinned maps with sp=
ecial fields
* [PATCH 6.12 460/592] bpf: Require CAP_PERFMON for the dump of all storage=
s of sockets
* [PATCH 6.12 461/592] bpf, arm64: Restore the shadow call stack pointer af=
ter an exception
* [PATCH 6.12 462/592] bpf: Fix slices behind the end of an XDP packet
* [PATCH 6.12 463/592] bpf, sockmap: Keep the parser and sk_data_ready in s=
ync
* [PATCH 6.12 464/592] libbpf: Fix struct_ops members 59-61 and optional st=
ruct_ops maps
* [PATCH 6.12 465/592] tcp: fix negative sk_forward_alloc after MSG_ZEROCOP=
Y append
* [PATCH 6.12 466/592] ASoC: aw88399: fix register used to disable I2S TX
* [PATCH 6.12 467/592] sched/core: Rank DL server picks as deadline in the =
core-wide pick
* [PATCH 6.12 468/592] drm/i915/psr: Re-arm PSR after flush
* [PATCH 6.12 469/592] drm/i915/psr: Clear CFF state on flip flush
* [PATCH 6.12 470/592] drm/amdgpu: release the IMU firmware with the other =
GFX microcode
* [PATCH 6.12 471/592] drm/amdgpu: unwind module init on failure
* [PATCH 6.12 472/592] drm/amdkfd: Remove an unused parameter in queue crea=
tion
* [PATCH 6.12 473/592] drm/amdkfd: Acquire buffers in CRIU queue restore (a=
gain)
* [PATCH 6.12 474/592] drm/vc4: Look up the async page flip fence before co=
mmitting the flip
* [PATCH 6.12 475/592] fuse: clear the old EOF tail before writeback-cache =
writes
* [PATCH 6.12 476/592] Input: xpad - add GameSir G7 Pro support
* [PATCH 6.12 477/592] Input: xpad.c - add support for Hyperkin Xenon, Hori=
 Taiko Controller DX, and 8BitDo M30
* [PATCH 6.12 478/592] x86/resctrl: Add SNC support for Granite Rapids "D" =
CPU
* [PATCH 6.12 479/592] nvmet: zero the entire Get Log Page transfer buffer
* [PATCH 6.12 480/592] scsi: ufs: hwmon, debugfs: Propagate runtime PM resu=
me errors
* [PATCH 6.12 481/592] smb: client: dont use read data that failed signatur=
e verification
* [PATCH 6.12 482/592] ALSA: usb-audio: Dont queue playback URBs after stop
* [PATCH 6.12 483/592] ALSA: timer: Protect the slave instance flags with t=
he timer lock
* [PATCH 6.12 484/592] ALSA: hda/realtek: Add quirk for HP Spectre x360 2-i=
n-1 Laptop 16-f2xxx
* [PATCH 6.12 485/592] ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre =
x360 16-f2xxx
* [PATCH 6.12 486/592] ipvs: fix problems during connection deletion
* [PATCH 6.12 487/592] ipvs: avoid stack overflow from recursive connection=
 expiration
* [PATCH 6.12 488/592] arm64: cputype: Add Cortex-A720AE definitions
* [PATCH 6.12 489/592] arm64: cputype: Add C1-Pro definitions
* [PATCH 6.12 490/592] arm64: errata: Extend the workaround for broken AMEV=
CNTR01 counter
* [PATCH 6.12 491/592] ax25: let the application read data that arrived bef=
ore DISC
* [PATCH 6.12 492/592] netrom: let the application read data that arrived b=
efore DISC
* [PATCH 6.12 493/592] rose: let the application read data that arrived bef=
ore CLEAR
* [PATCH 6.12 494/592] Input: elan_i2c - release firmware on the too-small =
error path
* [PATCH 6.12 495/592] usb: gadget: f_tcm: Track BOT command kref
* [PATCH 6.12 496/592] xfrm: hold net_device reference under RCU in bundle =
creation
* [PATCH 6.12 497/592] power: supply: Use power_supply_external_power_chang=
ed() in __power_supply_changed_work()
* [PATCH 6.12 498/592] selftests/bpf: add cgroup skb direct packet access t=
est
* [PATCH 6.12 499/592] sched_ext: Fix this_rq() assumptions in dispatch kfu=
ncs
* [PATCH 6.12 500/592] HID: logitech-hidpp: Check bounds when deleting forc=
e-feedback effects
* [PATCH 6.12 501/592] net/ipv6: Drop HBH for BIG TCP on TX side
* [PATCH 6.12 502/592] net/ipv6: Drop HBH for BIG TCP on RX side
* [PATCH 6.12 503/592] net/ipv6: Remove jumbo_remove step from TX path
* [PATCH 6.12 504/592] net/mlx5e: Remove jumbo_remove step from TX path
* [PATCH 6.12 505/592] net/mlx4: Remove jumbo_remove step from TX path
* [PATCH 6.12 506/592] ice: Remove jumbo_remove step from TX path
* [PATCH 6.12 507/592] bnxt_en: Remove jumbo_remove step from TX path
* [PATCH 6.12 508/592] gve: Remove jumbo_remove step from TX path
* [PATCH 6.12 509/592] net/ipv6: Remove HBH helpers
* [PATCH 6.12 510/592] Revert "ACPI: PM: Avoid initializing power managemen=
t for absent devices"
* [PATCH 6.12 511/592] Revert "ACPI: scan: Stop calling acpi_bus_init_power=
() early"
* [PATCH 6.12 512/592] nfsd: prepare nfsd4_cb_sequence_done() for error han=
dling rework
* [PATCH 6.12 513/592] gve: Fix backward stats when interface goes down or =
configuration is adjusted
* [PATCH 6.12 514/592] gve: Fix link flap after ethtool ops
* [PATCH 6.12 515/592] net: starfire: fix ioaddr sign-extension causing ior=
emap() failure
* [PATCH 6.12 516/592] nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence=
_done()
* [PATCH 6.12 517/592] nfsd: only check RPC_SIGNALLED() when restarting rpc=
_task
* [PATCH 6.12 518/592] nfsd: move cb_need_restart flag into cb_flags
* [PATCH 6.12 519/592] xen/events: take xenbus device reference for events
* [PATCH 6.12 520/592] xen/blkback: avoid freeing xenbus-device before end =
of use
* [PATCH 6.12 521/592] xen/pciback: fix config space access validation
* [PATCH 6.12 522/592] xen-netback: serialise multicast filter list updates=
 across queues
* [PATCH 6.12 523/592] xen-netback: reset the hash configuration when the c=
ontrol ring goes away
* [PATCH 6.12 524/592] xen-netfront: unregister the XDP rxq before destroyi=
ng its page_pool
* [PATCH 6.12 525/592] tracing/filters: Use atomic bitops and READ_ONCE() f=
or trace_event_file::flags
* [PATCH 6.12 526/592] tracing: Hold file reference in splice buffer_ref
* [PATCH 6.12 527/592] tracing: Fix crash on lseek of recursed_functions fi=
le in WRONLY mode
* [PATCH 6.12 528/592] tracing/histograms: Reject non-string fields for syn=
thetic string fields
* [PATCH 6.12 529/592] tracing/filters: Fix glob matching on zero size stri=
ng fields
* [PATCH 6.12 530/592] scsi: target: core: Disable protection processing fo=
r zero-block transfers
* [PATCH 6.12 531/592] usb: storage: shuttle_usbat: set the ATA sector size=
 at device init
* [PATCH 6.12 532/592] cgroup: Fix divide error on long fractions in cgroup=
_parse_float()
* [PATCH 6.12 533/592] xfrm: esp: reset outer TCP GSO metadata on espintcp =
input
* [PATCH 6.12 534/592] xfs: force all shared extent swap to use rmap shared=
 path
* [PATCH 6.12 535/592] netfilter: xt_IDLETIMER: restrict to init_net
* [PATCH 6.12 536/592] netfilter: conntrack: wait for RCU readers before fr=
eeing the hash
* [PATCH 6.12 537/592] netfilter: conntrack: skip unconfirmed entries in /p=
roc/net/nf_conntrack
* [PATCH 6.12 538/592] netfilter: conntrack: prevent helper extension reloc=
ation
* [PATCH 6.12 539/592] netfilter: bridge: detach conntrack template on inva=
lid IP frames
* [PATCH 6.12 540/592] xfrm: fix IPv6 first-fragment protocol decode
* [PATCH 6.12 541/592] xfrm: check inner family via skb_dst for small_ipv6 =
DF clearing
* [PATCH 6.12 542/592] xfrm/compat: pass on the translated length of a sock=
et policy
* [PATCH 6.12 543/592] selinux: reject a 65535-byte xfrm context that ctx_l=
en cannot hold
* [PATCH 6.12 544/592] usb: gadget: composite: pass the validated interface=
 index
* [PATCH 6.12 545/592] efistub/x86: Fix the size type of the Apple properti=
es protocol
* [PATCH 6.12 546/592] x86/CPU: Fix FPDSS on Hygon
* [PATCH 6.12 547/592] workqueue: fix cancel_work_sync() on ordered workque=
ues
* [PATCH 6.12 548/592] virtio: Release the OF node when unregistering the d=
evice
* [PATCH 6.12 549/592] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE=
 reads
* [PATCH 6.12 550/592] vsock/bpf: release sock lock while waiting for data =
in recvmsg
* [PATCH 6.12 551/592] mptcp: clear inet_opt in the child of an IPv6 listen=
er
* [PATCH 6.12 552/592] mptcp: do not use a raised snd_wnd for the send wind=
ow
* [PATCH 6.12 553/592] mptcp: dont leak an orphan when the PM closes its la=
st subflow
* [PATCH 6.12 554/592] mptcp: dont send a FIN before the pending data on fa=
llback
* [PATCH 6.12 555/592] mptcp: drain the queues of a listen() that fails
* [PATCH 6.12 556/592] mptcp: fix dummy mapping of overlapping segments
* [PATCH 6.12 557/592] mptcp: initialize drop_req in subflow_init_req()
* [PATCH 6.12 558/592] mptcp: push pending data after a sendmsg copy fault
* [PATCH 6.12 559/592] mptcp: use sk instead of casting msk in check_fully_=
established()
* [PATCH 6.12 560/592] mptcp: push queued data on passive TFO subflows beco=
ming established
* [PATCH 6.12 561/592] watchdog: npcm: Enable clock before checking running=
 state in probe
* [PATCH 6.12 562/592] watchdog: sbsa: Evaluate MediaTek WS0 workaround aft=
er IRQ fallback
* [PATCH 6.12 563/592] watchdog: sp805: re-enable the clock in the restart =
handler
* [PATCH 6.12 564/592] parisc: Let RCU watch interrupts taken from idle
* [PATCH 6.12 565/592] dt-bindings: watchdog: arm,sp805: reference the Prim=
eCell binding
* [PATCH 6.12 566/592] pmdomain: rockchip: Only put clocks that have been s=
uccessfully obtained
* [PATCH 6.12 567/592] usb: gadget: u_ether: Fix NULL pointer deref in debu=
g logging
* [PATCH 6.12 568/592] usb: dwc2: gadget: fix off-by-one in ep_from_windex =
bounds check
* [PATCH 6.12 569/592] usb: gadget: u_ether: Protect dev->gadget access wit=
h dev->lock
* [PATCH 6.12 570/592] usb: gadget: pch_udc: dont call pch_udc_remove() fro=
m the probe error path
* [PATCH 6.12 571/592] usb: gadget: f_fs: let the request keep its fence
* [PATCH 6.12 572/592] USB: gadget: Fix UAF in gadgetfs_fill_super()
* [PATCH 6.12 573/592] usb: cdns3: imx: fix kernel panic on remove due to k=
free of static platform_data
* [PATCH 6.12 574/592] usb-storage: add usb_stor_bulk_transfer_buf_timeout(=
)
* [PATCH 6.12 575/592] usb-storage: ene_ub6250: dont let the card-type prob=
e hang forever
* [PATCH 6.12 576/592] usb-storage: onetouch: Fix potential use-after-free =
on input failure
* [PATCH 6.12 577/592] usb-storage: reject too small values in max_sectors_=
store()
* [PATCH 6.12 578/592] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_d=
isconnected
* [PATCH 6.12 579/592] usb: dwc2: wa for isoc packet tx fifo flush at perio=
dic frame boundary
* [PATCH 6.12 580/592] usb: dwc2: wait for the TT clear in endpoint_disable
* [PATCH 6.12 581/592] usb: dwc3-am62: shut down refclk on remove
* [PATCH 6.12 582/592] usb: gadget: bdc: the resume callback is optional
* [PATCH 6.12 583/592] usb: gadget: snps_udc_plat: lock out the interrupt
* [PATCH 6.12 584/592] usb: host: ehci-orion: fix the probe without DT
* [PATCH 6.12 585/592] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
* [PATCH 6.12 586/592] usb: isp1760: wait for the TT clear in endpoint_disa=
ble
* [PATCH 6.12 587/592] usb: renesas_usbhs: link URBs with interrupts disabl=
ed
* [PATCH 6.12 588/592] usb: typec: anx7411: zero on-stack alt mode descript=
ors
* [PATCH 6.12 589/592] Revert "USB: cdc-acm: refuse writes after disconnect=
"
* [PATCH 6.12 590/592] net: stmmac: Apply new page pool parameters when SPH=
 is enabled
* [PATCH 6.12 591/592] net: stmmac: restore NET_IP_ALIGN in the RX DMA offs=
et
* [PATCH 6.12 592/592] net: stmmac: clear stale buf->page after recycling o=
n skb build failure

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/3c393dd9-b7ab-4f5f-830f-f596112a79e7

***

kernel build error

tree:      stable
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/=
linux-stable.git
base:      9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a635e4ca-65ec-49fd-803c-0b67c101bea=
3/config

fs/nfs/nfs4proc.c:7283:30: error: variable has incomplete type 'struct cb_n=
otify_lock_args'
fs/nfs/nfs4proc.c:7287:19: error: no member named 'cl_lock_waitq' in 'struc=
t nfs_client'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[achill@achill.org akpm@linux-foundation.org broonie@kernel.org conor@kerne=
l.org f.fainelli@gmail.com gregkh@linuxfoundation.org hargar@microsoft.com =
jonathanh@nvidia.com linux-kernel@vger.kernel.org linux@roeck-us.net lkft-t=
riage@lists.linaro.org patches@kernelci.org patches@lists.linux.dev pavel@n=
abladev.com rwarsow@gmx.de shuah@kernel.org sr@sladewatkins.com stable@vger=
.kernel.org sudipm.mukherjee@gmail.com torvalds@linux-foundation.org]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

