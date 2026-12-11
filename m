Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011127;
	b=c6SSoKfcNOxOLpdNS7iG5AvRyrjv090mxjMTbZbQiUrJxl7TuzYzl56fikrVSVSApgjZ
	 zUZLpMbnGRBY1s+mz3F2bbm+0uAWIa/jnq+XvKqJajy23H0x6McSiPpSIGZmLnaxS68Y8
	 Sn3edBuXHoIZAzAhmBPnpnoDNDtJq0R1a0kLr0lBpb7QHH3FJdbShHEOzisnDAj7VCjAM
	 IOf7YYQ8PsYy+xEPBxiYqBviHaY4/BTZAtDuawnkHCxh+jla1/LmwpRn/8PO4De7vaYmv
	 VF9i6Ho6ZPkl6HoTTx6cEICEj6J3Eoopxf7LGzJp9+DB3s2XWx5DJBupT+eGiY4TATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011127;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MYJ/bN7wIcfMvw8m1gKENJu0CY7j7raOgpZXSQB7nuE=;
	b=L2NaSpC9Q+BTjMCH831x3QAD0ZmvKle8EwNFQ1J030II0UZUPrmn8fMSnRtSJGceTydM
	 sMj6W0KxSF6EbaXLe4l1c1dsRV1n0uAhwuVo/Ew4b8Nj4l96EQN9su3N2oIcotzqS/L/a
	 6WTS1akJNR+WhH9NbB/XCm+iZR0PyG4y4V3oKir7sLjdGP3iLkXLe+AetlO98XyRJabS1
	 p2eEXjWebHwv+W2RGGH61WuVslTHXZXzPvBDp0WaUNN2AgeijyccxF2h7iTEaP8bobRY8
	 MWZ7EPiVl76D5+u33bReihoUNnBpTLj8AibzDJ4zkXyc3k6PsEEu5ygOJbK6dj3Anfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDB6606A325
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86445b6e293so1253952a34.2
        for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 09:45:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011125; x=1797615925;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYJ/bN7wIcfMvw8m1gKENJu0CY7j7raOgpZXSQB7nuE=;
        b=qnKyUtaWdncuEn/M+R5e/3JZ/IezN7FN/ppUF+T8ni5G3fgLfLl49fStjUIfoo/aA9
         UwXULWwnDDUPaK9sLL3unXlM+ZhsMNk46UNJydq6V6r55vW+XF7/tOckz5ZIfqFYEuXN
         p/Zq8QzfIDlQgbz/kXpzE4bmtd+M/ppFpAOhF6dnH0IKVEEhToqCjvDzEYha8b7I+T39
         bbxfjYC4yrT/1UVYRaFpNfy/ow02rfjc8LNLf7OXYT9+rR72rOHzVCRTGgMxnl8vcrPs
         DXAy/47Lw120njRV/tIlvQP+yJV25McRLqwqXHTwXbYTKLD2PeGuznwnS7KJCEyJ7h2L
         k6iA==
X-Gm-Message-State: AB4q+uEh1U5YS+EjoRbQ1xRT4hvlpr+/63mYxBd8+P48syWfPOhQb4Qy
	ryAvTYM8v6Zsvk1XCkoGm3CBUCqzWv6PmY+n5MH7qbl6EM4I54UJwljkRgwy/2twAsGuSIakCL9
	eUs3NITF9iHA3cwmCfFBJ3y9JXEODSTlajJkYZdyfgcveJbOCeFMuqa1Gcp8=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508e:b0:4b9:e65b:8c2c with SMTP id
 5614622812f47-57fc60ae4ffmr4270322b6e.26.1797011125080; Fri, 11 Dec 2026
 09:45:25 -0800 (PST)
Date: Fri, 11 Dec 2026 09:45:25 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c36b5.52e61036.2cb50a.0007.GAE@google.com>
Subject: [moderation/CI] Re: 6.1.195-rc1 review
From: syzbot ci <syzbot+cib51b0f7248abfa1d@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] 6.1.195-rc1 review
https://lore.kernel.org/all/20261210134019.829754986@linuxfoundation.org
* [PATCH 6.1 001/443] nvme: reject invalid reconnect_delay sysfs values
* [PATCH 6.1 002/443] drm/amdgpu: clear the entire mapping when partially u=
nmapping
* [PATCH 6.1 003/443] nvmet-auth: store the DH-CHAP key offset instead of h=
ardcoding it
* [PATCH 6.1 004/443] gve: fix RX page refcount overflow from INT_MAX pagec=
nt_bias
* [PATCH 6.1 005/443] drm/amd/display: Hold the VRR vblank reference only o=
n active CRTCs
* [PATCH 6.1 006/443] nvmet: lock config semaphore when accessing DH-HMAC-C=
HAP key
* [PATCH 6.1 007/443] arm64: avoid executing padding bytes during kexec / h=
ibernation
* [PATCH 6.1 008/443] arm64: kexec: use a typed entry to fix kCFI oops
* [PATCH 6.1 009/443] ASoC: qcom: audioreach: use a 32-bit container for S2=
4_LE PCM
* [PATCH 6.1 010/443] cpufreq: Consolidate some code in cpufreq_online()
* [PATCH 6.1 011/443] cpufreq: Split cpufreq_online()
* [PATCH 6.1 012/443] cpufreq: Add and use cpufreq policy locking guards
* [PATCH 6.1 013/443] cpufreq: Skip inactive policies in cpufreq_driver_tar=
get()
* [PATCH 6.1 014/443] drm/vc4: Hold a runtime PM reference while allocating=
 the binner BO
* [PATCH 6.1 015/443] dma: swiotlb: Round restricted DMA pool size down to =
IO_TLB_SEGSIZE
* [PATCH 6.1 016/443] dma-pool: remove a __maybe_unused label in atomic_poo=
l_expand
* [PATCH 6.1 017/443] dma-pool: fix page leak in atomic_pool_expand() clean=
up
* [PATCH 6.1 018/443] dma-pool: release CMA pages on atomic_pool_expand() e=
rror path
* [PATCH 6.1 019/443] fbcon: Avoid cancel_delayed_work_sync() in atomic con=
text
* [PATCH 6.1 020/443] fgraph: Allocate shadow stacks inline with GFP_NOWAIT
* [PATCH 6.1 021/443] gpio: mlxbf2: Disable interrupts around the chip lock=
 in direction ops
