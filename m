Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368360;
	b=RKfSU2P3anpSq9sZdShPBlF3abLTTO7T75BDpXf/zUzCX53jnzVCl8ampwJPncTVsAPK
	 Fj6PjcGQjCOUfcjWQsmq0p2wVEXNigp1RxLyV149hcscUDkoAOcWo8WUmtGZ0KvkzIzDv
	 iPd79M/pHiP+1T5YS23Rg8CGhfx1R5a1kA+M0Di4y5Rme0PuwwPhQ5coE+4IRKLt4rxZ1
	 6/3MFO8EVVw+LiZIEkb7Ce041KiS4k+06wPniUfRYLvnTryDTdoJH6RDoMFBIQqAIbqpQ
	 vJiMuK6+7I0lM4PCMrVb2UWTqKQcWAoKMpYKc1s1bPorgnF9AueWd+YyuizPWq8YVZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C9uJ/tT4UNCyf11R4qWKCPw4BYQNNfe2WqSeylEeePU=;
	b=o8nEroSlt2sstjTesFePbkOrFjvGDy+/bAWpoJnOcYoskHz94dBBXkeQfkITjj1hZQN7
	 2GEa6nhAbuqnbopERh28By3JcLdq4Joius20np8s2QaBEW3R3AJ6rdD016Ydnw0KvzEM+
	 DDoNL0BwuQj+XjfOyjtvOl6H/2OgX980oLwWRpD13J+5QEKZ7/jUm7CZpdX3obwYHkHuj
	 2eVOcdWiwrvQZc8WLl1UHdC9QgbXp+1mPHzGrWXI03hQWlKFoCSd34MZplKkT/pK6d69o
	 svuU6GXqyzz/MSpoIJNmCtziCePKwDssjMcdkQYDwb+zqggKCWR+0+Q+5NkvM1bxiSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoDiUvgj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA9B606A33D
	for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 20:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA9B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoDiUvgj
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48e94879f02so466282fac.0
        for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 12:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368358; cv=none;
        d=google.com; s=arc-20260327;
        b=E3o9i7gT0HANlFMT44z2gJuIUeBonIzSy6Hftm+KWN7SE+Jxh/Au0MnUXW3gdsVKqT
         kXgCQ+PGwqavF7RZmEJdQoEtvXMCEQXke93VEtfURgER8lKxtpa2ONVVeK6f9ky07lt4
         9441bTjAxmSbX6gu0oT90OPgJPlyT3iYHXjypAEPyFIr1D1MnjsAGljxg1mDwVUJPIZD
         jJCinVUxrzcYWkwV/cTtwHclYGNg+MKSI5TaAXMCCpe3nghCD8c7kRwBYcoyTwe6KF0M
         WVJQJ0jcCs4XzcUZPsMjKk1fiAAfQz5JWgglm3cC0TpN8Rw9qVQHJbxIS4j7oU7d+6Sv
         OZqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9uJ/tT4UNCyf11R4qWKCPw4BYQNNfe2WqSeylEeePU=;
        fh=o/NdwNCyQeWfSlv8WRSJamplERI4X3ugomv4Nf+aqMY=;
        b=BY6o3musalqO6icdmLJlD1Xtsx02Uw/EbAbmakEiNRtQUmaq8GyYPZgnXtzXyep0Fc
         2fS7LCHLQg/FSpeK618tfKhJEUG772a0jsHqSceGcrKScozUU/akOlQn5px6das5Ydc4
         r1TA9YnLUSD5qdvR6PZyhpkWfSGgFEJylObApEIxcbJh5SvQHMvAEKmDzykyRdGrswbC
         i40riJ1keyQB/FzmjVUmHg3YrE1MN/UpGfX9Pd1+tom/31mwAReAVj8lbolVfIpx7Gfn
         wmoNAWSo2tCT+Jd6F0js6lidq8x5iJMEunOmMJBZm+TRWySmOCDVc15wMe9vxCcbXivC
         un+Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368358; x=1797973158; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9uJ/tT4UNCyf11R4qWKCPw4BYQNNfe2WqSeylEeePU=;
        b=AoDiUvgjgnKn+gXNGpD9SU1A6JOchQk3UK9wPNj3zwx8KfyJrYzU8k3GKKdrW5DYNT
         vNNVPJ8hhi6QJ7NWxJS9nr8yrxyLy82S+CtMkp0nFZ9UNhEA/acnKpo+z8sKhCCw7yuJ
         14vdix/D9LO32xjWhdvxsUfODK6cmLigpm9b+1qKW5E8O/iq0Lnt4bNo5hEtFI1zhWgB
         0SpBeQuM5BiFb5s60y9mMzVB7QqtjyDf3blj+eWKJVx69EcYVedJ6xXcgLNMh28r2tKS
         jsFNHPqtKyrHQZxByhkCtl4/siWI0/rGFnMTq8QhURhx+kRFI1v18ON0XPA2Um3XVhw0
         NaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368358; x=1797973158;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9uJ/tT4UNCyf11R4qWKCPw4BYQNNfe2WqSeylEeePU=;
        b=Ms5MBIgXMwXxlxgo0Frje3NhyMIWhu5+ni2wN95m6Zm9jd1WEpU+/JaMMUuHeB7WsI
         TDV9AIGQSojTr2BhrRdDU2CBQ6XaGFfuGVOnj/SM/q0G9ej+oB7OphsNBdIyy1EjMqJN
         VVEmkp1+5uqftViWDthmLsm9JhztME6Q1w9LozZtkePwE5f8IoVgJLtRTPdXgku+yyis
         9BGbAyFyI/rTg1A1EVewDzwjYRxqrSa6i9tiA0BGtNYrkhJeJKy1JL9h5YqmL3A02yr6
         nqAkC8y3U6c+pSPjvNK/94D2liyZ3opos+JcnUh8+31FUee7EZQmZ6wnhVobAVySTAUE
         RMzA==
