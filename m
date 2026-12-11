Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010946;
	b=4SyJeOtEXkMFVaFAFhCqa4m7IZOPD6cOnWpfI5JLkhkATZy5UgGF/4Ms9TKZTgTWKi7b
	 CheFNDrvMiRRz6BuSA4QHOTL5xmJMsezLiulZan9/tkrEQqWnD7nAdKKwVLmdhztLn0/R
	 PCrfIRUom4OQjmGz8DNp4TmSr0Kp9aDHq+Z61rk84oArlvKt7+sjlCkPBc7s9R0ql7L1+
	 OHe+7TgBIJc41JCIUyCJyGoMB+pCRhU5si/w+IBo/P7vcd9JZxGeYRR0wk3NaEJlHYRFE
	 Obcrc+UGhTDRZfjHU5IUxvy1xo/IhRs/vm0MXVhW04MxpwJ9wO72N2MarIKjevOsWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010946;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8ZPkcR457ZoeonYNHLFOUgZ1NODn7ziT4wZr8RfikR8=;
	b=t92DaKb6zycPpx3m2J8AFPmWCRslkc3w2pJlqUh5788cYSNtCmlOcv4OlItcNkTYX5wu
	 HVQz0DeogyCL6fk83JEwZHunL29TljfGu3s1GZxaz/IlBYG6MQITAJ6mBq9XWdagPyUSG
	 b99l6xTxRr6OaijvFCPD/jO0b9ZhbBwxZJMXFCTGKPwq1FSmEr1JjVI+dKz5wMbYBm4ky
	 WJ6/nx0XAeESUUHWqsxA+/t+/Lwr6a7KCkXV0GWFN4sLKOL7jGaD4SJYWOeEWoYIU9VZV
	 TJf+WjGmC0pyGAoSoWmnuz/umH6BTCibAB6dVP5gkji486x2Z6QV/Hb07k+oMiqjHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542FD606A31A
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c5315b3so1945150a34.1
        for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 09:42:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010944; x=1797615744;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ZPkcR457ZoeonYNHLFOUgZ1NODn7ziT4wZr8RfikR8=;
        b=h+JqZMVvp21sdXlRGuw2r1Y73o5ETWsmKw3fOy6qEgp9HcMLtaK5jI8jw76VcBmLmt
         hhsTdyMWKtds69pvSl5ONz1s+q3LwqahbAVYgQlnqJr1rfLPgUho1o5Qi4ZXyU1q+QN/
         YqRp/GfQqF/b2HKI4sxT8Oqd3RC+PoSKNPTLpAgpaZa+zIV3X/ZoAh9UDmGruFqci/8z
         bE0zJIn43+x6kl8LWe4g1O7f0LLKS/1SLYxgspndVSQtN9yIjGlNEh2QX+1L1whAdb2q
         QIH2R1bqc93u1VUax4mpvI8KIrKwmTl3yCAMBKJy+4arrr/H0hdKGsDUEf7ybJPNFMiv
         IJQA==
X-Gm-Message-State: APuU4Z9+a51q/TXU8vipexbsMCq+lor1djwnMm1qHoMNiTrNxm+F0phN
	gYlfLLOEmL/OFW32ikJ3zey6nOhk6p5J3vgRxlSwPLkj5yDOfJx76/ZZ9yBliWYifnvqKTzH0AT
	ID87WsUmnbNhVsq+O7lD3uI5v6RptfIhdpXYhgAwQvUuvbi5MrWtl1pxeeyw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1918:b0:568:e5e:8058 with SMTP id
 5614622812f47-57fc6287743mr3804079b6e.19.1797010944241; Fri, 11 Dec 2026
 09:42:24 -0800 (PST)
Date: Fri, 11 Dec 2026 09:42:24 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c3600.77af066b.f53e0.0046.GAE@google.com>
Subject: [moderation/CI] Re: 6.18.68-rc1 review
From: syzbot ci <syzbot+cibc98ddc0b1d6ef7c@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] 6.18.68-rc1 review
https://lore.kernel.org/all/20261210134031.977578958@linuxfoundation.org
* [PATCH 6.18 001/588] rose: answer a packet on a logical channel we do not=
 know
* [PATCH 6.18 002/588] drm/amdgpu: clear the entire mapping when partially =
unmapping
* [PATCH 6.18 003/588] nvmet-auth: store the DH-CHAP key offset instead of =
hardcoding it
* [PATCH 6.18 004/588] drm/amd/display: Hold the VRR vblank reference only =
on active CRTCs
* [PATCH 6.18 005/588] nvmet: synchronize DH-CHAP secret removal
* [PATCH 6.18 006/588] KVM: x86: Grab lapic_timer in a local variable to cl=
eanup periodic code
* [PATCH 6.18 007/588] KVM: x86/mmu: Flush TLBs if child SPTE is zapped whe=
n splitting a huge SPTE
* [PATCH 6.18 008/588] KVM: x86/mmu: Propagate the return from kvm_zap_all_=
rmap_sptes() out of __rmap_add()
* [PATCH 6.18 009/588] KVM: x86: Disable hypervisor (VMX Preemption) timer =
if TSC deadline wraps
* [PATCH 6.18 010/588] KVM: x86: Reset local APIC timer metadata on RESET, =
INIT, and KVM_SET_LAPIC
* [PATCH 6.18 011/588] LoongArch: KVM: Flush TLBs *before* dropping mmu_loc=
k
* [PATCH 6.18 012/588] KVM: x86/mmu: Flush all TLB entries, not a precise r=
ange, when yielding
* [PATCH 6.18 013/588] KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if=
 the unmap may block/yield
* [PATCH 6.18 014/588] KVM: x86/xen: Pin kvm->mm prior to borrowing mm when=
 setting event channel
* [PATCH 6.18 015/588] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifi=
er_release()
* [PATCH 6.18 016/588] KVM: WARN if there are in-flight memslot updates whe=
n a VMs process exits
* [PATCH 6.18 017/588] KVM: Set mn_active_invalidate_count when the VMs mm =
is released
* [PATCH 6.18 018/588] KVM: Invalidate all GFN=3D>PFN caches when VM and/or=
 its process is dying
* [PATCH 6.18 019/588] x86/fpu: Bail early from guest XFD update if XFD isn=
t supported
* [PATCH 6.18 020/588] x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if =
guest FPU isnt in-use
* [PATCH 6.18 021/588] x86/fpu: Ensure guest FPU is resident in hardware wh=
en updating actual XFD MSR
* [PATCH 6.18 022/588] KVM: VMX: Ensure pCPU is valid before sending IPI to=
 deliver posted IRQ