* [PATCH 6.1 022/443] drm/syncobj: Limit the number of handles and use kvma=
lloc for user-sized arrays
* [PATCH 6.1 023/443] drm/amd/display: Keep FreeSync flip timing across pla=
ne resets
* [PATCH 6.1 024/443] drm/vc4: Drop BO usecnt before releasing the old FB
* [PATCH 6.1 025/443] drm/vmwgfx: Fix frame-size warning in vmw_mksstat_add=
_ioctl
* [PATCH 6.1 026/443] drm/vmwgfx: bound MKSSTAT lengths before rounding to =
pages
* [PATCH 6.1 027/443] drm/vmwgfx: validate backup buffer size in command bu=
ffer processing
* [PATCH 6.1 028/443] drm/vmwgfx: close TOCTOU on guest_memory_bo in surfac=
e reference ioctl
* [PATCH 6.1 029/443] i40e: fix freeing of TX rings on RX allocation failur=
e
* [PATCH 6.1 030/443] i40e: avoid resetting BQL state when freeing temporar=
y Tx rings in set_ringparam
* [PATCH 6.1 031/443] riscv: Fix SR_SUM leakage across context switches
* [PATCH 6.1 032/443] virtiofs: fix use-after-free of fs->tag on device rem=
oval
* [PATCH 6.1 033/443] tracing/filters: Dynamically allocate filter_pred.reg=
ex
* [PATCH 6.1 034/443] tracing/filters: Treat zero-length dynamic strings as=
 empty
* [PATCH 6.1 035/443] drm/vmwgfx: log MOB limits outside the manager spinlo=
ck
* [PATCH 6.1 036/443] KVM: arm64: vgic-its: Stop the VM when handling MOVAL=
L
* [PATCH 6.1 037/443] KVM: arm64: vgic-its: Bound PINTID during ITE table r=
estore
* [PATCH 6.1 038/443] irqchip/gic-v4: Contain VMAPTI vINTID to the expected=
 boundaries
* [PATCH 6.1 039/443] KVM: arm64: vgic-its: Add signal checks in scan_its_t=
able()
* [PATCH 6.1 040/443] KVM: arm64: vgic: Linearise AP list pruning process
* [PATCH 6.1 041/443] smb: client: fail SMB2 responses with a bad signature
* [PATCH 6.1 042/443] smb: client: fix busy dentry and inode on unmount fro=
m late oplock break
* [PATCH 6.1 043/443] mm/khugepaged: dont map folios that are not uptodate =
in MADV_COLLAPSE
* [PATCH 6.1 044/443] libperf cpumap: Add for_each_cpu() that skips the "an=
y CPU" case
* [PATCH 6.1 045/443] perf record: Reject CPU indices equal to the mask siz=
e
* [PATCH 6.1 046/443] RDMA/mlx5: Skip vport context query on FW without ib_=
virt support
* [PATCH 6.1 047/443] selinux: check MAP_SHARED_VALIDATE mappings as shared
* [PATCH 6.1 048/443] scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get(=
) helper
* [PATCH 6.1 049/443] tracing/user_events: Dont free an event that a dynami=
c event still references
* [PATCH 6.1 050/443] tracing: Do not allow user events to add a system nam=
e
* [PATCH 6.1 051/443] tracing: Drop the synthetic event ref when clearing h=
ist triggers
* [PATCH 6.1 052/443] mm: fix shmem THP counters on migration
* [PATCH 6.1 053/443] mm/migrate: move NR_FILE_THPS on cross-node migration
* [PATCH 6.1 054/443] io_uring/net: dont copy msg_name on a recvmsg retry
* [PATCH 6.1 055/443] io_uring/tctx: add separate lock for list of tctxs in=
 ctx
* [PATCH 6.1 056/443] io_uring: free the task context after a grace period
* [PATCH 6.1 057/443] io_uring: free the ring after a grace period
* [PATCH 6.1 058/443] io_uring/filetable: dont install O_PATH files
* [PATCH 6.1 059/443] io_uring: make ctx->timeout_lock a raw spinlock
* [PATCH 6.1 060/443] io_uring/timeout: flush timeouts outside of the timeo=
ut lock
* [PATCH 6.1 061/443] io_uring/cancel: always walk links under timeout_lock
* [PATCH 6.1 062/443] io_uring/net: restore the cmsg buffer on recvmsg retr=
y
* [PATCH 6.1 063/443] ntfs3: fix OOB write in attr_wof_frame_info()
* [PATCH 6.1 064/443] btrfs: fix barrier usage in btrfs_record_root_in_tran=
s()
* [PATCH 6.1 065/443] drm/vc4: Rebuild the V3D interrupt mask on every powe=
r transition
* [PATCH 6.1 066/443] drm/vmwgfx: reserve cursor MOBs before unpinning them
* [PATCH 6.1 067/443] hwmon: (nct6775) Fix target temp and tolerance for NC=
T6106/6116/6126
* [PATCH 6.1 068/443] ipvs: skip cport 0 connections in ip_vs_conn_out_get(=
)
* [PATCH 6.1 069/443] ring-buffer: Do not check si_mem_available() before d=
eferred init completes
* [PATCH 6.1 070/443] riscv: mm: reserve the DTB before scanning reserved m=
emory
* [PATCH 6.1 071/443] nvme: avoid wrapping admin_timeout and io_timeout
* [PATCH 6.1 072/443] smb: client: fix busy dentry on unmount from persiste=
nt handle reopen
* [PATCH 6.1 073/443] tracing/filters: Fix false success return in process_=
system_preds()
* [PATCH 6.1 074/443] tracing/filters: Fix MATCH_END_ONLY regex matching fo=
r fixed-size strings
* [PATCH 6.1 075/443] net: stmmac: drop the rest of the frame when napi_bui=
ld_skb() fails
* [PATCH 6.1 076/443] KEYS: trusted: TEE: Synchronize session lifetime
* [PATCH 6.1 077/443] vhost: reject used ring batches larger than the ring
* [PATCH 6.1 078/443] ntfs3: initialize err in attr_wof_frame_info
* [PATCH 6.1 079/443] Revert "drm/vc4: Rebuild the V3D interrupt mask on ev=
ery power transition"
* [PATCH 6.1 080/443] bootconfig: Avoid out-of-bounds pointer arithmetic in=
 xbc_snprint_cmdline_filter()
* [PATCH 6.1 081/443] bootconfig: Fix xbc_node_compose_key_after() for valu=
e nodes
* [PATCH 6.1 082/443] bootconfig: Fix xbc_verify_tree() to check subkeys of=
 valued keys
* [PATCH 6.1 083/443] bootconfig: Free the initrd memory used by bootconfig
* [PATCH 6.1 084/443] tools/bootconfig: Reject short reads of configuration=
 data
