Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010405;
	b=pC98ZPSfL+YUF8FOGcAFub26tM9cmFJ6r+/QU1XMkvAio2cHgGr4eEWaW66iaoN3lrn0
	 waffwWKh1G/XQzLZ0KNhvfwvT8RKxheO1T5jxJDYo7Ru6/gZozUV2F1f2OCpgq/dnBjoC
	 BLzZ7nd8zx6U9Znor71QQjZN8pzWZ3TwsqgY5qzR0ZUqQ9wQ5Quu35DCafHnP+/87nPy0
	 NvPIrMs6K0gLrFMwWtimyy0KiMPs3i1NPY4p2jXcROqKrqqIB3iska8U8sbiHlcxtVbyx
	 wdABiPvIVeScihMR1LY9NVLfNb9sZtv1Q6TGf5qwUgXQQDq20QFkn6hDpJ6mrhdampw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010405;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=s8bEis4MVVZYijv7WfX7eILhKWbnjG0QsD/A4WMK9Ro=;
	b=dOTgK2N/s29iO6l6WTeMYBbYJZyRi7ED/E0M1GzZZxChO2U/k8+3TMjokfqHkwa6XfbN
	 +jym5SBgyV9LNNmNlXbxagTDPfz8YXvMOoy0pX2ECnnEN50rCg5CbfRGTFY3naHgRAJQf
	 DxFwCx5kDBfp8pbHAxw1oErtjIAwEAXysGCL8ZGVz5GrhbsvuG1qzYNLPYk+MgLWd/SJX
	 bgniIDl01w6EldbWU3S0v7oAymqXCIfaTswKsBPrDReCtYfFmL46y4Ggytv5dgCiBfkVU
	 YjDuGn/uvMAJL4zVnBUrpQM+st3gOCJuyrp38dnc3Eg0CVVLgNJLh/PUWYzGpOpZayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526CE606A31A
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so1232003b6e.1
        for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 09:33:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010403; x=1797615203;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8bEis4MVVZYijv7WfX7eILhKWbnjG0QsD/A4WMK9Ro=;
        b=CO+Io1kqGa4+SVnLLbTu5anIHbSSK6HTzUFXfHveaia+aSaVV11eWtiVowd5xjgZDg
         kf/glpdkyhuIRSvTuT6+Rju0rE6qj6PoltW/1fsQZwRYWz73GW+An8SWcme/UWL3FnNd
         FzqVOC8MwMV7GQ1uEi5Sq64zu+5Bcnq61f1S+Kpn07sxWCulyUgqygDRKHpue2/mhzvu
         1syIxo45mtlFOkkF9WEk+4Axko08vlDVVb++ssAOKDrWHGHzlZxiNLX5wrdbFPq8eHbf
         /SHYfht65Mes1m8Gb4KXdV2Z52zU42VOq1t3rQl99hjGITpUjDlRcN5MT7ZeQOQXM/BP
         DVDw==
X-Gm-Message-State: APuU4Z+RwT6jN4uwAH00xHCL9RSrUUtu83XccvuAuej7jqHldE+GWVfy
	ydSWEPFbI/mAqRnCACWoddEQpHvnky0HuAVTLqsD61LEMN+BYvmv6Ww5LDIP6ve4XqGBif3vvb9
	E/S2FFqhsgHVTMfzHvsT3ra0hZLkclC2ddoTn8jLn+HWL0pkp86IXf55GqKw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:180c:b0:568:1649:9c3a with SMTP id
 5614622812f47-57fc62a15bemr3251325b6e.43.1797010403163; Fri, 11 Dec 2026
 09:33:23 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:23 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c33e3.52e61036.2cb50a.0006.GAE@google.com>
Subject: [moderation/CI] Re: 6.6.165-rc1 review
From: syzbot ci <syzbot+ci728600f7c7116d30@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] 6.6.165-rc1 review
https://lore.kernel.org/all/20261210134023.102649807@linuxfoundation.org
* [PATCH 6.6 001/502] bpf: Add link_info support for uprobe multi link
* [PATCH 6.6 002/502] bpf: Fix unpopulated path_size when uprobe_multi fiel=
ds unset
* [PATCH 6.6 003/502] drm/amdgpu: clear the entire mapping when partially u=
nmapping
* [PATCH 6.6 004/502] nvmet-auth: store the DH-CHAP key offset instead of h=
ardcoding it
* [PATCH 6.6 005/502] gve: fix RX page refcount overflow from INT_MAX pagec=
nt_bias
* [PATCH 6.6 006/502] drm/amd/display: Hold the VRR vblank reference only o=
n active CRTCs
* [PATCH 6.6 007/502] nvmet: lock config semaphore when accessing DH-HMAC-C=
HAP key
* [PATCH 6.6 008/502] wireguard: device: use exit_rtnl callback instead of =
manual rtnl_lock in pre_exit
* [PATCH 6.6 009/502] drm/sched: Ensure stopped entity cannot be re-added t=
o the run-queue
* [PATCH 6.6 010/502] ASoC: qcom: audioreach: use a 32-bit container for S2=
4_LE PCM
* [PATCH 6.6 011/502] drm/vc4: Hold a runtime PM reference while allocating=
 the binner BO
* [PATCH 6.6 012/502] cpufreq: Consolidate some code in cpufreq_online()
* [PATCH 6.6 013/502] cpufreq: Split cpufreq_online()
* [PATCH 6.6 014/502] cpufreq: Add and use cpufreq policy locking guards
* [PATCH 6.6 015/502] cpufreq: Skip inactive policies in cpufreq_driver_tar=
get()
* [PATCH 6.6 016/502] KVM: x86: Grab lapic_timer in a local variable to cle=
anup periodic code
* [PATCH 6.6 017/502] KVM: x86/mmu: Flush TLBs if child SPTE is zapped when=
 splitting a huge SPTE
* [PATCH 6.6 018/502] KVM: x86/mmu: Propagate the return from kvm_zap_all_r=
map_sptes() out of __rmap_add()
* [PATCH 6.6 019/502] KVM: x86: Disable hypervisor (VMX Preemption) timer i=
f TSC deadline wraps
* [PATCH 6.6 020/502] KVM: x86: Reset local APIC timer metadata on RESET, I=
NIT, and KVM_SET_LAPIC
* [PATCH 6.6 021/502] KVM: x86/mmu: Flush all TLB entries, not a precise ra=
nge, when yielding
* [PATCH 6.6 022/502] KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if =
the unmap may block/yield
* [PATCH 6.6 023/502] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when =
setting event channel
* [PATCH 6.6 024/502] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifie=
r_release()
* [PATCH 6.6 025/502] KVM: WARN if there are dangling MMU invalidations at =
VM destruction
* [PATCH 6.6 026/502] KVM: WARN if there are in-flight memslot updates when=
 a VMs process exits
* [PATCH 6.6 027/502] KVM: Set mn_active_invalidate_count when the VMs mm i=
s released
* [PATCH 6.6 028/502] KVM: Invalidate all GFN=3D>PFN caches when VM and/or =
its process is dying
* [PATCH 6.6 029/502] x86/fpu: Bail early from guest XFD update if XFD isnt=
 supported