* [PATCH 6.18 023/588] mm: fix deferred split queue races during migration
* [PATCH 6.18 024/588] mm/page_owner: use memcg_data snapshot to avoid TOCT=
OU in print_page_owner_memcg()
* [PATCH 6.18 025/588] rose: test the length before the next byte in the fa=
cility loops
* [PATCH 6.18 026/588] rose: count the length byte when checking the facili=
ties length
* [PATCH 6.18 027/588] net: rose: fix OOB read in CCITT facility parsing
* [PATCH 6.18 028/588] smb: client: reject short or out-of-range FIND respo=
nse parameters
* [PATCH 6.18 029/588] KVM: arm64: vgic-its: Stop the VM when handling MOVA=
LL
* [PATCH 6.18 030/588] KVM: arm64: vgic-its: Bound PINTID during ITE table =
restore
* [PATCH 6.18 031/588] irqchip/gic-v4: Contain VMAPTI vINTID to the expecte=
d boundaries
* [PATCH 6.18 032/588] KVM: arm64: vgic-its: Add signal checks in scan_its_=
table()
* [PATCH 6.18 033/588] KVM: arm64: vgic: Linearise AP list pruning process
* [PATCH 6.18 034/588] serial: core: fix NULL pointer dereference in serial=
_core_unregister_port()
* [PATCH 6.18 035/588] io_uring/net: dont charge the folio offset to truesi=
ze for managed frags
* [PATCH 6.18 036/588] io_uring/net: dont copy msg_name on a recvmsg retry
* [PATCH 6.18 037/588] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer p=
ut
* [PATCH 6.18 038/588] io_uring/tctx: add separate lock for list of tctxs i=
n ctx
* [PATCH 6.18 039/588] io_uring: free the task context after a grace period
* [PATCH 6.18 040/588] io_uring: free the ring after a grace period
* [PATCH 6.18 041/588] io_uring/filetable: dont install O_PATH files
* [PATCH 6.18 042/588] io_uring/cancel: always walk links under timeout_loc=
k
* [PATCH 6.18 043/588] io_uring/net: dont count the buffers of a send bundl=
e
* [PATCH 6.18 044/588] io_uring/net: restore the cmsg buffer on recvmsg ret=
ry
* [PATCH 6.18 045/588] io_uring: close poll activation race when enabling r=
ings
* [PATCH 6.18 046/588] io_uring/cancel: arm local work wakeups only for sub=
mitter
* [PATCH 6.18 047/588] io_uring/zcrx: cache fallback availability in zcrx c=
tx
* [PATCH 6.18 048/588] io_uring/zcrx: dont sync dma-bufs
* [PATCH 6.18 049/588] ntfs3: fix OOB write in attr_wof_frame_info()
* [PATCH 6.18 050/588] ipv6: flowlabel: take ip6_fl_lock across mem_check a=
nd fl_intern
* [PATCH 6.18 051/588] ipv6: flowlabel: enforce per-netns limit for unprivi=
leged callers
* [PATCH 6.18 052/588] drm/pagemap: Fix folio allocation fallback and use-a=
fter-put
* [PATCH 6.18 053/588] btrfs: fix barrier usage in btrfs_record_root_in_tra=
ns()
* [PATCH 6.18 054/588] wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID =
list
* [PATCH 6.18 055/588] wifi: rtw88: validate RX rate to prevent out-of-boun=
d
* [PATCH 6.18 056/588] wifi: rtw88: coex: Ignore BT info byte 5 from RTL882=
1A
* [PATCH 6.18 057/588] wifi: rtw88: Add more validation for the RX descript=
or
* [PATCH 6.18 058/588] ALSA: pcm: oss: Refine slave hw_params after setting=
 format
* [PATCH 6.18 059/588] KEYS: trusted: TEE: Synchronize session lifetime
* [PATCH 6.18 060/588] userfaultfd: clear the inherited uffd bit in move_sw=
ap_pte()
* [PATCH 6.18 061/588] tracing: Validate user addresses in faultable buffer=
 copies
* [PATCH 6.18 062/588] HID: logitech-hidpp: Check bounds when deleting forc=
e-feedback effects
* [PATCH 6.18 063/588] bootconfig: Avoid out-of-bounds pointer arithmetic i=
n xbc_snprint_cmdline_filter()
* [PATCH 6.18 064/588] bootconfig: Fix xbc_node_compose_key_after() for val=
ue nodes
* [PATCH 6.18 065/588] bootconfig: Fix xbc_verify_tree() to check subkeys o=
f valued keys
* [PATCH 6.18 066/588] bootconfig: Free the initrd memory used by bootconfi=
g
* [PATCH 6.18 067/588] tools/bootconfig: Reject short reads of configuratio=
n data
* [PATCH 6.18 068/588] tools/bootconfig: Report initrd append failures
* [PATCH 6.18 069/588] tls: set the copy cursor before cloning plaintext
* [PATCH 6.18 070/588] tipc: restore write readiness when a sockets group g=
oes away
* [PATCH 6.18 071/588] tcp: do not pass a BPF reqsk to an MPTCP listener
* [PATCH 6.18 072/588] tcp: fix shift-out-of-bounds in inet_csk_rto_backoff=
()
* [PATCH 6.18 073/588] r8169: clear RxOverflow before unmasking interrupts
* [PATCH 6.18 074/588] rxrpc: Fix kvec overflow when padding a path-MTU pro=
be ACK
* [PATCH 6.18 075/588] phonet: fix use-after-free in can_respond()
* [PATCH 6.18 076/588] ocfs2: dont free a NULL chunk in ocfs2_local_quota_a=
dd_chunk()
* [PATCH 6.18 077/588] ocfs2: unregister the JBD2 shrinker before journal s=
hutdown
* [PATCH 6.18 078/588] nvmet-fc: clear the DMA address of the fod that fail=
ed mapping
* [PATCH 6.18 079/588] nvmet-fc: skip hostport handling when the LLDD provi=
des no hosthandle
* [PATCH 6.18 080/588] nvmet-tcp: reserve connect header digest and align P=
DUs
* [PATCH 6.18 081/588] nvmet: bound zone append to BIO_MAX_VECS segments
* [PATCH 6.18 082/588] nvmet: fix the CSTS state iteration in debugfs
* [PATCH 6.18 083/588] nvmet: read CRTO from the capability register
* [PATCH 6.18 084/588] nvmet: validate the LBA format count of a passthroug=
h namespace
* [PATCH 6.18 085/588] nvmet: zero the reservation report tail beyond NUMD
* [PATCH 6.18 086/588] net/tcp-ao: fix reset key lookup for IPv4 segments o=
n IPv6 listeners
* [PATCH 6.18 087/588] net/x25: inherit the listening sockets security labe=
l on accept
* [PATCH 6.18 088/588] net: add __sk_net_refcnt_upgrade() with a GFP mask
* [PATCH 6.18 089/588] net: af_key: fix use-after-free in dump_sp() on poli=
cy migrate
* [PATCH 6.18 090/588] net: dsa: mv88e6xxx: do not override PHYIDs on exter=
nal MDIO
* [PATCH 6.18 091/588] net: gso: cow head on tcp fraglist fallback to skb_s=
egment
* [PATCH 6.18 092/588] net: gso: fall back to skb_segment when fraglist can=
not satisfy checksum
* [PATCH 6.18 093/588] net: hinic: Dont fail probe when firmware lacks rx-v=
lan-filter
* [PATCH 6.18 094/588] net: openvswitch: make transport checksums writable
* [PATCH 6.18 095/588] net: release netpoll dev_lock when NETDEV_PRE_UP vet=
oes an open
* [PATCH 6.18 096/588] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_R=
EUSEPORT_BPF
* [PATCH 6.18 097/588] net: stmmac: dwmac-socfpga: disable split header on =
Agilex 5
* [PATCH 6.18 098/588] net: xfrm: interface: restore dst_orig on every xfrm=
 interface
* [PATCH 6.18 099/588] net: zero the tail of ha->addr when allocating addre=
ss list entries
* [PATCH 6.18 100/588] net/sched: sch_teql: unshare the header before writi=
ng and fix retry strip
* [PATCH 6.18 101/588] net/sched: dualpi2: refresh head timestamps after tr=
imming
* [PATCH 6.18 102/588] net/sched: act_csum: reject over-long packets before=
 adding the offset
* [PATCH 6.18 103/588] namespace: allow bind mounts of ephemeral procfs fil=
es again
* [PATCH 6.18 104/588] fork: clear p->mm when copy_process() fails
* [PATCH 6.18 105/588] hugetlbfs: fix integer overflow in fallocate()
* [PATCH 6.18 106/588] hugetlbfs: fix unmapping folios from private VMAs
* [PATCH 6.18 107/588] mm/hugetlb: fix mremap() racing with page migration
* [PATCH 6.18 108/588] mm/mmu_gather: delay rmap removal on UP as well
* [PATCH 6.18 109/588] mm/swap: skip relocation of tableless clusters
* [PATCH 6.18 110/588] mm/vma: drop mm asynchronously in vma_start_read()
* [PATCH 6.18 111/588] mm: flush stale TLB entries before installing a CoWe=
d folio
* [PATCH 6.18 112/588] net: skbuff: limit folio refcount when splicing from=
 sockets
* [PATCH 6.18 113/588] net: skbuff: limit folio refcount when splicing page=
s into skbs
* [PATCH 6.18 114/588] USB: cdc-acm: add control line state quirk for Telit=
 QCX216 modems