X-Forwarded-Encrypted: i=1; AL+hErHDQl90j4CItPIY8EdULkvBPKnSDGT1FEtn5amkuofmx8gtA9Rr4NxrbY3oRlv+4waq0jv1IfI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHEdU4XBSymRbh6bM1C1bDBmd+RPCdg4Hizs+GTSOBofyQvMd+5
	3QTU7mkM6tytJtUZieZy0j47HtMHuFlur/+1j28u2V/il6c19Y/WAkRAeQMCt0XhnlVqWBiktbI
	bSXgbYwJnC1IttGkPUltrdrMqzbss1P6XfS69V7cJ4riy6uhiaudyhVlf
X-Gm-Gg: AZFdTZdVL7yv98vKKo0iXTiAj+AbhwyIjKD+IueVoFeSVf0SHMziFEheIRXHz9lx7lH
	u0KHY+yCIS7k0QkJOOrmpc/FPYToj0zdN2yp4Rs8BNXn4Kxg28cz1WL/3A8nCF75cqTV2f3T1yS
	vWV672uu9nfW8cNoYvcNphle1gOUwgm4yToqeZO9geMISXgRhOslkjLk5wH4JUtG5Ldb414yo0g
	n1rr4rP+KmblTbe479GM8jpyPJDtBRsJeEuLYPr/8f3PHUuKUCA6HOMqwKdC2nP8lJAYpfDJTou
	LrXqWPeAkjz9AwXZcj+zqty+Yv4wIPwkpfs/U8ZONiiutDrVgLF8/M4ZVGIwoOhD1cZbT570DXk
	5uDuE2uURzVRivY6/fQMhLBVl4PYercb/KQzY+jsW+i7Q/mtuesuz6LX2t4Tz3+QO4GidTcDib/
	J/sE8FuV6XhS4vJm3mmCTRZ/9/aAo1D0fNsDdE0A9m0HB93H9MBSeX+vXsSFrLcXNy6Yn1cUswQ
	hbBXypBD+M1FeCK76l9W/NyCLOyalk=
X-Received: by 2002:a05:6820:7089:10b0:71b:1c49:5f22 with SMTP id
 006d021491bc7-71f671c0d0amr275298eaf.42.1797368357727; Tue, 15 Dec 2026
 12:59:17 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ae50f237-4981-4723-92f7-0b6fd0651fb5@mail.kernel.org>
In-Reply-To: <ae50f237-4981-4723-92f7-0b6fd0651fb5@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 15 Dec 2026 21:59:05 +0100
X-Gm-Features: Aa3M54pMdhtOiB5tE8VULkyNv4EpCqcbUp_TK3DodII3dFhOlDUXGB_qj41BWRc
Message-ID: <CANp29Y4Sd103+OFdO1uUjzR3+u=Gd582Kz-A7mt34BBtbrHJ3A@mail.gmail.com>
Subject: Re: [PATCH RFC] RDMA/rxe: Fix per-netns UDP tunnel socket leaks and races
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

too big