* [PATCH 6.6 030/502] x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if g=
uest FPU isnt in-use
* [PATCH 6.6 031/502] x86/fpu: Ensure guest FPU is resident in hardware whe=
n updating actual XFD MSR
* [PATCH 6.6 032/502] KVM: VMX: Ensure pCPU is valid before sending IPI to =
deliver posted IRQ
* [PATCH 6.6 033/502] dma: swiotlb: Round restricted DMA pool size down to =
IO_TLB_SEGSIZE
* [PATCH 6.6 034/502] dma-pool: fix page leak in atomic_pool_expand() clean=
up
* [PATCH 6.6 035/502] dma-pool: release CMA pages on atomic_pool_expand() e=
rror path
* [PATCH 6.6 036/502] fbcon: Avoid cancel_delayed_work_sync() in atomic con=
text
* [PATCH 6.6 037/502] fgraph: Allocate shadow stacks inline with GFP_NOWAIT
* [PATCH 6.6 038/502] gpio: mlxbf2: Disable interrupts around the chip lock=
 in direction ops
* [PATCH 6.6 039/502] drm/syncobj: Limit the number of handles and use kvma=
lloc for user-sized arrays
* [PATCH 6.6 040/502] drm/amd/display: Keep FreeSync flip timing across pla=
ne resets
* [PATCH 6.6 041/502] drm/vc4: Fix firmware reference leak in vc4_hvs_bind(=
)
* [PATCH 6.6 042/502] drm/vc4: Drop BO usecnt before releasing the old FB
* [PATCH 6.6 043/502] riscv: Fix SR_SUM leakage across context switches
* [PATCH 6.6 044/502] drm/vmwgfx: validate backup buffer size in command bu=
ffer processing
* [PATCH 6.6 045/502] i40e: fix freeing of TX rings on RX allocation failur=
e
* [PATCH 6.6 046/502] i40e: avoid resetting BQL state when freeing temporar=
y Tx rings in set_ringparam
* [PATCH 6.6 047/502] virtiofs: fix use-after-free of fs->tag on device rem=
oval
* [PATCH 6.6 048/502] drm/vmwgfx: Standardize use of kibibytes when logging
* [PATCH 6.6 049/502] drm/vmwgfx: log MOB limits outside the manager spinlo=
ck
* [PATCH 6.6 050/502] KVM: arm64: vgic-its: Stop the VM when handling MOVAL=
L
* [PATCH 6.6 051/502] KVM: arm64: vgic-its: Bound PINTID during ITE table r=
estore
* [PATCH 6.6 052/502] irqchip/gic-v4: Contain VMAPTI vINTID to the expected=
 boundaries
* [PATCH 6.6 053/502] KVM: arm64: vgic-its: Add signal checks in scan_its_t=
able()
* [PATCH 6.6 054/502] KVM: arm64: vgic: Linearise AP list pruning process
* [PATCH 6.6 055/502] mm/vma: undo userfaultfd unmap preparation when unmap=
ping fails
* [PATCH 6.6 056/502] smb: client: fail SMB2 responses with a bad signature
* [PATCH 6.6 057/502] smb: client: fix busy dentry and inode on unmount fro=
m late oplock break
* [PATCH 6.6 058/502] mm/khugepaged: convert collapse_pte_mapped_thp() to u=
se folios
* [PATCH 6.6 059/502] mm/khugepaged: dont map folios that are not uptodate =
in MADV_COLLAPSE
* [PATCH 6.6 060/502] libperf cpumap: Add for_each_cpu() that skips the "an=
y CPU" case
* [PATCH 6.6 061/502] perf record: Reject CPU indices equal to the mask siz=
e
* [PATCH 6.6 062/502] RDMA/mlx5: Skip vport context query on FW without ib_=
virt support
* [PATCH 6.6 063/502] scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get(=
) helper
* [PATCH 6.6 064/502] tracing: Drop the synthetic event ref when clearing h=
ist triggers
* [PATCH 6.6 065/502] batman-adv: reject unrepresentable multicast TVLV off=
sets
* [PATCH 6.6 066/502] sctp: use skb_set_transport_header_careful() in sctp_=
v6_err()
* [PATCH 6.6 067/502] ipv6: mcast: use skb_set_transport_header_careful() i=
n ipv6_mc_check_exthdrs()
* [PATCH 6.6 068/502] net: openvswitch: use skb_set_transport_header_carefu=
l() in parse_ipv6hdr()
* [PATCH 6.6 069/502] io_uring/net: dont charge the folio offset to truesiz=
e for managed frags
* [PATCH 6.6 070/502] io_uring/net: dont copy msg_name on a recvmsg retry
* [PATCH 6.6 071/502] io_uring/tctx: add separate lock for list of tctxs in=
 ctx
* [PATCH 6.6 072/502] io_uring: free the task context after a grace period
* [PATCH 6.6 073/502] io_uring: free the ring after a grace period
* [PATCH 6.6 074/502] io_uring/filetable: dont install O_PATH files
* [PATCH 6.6 075/502] io_uring: make ctx->timeout_lock a raw spinlock
* [PATCH 6.6 076/502] io_uring/timeout: flush timeouts outside of the timeo=
ut lock
* [PATCH 6.6 077/502] io_uring/cancel: always walk links under timeout_lock
* [PATCH 6.6 078/502] io_uring/net: restore the cmsg buffer on recvmsg retr=
y
* [PATCH 6.6 079/502] io_uring_poll: kill the no longer necessary barrier a=
fter poll_wait()
* [PATCH 6.6 080/502] io_uring: close poll activation race when enabling ri=
ngs
* [PATCH 6.6 081/502] io_uring/cancel: arm local work wakeups only for subm=
itter
* [PATCH 6.6 082/502] ntfs3: fix OOB write in attr_wof_frame_info()
* [PATCH 6.6 083/502] btrfs: fix barrier usage in btrfs_record_root_in_tran=
s()
* [PATCH 6.6 084/502] drm/vc4: Rebuild the V3D interrupt mask on every powe=
r transition
* [PATCH 6.6 085/502] drm/vmwgfx: reserve cursor MOBs before unpinning them
* [PATCH 6.6 086/502] hwmon: (nct6775) Fix target temp and tolerance for NC=
T6106/6116/6126
* [PATCH 6.6 087/502] ipvs: skip cport 0 connections in ip_vs_conn_out_get(=
)
* [PATCH 6.6 088/502] ring-buffer: Do not check si_mem_available() before d=
eferred init completes
* [PATCH 6.6 089/502] riscv: mm: reserve the DTB before scanning reserved m=
emory
* [PATCH 6.6 090/502] userfaultfd: validate the whole range before changing=
 write protection