* [PATCH 6.18 115/588] USB: cdc-acm: refuse writes after disconnect
* [PATCH 6.18 116/588] usbip: vudc: free the unlink item if the send fails
* [PATCH 6.18 117/588] usbip: clear actual_length after a failed receive
* [PATCH 6.18 118/588] ACPI: utils: Ignore leading root scope prefix in str=
ing _UID match
* [PATCH 6.18 119/588] fhandle: only warn about disconnected directories
* [PATCH 6.18 120/588] kernfs: recheck of->released after acquiring the act=
ive reference
* [PATCH 6.18 121/588] user: dont let a chrooted task join a user namespace
* [PATCH 6.18 122/588] inet: reject unhashed sockets during timewait purge
* [PATCH 6.18 123/588] inet: release newly acquired port on inet_csk_listen=
_start() hash error
* [PATCH 6.18 124/588] kcm: reject TLS on attached TCP sockets
* [PATCH 6.18 125/588] l2tp: reject short IPv6 address attributes
* [PATCH 6.18 126/588] mptcp: pm: dont let listeners pin their netns
* [PATCH 6.18 127/588] selinux: initialize sport/dport in __ad_net_init()
* [PATCH 6.18 128/588] Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->se=
ssion dereference
* [PATCH 6.18 129/588] ata: libata-core: Disable LPM on ADATA SU650 with fi=
rmware XD0R3C0F
* [PATCH 6.18 130/588] block: bounce user PI when writes may remap referenc=
e tags
* [PATCH 6.18 131/588] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 H=
X D8WGKG
* [PATCH 6.18 132/588] ASoC: nau8822: reprogram PLL after it has been disab=
led
* [PATCH 6.18 133/588] futex: Dont check lock_ptr of an unqueued requeue-PI=
 waiter
* [PATCH 6.18 134/588] filemap: prefault writes starting beyond EOF
* [PATCH 6.18 135/588] lsm: put the copy up creds when an LSM hook fails
* [PATCH 6.18 136/588] xfrm: keep the mode module pinned until destroy_stat=
e returns
* [PATCH 6.18 137/588] xfrm: serialize SA activation with state deletion
* [PATCH 6.18 138/588] clk: qcom: gcc-glymur: use collapse-voting for PCIe =
GDSCs
* [PATCH 6.18 139/588] xfrm: keep old state references until migration dele=
tion completes
* [PATCH 6.18 140/588] media: videobuf2: finish prepared buffers in VIDIOC_=
REMOVE_BUFS
* [PATCH 6.18 141/588] xfrm: account XFRMA_MARK in xfrm_sa_len()
* [PATCH 6.18 142/588] xfrm: replay: Fix late packet handling with ESN cryp=
to offload
* [PATCH 6.18 143/588] virtio-mem: only mark the device ready in kdump mode=
 with vmcore support
* [PATCH 6.18 144/588] tools/virtio/virtio-trace: fix swapped read/write la=
bel in path error
* [PATCH 6.18 145/588] tools/virtio/virtio_test: advance next_reset by rese=
t_n, not completed
* [PATCH 6.18 146/588] virtio_console: defer HVC polling out of the virtque=
ue callback
* [PATCH 6.18 147/588] virtio_balloon: drain update works on probe error pa=
ths
* [PATCH 6.18 148/588] xfrm: espintcp: read the socket error queue for MSG_=
ERRQUEUE
* [PATCH 6.18 149/588] xfrm: iptfs: force a dst reference before queueing a=
n skb
* [PATCH 6.18 150/588] mtd: rawnand: samsung: fix pages_per_eraseblock calc=
ulation
* [PATCH 6.18 151/588] nvme-pci: handle the missed doorbell write due to pa=
ssthrough req
* [PATCH 6.18 152/588] drm/mediatek: mtk_hdmi: Drop redundant clock retriev=
al in mtk_hdmi_get_cec_dev
* [PATCH 6.18 153/588] drm/mediatek: mtk_hdmi: Improve mtk_hdmi_get_all_clk=
() flexibility
* [PATCH 6.18 154/588] drm/mediatek: mtk_hdmi: Add HDMI IP version configur=
ation to pdata
* [PATCH 6.18 155/588] drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
* [PATCH 6.18 156/588] drm/mediatek: mtk_hdmi: Improve the secure output bi=
t toggle
* [PATCH 6.18 157/588] drm/mediatek: Simplify mtk_crtc allocation
* [PATCH 6.18 158/588] drm/mediatek: mtk_crtc: Look up connector routes in =
the CRTCs own mmsys
* [PATCH 6.18 159/588] drm/mediatek: mtk_crtc: Skip the empty connector rou=
te slot in destroy
* [PATCH 6.18 160/588] drm/mediatek: mtk_crtc: Pick the connector route on =
every CRTC enable
* [PATCH 6.18 161/588] nvme-multipath: keep a large delayed_removal_secs fr=
om wrapping around
* [PATCH 6.18 162/588] nvme-multipath: put module reference when delayed re=
moval work is canceled
* [PATCH 6.18 163/588] nvme: use assign_bit() where applicable
* [PATCH 6.18 164/588] nvme-multipath: apply delayed_removal_secs changes t=
o a pending removal
* [PATCH 6.18 165/588] Bluetooth: hci_event: Dont report a cancelled PA syn=
c as failed
* [PATCH 6.18 166/588] Bluetooth: hci_event: Terminate PA sync transferred =
while not pending
* [PATCH 6.18 167/588] Bluetooth: hci_uart: Fix NULL deref in recv callback=
s when priv is uninitialized
* [PATCH 6.18 168/588] Bluetooth: Move H:4 reassembly into the Bluetooth co=
re
* [PATCH 6.18 169/588] Bluetooth: hci_h4: Ignore the RFU bits of the ISO da=
ta load length
* [PATCH 6.18 170/588] Bluetooth: hci_sync: Dont make a periodic advertisin=
g set connectable
* [PATCH 6.18 171/588] Bluetooth: hci_sync: invoke destroy callbacks outsid=
e lock
* [PATCH 6.18 172/588] Bluetooth: hci_sync: Sync to an RPA broadcaster with=
out its IRK
* [PATCH 6.18 173/588] Bluetooth: hci_sync: Write the default page timeout =
to the controller
* [PATCH 6.18 174/588] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm=
_dev_add()
* [PATCH 6.18 175/588] Bluetooth: RFCOMM: hold port reference during TTY re=
gistration
* [PATCH 6.18 176/588] Bluetooth: RFCOMM: Hold the listener across child un=
link
* [PATCH 6.18 177/588] Bluetooth: RFCOMM: Close the socket before transferr=
ing its DLC
* [PATCH 6.18 178/588] Bluetooth: SMP: Check the key size against le_min_ke=
y_size
* [PATCH 6.18 179/588] xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap=
()
* [PATCH 6.18 180/588] Bluetooth: hci_event: Dont keep the handle of a fail=
ed PA sync
* [PATCH 6.18 181/588] Bluetooth: hci_event: Terminate a PA sync nobody acc=
epts
* [PATCH 6.18 182/588] Bluetooth: hci_conn: Fix BIG cleanup while BISes are=
 still bound
* [PATCH 6.18 183/588] Bluetooth: hci_conn: Terminate a BIG before its peri=
odic advertising
* [PATCH 6.18 184/588] xfs: pass proper leaf argument from xfs_rtrefcountbt=
_broot_realloc()
* [PATCH 6.18 185/588] pinctrl: scmi: Add SCMI_PIN_INPUT_VALUE
* [PATCH 6.18 186/588] pinctrl: scmi: ignore PIN_CONFIG_PERSIST_STATE
* [PATCH 6.18 187/588] pinctrl: scmi: send the drive strength in microamper=
es
* [PATCH 6.18 188/588] pinctrl: scmi: report an off setting as not set
* [PATCH 6.18 189/588] pinctrl: scmi: send the settings without argument as=
 enabled
* [PATCH 6.18 190/588] pinctrl: scmi: refuse an inexact drive strength in m=
illiamperes
* [PATCH 6.18 191/588] mac802154: Cancel scan work synchronously during har=
dware teardown
* [PATCH 6.18 192/588] ieee802154: keep the original error after a netns ro=
llback
* [PATCH 6.18 193/588] mac802154: free a replaced child
* [PATCH 6.18 194/588] mac802154: look up children by extended address
* [PATCH 6.18 195/588] pinctrl: meson: meson8: fix I2S pin group names
* [PATCH 6.18 196/588] btrfs: fix anon_dev leak when snapshot creation race=
s with a root read
* [PATCH 6.18 197/588] btrfs: fix double free of anon_dev in btrfs_get_root=
_ref() on -EEXIST
* [PATCH 6.18 198/588] btrfs: zoned: dont treat a negative zone reservation=
 as free zones