* [PATCH 6.1 085/443] tools/bootconfig: Report initrd append failures
* [PATCH 6.1 086/443] tls: set the copy cursor before cloning plaintext
* [PATCH 6.1 087/443] tipc: restore write readiness when a sockets group go=
es away
* [PATCH 6.1 088/443] tcp: fix shift-out-of-bounds in inet_csk_rto_backoff(=
)
* [PATCH 6.1 089/443] phonet: fix use-after-free in can_respond()
* [PATCH 6.1 090/443] ocfs2: dont free a NULL chunk in ocfs2_local_quota_ad=
d_chunk()
* [PATCH 6.1 091/443] nvmet-fc: clear the DMA address of the fod that faile=
d mapping
* [PATCH 6.1 092/443] nvmet-tcp: reserve connect header digest and align PD=
Us
* [PATCH 6.1 093/443] nvmet: validate the LBA format count of a passthrough=
 namespace
* [PATCH 6.1 094/443] net/x25: inherit the listening sockets security label=
 on accept
* [PATCH 6.1 095/443] net: af_key: fix use-after-free in dump_sp() on polic=
y migrate
* [PATCH 6.1 096/443] net: dsa: mv88e6xxx: do not override PHYIDs on extern=
al MDIO
* [PATCH 6.1 097/443] net: gso: cow head on tcp fraglist fallback to skb_se=
gment
* [PATCH 6.1 098/443] net: openvswitch: make transport checksums writable
* [PATCH 6.1 099/443] net: release netpoll dev_lock when NETDEV_PRE_UP veto=
es an open
* [PATCH 6.1 100/443] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_RE=
USEPORT_BPF
* [PATCH 6.1 101/443] net: zero the tail of ha->addr when allocating addres=
s list entries
* [PATCH 6.1 102/443] net/sched: sch_teql: unshare the header before writin=
g and fix retry strip
* [PATCH 6.1 103/443] net/sched: act_csum: reject over-long packets before =
adding the offset
* [PATCH 6.1 104/443] fork: clear p->mm when copy_process() fails
* [PATCH 6.1 105/443] hugetlbfs: fix integer overflow in fallocate()
* [PATCH 6.1 106/443] USB: cdc-acm: add control line state quirk for Telit =
QCX216 modems
* [PATCH 6.1 107/443] USB: cdc-acm: refuse writes after disconnect
* [PATCH 6.1 108/443] usbip: vudc: free the unlink item if the send fails
* [PATCH 6.1 109/443] usbip: clear actual_length after a failed receive
* [PATCH 6.1 110/443] kernfs: recheck of->released after acquiring the acti=
ve reference
* [PATCH 6.1 111/443] user: dont let a chrooted task join a user namespace
* [PATCH 6.1 112/443] inet: release newly acquired port on inet_csk_listen_=
start() hash error
* [PATCH 6.1 113/443] kcm: reject TLS on attached TCP sockets
* [PATCH 6.1 114/443] l2tp: reject short IPv6 address attributes
* [PATCH 6.1 115/443] Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->ses=
sion dereference
* [PATCH 6.1 116/443] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX=
 D8WGKG
* [PATCH 6.1 117/443] ASoC: nau8822: reprogram PLL after it has been disabl=
ed
* [PATCH 6.1 118/443] futex: Dont check lock_ptr of an unqueued requeue-PI =
waiter
* [PATCH 6.1 119/443] xfrm: serialize SA activation with state deletion
* [PATCH 6.1 120/443] xfrm: keep old state references until migration delet=
ion completes
* [PATCH 6.1 121/443] xfrm: account XFRMA_MARK in xfrm_sa_len()
* [PATCH 6.1 122/443] xfrm: replay: Fix late packet handling with ESN crypt=
o offload
* [PATCH 6.1 123/443] tools/virtio/virtio-trace: fix swapped read/write lab=
el in path error
* [PATCH 6.1 124/443] tools/virtio/virtio_test: advance next_reset by reset=
_n, not completed
* [PATCH 6.1 125/443] virtio_console: defer HVC polling out of the virtqueu=
e callback
* [PATCH 6.1 126/443] virtio_balloon: factor out virtballoon_quiesce()
* [PATCH 6.1 127/443] virtio_balloon: drain update works on probe error pat=
hs
* [PATCH 6.1 128/443] mtd: rawnand: samsung: fix pages_per_eraseblock calcu=
lation
* [PATCH 6.1 129/443] nvme-pci: handle the missed doorbell write due to pas=
sthrough req
* [PATCH 6.1 130/443] drm/mediatek: mtk_hdmi: Improve the secure output bit=
 toggle
* [PATCH 6.1 131/443] Bluetooth: hci_sync: Dont make a periodic advertising=
 set connectable
* [PATCH 6.1 132/443] Bluetooth: hci_sync: invoke destroy callbacks outside=
 lock
* [PATCH 6.1 133/443] Bluetooth: hci_sync: Write the default page timeout t=
o the controller
* [PATCH 6.1 134/443] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_=
dev_add()
* [PATCH 6.1 135/443] Bluetooth: RFCOMM: hold port reference during TTY reg=
istration
* [PATCH 6.1 136/443] Bluetooth: RFCOMM: Hold the listener across child unl=
ink
* [PATCH 6.1 137/443] Bluetooth: RFCOMM: Close the socket before transferri=
ng its DLC
* [PATCH 6.1 138/443] Bluetooth: SMP: Check the key size against le_min_key=
_size
* [PATCH 6.1 139/443] pinctrl: meson: meson8: fix I2S pin group names
* [PATCH 6.1 140/443] btrfs: fix anon_dev leak when snapshot creation races=
 with a root read
* [PATCH 6.1 141/443] btrfs: fix double free of anon_dev in btrfs_get_root_=
ref() on -EEXIST
* [PATCH 6.1 142/443] btrfs: tracepoints: fix wrong order when printing ext=
ent map type
* [PATCH 6.1 143/443] ext4: dont use the kiocb after a direct read was queu=
ed
* [PATCH 6.1 144/443] net: marvell: prestera: Fix skb leak on error in pres=
tera_rxtx_xmit()
* [PATCH 6.1 145/443] net/mlx5: E-Switch, Fix offloaded nf flowtable rules =
never being hit
* [PATCH 6.1 146/443] ieee802154: 6lowpan: validate fragment offset against=
 datagram size