* [PATCH 6.6 091/502] nvme: convert timeouts to secs_to_jiffies()
* [PATCH 6.6 092/502] nvme: avoid wrapping admin_timeout and io_timeout
* [PATCH 6.6 093/502] net: stmmac: dwmac1000: stop hardware from dropping c=
hecksum-error packets
* [PATCH 6.6 094/502] smb: client: fix busy dentry on unmount from persiste=
nt handle reopen
* [PATCH 6.6 095/502] tracing/filters: Fix false success return in process_=
system_preds()
* [PATCH 6.6 096/502] udp: use skb_set_transport_header_careful() in __udp6=
_lib_err_encap()
* [PATCH 6.6 097/502] smb: client: optimize referral walk on failed link ta=
rgets
* [PATCH 6.6 098/502] smb: client: dont trust DFSREF_STORAGE_SERVER bit
* [PATCH 6.6 099/502] smb: client: fix double conversion of DFS path in set=
up_dfs_ref()
* [PATCH 6.6 100/502] smb: client: convert path_consumed to mount charset u=
nits
* [PATCH 6.6 101/502] net: stmmac: drop the rest of the frame when napi_bui=
ld_skb() fails
* [PATCH 6.6 102/502] KEYS: trusted: TEE: Synchronize session lifetime
* [PATCH 6.6 103/502] ntfs3: initialize err in attr_wof_frame_info
* [PATCH 6.6 104/502] vhost: reject used ring batches larger than the ring
* [PATCH 6.6 105/502] Revert "drm/vc4: Rebuild the V3D interrupt mask on ev=
ery power transition"
* [PATCH 6.6 106/502] bootconfig: Avoid out-of-bounds pointer arithmetic in=
 xbc_snprint_cmdline_filter()
* [PATCH 6.6 107/502] bootconfig: Fix xbc_node_compose_key_after() for valu=
e nodes
* [PATCH 6.6 108/502] bootconfig: Fix xbc_verify_tree() to check subkeys of=
 valued keys
* [PATCH 6.6 109/502] bootconfig: Free the initrd memory used by bootconfig
* [PATCH 6.6 110/502] tools/bootconfig: Reject short reads of configuration=
 data
* [PATCH 6.6 111/502] tools/bootconfig: Report initrd append failures
* [PATCH 6.6 112/502] tls: set the copy cursor before cloning plaintext
* [PATCH 6.6 113/502] tipc: restore write readiness when a sockets group go=
es away
* [PATCH 6.6 114/502] tcp: fix shift-out-of-bounds in inet_csk_rto_backoff(=
)
* [PATCH 6.6 115/502] phonet: fix use-after-free in can_respond()
* [PATCH 6.6 116/502] ocfs2: dont free a NULL chunk in ocfs2_local_quota_ad=
d_chunk()
* [PATCH 6.6 117/502] nvmet-fc: clear the DMA address of the fod that faile=
d mapping
* [PATCH 6.6 118/502] nvmet-tcp: reserve connect header digest and align PD=
Us
* [PATCH 6.6 119/502] nvmet: validate the LBA format count of a passthrough=
 namespace
* [PATCH 6.6 120/502] net/x25: inherit the listening sockets security label=
 on accept
* [PATCH 6.6 121/502] net: add __sk_net_refcnt_upgrade() with a GFP mask
* [PATCH 6.6 122/502] net: af_key: fix use-after-free in dump_sp() on polic=
y migrate
* [PATCH 6.6 123/502] net: dsa: mv88e6xxx: do not override PHYIDs on extern=
al MDIO
* [PATCH 6.6 124/502] net: gso: cow head on tcp fraglist fallback to skb_se=
gment
* [PATCH 6.6 125/502] net: gso: fall back to skb_segment when fraglist cann=
ot satisfy checksum
* [PATCH 6.6 126/502] net: openvswitch: make transport checksums writable
* [PATCH 6.6 127/502] net: release netpoll dev_lock when NETDEV_PRE_UP veto=
es an open
* [PATCH 6.6 128/502] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_RE=
USEPORT_BPF
* [PATCH 6.6 129/502] net: xfrm: interface: restore dst_orig on every xfrm =
interface
* [PATCH 6.6 130/502] net: zero the tail of ha->addr when allocating addres=
s list entries
* [PATCH 6.6 131/502] net/sched: sch_teql: unshare the header before writin=
g and fix retry strip
* [PATCH 6.6 132/502] net/sched: act_csum: reject over-long packets before =
adding the offset
* [PATCH 6.6 133/502] fork: clear p->mm when copy_process() fails
* [PATCH 6.6 134/502] hugetlbfs: fix integer overflow in fallocate()
* [PATCH 6.6 135/502] hugetlbfs: fix unmapping folios from private VMAs
* [PATCH 6.6 136/502] mm/hugetlb: fix mremap() racing with page migration
* [PATCH 6.6 137/502] mm/mmu_gather: delay rmap removal on UP as well
* [PATCH 6.6 138/502] net: skbuff: limit folio refcount when splicing pages=
 into skbs
* [PATCH 6.6 139/502] USB: cdc-acm: add control line state quirk for Telit =
QCX216 modems
* [PATCH 6.6 140/502] USB: cdc-acm: refuse writes after disconnect
* [PATCH 6.6 141/502] usbip: vudc: free the unlink item if the send fails
* [PATCH 6.6 142/502] usbip: clear actual_length after a failed receive
* [PATCH 6.6 143/502] kernfs: recheck of->released after acquiring the acti=
ve reference
* [PATCH 6.6 144/502] user: dont let a chrooted task join a user namespace
* [PATCH 6.6 145/502] inet: release newly acquired port on inet_csk_listen_=
start() hash error
* [PATCH 6.6 146/502] kcm: reject TLS on attached TCP sockets
* [PATCH 6.6 147/502] l2tp: reject short IPv6 address attributes
* [PATCH 6.6 148/502] mptcp: pm: dont let listeners pin their netns
* [PATCH 6.6 149/502] selinux: initialize sport/dport in __ad_net_init()
* [PATCH 6.6 150/502] Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->ses=
sion dereference
* [PATCH 6.6 151/502] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX=
 D8WGKG
* [PATCH 6.6 152/502] ASoC: nau8822: reprogram PLL after it has been disabl=
ed
* [PATCH 6.6 153/502] futex: Dont check lock_ptr of an unqueued requeue-PI =
waiter
* [PATCH 6.6 154/502] xfrm: serialize SA activation with state deletion
* [PATCH 6.6 155/502] xfrm: keep old state references until migration delet=
ion completes
* [PATCH 6.6 156/502] xfrm: account XFRMA_MARK in xfrm_sa_len()
* [PATCH 6.6 157/502] xfrm: replay: Fix late packet handling with ESN crypt=
o offload
* [PATCH 6.6 158/502] tools/virtio/virtio-trace: fix swapped read/write lab=
el in path error
* [PATCH 6.6 159/502] tools/virtio/virtio_test: advance next_reset by reset=
_n, not completed
* [PATCH 6.6 160/502] virtio_console: defer HVC polling out of the virtqueu=
e callback
* [PATCH 6.6 161/502] virtio_balloon: factor out virtballoon_quiesce()
* [PATCH 6.6 162/502] virtio_balloon: drain update works on probe error pat=
hs
* [PATCH 6.6 163/502] mtd: rawnand: samsung: fix pages_per_eraseblock calcu=
lation
* [PATCH 6.6 164/502] nvme-pci: handle the missed doorbell write due to pas=
sthrough req
* [PATCH 6.6 165/502] drm/mediatek: mtk_hdmi: Improve the secure output bit=
 toggle
* [PATCH 6.6 166/502] Bluetooth: hci_sync: Dont make a periodic advertising=
 set connectable