* [PATCH 6.18 199/588] btrfs: tracepoints: fix wrong order when printing ex=
tent map type
* [PATCH 6.18 200/588] btrfs: zoned: dont release active zone reservations =
for conventional zones
* [PATCH 6.18 201/588] btrfs: fix return value to report partial success fo=
r direct IO writes
* [PATCH 6.18 202/588] signal: fix lockup in complete_signal() racing with =
mt exec
* [PATCH 6.18 203/588] fs/stat: reject invalid flags for empty paths
* [PATCH 6.18 204/588] bdev: do not report a statx block size below the blo=
ck size
* [PATCH 6.18 205/588] ext4: dont use the kiocb after a direct read was que=
ued
* [PATCH 6.18 206/588] pinctrl: qcom: sm8250: mark egpio as a GPIO pin func=
tion
* [PATCH 6.18 207/588] pinctrl: qcom: milos: mark egpio as a GPIO pin funct=
ion
* [PATCH 6.18 208/588] net: lan966x: use a dedicated device for DMA operati=
ons
* [PATCH 6.18 209/588] net: lan966x: return an error for XDP frames that ar=
e not queued
* [PATCH 6.18 210/588] net: sparx5/lan969x: only check the DSM calendar on =
sparx5
* [PATCH 6.18 211/588] netfilter: synproxy: prevent unbounded recursion in =
transmit path
* [PATCH 6.18 212/588] ipv6: fix ioam6_id_wide sysctl on 32-bit architectur=
es
* [PATCH 6.18 213/588] ipvlan: Convert ipvl_port.count to refcount_t.
* [PATCH 6.18 214/588] ipvlan: Protect ipvl_port.ipvlans with mutex.
* [PATCH 6.18 215/588] ipvlan: update port flags only after ipvlan_set_port=
_mode() succeeds
* [PATCH 6.18 216/588] net: marvell: prestera: Fix skb leak on error in pre=
stera_rxtx_xmit()
* [PATCH 6.18 217/588] sctp: pick the AUTH key by the data chunk type that =
is sent
* [PATCH 6.18 218/588] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __i=
p6_append_data()
* [PATCH 6.18 219/588] ice: dont unintentionally switch to symmetric RSS ha=
sh
* [PATCH 6.18 220/588] iavf: dont unintentionally switch to symmetric RSS h=
ash
* [PATCH 6.18 221/588] net: pse-pd: tps23881: Fix reported power class
* [PATCH 6.18 222/588] net/mlx5: E-Switch, Fix offloaded nf flowtable rules=
 never being hit
* [PATCH 6.18 223/588] net: tn40xx: terminate the PHY software node propert=
y array
* [PATCH 6.18 224/588] ipv6: anycast: delete the anycast route under idev->=
lock
* [PATCH 6.18 225/588] ieee802154: 6lowpan: validate fragment offset agains=
t datagram size
* [PATCH 6.18 226/588] tipc: compute the rekeying delay without wrapping
* [PATCH 6.18 227/588] gpio: mxc: Register syscore callbacks after the plat=
form driver
* [PATCH 6.18 228/588] xfrm: Give GC list nodes their own storage
* [PATCH 6.18 229/588] xfrm: Serialize device state teardown
* [PATCH 6.18 230/588] xfrm: Wait for an RCU grace period before freeing de=
vice state
* [PATCH 6.18 231/588] ipv6: reject released nexthop object routes in ip6_d=
st_check()
* [PATCH 6.18 232/588] net/mlx5: fix a stack over-read in the QP debugfs
* [PATCH 6.18 233/588] tcp: fix CA module refcount underflow in tcp_v4_syn_=
recv_sock()
* [PATCH 6.18 234/588] net/sched: fq_pie: clear memory_usage and flow backl=
og in fq_pie_reset()
* [PATCH 6.18 235/588] gpio: loongson: Fix potential use-after-free on unbi=
nd
* [PATCH 6.18 236/588] gpio: sifive: Unregister the GPIO chip on unbind
* [PATCH 6.18 237/588] gpio: xlp: Unregister the GPIO chip on unbind
* [PATCH 6.18 238/588] net/mlx5e: fix NULL pointer dereference in arfs_crea=
te_groups()
* [PATCH 6.18 239/588] net/ncsi: bound channel walks by a valid Channel Cou=
nt
* [PATCH 6.18 240/588] virtio_ring: reject a split ring size that is not a =
power of two again
* [PATCH 6.18 241/588] nvmet-fc: put queue ref after FCP IOD cleanup
* [PATCH 6.18 242/588] nvme-tcp: fix use of a released socket in nvme_tcp_p=
oll()
* [PATCH 6.18 243/588] nvme-auth: validate DH value length when reusing a g=
roup
* [PATCH 6.18 244/588] drm/panthor: Fix NULL pointer dereference in sync si=
gnal cleanup
* [PATCH 6.18 245/588] nvme-fc: initialize result on transport failure
* [PATCH 6.18 246/588] netfilter: nft_synproxy: only handle pure SYN and AC=
K packets
* [PATCH 6.18 247/588] netfilter: synproxy: fix double tsoff application in=
 server ACK TSecr
* [PATCH 6.18 248/588] netfilter: nf_tables: only disable tables on a dorma=
nt transition
* [PATCH 6.18 249/588] watchdog: arm_smc_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.18 250/588] net: mlx4_en: report the actual RX classification ru=
le count
* [PATCH 6.18 251/588] bpf: Prevent reopening BPF token inodes
* [PATCH 6.18 252/588] bpf: Clear invalid tail bits when populating a cpuma=
sk
* [PATCH 6.18 253/588] ALSA: FCP: avoid leaking uninitialized heap memory i=
n fcp_ioctl_cmd()
* [PATCH 6.18 254/588] ALSA: hda/realtek: Restore headset mic COEF and rest=
art HP JD on init
* [PATCH 6.18 255/588] can: j1939: return 0 instead of user value in j1939_=
sk_setsockopt_flag()
* [PATCH 6.18 256/588] net/mlx5: HWS, fix action STE double free on rule up=
date
* [PATCH 6.18 257/588] vfs: fix file_getattr hint to request xflags
* [PATCH 6.18 258/588] statmount: retry an overflowed seq buffer before any=
 other check
* [PATCH 6.18 259/588] iomap: disable I/O polling when direct I/O must wait
* [PATCH 6.18 260/588] watchdog: bd96801_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
* [PATCH 6.18 261/588] watchdog: ebc-c384_wdt: Set .owner =3D THIS_MODULE i=
n watchdog_ops
* [PATCH 6.18 262/588] watchdog: max77620: Set .owner =3D THIS_MODULE in wa=
tchdog_ops
* [PATCH 6.18 263/588] watchdog: meson_gxbb_wdt: Set .owner =3D THIS_MODULE=
 in watchdog_ops
* [PATCH 6.18 264/588] ice: do not report CHECKSUM_COMPLETE when an XDP pro=
gram is attached
* [PATCH 6.18 265/588] tipc: require a NUL-terminated media name
* [PATCH 6.18 266/588] net/mlx5e: TC, Fix parse_attr leak on branch attr al=
loc failure
* [PATCH 6.18 267/588] sctp: keep the port of a bound socket when adding an=
 address fails
* [PATCH 6.18 268/588] tipc: initialize the whole connect retry delay
* [PATCH 6.18 269/588] xsk: keep the charged page count when pinning a umem=
 fails
* [PATCH 6.18 270/588] dpll: send the device delete notification on the las=
t unregistration
* [PATCH 6.18 271/588] ipv6: skip walkers of other tables when a route leav=
es the tree
* [PATCH 6.18 272/588] vlan: drop the promisc/allmulti references on the re=
al device on delete
* [PATCH 6.18 273/588] tipc: free the tunnel packets when failover tunnelli=
ng stops early
* [PATCH 6.18 274/588] tap: do not take consumer_lock in tap_sock_destruct(=
)
* [PATCH 6.18 275/588] net/mlx5: Fix left shift overflow calculating sf_bar=
_length
* [PATCH 6.18 276/588] genetlink: Reject joining multicast groups no family=
 owns