* [PATCH 6.1 147/443] tipc: compute the rekeying delay without wrapping
* [PATCH 6.1 148/443] ipv6: reject released nexthop object routes in ip6_ds=
t_check()
* [PATCH 6.1 149/443] net/mlx5: fix a stack over-read in the QP debugfs
* [PATCH 6.1 150/443] tcp: only release congestion control if it has been i=
nitialized
* [PATCH 6.1 151/443] tcp: fix CA module refcount underflow in tcp_v4_syn_r=
ecv_sock()
* [PATCH 6.1 152/443] net/sched: fq_pie: clear memory_usage and flow backlo=
g in fq_pie_reset()
* [PATCH 6.1 153/443] gpio: loongson: Fix potential use-after-free on unbin=
d
* [PATCH 6.1 154/443] gpio: xlp: Unregister the GPIO chip on unbind
* [PATCH 6.1 155/443] net/mlx5e: fix NULL pointer dereference in arfs_creat=
e_groups()
* [PATCH 6.1 156/443] net/ncsi: bound channel walks by a valid Channel Coun=
t
* [PATCH 6.1 157/443] virtio_ring: reject a split ring size that is not a p=
ower of two again
* [PATCH 6.1 158/443] nvmet-fc: put queue ref after FCP IOD cleanup
* [PATCH 6.1 159/443] nvme-tcp: fix use of a released socket in nvme_tcp_po=
ll()
* [PATCH 6.1 160/443] nvme-auth: validate DH value length when reusing a gr=
oup
* [PATCH 6.1 161/443] nvme-fc: initialize result on transport failure
* [PATCH 6.1 162/443] netfilter: nft_synproxy: only handle pure SYN and ACK=
 packets
* [PATCH 6.1 163/443] netfilter: synproxy: fix double tsoff application in =
server ACK TSecr
* [PATCH 6.1 164/443] watchdog: arm_smc_wdt: Set .owner =3D THIS_MODULE in =
watchdog_ops
* [PATCH 6.1 165/443] net: mlx4_en: report the actual RX classification rul=
e count
* [PATCH 6.1 166/443] ALSA: hda/realtek: Restore headset mic COEF and resta=
rt HP JD on init
* [PATCH 6.1 167/443] can: j1939: return 0 instead of user value in j1939_s=
k_setsockopt_flag()
* [PATCH 6.1 168/443] watchdog: ebc-c384_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.1 169/443] watchdog: max77620: Set .owner =3D THIS_MODULE in wat=
chdog_ops
* [PATCH 6.1 170/443] watchdog: meson_gxbb_wdt: Set .owner =3D THIS_MODULE =
in watchdog_ops
* [PATCH 6.1 171/443] tipc: require a NUL-terminated media name
* [PATCH 6.1 172/443] sctp: keep the port of a bound socket when adding an =
address fails
* [PATCH 6.1 173/443] tipc: initialize the whole connect retry delay
* [PATCH 6.1 174/443] xsk: keep the charged page count when pinning a umem =
fails
* [PATCH 6.1 175/443] vlan: drop the promisc/allmulti references on the rea=
l device on delete
* [PATCH 6.1 176/443] tipc: free the tunnel packets when failover tunnellin=
g stops early
* [PATCH 6.1 177/443] tap: do not take consumer_lock in tap_sock_destruct()
* [PATCH 6.1 178/443] net/mlx5: Remove redundant max_sfs check and field fr=
om struct mlx5_sf_dev_table
* [PATCH 6.1 179/443] net/mlx5: Fix left shift overflow calculating sf_bar_=
length
* [PATCH 6.1 180/443] drm/bridge: lt9611uxc: read the flash back in read mo=
de
* [PATCH 6.1 181/443] drm/bridge: lt9611uxc: report a failed firmware updat=
e as a failure
* [PATCH 6.1 182/443] drm/mediatek: dsi: Dont let a signal cut the IRQ wait=
 short
* [PATCH 6.1 183/443] drm/mediatek: dp: Use devm variant of drm_bridge_add(=
)
* [PATCH 6.1 184/443] drm/mediatek: dp: Add .wait_hpd_asserted() for AUX bu=
s
* [PATCH 6.1 185/443] drm/mediatek: dp: Unregister child devices on probe f=
ailure
* [PATCH 6.1 186/443] drm/mediatek: dsi: return tx_len for write transfers =
in mtk_dsi_host_transfer()
* [PATCH 6.1 187/443] tcp: fix spurious RST when SYN_RECV race is lost
* [PATCH 6.1 188/443] ipv6: advance the serial after rebalancing in fib6_if=
up and fib6_ifdown
* [PATCH 6.1 189/443] tcp: set TCP_SYNCNT locklessly
* [PATCH 6.1 190/443] tcp: set TCP_USER_TIMEOUT locklessly
* [PATCH 6.1 191/443] tcp: add tcp_sock_set_maxseg
* [PATCH 6.1 192/443] tcp: annotate data-races around tp->rx_opt.user_mss
* [PATCH 6.1 193/443] bpf: Use the checked TCP header length in the syncook=
ie helpers
* [PATCH 6.1 194/443] tcp_metrics: fix zero snd_cwnd_clamp from a half upda=
ted entry
* [PATCH 6.1 195/443] nvme-hwmon: clamp threshold input before Kelvin conve=
rsion
* [PATCH 6.1 196/443] bpf: Reject raw tracepoint links on coming modules
* [PATCH 6.1 197/443] bpf: Fix stale skb->csum in bpf_redirect_neigh()
* [PATCH 6.1 198/443] 9p: fix kernel-doc warning for enum p9_session_flags
* [PATCH 6.1 199/443] 9p: fall back to the normal open path for non-regular=
 files
* [PATCH 6.1 200/443] wifi: ath10k: Stop unanswered temperature reads
* [PATCH 6.1 201/443] btrfs: fix fiemap merging compressed extents
* [PATCH 6.1 202/443] ptp: vclock: preserve missing hardware timestamps
* [PATCH 6.1 203/443] bpf: Clamp the trace length before the skip test in s=
tackid_init()
* [PATCH 6.1 204/443] bpf: Require prog fd or capability for cgroup detach
* [PATCH 6.1 205/443] bpf, cgroup: Keep the skb network offset signed
* [PATCH 6.1 206/443] bpf: Set a dst for test runs of lwt_in progs
* [PATCH 6.1 207/443] bpf: Dont let lwt_in progs call into IPv6 when it is =
disabled
* [PATCH 6.1 208/443] ASoC: tas2770: Configure transmit clock edge when set=
ting DAI format
* [PATCH 6.1 209/443] ipv6: fix fib6 walker UAF on NLM_F_REPLACE
* [PATCH 6.1 210/443] ata: libata-eh: Retry non-NCQ commands when their sen=
se data asks for it
* [PATCH 6.1 211/443] net: stmmac: take ownership of saved RX state at poll=
 entry