On Tue, Dec 15, 2026 at 8:50=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In the Soft-RoCE (rxe) driver, per-network-namespace UDPv4 and UDPv6 tunn=
el
> sockets are created on demand for the first RXE device in a namespace and
> tracked by overloading sk->sk_refcnt against SK_REF_FOR_TUNNEL (2) via
> sock_hold() and __sock_put(). Because rxe_newlink() called rxe_net_init()
> before rxe_net_add() without unwinding on failure, any failed device
> creation (such as ib_alloc_device() or ib_register_device() failing) leak=
ed
> tunnel socket references, leaving the sockets unfreed when the namespace
> exited and causing kmemleak reports for struct udp_sock, struct udp6_sock=
,
> their LSM security blobs, and udp_prod_queue. Relying on sk->sk_refcnt fo=
r
> device counting was also racy and asymmetric: concurrent UDP stack lookup=
s
> or concurrent rxe_newlink(), rxe_dellink(), and NETDEV_UNREGISTER calls
> could misread sk->sk_refcnt or invoke rxe_net_del() twice for the same
> device, and module unload via ib_unregister_driver() bypassed rxe_net_del=
()
> and leaked sockets whenever multiple devices existed in a namespace. In
> addition, NETDEV_UNREGISTER and rxe_enable_driver() relied on
> ib_device_get_by_netdev() and ib_device_get_netdev(), which could miss
> unregistration when ib_dev refcount was zero or race with netdev
> detachment.
>
> Replace the sk->sk_refcnt overloading with an explicit active-device
> counter and mutex in struct rxe_ns_sock via rxe_ns_get() and rxe_ns_put()=
.
> When the first device attaches in a namespace, rxe_ns_get() creates both
> the IPv4 and IPv6 UDP tunnel sockets (releasing the IPv4 socket if IPv6
> setup fails with an error other than -EAFNOSUPPORT) before publishing the=
m
> and incrementing the count. When the last user releases it in rxe_ns_put(=
)
> (or defensively in rxe_ns_exit()), rxe_ns_release_socks() clears the
> pointers, waits for RCU readers with synchronize_rcu(), and releases the
> sockets with udp_tunnel_sock_release() under the mutex, leaving
> sk->sk_refcnt solely to the networking stack. Also hold the RCU read lock
> across ip6_dst_lookup_flow() in rxe_find_route6() instead of dropping it
> inside rxe_ns_pernet_sk6().
>
> Move tunnel attachment into rxe_register_device() via rxe_net_attach() an=
d
> serialize rxe_newlink() with rxe_newlink_mutex. Under rtnl_lock(),
> rxe_net_attach() checks that the net_device is registered and not moving
> namespaces, rejects duplicate RXE devices on the same net_device using an
> RTNL-protected rxe_dev_list, acquires the namespace reference with
> rxe_ns_get(), holds the net_device on rxe->ndev, and binds it with
> ib_device_set_netdev(), unwinding immediately on failure. Correspondingly=
,
> rxe_net_del() idempotently detaches rxe->ndev and calls rxe_ns_put() unde=
r
> rtnl_lock(), and is also invoked from rxe_dealloc() so all teardown paths
> (registration failure, rxe_dellink(), NETDEV_UNREGISTER, and module unloa=
d)
> maintain strict get/put symmetry. Finally, update
> rxe_notify(NETDEV_UNREGISTER) to look up the device in rxe_dev_list,
> synchronously detach rxe->ndev and drop the namespace reference while the
> net_device is still in that namespace, and queue unregistration only if
> ib_device_try_get() succeeds, and update rxe_enable_driver() to check
> rxe->ndev under rtnl_lock() and queue unregistration if it was already
> detached.
>
> Fixes: f1327abd6abe ("RDMA/rxe: Support RDMA link creation and destructio=
n per net namespace")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+e742cad7d71d21630c7d@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3De742cad7d71d21630c7d
> Link: https://syzkaller.appspot.com/ai_job?id=3D843f46ab-6640-4a52-9842-f=
ab040166792
> To: "Jason Gunthorpe" <jgg@ziepe.ca>
> To: "Leon Romanovsky" <leon@kernel.org>
> To: <linux-rdma@vger.kernel.org>
> To: "Zhu Yanjun" <zyjzyj2000@gmail.com>
> To: "Zhu Yanjun" <yanjun.zhu@linux.dev>
>
> ---
> diff --git a/drivers/infiniband/sw/rxe/rxe.c b/drivers/infiniband/sw/rxe/=
rxe.c
> index af39209d0..314f3ee8e 100644
> --- a/drivers/infiniband/sw/rxe/rxe.c
> +++ b/drivers/infiniband/sw/rxe/rxe.c
> @@ -4,6 +4,8 @@
>   * Copyright (c) 2015 System Fabric Works, Inc. All rights reserved.
>   */
>
> +#include <linux/cleanup.h>
> +#include <linux/mutex.h>
>  #include <rdma/rdma_netlink.h>
>  #include <net/addrconf.h>
>  #include "rxe.h"
> @@ -22,6 +24,8 @@ void rxe_dealloc(struct ib_device *ib_dev)
>  {
>         struct rxe_dev *rxe =3D container_of(ib_dev, struct rxe_dev, ib_d=
ev);
>
> +       rxe_net_del(ib_dev);
> +
>         rxe_pool_cleanup(&rxe->uc_pool);
>         rxe_pool_cleanup(&rxe->pd_pool);
>         rxe_pool_cleanup(&rxe->ah_pool);
> @@ -185,6 +189,7 @@ static void rxe_init(struct rxe_dev *rxe, struct net_=
device *ndev)
>         spin_lock_init(&rxe->mcg_lock);
>         rxe->mcg_tree =3D RB_ROOT;
>
> +       INIT_LIST_HEAD(&rxe->list);
>         mutex_init(&rxe->usdev_lock);
>  }
>
> @@ -217,35 +222,23 @@ int rxe_add(struct rxe_dev *rxe, unsigned int mtu, =
const char *ibdev_name,
>         return rxe_register_device(rxe, ibdev_name, ndev);
>  }
>
> +static DEFINE_MUTEX(rxe_newlink_mutex);
> +
>  static int rxe_newlink(const char *ibdev_name, struct net_device *ndev)
>  {
> -       struct rxe_dev *rxe;
> -       int err =3D 0;
> +       int err;
>
>         if (is_vlan_dev(ndev)) {
>                 rxe_err("rxe creation allowed on top of a real device onl=
y\n");
> -               err =3D -EPERM;
> -               goto err;
> -       }
> -
> -       rxe =3D rxe_get_dev_from_net(ndev);
> -       if (rxe) {
> -               ib_device_put(&rxe->ib_dev);
> -               rxe_err_dev(rxe, "already configured on %s\n", ndev->name=
);
> -               err =3D -EEXIST;
> -               goto err;
> +               return -EPERM;
>         }
>
> -       err =3D rxe_net_init(ndev);
> -       if (err)
> -               return err;
> +       guard(mutex)(&rxe_newlink_mutex);
>
>         err =3D rxe_net_add(ibdev_name, ndev);
> -       if (err) {
> +       if (err)
>                 rxe_err("failed to add %s\n", ndev->name);
> -               goto err;
> -       }
> -err:
> +
>         return err;
>  }
>
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/=
rxe/rxe_net.c
> index c572cda8f..0ce62d8d7 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -9,6 +9,7 @@
>  #include <linux/netdevice.h>
>  #include <linux/if.h>
>  #include <linux/if_vlan.h>
> +#include <linux/rtnetlink.h>
>  #include <net/udp_tunnel.h>
>  #include <net/sch_generic.h>
>  #include <linux/netfilter.h>
> @@ -19,9 +20,7 @@
>  #include "rxe_loc.h"
>  #include "rxe_ns.h"
>
> -#ifndef SK_REF_FOR_TUNNEL
> -#define SK_REF_FOR_TUNNEL      2
> -#endif
> +static LIST_HEAD(rxe_dev_list);
>
>  #ifdef CONFIG_DEBUG_LOCK_ALLOC
>  /*
> @@ -141,7 +140,9 @@ static struct dst_entry *rxe_find_route6(struct rxe_q=
p *qp,
>         memcpy(&fl6.daddr, daddr, sizeof(*daddr));
>         fl6.flowi6_proto =3D IPPROTO_UDP;
>
> +       rcu_read_lock();
>         ndst =3D ip6_dst_lookup_flow(net, rxe_ns_pernet_sk6(net), &fl6, N=
ULL);
> +       rcu_read_unlock();
>         if (IS_ERR(ndst)) {
>                 rxe_dbg_qp(qp, "no route to %pI6\n", daddr);
>                 return NULL;
> @@ -256,8 +257,7 @@ static int rxe_udp_encap_recv(struct sock *sk, struct=
 sk_buff *skb)
>         return 0;
>  }
>
> -static struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port,
> -                                          bool ipv6)
> +struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool i=
pv6)
>  {
>         int err;
>         struct socket *sock;
> @@ -288,12 +288,6 @@ static struct socket *rxe_setup_udp_tunnel(struct ne=
t *net, __be16 port,
>         return sock;
>  }
>
> -static void rxe_release_udp_tunnel(struct sock *sk)
> -{
> -       if (sk)
> -               udp_tunnel_sock_release(sk);
> -}
> -
>  static void prepare_udp_hdr(struct sk_buff *skb, __be16 src_port,
>                             __be16 dst_port)
>  {
> @@ -665,39 +659,72 @@ int rxe_net_add(const char *ibdev_name, struct net_=
device *ndev)
>         return 0;
>  }
>
> -static void rxe_sock_put(struct sock *sk,
> -                                       void (*set_sk)(struct net *, stru=
ct sock *),
> -                                       struct net *net)
> +static struct rxe_dev *rxe_find_dev_by_ndev(struct net_device *ndev)
>  {
> -       if (refcount_read(&sk->sk_refcnt) > SK_REF_FOR_TUNNEL) {
> -               __sock_put(sk);
> -       } else {
> -               set_sk(net, NULL);
> -               rxe_release_udp_tunnel(sk);
> +       struct rxe_dev *rxe;
> +
> +       ASSERT_RTNL();
> +
> +       list_for_each_entry(rxe, &rxe_dev_list, list) {
> +               if (rxe->ndev =3D=3D ndev)
> +                       return rxe;
>         }
> +
> +       return NULL;
>  }
>
> -void rxe_net_del(struct ib_device *dev)
> +int rxe_net_attach(struct rxe_dev *rxe, struct net_device *ndev)
>  {
> -       struct net_device *ndev;
> -       struct sock *sk;
> -       struct net *net;
> +       int err;
>
> -       ndev =3D ib_device_get_netdev(dev, 1);
> -       if (!ndev)
> -               return;
> +       rtnl_lock();
> +       if (ndev->reg_state !=3D NETREG_REGISTERED || ndev->moving_ns) {
> +               rtnl_unlock();
> +               return -ENODEV;
> +       }
> +
> +       if (rxe_find_dev_by_ndev(ndev)) {
> +               rtnl_unlock();
> +               rxe_err("already configured on %s\n", ndev->name);
> +               return -EEXIST;
> +       }
> +
> +       err =3D rxe_ns_get(dev_net(ndev));
> +       if (err) {
> +               rtnl_unlock();
> +               return err;
> +       }
>
> -       net =3D dev_net(ndev);
> +       dev_hold(ndev);
> +       rxe->ndev =3D ndev;
> +       list_add_tail(&rxe->list, &rxe_dev_list);
>
> -       sk =3D rxe_ns_pernet_sk4(net);
> -       if (sk)
> -               rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
> +       err =3D ib_device_set_netdev(&rxe->ib_dev, ndev, 1);
> +       if (err) {
> +               list_del_init(&rxe->list);
> +               rxe->ndev =3D NULL;
> +               rxe_ns_put(dev_net(ndev));
> +               dev_put(ndev);
> +       }
> +       rtnl_unlock();
>
> -       sk =3D rxe_ns_pernet_sk6(net);
> -       if (sk)
> -               rxe_sock_put(sk, rxe_ns_pernet_set_sk6, net);
> +       return err;
> +}
>
> -       dev_put(ndev);
> +void rxe_net_del(struct ib_device *dev)
> +{
> +       struct rxe_dev *rxe =3D to_rdev(dev);
> +       struct net_device *ndev;
> +
> +       rtnl_lock();
> +       ndev =3D rxe->ndev;
> +       if (ndev) {
> +               list_del_init(&rxe->list);
> +               rxe->ndev =3D NULL;
> +               rxe_ns_put(dev_net(ndev));
> +               dev_put(ndev);
> +       }
> +       rtnl_unlock();
>  }
>
>  static void rxe_port_event(struct rxe_dev *rxe,
> @@ -770,8 +797,29 @@ static int rxe_notify(struct notifier_block *not_blk=
,
>                       void *arg)
>  {
>         struct net_device *ndev =3D netdev_notifier_info_to_dev(arg);
> -       struct rxe_dev *rxe =3D rxe_get_dev_from_net(ndev);
> +       struct rxe_dev *rxe;
> +
> +       if (event =3D=3D NETDEV_UNREGISTER) {
> +               ASSERT_RTNL();
> +               rxe =3D rxe_find_dev_by_ndev(ndev);
> +               if (!rxe)
> +                       return NOTIFY_OK;
>
> +               list_del_init(&rxe->list);
> +               rxe->ndev =3D NULL;
> +               rxe_ns_put(dev_net(ndev));
> +               ib_device_set_netdev(&rxe->ib_dev, NULL, 1);
> +               dev_put(ndev);
> +
> +               if (ib_device_try_get(&rxe->ib_dev)) {
> +                       rxe_flush_qps(rxe);
> +                       ib_unregister_device_queued(&rxe->ib_dev);
> +                       ib_device_put(&rxe->ib_dev);
> +               }
> +               return NOTIFY_OK;
> +       }
> +
> +       rxe =3D rxe_get_dev_from_net(ndev);
>         if (!rxe)
>                 return NOTIFY_OK;
>
> @@ -780,11 +828,6 @@ static int rxe_notify(struct notifier_block *not_blk=
,
>                 /* Start draining TX queues before the netdev disappears.=
 */
>                 rxe_flush_qps(rxe);
>                 break;
> -       case NETDEV_UNREGISTER:
> -               rxe_flush_qps(rxe);
> -               ib_unregister_device_queued(&rxe->ib_dev);
> -               rxe_net_del(&rxe->ib_dev);
> -               break;
>         case NETDEV_CHANGEMTU:
>                 rxe_dbg_dev(rxe, "%s changed mtu to %d\n", ndev->name, nd=
ev->mtu);
>                 rxe_set_mtu(rxe, ndev->mtu);
> @@ -812,56 +855,6 @@ static struct notifier_block rxe_net_notifier =3D {
>         .notifier_call =3D rxe_notify,
>  };
>
> -static int rxe_net_ipv4_init(struct net *net)
> -{
> -       struct sock *sk;
> -       struct socket *sock;
> -
> -       sk =3D rxe_ns_pernet_sk4(net);
> -       if (sk) {
> -               sock_hold(sk);
> -               return 0;
> -       }
> -
> -       sock =3D rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), fals=
e);
> -       if (IS_ERR(sock)) {
> -               pr_err("Failed to create IPv4 UDP tunnel\n");
> -               return -1;
> -       }
> -       rxe_ns_pernet_set_sk4(net, sock->sk);
> -
> -       return 0;
> -}
> -
> -static int rxe_net_ipv6_init(struct net *net)
> -{
> -#if IS_ENABLED(CONFIG_IPV6)
> -       struct sock *sk;
> -       struct socket *sock;
> -
> -       sk =3D rxe_ns_pernet_sk6(net);
> -       if (sk) {
> -               sock_hold(sk);
> -               return 0;
> -       }
> -
> -       sock =3D rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), true=
);
> -       if (PTR_ERR(sock) =3D=3D -EAFNOSUPPORT) {
> -               pr_warn("IPv6 is not supported, can not create a UDPv6 so=
cket\n");
> -               return 0;
> -       }
> -
> -       if (IS_ERR(sock)) {
> -               pr_err("Failed to create IPv6 UDP tunnel\n");
> -               return -1;
> -       }
> -
> -       rxe_ns_pernet_set_sk6(net, sock->sk);
> -
> -#endif
> -       return 0;
> -}
> -
>  int rxe_register_notifier(void)
>  {
>         int err;
> @@ -879,30 +872,3 @@ void rxe_net_exit(void)
>  {
>         unregister_netdevice_notifier(&rxe_net_notifier);
>  }
> -
> -int rxe_net_init(struct net_device *ndev)
> -{
> -       struct net *net;
> -       struct sock *sk;
> -       int err;
> -
> -       net =3D dev_net(ndev);
> -
> -       err =3D rxe_net_ipv4_init(net);
> -       if (err)
> -               return err;
> -
> -       err =3D rxe_net_ipv6_init(net);
> -       if (err)
> -               goto err_out;
> -
> -       return 0;
> -
> -err_out:
> -       /* If ipv6 error, release ipv4 resource */
> -       sk =3D rxe_ns_pernet_sk4(net);
> -       if (sk)
> -               rxe_sock_put(sk, rxe_ns_pernet_set_sk4, net);
> -
> -       return err;
> -}
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.h b/drivers/infiniband/sw/=
rxe/rxe_net.h
> index 56249677d..d5ae9c169 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.h
> +++ b/drivers/infiniband/sw/rxe/rxe_net.h
> @@ -11,11 +11,14 @@
>  #include <net/if_inet6.h>
>  #include <linux/module.h>
>
> +struct rxe_dev;
> +
>  int rxe_net_add(const char *ibdev_name, struct net_device *ndev);
> +int rxe_net_attach(struct rxe_dev *rxe, struct net_device *ndev);
>  void rxe_net_del(struct ib_device *dev);
>
> +struct socket *rxe_setup_udp_tunnel(struct net *net, __be16 port, bool i=
pv6);
>  int rxe_register_notifier(void);
> -int rxe_net_init(struct net_device *ndev);
>  void rxe_net_exit(void);
>
>  #endif /* RXE_NET_H */
> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.c b/drivers/infiniband/sw/r=
xe/rxe_ns.c
> index 64621c89f..2fe0b7deb 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.c
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.c
> @@ -3,11 +3,14 @@
>  #include <net/sock.h>
>  #include <net/netns/generic.h>
>  #include <net/net_namespace.h>
> +#include <linux/cleanup.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/skbuff.h>
>  #include <linux/pid_namespace.h>
>  #include <net/udp_tunnel.h>
>
> +#include "rxe.h"
>  #include "rxe_ns.h"
>
>  /*
> @@ -15,7 +18,11 @@
>   */
>  struct rxe_ns_sock {
>         struct sock __rcu *rxe_sk4;
> +#if IS_ENABLED(CONFIG_IPV6)
>         struct sock __rcu *rxe_sk6;
> +#endif
> +       struct mutex lock;
> +       unsigned int cnt;
>  };
>
>  /*
> @@ -23,14 +30,42 @@ struct rxe_ns_sock {
>   */
>  static unsigned int rxe_pernet_id;
>
> +static void rxe_ns_release_socks(struct rxe_ns_sock *ns_sk)
> +{
> +       struct sock *sk4, *sk6 =3D NULL;
> +
> +       lockdep_assert_held(&ns_sk->lock);
> +
> +       sk4 =3D rcu_dereference_protected(ns_sk->rxe_sk4,
> +                                       lockdep_is_held(&ns_sk->lock));
> +       rcu_assign_pointer(ns_sk->rxe_sk4, NULL);
> +
> +#if IS_ENABLED(CONFIG_IPV6)
> +       sk6 =3D rcu_dereference_protected(ns_sk->rxe_sk6,
> +                                       lockdep_is_held(&ns_sk->lock));
> +       rcu_assign_pointer(ns_sk->rxe_sk6, NULL);
> +#endif
> +
> +       if (sk4 || sk6) {
> +               synchronize_rcu();
> +               if (sk4)
> +                       udp_tunnel_sock_release(sk4);
> +               if (sk6)
> +                       udp_tunnel_sock_release(sk6);
> +       }
> +}
> +
>  /*
>   * Called for every existing and added network namespaces
>   */
>  static int rxe_ns_init(struct net *net)
>  {
> +       struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
> +
>         /* defer socket create in the namespace to the first
>          * device create.
>          */
> +       mutex_init(&ns_sk->lock);
>
>         return 0;
>  }
> @@ -40,25 +75,12 @@ static void rxe_ns_exit(struct net *net)
>         /* called when the network namespace is removed
>          */
>         struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
> -       struct sock *sk;
> -
> -       rcu_read_lock();
> -       sk =3D rcu_dereference(ns_sk->rxe_sk4);
> -       rcu_read_unlock();
> -       if (sk) {
> -               rcu_assign_pointer(ns_sk->rxe_sk4, NULL);
> -               udp_tunnel_sock_release(sk);
> -       }
>
> -#if IS_ENABLED(CONFIG_IPV6)
> -       rcu_read_lock();
> -       sk =3D rcu_dereference(ns_sk->rxe_sk6);
> -       rcu_read_unlock();
> -       if (sk) {
> -               rcu_assign_pointer(ns_sk->rxe_sk6, NULL);
> -               udp_tunnel_sock_release(sk);
> +       scoped_guard(mutex, &ns_sk->lock) {
> +               WARN_ON_ONCE(ns_sk->cnt);
> +               rxe_ns_release_socks(ns_sk);
>         }
> -#endif
> +       mutex_destroy(&ns_sk->lock);
>  }
>
>  /*
> @@ -71,45 +93,67 @@ static struct pernet_operations rxe_net_ops =3D {
>         .size =3D sizeof(struct rxe_ns_sock),
>  };
>
> -struct sock *rxe_ns_pernet_sk4(struct net *net)
> +int rxe_ns_get(struct net *net)
>  {
>         struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
> -       struct sock *sk;
> +       struct socket *sock4;
> +#if IS_ENABLED(CONFIG_IPV6)
> +       struct socket *sock6 =3D NULL;
> +#endif
>
> -       rcu_read_lock();
> -       sk =3D rcu_dereference(ns_sk->rxe_sk4);
> -       rcu_read_unlock();
> +       guard(mutex)(&ns_sk->lock);
>
> -       return sk;
> -}
> +       if (ns_sk->cnt > 0) {
> +               ns_sk->cnt++;
> +               return 0;
> +       }
>
> -void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk)
> -{
> -       struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
> +       sock4 =3D rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), fal=
se);
> +       if (IS_ERR(sock4)) {
> +               pr_err("Failed to create IPv4 UDP tunnel\n");
> +               return PTR_ERR(sock4);
> +       }
>
> -       rcu_assign_pointer(ns_sk->rxe_sk4, sk);
> -       synchronize_rcu();
> -}
> +#if IS_ENABLED(CONFIG_IPV6)
> +       sock6 =3D rxe_setup_udp_tunnel(net, htons(ROCE_V2_UDP_DPORT), tru=
e);
> +       if (IS_ERR(sock6)) {
> +               if (PTR_ERR(sock6) =3D=3D -EAFNOSUPPORT) {
> +                       pr_warn("IPv6 is not supported, can not create a =
UDPv6 socket\n");
> +                       sock6 =3D NULL;
> +               } else {
> +                       pr_err("Failed to create IPv6 UDP tunnel\n");
> +                       udp_tunnel_sock_release(sock4->sk);
> +                       return PTR_ERR(sock6);
> +               }
> +       }
> +#endif
>
> +       rcu_assign_pointer(ns_sk->rxe_sk4, sock4->sk);
>  #if IS_ENABLED(CONFIG_IPV6)
> -struct sock *rxe_ns_pernet_sk6(struct net *net)
> +       if (sock6)
> +               rcu_assign_pointer(ns_sk->rxe_sk6, sock6->sk);
> +#endif
> +       ns_sk->cnt =3D 1;
> +
> +       return 0;
> +}
> +
> +void rxe_ns_put(struct net *net)
>  {
>         struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
> -       struct sock *sk;
>
> -       rcu_read_lock();
> -       sk =3D rcu_dereference(ns_sk->rxe_sk6);
> -       rcu_read_unlock();
> +       guard(mutex)(&ns_sk->lock);
>
> -       return sk;
> +       if (!WARN_ON_ONCE(!ns_sk->cnt) && --ns_sk->cnt =3D=3D 0)
> +               rxe_ns_release_socks(ns_sk);
>  }
>
> -void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk)
> +#if IS_ENABLED(CONFIG_IPV6)
> +struct sock *rxe_ns_pernet_sk6(struct net *net)
>  {
>         struct rxe_ns_sock *ns_sk =3D net_generic(net, rxe_pernet_id);
>
> -       rcu_assign_pointer(ns_sk->rxe_sk6, sk);
> -       synchronize_rcu();
> +       return rcu_dereference(ns_sk->rxe_sk6);
>  }
>  #endif /* IPV6 */
>
> diff --git a/drivers/infiniband/sw/rxe/rxe_ns.h b/drivers/infiniband/sw/r=
xe/rxe_ns.h
> index 4da2709e6..3c7574bd0 100644
> --- a/drivers/infiniband/sw/rxe/rxe_ns.h
> +++ b/drivers/infiniband/sw/rxe/rxe_ns.h
> @@ -3,21 +3,16 @@
>  #ifndef RXE_NS_H
>  #define RXE_NS_H
>
> -struct sock *rxe_ns_pernet_sk4(struct net *net);
> -void rxe_ns_pernet_set_sk4(struct net *net, struct sock *sk);
> +int rxe_ns_get(struct net *net);
> +void rxe_ns_put(struct net *net);
>
>  #if IS_ENABLED(CONFIG_IPV6)
> -void rxe_ns_pernet_set_sk6(struct net *net, struct sock *sk);
>  struct sock *rxe_ns_pernet_sk6(struct net *net);
>  #else /* IPv6 */
>  static inline struct sock *rxe_ns_pernet_sk6(struct net *net)
>  {
>         return NULL;
>  }
> -
> -static inline void rxe_ns_pernet_set_sk6(struct net *net, struct sock *s=
k)
> -{
> -}
>  #endif /* IPv6 */
>
>  int rxe_namespace_init(void);
> diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.c b/drivers/infiniband/s=
w/rxe/rxe_verbs.c
> index 46d0810ea..cb0d5c8d8 100644
> --- a/drivers/infiniband/sw/rxe/rxe_verbs.c
> +++ b/drivers/infiniband/sw/rxe/rxe_verbs.c
> @@ -5,6 +5,7 @@
>   */
>
>  #include <linux/dma-mapping.h>
> +#include <linux/rtnetlink.h>
>  #include <net/addrconf.h>
>  #include <rdma/uverbs_ioctl.h>
>
> @@ -1451,9 +1452,15 @@ static int rxe_enable_driver(struct ib_device *ib_=
dev)
>         struct rxe_dev *rxe =3D container_of(ib_dev, struct rxe_dev, ib_d=
ev);
>         struct net_device *ndev;
>
> -       ndev =3D ib_device_get_netdev(ib_dev, 1);
> -       if (!ndev)
> +       rtnl_lock();
> +       ndev =3D rxe->ndev;
> +       if (!ndev) {
> +               rtnl_unlock();
> +               ib_unregister_device_queued(&rxe->ib_dev);
>                 return -ENODEV;
> +       }
> +       dev_hold(ndev);
> +       rtnl_unlock();
>
>         rxe_set_port_state(rxe);
>         dev_info(&rxe->ib_dev.dev, "added %s\n", netdev_name(ndev));
> @@ -1548,7 +1555,7 @@ int rxe_register_device(struct rxe_dev *rxe, const =
char *ibdev_name,
>                                 BIT_ULL(IB_USER_VERBS_CMD_REQ_NOTIFY_CQ);
>
>         ib_set_device_ops(dev, &rxe_dev_ops);
> -       err =3D ib_device_set_netdev(&rxe->ib_dev, ndev, 1);
> +       err =3D rxe_net_attach(rxe, ndev);
>         if (err)
>                 return err;
>
> diff --git a/drivers/infiniband/sw/rxe/rxe_verbs.h b/drivers/infiniband/s=
w/rxe/rxe_verbs.h
> index 80df376e6..8efc17db6 100644
> --- a/drivers/infiniband/sw/rxe/rxe_verbs.h
> +++ b/drivers/infiniband/sw/rxe/rxe_verbs.h
> @@ -449,6 +449,9 @@ struct rxe_dev {
>         atomic64_t              stats_counters[RXE_NUM_OF_COUNTERS];
>
>         struct rxe_port         port;
> +
> +       struct list_head        list;
> +       struct net_device       *ndev;
>  };
>
>  static inline void rxe_counter_inc(struct rxe_dev *rxe, enum rxe_counter=
s index)
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/ae50f237-4981-4723-92f7-0b6fd0651fb5%40mail.kernel.org=
.