* [PATCH 6.18 277/588] xsk: parse Tx batches in packet units for all shared=
-UMEM pools
* [PATCH 6.18 278/588] net/mlx5e: TC, use the owner eswitch for encap neigh=
 updates
* [PATCH 6.18 279/588] net: keep skbs that carry a socket out of gro_cells =
gro
* [PATCH 6.18 280/588] drm/bridge: lt9611uxc: read the flash back in read m=
ode
* [PATCH 6.18 281/588] drm/bridge: lt9611uxc: report a failed firmware upda=
te as a failure
* [PATCH 6.18 282/588] pfcp: drop packets until the device is initialised
* [PATCH 6.18 283/588] nvmet: introduce struct nvmet_passthru
* [PATCH 6.18 284/588] nvmet: use scnprintf() in the passthru device_path s=
how
* [PATCH 6.18 285/588] net: dont leave napi->timer queued when deleting a n=
api
* [PATCH 6.18 286/588] drm/xe: Hold a fence reference while waiting for mig=
ration
* [PATCH 6.18 287/588] drm/xe/survivability: Fix infinite loop in aux info =
traversal
* [PATCH 6.18 288/588] drm/xe: Unplug the drm device on probe failure
* [PATCH 6.18 289/588] drm/xe/configfs: Fix out-of-bounds read in parse_wa_=
bb_lines()
* [PATCH 6.18 290/588] drm/xe/guc: Reject a duplicate deregister-done G2H
* [PATCH 6.18 291/588] um: time-travel: dont use uninitialized fds from STA=
RT ACK
* [PATCH 6.18 292/588] drm/mediatek: dsi: Dont let a signal cut the IRQ wai=
t short
* [PATCH 6.18 293/588] drm/mediatek: dp: Unregister child devices on probe =
failure
* [PATCH 6.18 294/588] drm/mediatek: mtk_hdmi: Split driver and add common =
probe function
* [PATCH 6.18 295/588] drm/mediatek: mtk_hdmi_common: Fix clock reference l=
eaks
* [PATCH 6.18 296/588] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_=
build()
* [PATCH 6.18 297/588] drm/mediatek: dsi: return tx_len for write transfers=
 in mtk_dsi_host_transfer()
* [PATCH 6.18 298/588] tcp: fix spurious RST when SYN_RECV race is lost
* [PATCH 6.18 299/588] ipv6: advance the serial after rebalancing in fib6_i=
fup and fib6_ifdown
* [PATCH 6.18 300/588] bpf: Use the checked TCP header length in the syncoo=
kie helpers
* [PATCH 6.18 301/588] tcp: do not BUG on an unreadable urgent byte
* [PATCH 6.18 302/588] gpio: avoid undersized array bitmap in get fastpath
* [PATCH 6.18 303/588] gpio: virtuser: refuse the atomic attributes for lin=
es that can sleep
* [PATCH 6.18 304/588] gpio: pxa: Publish the legacy IRQ domain after GPIO =
setup succeeds
* [PATCH 6.18 305/588] tcp_metrics: fix zero snd_cwnd_clamp from a half upd=
ated entry
* [PATCH 6.18 306/588] net: stmmac: Advertise TX checksum offload only when=
 supported
* [PATCH 6.18 307/588] nvme-hwmon: clamp threshold input before Kelvin conv=
ersion
* [PATCH 6.18 308/588] watchdog: rzv2h: Avoid 32-bit overflow in max_hw_hea=
rtbeat_ms calculation
* [PATCH 6.18 309/588] bpf: Reject raw tracepoint links on coming modules
* [PATCH 6.18 310/588] bpf: Reject kprobe_multi links on coming modules
* [PATCH 6.18 311/588] bpf: Read the pid ns once in bpf_task_from_vpid()
* [PATCH 6.18 312/588] lib/buildid: Check FMODE_READ before __kernel_read()
* [PATCH 6.18 313/588] lib/buildid: Check the offset before __kernel_read()
* [PATCH 6.18 314/588] lib/buildid: Check the file type before __kernel_rea=
d()
* [PATCH 6.18 315/588] lib/buildid: Limit the number of ELF notes per parse
* [PATCH 6.18 316/588] bpf: Fix stale skb->csum in bpf_redirect_neigh()
* [PATCH 6.18 317/588] firewire: core: fix use-after-free in build_tree() e=
rror path
* [PATCH 6.18 318/588] xfrm: state: exact mark/mask match for SPI-keyed con=
trol-plane SA lookups
* [PATCH 6.18 319/588] wifi: ath10k: Stop unanswered temperature reads
* [PATCH 6.18 320/588] wifi: ath12k: set MSDU payload correctly
* [PATCH 6.18 321/588] bpf: Fix bpf_dynptr_copy() for overlapping ranges in=
 one packet
* [PATCH 6.18 322/588] bpf: Dont let bpf_arena_free_pages() see a half-set =
user range
* [PATCH 6.18 323/588] bpf: Set a dst for test runs of lwt_in progs
* [PATCH 6.18 324/588] bpf: Dont let lwt_in progs call into IPv6 when it is=
 disabled
* [PATCH 6.18 325/588] ASoC: tas2770: Configure transmit clock edge when se=
tting DAI format
* [PATCH 6.18 326/588] erofs: apply the stacked fs check to extra file-back=
ed devices
* [PATCH 6.18 327/588] net: phy: dont require RTNL to detach a PHY from an =
unregistered netdev
* [PATCH 6.18 328/588] bpf: Dont move a MAP_FIXED address in arena_get_unma=
pped_area()
* [PATCH 6.18 329/588] sched_ext: Reject scx_bpf_destroy_dsq() in tracing p=
rograms
* [PATCH 6.18 330/588] Bluetooth: hci_sync: Update the CIS host feature whe=
n enabling LE
* [PATCH 6.18 331/588] Bluetooth: SMP: Protect link keys during LTK derivat=
ion
* [PATCH 6.18 332/588] Bluetooth: SMP: Protect LTK encryption with RCU
* [PATCH 6.18 333/588] bpf: Emit timed may_goto for JITed progs only
* [PATCH 6.18 334/588] virtio_ring: code cleanup in detach_buf_split
* [PATCH 6.18 335/588] virtio_ring: factor out split indirect detaching log=
ic
* [PATCH 6.18 336/588] virtio_ring: use shadow flags when detaching split d=
escriptors
* [PATCH 6.18 337/588] virtio_blk: freeze the virtqueue layout at probe tim=
e
* [PATCH 6.18 338/588] can: dev: can_tdc_fill_info(): dont read automatic T=
DCV if interface is down
* [PATCH 6.18 339/588] ipmr, ip6mr: queue netlink route queries out of band
* [PATCH 6.18 340/588] net: do not delay zero-copy skbs in skb_attempt_defe=
r_free()
* [PATCH 6.18 341/588] net: stop defer_count outliving the deferred-free li=
st
* [PATCH 6.18 342/588] ipv6: Flush rt->from in rt6_uncached_list_flush_dev(=
).
* [PATCH 6.18 343/588] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP=
 OmniBook 7
* [PATCH 6.18 344/588] introduce a flag for explicitly marking persistently=
 pinned dentries
* [PATCH 6.18 345/588] libfs: walk offset directories in offset order
* [PATCH 6.18 346/588] libfs: end offset readdir at positions past DIR_OFFS=
ET_EOD
* [PATCH 6.18 347/588] sched/deadline: Fix this_bw on class change of a dyi=
ng task
* [PATCH 6.18 348/588] drm/xe/pat: Return error from xe_pat_init_early() on=
 unknown platform
* [PATCH 6.18 349/588] drm/xe/guc: Protect timeout handling from device unp=
lug
* [PATCH 6.18 350/588] drm/xe/hwmon: Fix pcode power limit handling
* [PATCH 6.18 351/588] drm/xe/gt: Use GT ordered workqueue for wedging
* [PATCH 6.18 352/588] drm/xe: Access GT MMIO after pcode init
* [PATCH 6.18 353/588] drm/xe/guc: Do not attribute a TDR disable to a pend=
ing suspend
* [PATCH 6.18 354/588] cgroup/cpuset: Reset partition data when an invalid =
partition stays invalid
* [PATCH 6.18 355/588] net: mana: fix XDP_REDIRECT of pre-allocated RX buff=
ers
* [PATCH 6.18 356/588] cgroup/cpuset: Protect current->mems_allowed read in=
 cpuset_fork()