* [PATCH 6.1 212/443] net: stmmac: drop multi-buffer frames in XDP mode
* [PATCH 6.1 213/443] net: stmmac: fix VLAN tag stripping on short and non-=
linear RX frames
* [PATCH 6.1 214/443] net: stmmac: fix XDP RX buffer DMA sync length
* [PATCH 6.1 215/443] vdpa: invalidate DMA mappings before releasing memory
* [PATCH 6.1 216/443] vhost-vdpa: drop the parents vq callback before the c=
all fd is released
* [PATCH 6.1 217/443] virtio-blk: clamp max_segments to virtqueue ring size
* [PATCH 6.1 218/443] Bluetooth: hci_core: Fix queuing rx_work while workqu=
eue is drained
* [PATCH 6.1 219/443] Bluetooth: hci_sync: Copy the LE accept list under hd=
ev->lock
* [PATCH 6.1 220/443] Bluetooth: SMP: Protect link keys during LTK derivati=
on
* [PATCH 6.1 221/443] Bluetooth: SMP: Protect LTK encryption with RCU
* [PATCH 6.1 222/443] Bluetooth: validate retained LE Create CIS command le=
ngth
* [PATCH 6.1 223/443] Bluetooth: validate retained LE Set CIG Parameters co=
mmand length
* [PATCH 6.1 224/443] vhost-scsi: do not count PI bytes in the data length
* [PATCH 6.1 225/443] vhost-vdpa: initialize state before publishing cdev
* [PATCH 6.1 226/443] blk-mq: reset queue state on scheduler teardown
* [PATCH 6.1 227/443] block: report the correct discard alignment in sysfs
* [PATCH 6.1 228/443] virtio_blk: freeze the virtqueue layout at probe time
* [PATCH 6.1 229/443] can: dev: can_tdc_fill_info(): dont read automatic TD=
CV if interface is down
* [PATCH 6.1 230/443] ipmr, ip6mr: queue netlink route queries out of band
* [PATCH 6.1 231/443] nvmet-auth: keep the old keys if the new ones fail
* [PATCH 6.1 232/443] ASoC: rockchip_i2s: select REGMAP_MMIO
* [PATCH 6.1 233/443] ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
* [PATCH 6.1 234/443] ASoC: rockchip_pdm: select REGMAP_MMIO
* [PATCH 6.1 235/443] ASoC: rockchip_spdif: select REGMAP_MMIO
* [PATCH 6.1 236/443] ipv6: Flush rt->from in rt6_uncached_list_flush_dev()=
.
* [PATCH 6.1 237/443] tcp: ipv6: do not read ireq->pktopts from tcp_v6_send=
_synack()
* [PATCH 6.1 238/443] bonding: fix missing down path on speed/duplex failur=
e after FAIL->UP
* [PATCH 6.1 239/443] tcp: initialize send sequence numbers before deferrin=
g TFO
* [PATCH 6.1 240/443] initrd: flush deferred fput() before mounting root
* [PATCH 6.1 241/443] iov_iter: take an unsigned long segment count in impo=
rt_iovec()
* [PATCH 6.1 242/443] fs: reject negative offsets for SEEK_DATA and SEEK_HO=
LE in default_llseek()
* [PATCH 6.1 243/443] sched/deadline: Fix this_bw on class change of a dyin=
g task
* [PATCH 6.1 244/443] perf: Fix racy update of cpc->hrtimer_interval
* [PATCH 6.1 245/443] ata: libata-scsi: do not accept subpage code FFh in M=
ODE SELECT
* [PATCH 6.1 246/443] ata: libata-scsi: fix MODE SELECT field pointer for u=
nsupported subpages
* [PATCH 6.1 247/443] ata: libata-scsi: pass the whole mode page to the MOD=
E SELECT handlers
* [PATCH 6.1 248/443] gpiolib: fix GPIO descriptor leak in gpiod_get_array(=
)
* [PATCH 6.1 249/443] gpiolib: fix fast-path cancellation in gpiod_get_arra=
y()
* [PATCH 6.1 250/443] ASoC: soc-core: copy the DAI link names into the card
* [PATCH 6.1 251/443] btrfs: zoned: fix possible UAF in wait_eb_writebacks(=
)
* [PATCH 6.1 252/443] btrfs: zoned: dont wait for ordered extents in do_zon=
e_finish()
* [PATCH 6.1 253/443] btrfs: zstd: prevent leak of workspace below maximum =
level
* [PATCH 6.1 254/443] ublk: publish a new device by its id only once it is =
set up
* [PATCH 6.1 255/443] net: skbuff: preserve fclone lifetime when freeing st=
olen heads
* [PATCH 6.1 256/443] af_unix: Convert unsigned long to u64 for GC.
* [PATCH 6.1 257/443] ovl: release the upperdir/workdir in-use locks before=
 the umount sync
* [PATCH 6.1 258/443] cgroup/cpuset: Protect current->mems_allowed read in =
cpuset_fork()
* [PATCH 6.1 259/443] NFSv4: remember that the server may send CB_NOTIFY_LO=
CK
* [PATCH 6.1 260/443] net: Segment CHECKSUM_UNNECESSARY GSO skbs other than=
 fraglist
* [PATCH 6.1 261/443] net: skbuff: uncharge trimmed zerocopy frags on error
* [PATCH 6.1 262/443] tcp: do not resurrect a former listener with SO_ATTAC=
H_REUSEPORT_[CE]BPF
* [PATCH 6.1 263/443] tcp: Clear DEFER_CONNECT before tcp_connect() and in =
tcp_abort().
* [PATCH 6.1 264/443] tcp: Drop any segments if DEFER_CONNECT is set.
* [PATCH 6.1 265/443] net/mlx5e: Fix false WARN_ON_ONCE in flow steering cl=
eanup on RX init failure
* [PATCH 6.1 266/443] tls: Break the connection after a burst of empty data=
 records
* [PATCH 6.1 267/443] tls: Consume empty data records in tls_sw_splice_read=
()
* [PATCH 6.1 268/443] KEYS: Expand key->{datalen,quotalen} to unsigned int
* [PATCH 6.1 269/443] ALSA: hda/realtek: Fix the Dell XPS 8940 headset micr=
ophone
* [PATCH 6.1 270/443] kprobes: Fix double free and NULL deref in unregister=
_kretprobes()
* [PATCH 6.1 271/443] mm/mmzone: read each zoneref slot once when filtering=
 by nodemask