* [PATCH 6.6 167/502] Bluetooth: hci_sync: invoke destroy callbacks outside=
 lock
* [PATCH 6.6 168/502] Bluetooth: hci_sync: Write the default page timeout t=
o the controller
* [PATCH 6.6 169/502] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_=
dev_add()
* [PATCH 6.6 170/502] Bluetooth: RFCOMM: hold port reference during TTY reg=
istration
* [PATCH 6.6 171/502] Bluetooth: RFCOMM: Hold the listener across child unl=
ink
* [PATCH 6.6 172/502] Bluetooth: RFCOMM: Close the socket before transferri=
ng its DLC
* [PATCH 6.6 173/502] Bluetooth: SMP: Check the key size against le_min_key=
_size
* [PATCH 6.6 174/502] Bluetooth: hci_event: Terminate a PA sync nobody acce=
pts
* [PATCH 6.6 175/502] mac802154: Cancel scan work synchronously during hard=
ware teardown
* [PATCH 6.6 176/502] pinctrl: meson: meson8: fix I2S pin group names
* [PATCH 6.6 177/502] btrfs: fix anon_dev leak when snapshot creation races=
 with a root read
* [PATCH 6.6 178/502] btrfs: fix double free of anon_dev in btrfs_get_root_=
ref() on -EEXIST
* [PATCH 6.6 179/502] btrfs: zoned: dont treat a negative zone reservation =
as free zones
* [PATCH 6.6 180/502] btrfs: tracepoints: fix wrong order when printing ext=
ent map type
* [PATCH 6.6 181/502] btrfs: zoned: dont release active zone reservations f=
or conventional zones
* [PATCH 6.6 182/502] ext4: dont use the kiocb after a direct read was queu=
ed
* [PATCH 6.6 183/502] net: marvell: prestera: Fix skb leak on error in pres=
tera_rxtx_xmit()
* [PATCH 6.6 184/502] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip=
6_append_data()
* [PATCH 6.6 185/502] net/mlx5: E-Switch, Fix offloaded nf flowtable rules =
never being hit
* [PATCH 6.6 186/502] ieee802154: 6lowpan: validate fragment offset against=
 datagram size
* [PATCH 6.6 187/502] tipc: compute the rekeying delay without wrapping
* [PATCH 6.6 188/502] ipv6: reject released nexthop object routes in ip6_ds=
t_check()
* [PATCH 6.6 189/502] net/mlx5: fix a stack over-read in the QP debugfs
* [PATCH 6.6 190/502] tcp: only release congestion control if it has been i=
nitialized
* [PATCH 6.6 191/502] tcp: fix CA module refcount underflow in tcp_v4_syn_r=
ecv_sock()
* [PATCH 6.6 192/502] net/sched: fq_pie: clear memory_usage and flow backlo=
g in fq_pie_reset()
* [PATCH 6.6 193/502] gpio: loongson: Fix potential use-after-free on unbin=
d
* [PATCH 6.6 194/502] gpio: xlp: Unregister the GPIO chip on unbind
* [PATCH 6.6 195/502] net/mlx5e: fix NULL pointer dereference in arfs_creat=
e_groups()
* [PATCH 6.6 196/502] net/ncsi: bound channel walks by a valid Channel Coun=
t
* [PATCH 6.6 197/502] virtio_ring: reject a split ring size that is not a p=
ower of two again
* [PATCH 6.6 198/502] nvmet-fc: put queue ref after FCP IOD cleanup
* [PATCH 6.6 199/502] nvme-tcp: fix use of a released socket in nvme_tcp_po=
ll()
* [PATCH 6.6 200/502] nvme-auth: validate DH value length when reusing a gr=
oup
* [PATCH 6.6 201/502] nvme-fc: initialize result on transport failure
* [PATCH 6.6 202/502] netfilter: nft_synproxy: only handle pure SYN and ACK=
 packets
* [PATCH 6.6 203/502] netfilter: synproxy: fix double tsoff application in =
server ACK TSecr
* [PATCH 6.6 204/502] watchdog: arm_smc_wdt: Set .owner =3D THIS_MODULE in =
watchdog_ops
* [PATCH 6.6 205/502] net: mlx4_en: report the actual RX classification rul=
e count
* [PATCH 6.6 206/502] ALSA: hda/realtek: Restore headset mic COEF and resta=
rt HP JD on init
* [PATCH 6.6 207/502] can: j1939: return 0 instead of user value in j1939_s=
k_setsockopt_flag()
* [PATCH 6.6 208/502] iomap: disable I/O polling when direct I/O must wait
* [PATCH 6.6 209/502] watchdog: ebc-c384_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.6 210/502] watchdog: max77620: Set .owner =3D THIS_MODULE in wat=
chdog_ops
* [PATCH 6.6 211/502] watchdog: meson_gxbb_wdt: Set .owner =3D THIS_MODULE =
in watchdog_ops
* [PATCH 6.6 212/502] tipc: require a NUL-terminated media name
* [PATCH 6.6 213/502] net/mlx5e: TC, Fix parse_attr leak on branch attr all=
oc failure
* [PATCH 6.6 214/502] sctp: keep the port of a bound socket when adding an =
address fails
* [PATCH 6.6 215/502] tipc: initialize the whole connect retry delay
* [PATCH 6.6 216/502] xsk: keep the charged page count when pinning a umem =
fails
* [PATCH 6.6 217/502] vlan: drop the promisc/allmulti references on the rea=
l device on delete
* [PATCH 6.6 218/502] tipc: free the tunnel packets when failover tunnellin=
g stops early
* [PATCH 6.6 219/502] tap: do not take consumer_lock in tap_sock_destruct()
* [PATCH 6.6 220/502] net/mlx5: Remove redundant max_sfs check and field fr=
om struct mlx5_sf_dev_table
* [PATCH 6.6 221/502] net/mlx5: Fix left shift overflow calculating sf_bar_=
length
* [PATCH 6.6 222/502] net/mlx5e: TC, use the owner eswitch for encap neigh =
updates
* [PATCH 6.6 223/502] drm/bridge: lt9611uxc: read the flash back in read mo=
de
* [PATCH 6.6 224/502] drm/bridge: lt9611uxc: report a failed firmware updat=
e as a failure
* [PATCH 6.6 225/502] drm/mediatek: dsi: Dont let a signal cut the IRQ wait=
 short