* [PATCH 6.18 357/588] NFS: dont let delegated c/mtime stamps go backward
* [PATCH 6.18 358/588] NFS: stamp after the servers ctime when truncating u=
nder delegated times
* [PATCH 6.18 359/588] NFSv4: remember that the server may send CB_NOTIFY_L=
OCK
* [PATCH 6.18 360/588] net/mlx5e: Serialize ipsec encap reservations with e=
switch operations
* [PATCH 6.18 361/588] net/mlx5e: Block E-Switch mode changes during IPsec =
policy creation
* [PATCH 6.18 362/588] net/mlx5e: Block E-Switch mode changes during IPsec =
state creation
* [PATCH 6.18 363/588] erofs: reset buf->off in erofs_init_metabuf()
* [PATCH 6.18 364/588] tcp: Clear DEFER_CONNECT before tcp_connect() and in=
 tcp_abort().
* [PATCH 6.18 365/588] drm/xe/pm: Apply tile workarounds after PCODE initia=
lization
* [PATCH 6.18 366/588] drm/xe/pf: Program LMTT directory pointer from each =
GTs init path
* [PATCH 6.18 367/588] sched_ext: Reject DSQ iterator kfuncs in tracing pro=
grams
* [PATCH 6.18 368/588] net/mlx5e: Fix false WARN_ON_ONCE in flow steering c=
leanup on RX init failure
* [PATCH 6.18 369/588] tls: Break the connection after a burst of empty dat=
a records
* [PATCH 6.18 370/588] tls: Consume empty data records in tls_sw_splice_rea=
d()
* [PATCH 6.18 371/588] cpuset: generalize the validate_partition() interfac=
e
* [PATCH 6.18 372/588] arm64: errata: Extend the workaround for broken AMEV=
CNTR01 counter
* [PATCH 6.18 373/588] LoongArch: BPF: Make use of beqz and bnez for trampo=
line branches
* [PATCH 6.18 374/588] LoongArch: KVM: Clear device pointer in irqchip dest=
roy callbacks
* [PATCH 6.18 375/588] gpiolib: synchronize updates of descriptor labels
* [PATCH 6.18 376/588] smb: client: retry writeback on interrupts and alloc=
ation failures
* [PATCH 6.18 377/588] mei: me: add ice lake point LP iTouch DID
* [PATCH 6.18 378/588] mm/page_alloc: cleanup flag vars in alloc_pages_bulk=
_noprof()
* [PATCH 6.18 379/588] mm/page_alloc: apply per-task GFP context in bulk al=
locator
* [PATCH 6.18 380/588] sched_ext: make DSQ iterator stay drained after NULL
* [PATCH 6.18 381/588] gve: Fix backward stats when interface goes down or =
configuration is adjusted
* [PATCH 6.18 382/588] NFSv4: wake blocking lock waiters when a delegated l=
ock is released
* [PATCH 6.18 383/588] smb: client: retry writeback after losing the connec=
tion, share or handle
* [PATCH 6.18 384/588] smb: client: let umount -f stop waiting for reconnec=
ts on hard mounts
* [PATCH 6.18 385/588] smb: client: dont replay handle reopens inside SMB2_=
open()
* [PATCH 6.18 386/588] btrfs: fix the fsverity callback where unexpected ra=
nge is verified
* [PATCH 6.18 387/588] Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_=
CREDITS
* [PATCH 6.18 388/588] s390/cert_store: Hold keyring->sem while reading the=
 keyring
* [PATCH 6.18 389/588] s390/cert_store: Fix return code handling in invalid=
ate_keyring_keys()
* [PATCH 6.18 390/588] s390/cert_store: Fix potential use-after-free in inv=
alidate_keyring_keys()
* [PATCH 6.18 391/588] s390/cert_store: Unlink before invalidate in invalid=
ate_keyring_keys()
* [PATCH 6.18 392/588] Bluetooth: hci_sync: Fix remaining advertising insta=
nce UAFs
* [PATCH 6.18 393/588] Bluetooth: hci_sync: Use controller handles for peri=
odic advertising
* [PATCH 6.18 394/588] fbnic: Cover all of the HW stats with the stats lock
* [PATCH 6.18 395/588] fbnic: Initialize and reset the HW stats before they=
 can be read
* [PATCH 6.18 396/588] Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_=
pcie_get_mac_access()
* [PATCH 6.18 397/588] eth: fbnic: wait on the correct queues in fbnic_queu=
e_stop()
* [PATCH 6.18 398/588] scsi: ufs: core: Introduce a new ufshcd vops negotia=
te_pwr_mode()
* [PATCH 6.18 399/588] scsi: ufs-mediatek: Use devm_regulator_get() for the=
 va09 regulator
* [PATCH 6.18 400/588] ASoC: fsl_asrc: Replace dma_request_slave_channel() =
by dma_request_chan()
* [PATCH 6.18 401/588] ASoC: fsl_asrc_dma: release DMA channels on repeated=
 hw_params
* [PATCH 6.18 402/588] tick/sched: Make tick_nohz_full_mask and HK_TYPE_KER=
NEL_NOISE cpumask consistent
* [PATCH 6.18 403/588] bpf: Check that an extension fits the hook of its ta=
rget
* [PATCH 6.18 404/588] bpf: save the start of functions in bpf_prog_aux
* [PATCH 6.18 405/588] bpf: generalize and export map_get_next_key for arra=
ys
* [PATCH 6.18 406/588] bpf: make bpf_insn_successors to return a pointer
* [PATCH 6.18 407/588] bpf: Take the attach type of the target for tail cal=
ls of an extension
* [PATCH 6.18 408/588] bpf: Compare what a hook tells next to its prototype=
 at tail calls
* [PATCH 6.18 409/588] bpf: Reserve cookie and ip in the trampoline for tai=
l calls
* [PATCH 6.18 410/588] bpf: Leave nothing behind in the frame of bpf_throw(=
)
* [PATCH 6.18 411/588] bpf: Require CAP_PERFMON for the dump of all storage=
s of sockets
* [PATCH 6.18 412/588] bpf, arm64: Restore the shadow call stack pointer af=
ter an exception
* [PATCH 6.18 413/588] bpf: Fix slices behind the end of an XDP packet
* [PATCH 6.18 414/588] bpf, sockmap: Keep the parser and sk_data_ready in s=
ync
* [PATCH 6.18 415/588] libbpf: Fix struct_ops members 59-61 and optional st=
ruct_ops maps
* [PATCH 6.18 416/588] bpf: Extract program_returns_void() for clarity
* [PATCH 6.18 417/588] bpf: Check the type of R0 at the exit of a struct_op=
s program
* [PATCH 6.18 418/588] tls: dont hide a queued KeyUpdate from poll()
* [PATCH 6.18 419/588] bpf: Undo insn aux changes of a failed speculative p=
ath
* [PATCH 6.18 420/588] bpf: Emit nospec after calls and atomics that write =
to the stack
* [PATCH 6.18 421/588] selftests/ublk: use the configured kernel UAPI heade=
rs
* [PATCH 6.18 422/588] sched/core: Rank DL server picks as deadline in the =
core-wide pick
* [PATCH 6.18 423/588] drm/amdgpu: fix TLB invalidation fence handling v4
* [PATCH 6.18 424/588] drm/amdgpu: release the IMU firmware with the other =
GFX microcode
* [PATCH 6.18 425/588] amdkfd: Only ignore -ENOENT for KFD init failuires
* [PATCH 6.18 426/588] drm/amdgpu: nuke amdgpu_userq_fence_slab v2
* [PATCH 6.18 427/588] drm/amdgpu: unwind module init on failure
* [PATCH 6.18 428/588] drm/amdgpu: wait for tlb flush before freeing BO
* [PATCH 6.18 429/588] drm/amdkfd: Acquire buffers in CRIU queue restore (a=
gain)
* [PATCH 6.18 430/588] arm64: cpufeature: Remove Cortex-X4 from the BBML3 a=
llow list
* [PATCH 6.18 431/588] ipvs: wait grace period before reusing destinations
* [PATCH 6.18 432/588] vhost: split out-of-order used ring batches at every=
 wrap