* [PATCH 6.1 272/443] net/smc: fix lgr/lnk lifetime vs diag reader race
* [PATCH 6.1 273/443] net/smc: fix link group ownership in handshake abort
* [PATCH 6.1 274/443] arm64: errata: Add Cortex-A715/A720 AMU core counter =
workaround
* [PATCH 6.1 275/443] spi: tegra210-quad: Unmap DMA buffers on transfer tim=
eout
* [PATCH 6.1 276/443] hwmon: (pmbus/mp2975) Get vout fault limits dynamical=
ly
* [PATCH 6.1 277/443] wifi: cfg80211: preserve mesh A-MSDU lengths when add=
ing mesh headers
* [PATCH 6.1 278/443] smb: client: dont block dying tasks waiting for write=
back on fsync
* [PATCH 6.1 279/443] smb: client: fix out-of-bounds read in dfs_parse_targ=
et_referral()
* [PATCH 6.1 280/443] dm: Reject table setup after queue or disk teardown
* [PATCH 6.1 281/443] mei: me: add ice lake point LP iTouch DID
* [PATCH 6.1 282/443] usb: xhci: disable the correct slot on alloc_dev fail=
ure
* [PATCH 6.1 283/443] iio: inv_sensors: prevent timestamps going back in ti=
me in transitions
* [PATCH 6.1 284/443] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_=
noprof()
* [PATCH 6.1 285/443] mm/page_alloc: apply per-task GFP context in bulk all=
ocator
* [PATCH 6.1 286/443] NFS: avoid spurious warning of lost lock that is bein=
g unlocked.
* [PATCH 6.1 287/443] NFSv4: wake blocking lock waiters when a delegated lo=
ck is released
* [PATCH 6.1 288/443] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT ra=
tionale
* [PATCH 6.1 289/443] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only =
on arm64
* [PATCH 6.1 290/443] scsi: lpfc: Fix race conditions in ELS retry handling
* [PATCH 6.1 291/443] scsi: ch: Remove the minor from ch_index_idr after de=
vice_destroy()
* [PATCH 6.1 292/443] Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_C=
REDITS
* [PATCH 6.1 293/443] Bluetooth: SMP: Serialize link key updates from smp_n=
otify_keys()
* [PATCH 6.1 294/443] Bluetooth: hci_event: Validate sent command length in=
 LE Set Ext Adv Enable
* [PATCH 6.1 295/443] Bluetooth: hci_debugfs: Fix racy toggling of debugfs =
controlled flags
* [PATCH 6.1 296/443] Bluetooth: hci_sync: Fix remaining advertising instan=
ce UAFs
* [PATCH 6.1 297/443] scsi: pm8001: Offset hardware queue index for MSI-X p=
re-vector
* [PATCH 6.1 298/443] net/mlx5e: SHAMPO: Do not merge packets with differen=
t kTLS RX state
* [PATCH 6.1 299/443] af_packet: avoid waiting for TPACKET_V3 copies at ret=
irement
* [PATCH 6.1 300/443] net: clear skb->mac_len in skb_unset_mac_header()
* [PATCH 6.1 301/443] scsi: ufs-mediatek: Use devm_regulator_get() for the =
va09 regulator
* [PATCH 6.1 302/443] tun: complete the zerocopy buffer of packets consumed=
 by XDP
* [PATCH 6.1 303/443] btrfs: send: fix missing hole punching during increme=
ntal send
* [PATCH 6.1 304/443] ASoC: fsl_asrc_dma: release DMA channels on repeated =
hw_params
* [PATCH 6.1 305/443] btrfs: remove devid kobject when deleting a missing d=
evice
* [PATCH 6.1 306/443] btrfs: fix race between concurrent sync direct IO wri=
tes
* [PATCH 6.1 307/443] btrfs: zstd: fix UAF due to race between putting work=
space and reclaim
* [PATCH 6.1 308/443] btrfs: fiemap: deal with inline extent in fiemap_find=
_last_extent_offset()
* [PATCH 6.1 309/443] btrfs: fix double release of space when cloning compr=
essed inline extent
* [PATCH 6.1 310/443] btrfs: abort transaction on failure to update inode a=
fter hole punching
* [PATCH 6.1 311/443] efi: xen: Implement memory descriptor lookup based on=
 hypercall
* [PATCH 6.1 312/443] efi: Apply allowlist to EFI configuration tables when=
 running under Xen
* [PATCH 6.1 313/443] x86/efi: skip memattr table on kexec boot
* [PATCH 6.1 314/443] x86/efi: Disregard the INITRD and MEMATTR config tabl=
es after kexec
* [PATCH 6.1 315/443] efi/tpm: Allocate the event log from EFI loader data =
again
* [PATCH 6.1 316/443] net: dsa: b53: move writing ARL entries into their ow=
n functions
* [PATCH 6.1 317/443] net: dsa: b53: clear stale state when creating an ARL=
 entry
* [PATCH 6.1 318/443] net: dsa: b53: fix mirror destination and source stat=
e tracking
* [PATCH 6.1 319/443] ipv4: fix conntrack defrag forwarding after ip_frag_r=
einit()
* [PATCH 6.1 320/443] tun: bound the NAPI receive queue
* [PATCH 6.1 321/443] gpiolib: fix inverted trace values in gpiod_get_array=
_value()
* [PATCH 6.1 322/443] net: dsa: felix: fix NULL pointer dereference in feli=
x_port_enable()
* [PATCH 6.1 323/443] bpf: Check that an extension fits the hook of its tar=
get
* [PATCH 6.1 324/443] bpf: Take the attach type of the target for tail call=
s of an extension
* [PATCH 6.1 325/443] bpf: Reserve cookie and ip in the trampoline for tail=
 calls
* [PATCH 6.1 326/443] bpf: Check the attach type when a cgroup link gets an=
other program
* [PATCH 6.1 327/443] bpf: Give syscall programs without CAP_PERFMON the ba=
se helpers only
* [PATCH 6.1 328/443] bpf: Limit reads of variables of the kernel
* [PATCH 6.1 329/443] io_uring/io-wq: apply the current cpuset to new worke=
rs
* [PATCH 6.1 330/443] xfrm: state: exact mark/mask match for SPI-keyed cont=
rol-plane SA lookups
* [PATCH 6.1 331/443] 9p: do not store the create fid on special files
* [PATCH 6.1 332/443] vdpa_sim: serialize IOTLB updates with dataplane acce=
ss
* [PATCH 6.1 333/443] Bluetooth: L2CAP: Hold incoming data until encryption=
 key size is known