* [PATCH 6.6 226/502] drm/mediatek: dp: Unregister child devices on probe f=
ailure
* [PATCH 6.6 227/502] drm/mediatek: dsi: return tx_len for write transfers =
in mtk_dsi_host_transfer()
* [PATCH 6.6 228/502] tcp: fix spurious RST when SYN_RECV race is lost
* [PATCH 6.6 229/502] ipv6: advance the serial after rebalancing in fib6_if=
up and fib6_ifdown
* [PATCH 6.6 230/502] tcp: add tcp_sock_set_maxseg
* [PATCH 6.6 231/502] tcp: annotate data-races around tp->rx_opt.user_mss
* [PATCH 6.6 232/502] bpf: Use the checked TCP header length in the syncook=
ie helpers
* [PATCH 6.6 233/502] gpio: Switch to irq_domain_create_*()
* [PATCH 6.6 234/502] gpio: Use dev_fwnode() where applicable across driver=
s
* [PATCH 6.6 235/502] gpio: pxa: Publish the legacy IRQ domain after GPIO s=
etup succeeds
* [PATCH 6.6 236/502] tcp_metrics: fix zero snd_cwnd_clamp from a half upda=
ted entry
* [PATCH 6.6 237/502] net: stmmac: Advertise TX checksum offload only when =
supported
* [PATCH 6.6 238/502] nvme-hwmon: clamp threshold input before Kelvin conve=
rsion
* [PATCH 6.6 239/502] bpf: Reject raw tracepoint links on coming modules
* [PATCH 6.6 240/502] bpf: Fix stale skb->csum in bpf_redirect_neigh()
* [PATCH 6.6 241/502] 9p: fix kernel-doc warning for enum p9_session_flags
* [PATCH 6.6 242/502] wifi: ath10k: Stop unanswered temperature reads
* [PATCH 6.6 243/502] btrfs: fix fiemap merging compressed extents
* [PATCH 6.6 244/502] bpf: Drop percpu_counter from the htab element count
* [PATCH 6.6 245/502] ptp: vclock: preserve missing hardware timestamps
* [PATCH 6.6 246/502] bpf: Clamp the trace length before the skip test in s=
tackid_init()
* [PATCH 6.6 247/502] bpf: Set a dst for test runs of lwt_in progs
* [PATCH 6.6 248/502] bpf: Dont let lwt_in progs call into IPv6 when it is =
disabled
* [PATCH 6.6 249/502] ASoC: tas2770: Configure transmit clock edge when set=
ting DAI format
* [PATCH 6.6 250/502] ipv6: fix fib6 walker UAF on NLM_F_REPLACE
* [PATCH 6.6 251/502] net: stmmac: take ownership of saved RX state at poll=
 entry
* [PATCH 6.6 252/502] net: stmmac: drop multi-buffer frames in XDP mode
* [PATCH 6.6 253/502] net: stmmac: fix VLAN tag stripping on short and non-=
linear RX frames
* [PATCH 6.6 254/502] net: stmmac: fix XDP RX buffer DMA sync length
* [PATCH 6.6 255/502] vdpa: invalidate DMA mappings before releasing memory
* [PATCH 6.6 256/502] virtio-blk: clamp max_segments to virtqueue ring size
* [PATCH 6.6 257/502] vduse: avoid infinite loop when no affinity CPU is on=
line
* [PATCH 6.6 258/502] wifi: ath12k: dont advertise EHT-MCS15 to firmware un=
less we support it
* [PATCH 6.6 259/502] Bluetooth: L2CAP: Hold incoming data until encryption=
 key size is known
* [PATCH 6.6 260/502] Bluetooth: hci_sync: Copy the LE accept list under hd=
ev->lock
* [PATCH 6.6 261/502] Bluetooth: SMP: Protect link keys during LTK derivati=
on
* [PATCH 6.6 262/502] Bluetooth: SMP: Protect LTK encryption with RCU
* [PATCH 6.6 263/502] Bluetooth: MGMT: Fix discovery stuck after a failed S=
top Discovery
* [PATCH 6.6 264/502] vhost-scsi: Allocate T10 PI structs only when enabled
* [PATCH 6.6 265/502] vhost-scsi: Stop duplicating se_cmd fields
* [PATCH 6.6 266/502] vhost-scsi: do not count PI bytes in the data length
* [PATCH 6.6 267/502] virtio_ring: use shadow flags when detaching split de=
scriptors
* [PATCH 6.6 268/502] blk-mq: reset queue state on scheduler teardown
* [PATCH 6.6 269/502] block: report the correct discard alignment in sysfs
* [PATCH 6.6 270/502] virtio_blk: freeze the virtqueue layout at probe time
* [PATCH 6.6 271/502] can: dev: can_tdc_fill_info(): dont read automatic TD=
CV if interface is down
* [PATCH 6.6 272/502] ipmr, ip6mr: queue netlink route queries out of band
* [PATCH 6.6 273/502] nvme-loop: delete the controller if a reset fails
* [PATCH 6.6 274/502] nvmet-auth: keep the old keys if the new ones fail
* [PATCH 6.6 275/502] ASoC: rockchip_i2s: select REGMAP_MMIO
* [PATCH 6.6 276/502] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
* [PATCH 6.6 277/502] ASoC: rockchip_pdm: select REGMAP_MMIO
* [PATCH 6.6 278/502] ASoC: rockchip_spdif: select REGMAP_MMIO
* [PATCH 6.6 279/502] ipv6: Flush rt->from in rt6_uncached_list_flush_dev()=
.
* [PATCH 6.6 280/502] tcp: ipv6: do not read ireq->pktopts from tcp_v6_send=
_synack()
* [PATCH 6.6 281/502] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP =
OmniBook 7
* [PATCH 6.6 282/502] bonding: fix missing down path on speed/duplex failur=
e after FAIL->UP
* [PATCH 6.6 283/502] net: stmmac: set XDP metadata length on the page_pool=
 RX path
* [PATCH 6.6 284/502] netfilter: nft_set_rbtree: check catchall_sync return=
 before queue_done
* [PATCH 6.6 285/502] gpio: regmap: free the irqchip if adding the irq doma=
in fails
* [PATCH 6.6 286/502] libfs: end offset readdir at positions past DIR_OFFSE=
T_EOD
* [PATCH 6.6 287/502] iov_iter: take an unsigned long segment count in impo=
rt_iovec()
* [PATCH 6.6 288/502] fs: reject negative offsets for SEEK_DATA and SEEK_HO=
LE in default_llseek()
* [PATCH 6.6 289/502] sched/deadline: Fix this_bw on class change of a dyin=
g task
* [PATCH 6.6 290/502] perf: Fix racy update of cpc->hrtimer_interval
* [PATCH 6.6 291/502] gpiolib: fix GPIO descriptor leak in gpiod_get_array(=
)
* [PATCH 6.6 292/502] gpiolib: fix fast-path cancellation in gpiod_get_arra=
y()
* [PATCH 6.6 293/502] btrfs: zoned: only change active zone counter on succ=
essful (de)activation
* [PATCH 6.6 294/502] btrfs: zoned: fix possible UAF in wait_eb_writebacks(=
)
* [PATCH 6.6 295/502] btrfs: zoned: dont wait for ordered extents in do_zon=
e_finish()
* [PATCH 6.6 296/502] btrfs: zstd: prevent leak of workspace below maximum =
level
* [PATCH 6.6 297/502] tcp: rate limit receive queue collapsing
* [PATCH 6.6 298/502] net: skbuff: preserve fclone lifetime when freeing st=
olen heads
* [PATCH 6.6 299/502] i40e: xsk: fix xsk_buff_add_frag() error handling in =
Rx
* [PATCH 6.6 300/502] ice: xsk: fix leaking Rx buffers in multi-buffer path
* [PATCH 6.6 301/502] ice: xsk: do not free in-flight frags on XDP_TX compl=
etion
* [PATCH 6.6 302/502] ice: xsk: free stashed Rx frame when cleaning the rin=
g
* [PATCH 6.6 303/502] af_unix: Convert unsigned long to u64 for GC.
* [PATCH 6.6 304/502] net/mlx5: Bridge, fix bogus MDB offload errors
* [PATCH 6.6 305/502] wifi: mac80211: abort chanswitch when leaving an IBSS
* [PATCH 6.6 306/502] net: mana: fix XDP_REDIRECT of pre-allocated RX buffe=
rs
* [PATCH 6.6 307/502] cgroup/cpuset: Protect current->mems_allowed read in =
cpuset_fork()
* [PATCH 6.6 308/502] NFSv4: remember that the server may send CB_NOTIFY_LO=
CK
* [PATCH 6.6 309/502] net: Segment CHECKSUM_UNNECESSARY GSO skbs other than=
 fraglist