* [PATCH 6.18 433/588] x86/resctrl: Add SNC support for Granite Rapids "D" =
CPU
* [PATCH 6.18 434/588] scsi: ufs: hwmon, debugfs: Propagate runtime PM resu=
me errors
* [PATCH 6.18 435/588] smb: client: dont use read data that failed signatur=
e verification
* [PATCH 6.18 436/588] ALSA: usb-audio: fix list_add double-add in push_bac=
k_to_ready_list
* [PATCH 6.18 437/588] ALSA: usb-audio: Dont queue playback URBs after stop
* [PATCH 6.18 438/588] ALSA: timer: Protect the slave instance flags with t=
he timer lock
* [PATCH 6.18 439/588] wifi: ath12k: Fix failure to create ath12k_dp_peer o=
n MLO reconnect
* [PATCH 6.18 440/588] ipvs: fix problems during connection deletion
* [PATCH 6.18 441/588] ipvs: avoid stack overflow from recursive connection=
 expiration
* [PATCH 6.18 442/588] Bluetooth: L2CAP: Hold incoming data until encryptio=
n key size is known
* [PATCH 6.18 443/588] bpf: Check that a program and a struct_ops map are f=
or the same struct
* [PATCH 6.18 444/588] ax25: let the application read data that arrived bef=
ore DISC
* [PATCH 6.18 445/588] netrom: let the application read data that arrived b=
efore DISC
* [PATCH 6.18 446/588] rose: let the application read data that arrived bef=
ore CLEAR
* [PATCH 6.18 447/588] mm/mglru: fix a no-op lru_gen_clear_refs() call in l=
ru_lazyfree()
* [PATCH 6.18 448/588] serial: txx9: Drop usage of uart_match_port()
* [PATCH 6.18 449/588] serial: 8250: Make uart_match_port() a 8250 specific=
 function
* [PATCH 6.18 450/588] sched_ext: Save and restore scx_locked_rq across SCX=
_CALL_OP
* [PATCH 6.18 451/588] sched_ext: Preserve rq tracking across local DSQ dis=
patch
* [PATCH 6.18 452/588] sched_ext: Fix this_rq() assumptions in dispatch kfu=
ncs
* [PATCH 6.18 453/588] net/ipv6: Drop HBH for BIG TCP on TX side
* [PATCH 6.18 454/588] net/ipv6: Drop HBH for BIG TCP on RX side
* [PATCH 6.18 455/588] net/ipv6: Remove jumbo_remove step from TX path
* [PATCH 6.18 456/588] net/mlx5e: Remove jumbo_remove step from TX path
* [PATCH 6.18 457/588] net/mlx4: Remove jumbo_remove step from TX path
* [PATCH 6.18 458/588] ice: Remove jumbo_remove step from TX path
* [PATCH 6.18 459/588] bnxt_en: Remove jumbo_remove step from TX path
* [PATCH 6.18 460/588] gve: Remove jumbo_remove step from TX path
* [PATCH 6.18 461/588] net: mana: Remove jumbo_remove step from TX path
* [PATCH 6.18 462/588] net/ipv6: Remove HBH helpers
* [PATCH 6.18 463/588] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-=
use-profi)
* [PATCH 6.18 464/588] gve: Fix link flap after ethtool ops
* [PATCH 6.18 465/588] net: starfire: fix ioaddr sign-extension causing ior=
emap() failure
* [PATCH 6.18 466/588] xen/events: take xenbus device reference for events
* [PATCH 6.18 467/588] xen/blkback: avoid freeing xenbus-device before end =
of use
* [PATCH 6.18 468/588] xen/pciback: fix config space access validation
* [PATCH 6.18 469/588] xen-netback: serialise multicast filter list updates=
 across queues
* [PATCH 6.18 470/588] xen-netback: reset the hash configuration when the c=
ontrol ring goes away
* [PATCH 6.18 471/588] xen-netfront: unregister the XDP rxq before destroyi=
ng its page_pool
* [PATCH 6.18 472/588] tracing/filters: Use atomic bitops and READ_ONCE() f=
or trace_event_file::flags
* [PATCH 6.18 473/588] tracing/user_events: Fail fork when event state dupl=
ication fails
* [PATCH 6.18 474/588] tracing: Hold file reference in splice buffer_ref
* [PATCH 6.18 475/588] tracing: Fix crash on lseek of recursed_functions fi=
le in WRONLY mode
* [PATCH 6.18 476/588] tracing/histograms: Reject non-string fields for syn=
thetic string fields
* [PATCH 6.18 477/588] tracing/filters: Fix glob matching on zero size stri=
ng fields
* [PATCH 6.18 478/588] bpf: Use array_map_meta_equal for percpu array inner=
 map replacement
* [PATCH 6.18 479/588] bonding: fix the program leak when XDP is replaced
* [PATCH 6.18 480/588] mmc: sdhci-esdhc-imx: wait for data transfer complet=
ion before reset
* [PATCH 6.18 481/588] mm: report all-zero cachestat for DAX mappings
* [PATCH 6.18 482/588] scsi: target: core: Disable protection processing fo=
r zero-block transfers
* [PATCH 6.18 483/588] scsi: mpt3sas: Fix off-by-one in NVMe PRP list trans=
fer size limit
* [PATCH 6.18 484/588] usb: storage: shuttle_usbat: set the ATA sector size=
 at device init
* [PATCH 6.18 485/588] cgroup: Fix divide error on long fractions in cgroup=
_parse_float()
* [PATCH 6.18 486/588] xfrm: esp: reset outer TCP GSO metadata on espintcp =
input
* [PATCH 6.18 487/588] nvme: reject a controller type change on reinitializ=
ation
* [PATCH 6.18 488/588] xfs: force all shared extent swap to use rmap shared=
 path
* [PATCH 6.18 489/588] tcp: Apply max RTO to non-TFO SYN+ACK.
* [PATCH 6.18 490/588] tcp: fix shift-out-of-bounds in SYN-ACK retransmit t=
imers
* [PATCH 6.18 491/588] tools/bootconfig: Consolidate xbc_init() to error me=
ssage wrapper
* [PATCH 6.18 492/588] bootconfig: Exclude alignment padding from bootconfi=
g max size
* [PATCH 6.18 493/588] inet: move reqsk_queue_alloc() to net/ipv4/inet_conn=
ection_sock.c
* [PATCH 6.18 494/588] tcp: purge Fast Open RST queue when listen() fails
* [PATCH 6.18 495/588] tcp: drain the queues of a listen() that fails
* [PATCH 6.18 496/588] nvmet: fix one-byte overflow in configfs string show=
 callbacks
* [PATCH 6.18 497/588] net: Add sk_clone().
* [PATCH 6.18 498/588] net: initialize sk_peer_lock in cloned sockets
* [PATCH 6.18 499/588] memcg: flush nr_charged_bytes when the obj stock try=
lock fails
* [PATCH 6.18 500/588] mm/memory: mark unshare copies dirty to fix MADV_FRE=
E data loss
* [PATCH 6.18 501/588] mm/madvise: fix MADV_FREE handling for PMD-mapped TH=
Ps
* [PATCH 6.18 502/588] mm/vmscan: flush deferred writable TLB entries befor=
e unlocking the folio
* [PATCH 6.18 503/588] mm/migrate: rename PAGE_ migration flags to FOLIO_
* [PATCH 6.18 504/588] mm/migrate: use migrate_info field instead of privat=
e
* [PATCH 6.18 505/588] mm/migrate: allocate destination folios before locki=
ng a batch
* [PATCH 6.18 506/588] mm: vmscan: remove folio_test_private() check in pag=
eout()
* [PATCH 6.18 507/588] mm: vmscan: simplify the folio refcount check in pag=
eout()
* [PATCH 6.18 508/588] mm: vmscan: allow writeout of swapcache folios witho=
ut anon mappings
* [PATCH 6.18 509/588] mm/huge_memory: flush dirty file PMDs before removin=
g rmap
* [PATCH 6.18 510/588] mm/migrate_device: fix ksmd oops on a migrated KSM p=
age
* [PATCH 6.18 511/588] mm/migrate_device: fix use-after-free of the anon rm=
ap
* [PATCH 6.18 512/588] mm: use PFN_PHYS() in phys_mem_access_prot()
* [PATCH 6.18 513/588] mm/huge_memory: use NOFS when allocating while split=
ting folios
* [PATCH 6.18 514/588] net: skbuff: limit folio refcount when copying skb f=
rag references
* [PATCH 6.18 515/588] mptcp: fix use-after-free of the subflow context on =
the delegated list
* [PATCH 6.18 516/588] fs: reintroduce SB_I_MULTIROOT
* [PATCH 6.18 517/588] net: dont leak pidfds through a short SO_PEERPIDFD o=
ptlen
* [PATCH 6.18 518/588] block: add a BIO_MAX_SIZE constant and use it
* [PATCH 6.18 519/588] block: fix discard alignment for non-power-of-two gr=
anularities
* [PATCH 6.18 520/588] kbuild: move gccs -Wconstant-logical-operand to W=3D=
2
* [PATCH 6.18 521/588] kho: dont release incoming bootmem areas when kho_in=
it() fails
* [PATCH 6.18 522/588] netfilter: xt_IDLETIMER: restrict to init_net
* [PATCH 6.18 523/588] netfilter: conntrack: wait for RCU readers before fr=
eeing the hash
* [PATCH 6.18 524/588] netfilter: conntrack: skip unconfirmed entries in /p=
roc/net/nf_conntrack
* [PATCH 6.18 525/588] netfilter: conntrack: prevent helper extension reloc=
ation
* [PATCH 6.18 526/588] netfilter: bridge: detach conntrack template on inva=
lid IP frames
* [PATCH 6.18 527/588] xfrm: iptfs: make room before copying a continuation=
 in reassembly