* [PATCH 6.1 334/443] Bluetooth: MGMT: Fix discovery stuck after a failed S=
top Discovery
* [PATCH 6.1 335/443] virtio_ring: use shadow flags when detaching split de=
scriptors
* [PATCH 6.1 336/443] nvme-loop: delete the controller if a reset fails
* [PATCH 6.1 337/443] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP =
OmniBook 7
* [PATCH 6.1 338/443] wifi: mac80211: abort chanswitch when leaving an IBSS
* [PATCH 6.1 339/443] net: gro: invalidate frag0 after a pull
* [PATCH 6.1 340/443] arm64: errata: Extend the workaround for broken AMEVC=
NTR01 counter
* [PATCH 6.1 341/443] smb: client: fix double conversion of DFS path in set=
up_dfs_ref()
* [PATCH 6.1 342/443] smb: client: dont write back through O_DIRECT handles
* [PATCH 6.1 343/443] bpf: Require CAP_PERFMON to read pinned maps with spe=
cial fields
* [PATCH 6.1 344/443] bpf: Require CAP_PERFMON for the dump of all storages=
 of sockets
* [PATCH 6.1 345/443] bpf: Take a neighbour of the L3 master in bpf_redirec=
t_neigh()
* [PATCH 6.1 346/443] bpf, sockmap: Keep the parser and sk_data_ready in sy=
nc
* [PATCH 6.1 347/443] tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY=
 append
* [PATCH 6.1 348/443] perf: Fix sigtrap for software events
* [PATCH 6.1 349/443] block: fix BLKSECDISCARD zero-length range causing pa=
ge cache invalidation
* [PATCH 6.1 350/443] drm/i915/psr: Re-arm PSR after flush
* [PATCH 6.1 351/443] drm/i915/psr: Clear CFF state on flip flush
* [PATCH 6.1 352/443] drm/amdgpu: release the IMU firmware with the other G=
FX microcode
* [PATCH 6.1 353/443] drm/amdgpu: unwind module init on failure
* [PATCH 6.1 354/443] drm/amdkfd: Dont reuse a VRAM page that is still refe=
renced
* [PATCH 6.1 355/443] drm/amdkfd: keep the DMA addresses of a range intact =
if splitting fails
* [PATCH 6.1 356/443] drm/amdkfd: wait for the queue quiesce in concurrent =
SVM evictions
* [PATCH 6.1 357/443] drm/vc4: Look up the async page flip fence before com=
mitting the flip
* [PATCH 6.1 358/443] fuse: clear the old EOF tail before writeback-cache w=
rites
* [PATCH 6.1 359/443] hwmon: (dell-smm) Reject a fan_max that the BIOS cann=
ot take
* [PATCH 6.1 360/443] ipv6: mcast: use skb_set_transport_header_careful() i=
n ipv6_mc_check_exthdrs()
* [PATCH 6.1 361/443] mm/memfd: handle GUP pins more reliably when write-se=
aling
* [PATCH 6.1 362/443] mm/mmu_gather: flush pending references early before =
the folio limit
* [PATCH 6.1 363/443] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when wr=
ite_end fails
* [PATCH 6.1 364/443] sctp: use skb_set_transport_header_careful() in sctp_=
v6_err()
* [PATCH 6.1 365/443] udp: use skb_set_transport_header_careful() in __udp6=
_lib_err_encap()
* [PATCH 6.1 366/443] userfaultfd: clear uffd state in child PTEs if uffd i=
s released during fork
* [PATCH 6.1 367/443] net: openvswitch: use skb_set_transport_header_carefu=
l() in parse_ipv6hdr()
* [PATCH 6.1 368/443] nvmet: zero the entire Get Log Page transfer buffer
* [PATCH 6.1 369/443] scsi: ufs: bsg: Abort ufs_bsg_request() when runtime =
resume fails
* [PATCH 6.1 370/443] scsi: ufs: hwmon, debugfs: Propagate runtime PM resum=
e errors
* [PATCH 6.1 371/443] scsi: ufs: sysfs: Propagate runtime PM resume errors
* [PATCH 6.1 372/443] ALSA: usb-audio: Dont queue playback URBs after stop
* [PATCH 6.1 373/443] ALSA: timer: Protect the slave instance flags with th=
e timer lock
* [PATCH 6.1 374/443] ipvs: fix problems during connection deletion
* [PATCH 6.1 375/443] ipvs: avoid stack overflow from recursive connection =
expiration
* [PATCH 6.1 376/443] Revert "selftests/bpf: Update tests for new ct zone o=
pts for nf_conntrack kfuncs"
* [PATCH 6.1 377/443] Input: elan_i2c - release firmware on the too-small e=
rror path
* [PATCH 6.1 378/443] wifi: mac80211: fix use-after-free when MLO link setu=
p is rolled back
* [PATCH 6.1 379/443] usb: gadget: f_tcm: Track BOT command kref
* [PATCH 6.1 380/443] xfrm: hold net_device reference under RCU in bundle c=
reation
* [PATCH 6.1 381/443] HID: logitech-hidpp: Check bounds when deleting force=
-feedback effects
* [PATCH 6.1 382/443] Revert "ACPI: PM: Avoid initializing power management=
 for absent devices"
* [PATCH 6.1 383/443] Revert "ACPI: scan: Stop calling acpi_bus_init_power(=
) early"
* [PATCH 6.1 384/443] kbuild: refactor cc-option-yn, cc-disable-warning, ru=
st-option-yn macros
* [PATCH 6.1 385/443] Make cc-option work correctly for the -Wno-xyzzy patt=
ern
* [PATCH 6.1 386/443] gve: Fix race between stats query and queue reconfig
* [PATCH 6.1 387/443] gve: Fix backward stats when interface goes down or c=
onfiguration is adjusted
* [PATCH 6.1 388/443] gve: Fix link flap after ethtool ops
* [PATCH 6.1 389/443] net: starfire: fix ioaddr sign-extension causing iore=
map() failure
* [PATCH 6.1 390/443] NFSD: Retransmit callbacks after client reconnects
* [PATCH 6.1 391/443] nfsd: prepare nfsd4_cb_sequence_done() for error hand=
ling rework
* [PATCH 6.1 392/443] nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_=
done()
* [PATCH 6.1 393/443] nfsd: only check RPC_SIGNALLED() when restarting rpc_=
task
* [PATCH 6.1 394/443] nfsd: prevent callback tasks running concurrently
* [PATCH 6.1 395/443] nfsd: move cb_need_restart flag into cb_flags
* [PATCH 6.1 396/443] nfsd: RCU-protect cl_cb_session to fix use-after-free=
 on session teardown