* [PATCH 6.6 310/502] net: skbuff: uncharge trimmed zerocopy frags on error
* [PATCH 6.6 311/502] net/mlx5e: Release IPsec root table reference on RX s=
etup failure
* [PATCH 6.6 312/502] net/mlx5e: Serialize ipsec encap reservations with es=
witch operations
* [PATCH 6.6 313/502] net/mlx5e: Fix ipsec core device access during profil=
e changes
* [PATCH 6.6 314/502] net/mlx5e: Block E-Switch mode changes during IPsec p=
olicy creation
* [PATCH 6.6 315/502] net/mlx5e: Block E-Switch mode changes during IPsec s=
tate creation
* [PATCH 6.6 316/502] tcp: do not resurrect a former listener with SO_ATTAC=
H_REUSEPORT_[CE]BPF
* [PATCH 6.6 317/502] tcp: Clear DEFER_CONNECT before tcp_connect() and in =
tcp_abort().
* [PATCH 6.6 318/502] net/mlx5e: Fix false WARN_ON_ONCE in flow steering cl=
eanup on RX init failure
* [PATCH 6.6 319/502] tls: Break the connection after a burst of empty data=
 records
* [PATCH 6.6 320/502] tls: Consume empty data records in tls_sw_splice_read=
()
* [PATCH 6.6 321/502] ALSA: hda/realtek: Fix the Dell XPS 8940 headset micr=
ophone
* [PATCH 6.6 322/502] selftests/ftrace: Add missing spaces after ! in probe=
 syntax tests
* [PATCH 6.6 323/502] kprobes: Fix double free and NULL deref in unregister=
_kretprobes()
* [PATCH 6.6 324/502] btrfs: fix bio counter and bioc leak when async check=
summing fails
* [PATCH 6.6 325/502] net: gro: avoid parsing headers from shared fragments
* [PATCH 6.6 326/502] net: gro: invalidate frag0 after a pull
* [PATCH 6.6 327/502] arm64: errata: Extend the workaround for broken AMEVC=
NTR01 counter
* [PATCH 6.6 328/502] cpufreq: Force passing target frequency to driver dur=
ing resume
* [PATCH 6.6 329/502] spi: tegra210-quad: Unmap DMA buffers on transfer tim=
eout
* [PATCH 6.6 330/502] smb: client: dont write back through O_DIRECT handles
* [PATCH 6.6 331/502] dm: Reject table setup after queue or disk teardown
* [PATCH 6.6 332/502] mei: me: add ice lake point LP iTouch DID
* [PATCH 6.6 333/502] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_=
noprof()
* [PATCH 6.6 334/502] mm/page_alloc: apply per-task GFP context in bulk all=
ocator
* [PATCH 6.6 335/502] NFSv4: wake blocking lock waiters when a delegated lo=
ck is released
* [PATCH 6.6 336/502] btrfs: fix the fsverity callback where unexpected ran=
ge is verified
* [PATCH 6.6 337/502] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT ra=
tionale
* [PATCH 6.6 338/502] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only =
on arm64
* [PATCH 6.6 339/502] scsi: lpfc: Fix race conditions in ELS retry handling
* [PATCH 6.6 340/502] Bluetooth: hci_sync: Lock the lookup in hci_disable_e=
xt_adv_instance_sync()
* [PATCH 6.6 341/502] s390/cert_store: Hold keyring->sem while reading the =
keyring
* [PATCH 6.6 342/502] s390/cert_store: Fix return code handling in invalida=
te_keyring_keys()
* [PATCH 6.6 343/502] s390/cert_store: Fix potential use-after-free in inva=
lidate_keyring_keys()
* [PATCH 6.6 344/502] s390/cert_store: Unlink before invalidate in invalida=
te_keyring_keys()
* [PATCH 6.6 345/502] Bluetooth: MGMT: Fix use-after-free in mgmt_powering_=
down()
* [PATCH 6.6 346/502] Bluetooth: hci_debugfs: Fix racy toggling of debugfs =
controlled flags
* [PATCH 6.6 347/502] Bluetooth: hci_sync: Fix remaining advertising instan=
ce UAFs
* [PATCH 6.6 348/502] scsi: pm8001: Offset hardware queue index for MSI-X p=
re-vector
* [PATCH 6.6 349/502] net/mlx5e: SHAMPO: Do not merge packets with differen=
t kTLS RX state
* [PATCH 6.6 350/502] af_packet: avoid waiting for TPACKET_V3 copies at ret=
irement
* [PATCH 6.6 351/502] net: clear skb->mac_len in skb_unset_mac_header()
* [PATCH 6.6 352/502] scsi: ufs-mediatek: Use devm_regulator_get() for the =
va09 regulator
* [PATCH 6.6 353/502] tun: complete the zerocopy buffer of packets consumed=
 by XDP
* [PATCH 6.6 354/502] s390/cert_store: Allocate keyring with link restricti=
on
* [PATCH 6.6 355/502] btrfs: send: fix missing hole punching during increme=
ntal send
* [PATCH 6.6 356/502] ASoC: fsl_asrc_dma: release DMA channels on repeated =
hw_params
* [PATCH 6.6 357/502] btrfs: remove devid kobject when deleting a missing d=
evice
* [PATCH 6.6 358/502] btrfs: fix race between concurrent sync direct IO wri=
tes
* [PATCH 6.6 359/502] btrfs: zstd: fix UAF due to race between putting work=
space and reclaim
* [PATCH 6.6 360/502] btrfs: fiemap: deal with inline extent in fiemap_find=
_last_extent_offset()
* [PATCH 6.6 361/502] btrfs: fix double release of space when cloning compr=
essed inline extent
* [PATCH 6.6 362/502] x86/efi: skip memattr table on kexec boot
* [PATCH 6.6 363/502] x86/efi: Disregard the INITRD and MEMATTR config tabl=
es after kexec
* [PATCH 6.6 364/502] efi/tpm: Allocate the event log from EFI loader data =
again
* [PATCH 6.6 365/502] workqueue: Skip redundant unbound updates during CPU =
bringup
* [PATCH 6.6 366/502] net: dsa: b53: b53_arl_read{,25}(): use the entry for=
 comparision
* [PATCH 6.6 367/502] net: dsa: b53: clear stale state when creating an ARL=
 entry