* [PATCH 6.18 528/588] xfrm: ipcomp: account full fragment pages in truesiz=
e
* [PATCH 6.18 529/588] xfrm: fix selector matching for IPv6 atomic fragment=
s
* [PATCH 6.18 530/588] xfrm: fix IPv6 first-fragment protocol decode
* [PATCH 6.18 531/588] xfrm: check inner family via skb_dst for small_ipv6 =
DF clearing
* [PATCH 6.18 532/588] xfrm/compat: pass on the translated length of a sock=
et policy
* [PATCH 6.18 533/588] selinux: reject a 65535-byte xfrm context that ctx_l=
en cannot hold
* [PATCH 6.18 534/588] scsi: target: iscsi: Run the Time2Retain handler in =
process context
* [PATCH 6.18 535/588] usb: gadget: composite: pass the validated interface=
 index
* [PATCH 6.18 536/588] x86/sev: Handle DR7 accesses in the #VC handler afte=
r GHCB teardown
* [PATCH 6.18 537/588] efistub/x86: Fix the size type of the Apple properti=
es protocol
* [PATCH 6.18 538/588] x86/CPU: Fix FPDSS on Hygon
* [PATCH 6.18 539/588] x86/entry: Make SafeRET robust also against NMIs
* [PATCH 6.18 540/588] workqueue: fix cancel_work_sync() on ordered workque=
ues
* [PATCH 6.18 541/588] virtio: Release the OF node when unregistering the d=
evice
* [PATCH 6.18 542/588] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE=
 reads
* [PATCH 6.18 543/588] vsock/bpf: release sock lock while waiting for data =
in recvmsg
* [PATCH 6.18 544/588] mptcp: clear inet_opt in the child of an IPv6 listen=
er
* [PATCH 6.18 545/588] mptcp: do not use a raised snd_wnd for the send wind=
ow
* [PATCH 6.18 546/588] mptcp: dont leak an orphan when the PM closes its la=
st subflow
* [PATCH 6.18 547/588] mptcp: dont send a FIN before the pending data on fa=
llback
* [PATCH 6.18 548/588] mptcp: drain the queues of a listen() that fails
* [PATCH 6.18 549/588] mptcp: fix dummy mapping of overlapping segments
* [PATCH 6.18 550/588] mptcp: initialize drop_req in subflow_init_req()
* [PATCH 6.18 551/588] mptcp: push pending data after a sendmsg copy fault
* [PATCH 6.18 552/588] mptcp: push queued data on subflows falling back at =
the handshake
* [PATCH 6.18 553/588] mptcp: use sk instead of casting msk in check_fully_=
established()
* [PATCH 6.18 554/588] mptcp: push queued data on passive TFO subflows beco=
ming established
* [PATCH 6.18 555/588] watchdog: npcm: Enable clock before checking running=
 state in probe
* [PATCH 6.18 556/588] watchdog: sbsa: Evaluate MediaTek WS0 workaround aft=
er IRQ fallback
* [PATCH 6.18 557/588] watchdog: sp805: re-enable the clock in the restart =
handler
* [PATCH 6.18 558/588] parisc: Let RCU watch interrupts taken from idle
* [PATCH 6.18 559/588] dt-bindings: watchdog: arm,sp805: reference the Prim=
eCell binding
* [PATCH 6.18 560/588] pmdomain: rockchip: Only put clocks that have been s=
uccessfully obtained
* [PATCH 6.18 561/588] usb: gadget: u_ether: Fix NULL pointer deref in debu=
g logging
* [PATCH 6.18 562/588] usb: dwc2: gadget: fix off-by-one in ep_from_windex =
bounds check
* [PATCH 6.18 563/588] usb: gadget: u_ether: Protect dev->gadget access wit=
h dev->lock
* [PATCH 6.18 564/588] usb: gadget: pch_udc: dont call pch_udc_remove() fro=
m the probe error path
* [PATCH 6.18 565/588] usb: gadget: f_fs: let the request keep its fence
* [PATCH 6.18 566/588] usb: gadget: f_tcm: queue the BOT status requests wi=
th GFP_ATOMIC
* [PATCH 6.18 567/588] USB: gadget: Fix UAF in gadgetfs_fill_super()
* [PATCH 6.18 568/588] usb: cdns3: imx: fix kernel panic on remove due to k=
free of static platform_data
* [PATCH 6.18 569/588] usb-storage: add usb_stor_bulk_transfer_buf_timeout(=
)
* [PATCH 6.18 570/588] usb-storage: ene_ub6250: dont let the card-type prob=
e hang forever
* [PATCH 6.18 571/588] usb-storage: onetouch: Fix potential use-after-free =
on input failure
* [PATCH 6.18 572/588] usb-storage: reject too small values in max_sectors_=
store()
* [PATCH 6.18 573/588] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_d=
isconnected
* [PATCH 6.18 574/588] usb: dwc2: wa for isoc packet tx fifo flush at perio=
dic frame boundary
* [PATCH 6.18 575/588] usb: dwc2: wait for the TT clear in endpoint_disable
* [PATCH 6.18 576/588] usb: dwc3-am62: shut down refclk on remove
* [PATCH 6.18 577/588] usb: dwc3: host: fix props[] overflow when all quirk=
s are enabled
* [PATCH 6.18 578/588] usb: gadget: bdc: the resume callback is optional
* [PATCH 6.18 579/588] usb: gadget: snps_udc_plat: lock out the interrupt
* [PATCH 6.18 580/588] usb: host: ehci-orion: fix the probe without DT
* [PATCH 6.18 581/588] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
* [PATCH 6.18 582/588] usb: isp1760: wait for the TT clear in endpoint_disa=
ble
* [PATCH 6.18 583/588] usb: renesas_usbhs: link URBs with interrupts disabl=
ed
* [PATCH 6.18 584/588] usb: typec: anx7411: zero on-stack alt mode descript=
ors
* [PATCH 6.18 585/588] usb: typec: mux: tusb1046: fix oops on accessory mod=
es
* [PATCH 6.18 586/588] Revert "USB: cdc-acm: refuse writes after disconnect=
"
* [PATCH 6.18 587/588] ipvlan: unregister upper devices outside pnodes_lock
* [PATCH 6.18 588/588] Revert "vhost: split out-of-order used ring batches =
at every wrap"

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/fd7396b1-9c74-4f24-96c5-92c35f87e1f4

***

kernel build error

tree:      stable
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/stable/=
linux-stable.git
base:      18432203ad73e7a43af5a25973d8c8f0746a8121
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/bed2c37a-a8a4-4e3e-9624-ae126f6d6d7=
c/config

fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_n=
otify_lock_args'
fs/nfs/nfs4proc.c:7337:19: error: no member named 'cl_lock_waitq' in 'struc=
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