* [PATCH 6.1 397/443] nfsd: clear CALLBACK_RUNNING on failed delegation rec=
all queue
* [PATCH 6.1 398/443] xen/events: take xenbus device reference for events
* [PATCH 6.1 399/443] xen/blkback: avoid freeing xenbus-device before end o=
f use
* [PATCH 6.1 400/443] xen/pciback: fix config space access validation
* [PATCH 6.1 401/443] xen-netback: serialise multicast filter list updates =
across queues
* [PATCH 6.1 402/443] xen-netback: reset the hash configuration when the co=
ntrol ring goes away
* [PATCH 6.1 403/443] xen-netfront: unregister the XDP rxq before destroyin=
g its page_pool
* [PATCH 6.1 404/443] tracing: Fix crash on lseek of recursed_functions fil=
e in WRONLY mode
* [PATCH 6.1 405/443] tracing/histograms: Reject non-string fields for synt=
hetic string fields
* [PATCH 6.1 406/443] tracing/filters: Fix glob matching on zero size strin=
g fields
* [PATCH 6.1 407/443] scsi: target: core: Disable protection processing for=
 zero-block transfers
* [PATCH 6.1 408/443] usb: storage: shuttle_usbat: set the ATA sector size =
at device init
* [PATCH 6.1 409/443] cgroup: Fix divide error on long fractions in cgroup_=
parse_float()
* [PATCH 6.1 410/443] xfrm: esp: reset outer TCP GSO metadata on espintcp i=
nput
* [PATCH 6.1 411/443] netfilter: xt_IDLETIMER: restrict to init_net
* [PATCH 6.1 412/443] netfilter: conntrack: wait for RCU readers before fre=
eing the hash
* [PATCH 6.1 413/443] netfilter: conntrack: skip unconfirmed entries in /pr=
oc/net/nf_conntrack
* [PATCH 6.1 414/443] netfilter: conntrack: prevent helper extension reloca=
tion
* [PATCH 6.1 415/443] xfrm/compat: pass on the translated length of a socke=
t policy
* [PATCH 6.1 416/443] x86/CPU: Fix FPDSS on Hygon
* [PATCH 6.1 417/443] mptcp: clear inet_opt in the child of an IPv6 listene=
r
* [PATCH 6.1 418/443] mptcp: do not use a raised snd_wnd for the send windo=
w
* [PATCH 6.1 419/443] mptcp: dont send a FIN before the pending data on fal=
lback
* [PATCH 6.1 420/443] mptcp: initialize drop_req in subflow_init_req()
* [PATCH 6.1 421/443] mptcp: push pending data after a sendmsg copy fault
* [PATCH 6.1 422/443] watchdog: npcm: Enable clock before checking running =
state in probe
* [PATCH 6.1 423/443] watchdog: sbsa: Evaluate MediaTek WS0 workaround afte=
r IRQ fallback
* [PATCH 6.1 424/443] watchdog: sp805: re-enable the clock in the restart h=
andler
* [PATCH 6.1 425/443] parisc: Let RCU watch interrupts taken from idle
* [PATCH 6.1 426/443] dt-bindings: watchdog: arm,sp805: reference the Prime=
Cell binding
* [PATCH 6.1 427/443] usb: dwc2: gadget: fix off-by-one in ep_from_windex b=
ounds check
* [PATCH 6.1 428/443] usb: gadget: u_ether: Protect dev->gadget access with=
 dev->lock
* [PATCH 6.1 429/443] usb: gadget: pch_udc: dont call pch_udc_remove() from=
 the probe error path
* [PATCH 6.1 430/443] USB: gadget: Fix UAF in gadgetfs_fill_super()
* [PATCH 6.1 431/443] usb-storage: add usb_stor_bulk_transfer_buf_timeout()
* [PATCH 6.1 432/443] usb-storage: ene_ub6250: dont let the card-type probe=
 hang forever
* [PATCH 6.1 433/443] usb-storage: onetouch: Fix potential use-after-free o=
n input failure
* [PATCH 6.1 434/443] usb: dwc2: wa for isoc packet tx fifo flush at period=
ic frame boundary
* [PATCH 6.1 435/443] usb: dwc2: wait for the TT clear in endpoint_disable
* [PATCH 6.1 436/443] usb: dwc3-am62: shut down refclk on remove
* [PATCH 6.1 437/443] usb: gadget: bdc: the resume callback is optional
* [PATCH 6.1 438/443] usb: gadget: snps_udc_plat: lock out the interrupt
* [PATCH 6.1 439/443] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
* [PATCH 6.1 440/443] usb: isp1760: wait for the TT clear in endpoint_disab=
le
* [PATCH 6.1 441/443] usb: renesas_usbhs: link URBs with interrupts disable=
d
* [PATCH 6.1 442/443] Revert "USB: cdc-acm: refuse writes after disconnect"
* [PATCH 6.1 443/443] drm/mediatek: dp: drm_err =3D> dev_err in HPD path to=
 avoid NULL ptr

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/e674f32f-f596-4dbe-b68a-6fdf2fb6a325

***

kernel build error

tree:      stable
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/=
linux-stable.git
base:      4560fa720c48d7341a248bbd0d722db71ba6b421
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/64ad4fb2-5efd-4386-a2cb-fb17dfe9d74=
4/config

scripts/bpf_doc.py:62: SyntaxWarning: invalid escape sequence '\w'
scripts/bpf_doc.py:64: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:116: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:120: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:135: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:143: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:156: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:169: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:182: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:221: SyntaxWarning: invalid escape sequence '\s'
scripts/bpf_doc.py:226: SyntaxWarning: invalid escape sequence '\s'
scripts/bpf_doc.py:241: SyntaxWarning: invalid escape sequence '\w'
scripts/bpf_doc.py:264: SyntaxWarning: invalid escape sequence '\s'
scripts/bpf_doc.py:277: SyntaxWarning: invalid escape sequence '\('
scripts/bpf_doc.py:410: SyntaxWarning: invalid escape sequence '\*'
scripts/bpf_doc.py:501: SyntaxWarning: invalid escape sequence '\ '
scripts/bpf_doc.py:583: SyntaxWarning: invalid escape sequence '\ '
init/do_mounts_rd.c:277:2: error: call to undeclared function 'init_flush_f=
put'; ISO C99 and later do not support implicit function declarations [-Wim=
plicit-function-declaration]
fs/nfs/nfs4proc.c:7115:30: error: variable has incomplete type 'struct cb_n=
otify_lock_args'
fs/nfs/nfs4proc.c:7119:19: error: no member named 'cl_lock_waitq' in 'struc=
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