* [PATCH 6.6 368/502] net: dsa: b53: fix mirror destination and source stat=
e tracking
* [PATCH 6.6 369/502] net: bcmasp: avoid refcount drain on probe
* [PATCH 6.6 370/502] tun: bound the NAPI receive queue
* [PATCH 6.6 371/502] bpf: Save irq flags on the stack when freeing a list =
head or rb root
* [PATCH 6.6 372/502] gpiolib: fix inverted trace values in gpiod_get_array=
_value()
* [PATCH 6.6 373/502] net: dsa: felix: fix NULL pointer dereference in feli=
x_port_enable()
* [PATCH 6.6 374/502] bpf: Check that an extension fits the hook of its tar=
get
* [PATCH 6.6 375/502] bpf: Take the attach type of the target for tail call=
s of an extension
* [PATCH 6.6 376/502] bpf: Reserve cookie and ip in the trampoline for tail=
 calls
* [PATCH 6.6 377/502] bpf: Check the attach type when a cgroup link gets an=
other program
* [PATCH 6.6 378/502] bpf: Give syscall programs without CAP_PERFMON the ba=
se helpers only
* [PATCH 6.6 379/502] bpf: Limit reads of variables of the kernel
* [PATCH 6.6 380/502] bpf: Require CAP_PERFMON to read pinned maps with spe=
cial fields
* [PATCH 6.6 381/502] bpf: Require CAP_PERFMON for the dump of all storages=
 of sockets
* [PATCH 6.6 382/502] bpf: Fix slices behind the end of an XDP packet
* [PATCH 6.6 383/502] bpf: Take a neighbour of the L3 master in bpf_redirec=
t_neigh()
* [PATCH 6.6 384/502] bpf, sockmap: Keep the parser and sk_data_ready in sy=
nc
* [PATCH 6.6 385/502] tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY=
 append
* [PATCH 6.6 386/502] perf: Fix sigtrap for software events
* [PATCH 6.6 387/502] block: fix BLKSECDISCARD zero-length range causing pa=
ge cache invalidation
* [PATCH 6.6 388/502] drm/i915/psr: Re-arm PSR after flush
* [PATCH 6.6 389/502] drm/i915/psr: Clear CFF state on flip flush
* [PATCH 6.6 390/502] drm/amdgpu: release the IMU firmware with the other G=
FX microcode
* [PATCH 6.6 391/502] drm/amdgpu: unwind module init on failure
* [PATCH 6.6 392/502] drm/amdkfd: Fix partial migrate issue
* [PATCH 6.6 393/502] drm/amdkfd: Dont reuse a VRAM page that is still refe=
renced
* [PATCH 6.6 394/502] drm/amdkfd: keep the DMA addresses of a range intact =
if splitting fails
* [PATCH 6.6 395/502] drm/amdkfd: wait for the queue quiesce in concurrent =
SVM evictions
* [PATCH 6.6 396/502] drm/vc4: Look up the async page flip fence before com=
mitting the flip
* [PATCH 6.6 397/502] fuse: clear the old EOF tail before writeback-cache w=
rites
* [PATCH 6.6 398/502] hwmon: (dell-smm) Reject a fan_max that the BIOS cann=
ot take
* [PATCH 6.6 399/502] Input: xpad - add GameSir G7 Pro support
* [PATCH 6.6 400/502] Input: xpad.c - add support for Hyperkin Xenon, Hori =
Taiko Controller DX, and 8BitDo M30
* [PATCH 6.6 401/502] maple_tree: fix rcu reader NULL dereference after the=
 tree is emptied
* [PATCH 6.6 402/502] maple_tree: update internal warning and bug_on code
* [PATCH 6.6 403/502] mm/memfd: handle GUP pins more reliably when write-se=
aling
* [PATCH 6.6 404/502] mm/mmu_gather: flush pending references early before =
the folio limit
* [PATCH 6.6 405/502] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when wr=
ite_end fails
* [PATCH 6.6 406/502] userfaultfd: clear uffd state in child PTEs if uffd i=
s released during fork
* [PATCH 6.6 407/502] nvmet: zero the entire Get Log Page transfer buffer
* [PATCH 6.6 408/502] scsi: ufs: bsg: Abort ufs_bsg_request() when runtime =
resume fails
* [PATCH 6.6 409/502] scsi: ufs: hwmon, debugfs: Propagate runtime PM resum=
e errors
* [PATCH 6.6 410/502] scsi: ufs: sysfs: Propagate runtime PM resume errors
* [PATCH 6.6 411/502] ALSA: usb-audio: Dont queue playback URBs after stop
* [PATCH 6.6 412/502] ALSA: timer: Protect the slave instance flags with th=
e timer lock
* [PATCH 6.6 413/502] ipvs: fix problems during connection deletion
* [PATCH 6.6 414/502] ipvs: avoid stack overflow from recursive connection =
expiration
* [PATCH 6.6 415/502] Revert "selftests/bpf: Update tests for new ct zone o=
pts for nf_conntrack kfuncs"
* [PATCH 6.6 416/502] Input: elan_i2c - release firmware on the too-small e=
rror path
* [PATCH 6.6 417/502] pinctrl: provide new GPIO-to-pinctrl glue helpers
* [PATCH 6.6 418/502] usb: gadget: f_tcm: Track BOT command kref
* [PATCH 6.6 419/502] xfrm: hold net_device reference under RCU in bundle c=
reation
* [PATCH 6.6 420/502] HID: logitech-hidpp: Check bounds when deleting force=
-feedback effects
* [PATCH 6.6 421/502] net/ipv6: Drop HBH for BIG TCP on TX side
* [PATCH 6.6 422/502] net/ipv6: Drop HBH for BIG TCP on RX side
* [PATCH 6.6 423/502] net/ipv6: Remove jumbo_remove step from TX path
* [PATCH 6.6 424/502] net/mlx5e: Remove jumbo_remove step from TX path
* [PATCH 6.6 425/502] net/mlx4: Remove jumbo_remove step from TX path
* [PATCH 6.6 426/502] ice: Remove jumbo_remove step from TX path
* [PATCH 6.6 427/502] bnxt_en: Remove jumbo_remove step from TX path
* [PATCH 6.6 428/502] gve: Remove jumbo_remove step from TX path
* [PATCH 6.6 429/502] net/ipv6: Remove HBH helpers
* [PATCH 6.6 430/502] Revert "ACPI: PM: Avoid initializing power management=
 for absent devices"
* [PATCH 6.6 431/502] Revert "ACPI: scan: Stop calling acpi_bus_init_power(=
) early"
* [PATCH 6.6 432/502] kbuild: refactor cc-option-yn, cc-disable-warning, ru=
st-option-yn macros
* [PATCH 6.6 433/502] Make cc-option work correctly for the -Wno-xyzzy patt=
ern
* [PATCH 6.6 434/502] gve: Fix race between stats query and queue reconfig
* [PATCH 6.6 435/502] gve: Fix backward stats when interface goes down or c=
onfiguration is adjusted
* [PATCH 6.6 436/502] gve: Fix link flap after ethtool ops
* [PATCH 6.6 437/502] net: starfire: fix ioaddr sign-extension causing iore=
map() failure
* [PATCH 6.6 438/502] NFSD: Retransmit callbacks after client reconnects
* [PATCH 6.6 439/502] nfsd: prepare nfsd4_cb_sequence_done() for error hand=
ling rework
* [PATCH 6.6 440/502] nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_=
done()
* [PATCH 6.6 441/502] nfsd: only check RPC_SIGNALLED() when restarting rpc_=
task
* [PATCH 6.6 442/502] nfsd: prevent callback tasks running concurrently
* [PATCH 6.6 443/502] nfsd: move cb_need_restart flag into cb_flags
* [PATCH 6.6 444/502] nfsd: RCU-protect cl_cb_session to fix use-after-free=
 on session teardown
* [PATCH 6.6 445/502] nfsd: clear CALLBACK_RUNNING on failed delegation rec=
all queue
* [PATCH 6.6 446/502] xen/events: take xenbus device reference for events
* [PATCH 6.6 447/502] xen/blkback: avoid freeing xenbus-device before end o=
f use
* [PATCH 6.6 448/502] xen/pciback: fix config space access validation
* [PATCH 6.6 449/502] xen-netback: serialise multicast filter list updates =
across queues
* [PATCH 6.6 450/502] xen-netback: reset the hash configuration when the co=
ntrol ring goes away
* [PATCH 6.6 451/502] xen-netfront: unregister the XDP rxq before destroyin=
g its page_pool
* [PATCH 6.6 452/502] tracing: Fix crash on lseek of recursed_functions fil=
e in WRONLY mode
* [PATCH 6.6 453/502] tracing/histograms: Reject non-string fields for synt=
hetic string fields
* [PATCH 6.6 454/502] tracing/filters: Fix glob matching on zero size strin=
g fields
* [PATCH 6.6 455/502] scsi: target: core: Disable protection processing for=
 zero-block transfers
* [PATCH 6.6 456/502] usb: storage: shuttle_usbat: set the ATA sector size =
at device init
* [PATCH 6.6 457/502] cgroup: Fix divide error on long fractions in cgroup_=
parse_float()
* [PATCH 6.6 458/502] xfrm: esp: reset outer TCP GSO metadata on espintcp i=
nput
* [PATCH 6.6 459/502] netfilter: xt_IDLETIMER: restrict to init_net
* [PATCH 6.6 460/502] netfilter: conntrack: wait for RCU readers before fre=
eing the hash
* [PATCH 6.6 461/502] netfilter: conntrack: skip unconfirmed entries in /pr=
oc/net/nf_conntrack
* [PATCH 6.6 462/502] netfilter: conntrack: prevent helper extension reloca=
tion
* [PATCH 6.6 463/502] netfilter: bridge: detach conntrack template on inval=
id IP frames
* [PATCH 6.6 464/502] xfrm: check inner family via skb_dst for small_ipv6 D=
F clearing
* [PATCH 6.6 465/502] xfrm/compat: pass on the translated length of a socke=
t policy
* [PATCH 6.6 466/502] selinux: reject a 65535-byte xfrm context that ctx_le=
n cannot hold
* [PATCH 6.6 467/502] x86/CPU: Fix FPDSS on Hygon
* [PATCH 6.6 468/502] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE =
reads
* [PATCH 6.6 469/502] vsock/bpf: release sock lock while waiting for data i=
n recvmsg
* [PATCH 6.6 470/502] mptcp: clear inet_opt in the child of an IPv6 listene=
r
* [PATCH 6.6 471/502] mptcp: do not use a raised snd_wnd for the send windo=
w
* [PATCH 6.6 472/502] mptcp: dont send a FIN before the pending data on fal=
lback
* [PATCH 6.6 473/502] mptcp: drain the queues of a listen() that fails
* [PATCH 6.6 474/502] mptcp: fix dummy mapping of overlapping segments
* [PATCH 6.6 475/502] mptcp: initialize drop_req in subflow_init_req()
* [PATCH 6.6 476/502] mptcp: push pending data after a sendmsg copy fault
* [PATCH 6.6 477/502] mptcp: use sk instead of casting msk in check_fully_e=
stablished()
* [PATCH 6.6 478/502] watchdog: npcm: Enable clock before checking running =
state in probe
* [PATCH 6.6 479/502] watchdog: sbsa: Evaluate MediaTek WS0 workaround afte=
r IRQ fallback
* [PATCH 6.6 480/502] watchdog: sp805: re-enable the clock in the restart h=
andler
* [PATCH 6.6 481/502] parisc: Let RCU watch interrupts taken from idle
* [PATCH 6.6 482/502] dt-bindings: watchdog: arm,sp805: reference the Prime=
Cell binding
* [PATCH 6.6 483/502] pmdomain: rockchip: Only put clocks that have been su=
ccessfully obtained
* [PATCH 6.6 484/502] usb: gadget: u_ether: Fix NULL pointer deref in debug=
 logging
* [PATCH 6.6 485/502] usb: dwc2: gadget: fix off-by-one in ep_from_windex b=
ounds check
* [PATCH 6.6 486/502] usb: gadget: u_ether: Protect dev->gadget access with=
 dev->lock
* [PATCH 6.6 487/502] usb: gadget: pch_udc: dont call pch_udc_remove() from=
 the probe error path
* [PATCH 6.6 488/502] USB: gadget: Fix UAF in gadgetfs_fill_super()
* [PATCH 6.6 489/502] usb: cdns3: imx: fix kernel panic on remove due to kf=
ree of static platform_data
* [PATCH 6.6 490/502] usb-storage: add usb_stor_bulk_transfer_buf_timeout()
* [PATCH 6.6 491/502] usb-storage: ene_ub6250: dont let the card-type probe=
 hang forever
* [PATCH 6.6 492/502] usb-storage: onetouch: Fix potential use-after-free o=
n input failure
* [PATCH 6.6 493/502] usb: dwc2: wa for isoc packet tx fifo flush at period=
ic frame boundary
* [PATCH 6.6 494/502] usb: dwc2: wait for the TT clear in endpoint_disable
* [PATCH 6.6 495/502] usb: dwc3-am62: shut down refclk on remove
* [PATCH 6.6 496/502] usb: gadget: bdc: the resume callback is optional
* [PATCH 6.6 497/502] usb: gadget: snps_udc_plat: lock out the interrupt
* [PATCH 6.6 498/502] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
* [PATCH 6.6 499/502] usb: isp1760: wait for the TT clear in endpoint_disab=
le
* [PATCH 6.6 500/502] usb: renesas_usbhs: link URBs with interrupts disable=
d
* [PATCH 6.6 501/502] usb: typec: anx7411: zero on-stack alt mode descripto=
rs
* [PATCH 6.6 502/502] Revert "USB: cdc-acm: refuse writes after disconnect"

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/c9fcabc6-2d55-46da-91ae-6cc237095ecc

***

kernel build error

tree:      stable
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/=
linux-stable.git
base:      5988c32aec6c8c13172e7cbec889a6f68e1baf6c
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/7ecbd4e6-3c76-45ad-9256-36bc964052d=
7/config

fs/nfs/nfs4proc.c:7110:30: error: variable has incomplete type 'struct cb_n=
otify_lock_args'
fs/nfs/nfs4proc.c:7114:19: error: no member named 'cl_lock_waitq' in 'struc=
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

